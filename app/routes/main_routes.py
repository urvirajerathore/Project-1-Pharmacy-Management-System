from flask import Blueprint, render_template
from app.db_connection import get_db_connection

main_bp = Blueprint("main", __name__)

@main_bp.route("/")
def index():
    conn = get_db_connection()
    stats = {"customers": 0, "medicines": 0, "sales": 0, "revenue": 0.0}
    
    if conn:
        cursor = conn.cursor(dictionary=True)
        cursor.execute("SELECT COUNT(*) AS count FROM customers")
        stats["customers"] = cursor.fetchone()["count"]

        cursor.execute("SELECT COUNT(*) AS count FROM medicine WHERE is_active = TRUE")
        stats["medicines"] = cursor.fetchone()["count"]

        cursor.execute("SELECT COUNT(*) AS count FROM sales")
        stats["sales"] = cursor.fetchone()["count"]

        cursor.execute("""
            SELECT COALESCE(SUM(s.qty * m.price), 0) AS total_rev 
            FROM sales s JOIN medicine m ON s.mid = m.mid
        """)
        stats["revenue"] = cursor.fetchone()["total_rev"]

        cursor.close()
        conn.close()

    return render_template("index.html", stats=stats)
