from flask import Blueprint, render_template, request
from datetime import date

from app.db_connection import get_db_connection

main_bp = Blueprint("main", __name__)


@main_bp.route("/")
def index():

    # -------------------------------------------------
    # FILTER VALUES
    # -------------------------------------------------
    start_date = request.args.get("start_date", "").strip()
    end_date = request.args.get("end_date", "").strip()

    form_id = request.args.get("form_id", "all")
    ranking_mode = request.args.get("ranking_mode", "revenue")
    category_id = request.args.get("category_id", "all")

    # Validate dates
    try:
        if start_date:
            date.fromisoformat(start_date)

        if end_date:
            date.fromisoformat(end_date)

        if start_date and end_date and start_date > end_date:
            start_date, end_date = end_date, start_date

    except ValueError:
        start_date = ""
        end_date = ""

    # Validate dropdown values
    if not form_id.isdigit():
        form_id = "all"

    if ranking_mode not in ("category", "quantity", "revenue"):
        ranking_mode = "revenue"

    if not category_id.isdigit():
        category_id = "all"

    # -------------------------------------------------
    # ORIGINAL DASHBOARD STATISTICS
    # -------------------------------------------------
    stats = {
        "customers": 0,
        "medicines": 0,
        "sales": 0,
        "revenue": 0.0
    }

    # -------------------------------------------------
    # ANALYTICS DATA
    # -------------------------------------------------
    data = {
        "top_customers": [],
        "monthly_sales": [],
        "best_selling": [],
        "category_revenue": [],
        "medicine_ranking": [],
        "expiry_analysis": [],
        "medicine_forms": [],
        "categories": []
    }

    # Build date condition for sales analytics
    conditions = []
    params = []

    if start_date:
        conditions.append("DATE(s.dt) >= %s")
        params.append(start_date)

    if end_date:
        conditions.append("DATE(s.dt) <= %s")
        params.append(end_date)

    where_clause = (
        "WHERE " + " AND ".join(conditions)
        if conditions else ""
    )

    conn = get_db_connection()

    if conn:
        cursor = conn.cursor(dictionary=True)

        try:
            # =========================================
            # ORIGINAL DASHBOARD QUERIES
            # These remain all-time statistics.
            # =========================================

            cursor.execute("""
                SELECT COUNT(*) AS count
                FROM customers
            """)
            stats["customers"] = cursor.fetchone()["count"]

            cursor.execute("""
                SELECT COUNT(*) AS count
                FROM medicine
                WHERE is_active = TRUE
            """)
            stats["medicines"] = cursor.fetchone()["count"]

            cursor.execute("""
                SELECT COUNT(*) AS count
                FROM sales
            """)
            stats["sales"] = cursor.fetchone()["count"]

            cursor.execute("""
                SELECT COALESCE(SUM(s.qty * m.price), 0) AS total_rev
                FROM sales s
                JOIN medicine m ON s.mid = m.mid
            """)
            stats["revenue"] = cursor.fetchone()["total_rev"]

            # =========================================
            # DROPDOWN DATA
            # =========================================

            cursor.execute("""
                SELECT mfid, form_name
                FROM medicine_form
                ORDER BY form_name
            """)
            data["medicine_forms"] = cursor.fetchall()

            cursor.execute("""
                SELECT catid, catname
                FROM category
                ORDER BY catname
            """)
            data["categories"] = cursor.fetchall()

            # =========================================
            # 1. TOP 5 CUSTOMERS
            # =========================================

            cursor.execute(f"""
                SELECT
                    c.cid,
                    c.cname,
                    COUNT(s.sid) AS total_purchases,
                    SUM(s.qty) AS total_quantity,
                    SUM(s.qty * m.price) AS total_spent
                FROM customers c
                JOIN sales s ON c.cid = s.cid
                JOIN medicine m ON s.mid = m.mid
                {where_clause}
                GROUP BY c.cid, c.cname
                ORDER BY total_spent DESC
                LIMIT 5
            """, params)

            data["top_customers"] = cursor.fetchall()

            # =========================================
            # 2. MONTHLY SALES
            # =========================================

            cursor.execute(f"""
                SELECT
                    DATE_FORMAT(s.dt, '%Y-%m') AS month,
                    COUNT(s.sid) AS total_transactions,
                    SUM(s.qty) AS total_quantity,
                    SUM(s.qty * m.price) AS monthly_revenue
                FROM sales s
                JOIN medicine m ON s.mid = m.mid
                {where_clause}
                GROUP BY DATE_FORMAT(s.dt, '%Y-%m')
                ORDER BY month
            """, params)

            data["monthly_sales"] = cursor.fetchall()

            # =========================================
            # 3. BEST-SELLING MEDICINES BY FORM
            # =========================================

            form_conditions = list(conditions)
            form_params = list(params)

            if form_id != "all":
                form_conditions.append("m.mfid = %s")
                form_params.append(int(form_id))

            form_where = (
                "WHERE " + " AND ".join(form_conditions)
                if form_conditions else ""
            )

            cursor.execute(f"""
                SELECT
                    m.name,
                    SUM(s.qty) AS total_quantity_sold
                FROM sales s
                JOIN medicine m ON s.mid = m.mid
                {form_where}
                GROUP BY m.mid, m.name
                ORDER BY total_quantity_sold DESC
                LIMIT 10
            """, form_params)

            data["best_selling"] = cursor.fetchall()

            # =========================================
            # 4. CATEGORY-WISE REVENUE
            # =========================================

            cursor.execute(f"""
                SELECT
                    c.catid,
                    c.catname,
                    SUM(s.qty * m.price) AS category_revenue
                FROM sales s
                JOIN medicine m ON s.mid = m.mid
                JOIN category c ON m.catid = c.catid
                {where_clause}
                GROUP BY c.catid, c.catname
                ORDER BY category_revenue DESC
            """, params)

            data["category_revenue"] = cursor.fetchall()

            # =========================================
            # 5. MEDICINE REVENUE RANKING
            # =========================================

            ranking_conditions = list(conditions)
            ranking_params = list(params)

            if category_id != "all":
                ranking_conditions.append("m.catid = %s")
                ranking_params.append(int(category_id))

            ranking_where = (
                "WHERE " + " AND ".join(ranking_conditions)
                if ranking_conditions else ""
            )

            if ranking_mode == "quantity":
                ranking_order = "quantity_sold DESC"
            elif ranking_mode == "category":
                ranking_order = "c.catname ASC, total_revenue DESC"
            else:
                ranking_order = "total_revenue DESC"

            cursor.execute(f"""
                SELECT
                    m.name,
                    c.catname,
                    SUM(s.qty) AS quantity_sold,
                    SUM(s.qty * m.price) AS total_revenue
                FROM sales s
                JOIN medicine m ON s.mid = m.mid
                JOIN category c ON m.catid = c.catid
                {ranking_where}
                GROUP BY m.mid, m.name, c.catname
                ORDER BY {ranking_order}
                LIMIT 5
            """, ranking_params)

            data["medicine_ranking"] = cursor.fetchall()

            # =========================================
            # 6. MEDICINE EXPIRY ANALYSIS
            # This is independent of sales date filters.
            # =========================================

            cursor.execute("""
                SELECT
                    mid,
                    name,
                    exp_dt,
                    CASE
                        WHEN exp_dt < CURDATE()
                            THEN 'Expired'

                        WHEN exp_dt <= DATE_ADD(
                            CURDATE(), INTERVAL 30 DAY
                        )
                            THEN 'Expiring Soon'

                        ELSE 'Safe'
                    END AS expiry_status,

                    DATEDIFF(exp_dt, CURDATE())
                        AS days_until_expiry

                FROM medicine
                ORDER BY exp_dt
            """)

            expiry_rows = cursor.fetchall()

            # Convert date values for JavaScript
            for row in expiry_rows:

                if row["exp_dt"]:
                    row["exp_dt"] = row["exp_dt"].strftime("%Y-%m-%d")

                if row["days_until_expiry"] is not None:
                    row["days_until_expiry"] = int(
                        row["days_until_expiry"]
                    )

            data["expiry_analysis"] = expiry_rows

        finally:
            cursor.close()
            conn.close()

    return render_template(
        "index.html",
        stats=stats,
        **data,
        start_date=start_date,
        end_date=end_date,
        selected_form=form_id,
        ranking_mode=ranking_mode,
        selected_category=category_id
    )