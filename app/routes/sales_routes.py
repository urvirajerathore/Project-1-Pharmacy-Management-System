from datetime import date
from flask import Blueprint, render_template, request, redirect, url_for, flash
from app.db_connection import get_db_connection

sales_bp = Blueprint("sales", __name__, url_prefix="/sales")

@sales_bp.route("/", methods=["GET", "POST"])
def manage_sales():
    conn = get_db_connection()
    if request.method == "POST":
        cid = request.form.get("cid")
        mid = request.form.get("mid")
        qty = int(request.form.get("qty", 0))

        if conn and cid and mid and qty > 0:
            cursor = conn.cursor(dictionary=True)
            cursor.execute("SELECT price, exp_dt, is_active FROM medicine WHERE mid = %s", (mid,))
            med = cursor.fetchone()

            if not med or not med["is_active"]:
                flash("Selected medicine is inactive or unavailable.", "danger")
            elif med["exp_dt"] < date.today():
                flash("Cannot sell expired medicine!", "danger")
            else:
                cursor.execute(
                    "INSERT INTO sales (mid, cid, qty) VALUES (%s, %s, %s)",
                    (mid, cid, qty)
                )
                conn.commit()
                total = float(med["price"]) * qty
                flash(f"Sale recorded! Total Bill: ₹{total:.2f}", "success")
            cursor.close()
        return redirect(url_for("sales.manage_sales"))

    sales_history, customers, active_medicines = [], [], []
    if conn:
        cursor = conn.cursor(dictionary=True)
        cursor.execute("""
            SELECT s.sid, c.cname, m.name AS medicine_name, s.qty, m.price, 
                   (s.qty * m.price) AS total_amount, s.dt
            FROM sales s
            JOIN customers c ON s.cid = c.cid
            JOIN medicine m ON s.mid = m.mid
            ORDER BY s.dt DESC
        """)
        sales_history = cursor.fetchall()

        cursor.execute("SELECT cid, cname FROM customers ORDER BY cname")
        customers = cursor.fetchall()

        cursor.execute("SELECT mid, name, price FROM medicine WHERE is_active = TRUE AND exp_dt >= CURDATE()")
        active_medicines = cursor.fetchall()

        cursor.close()
        conn.close()

    return render_template("sales.html", sales=sales_history, customers=customers, medicines=active_medicines)
