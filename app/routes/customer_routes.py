from flask import Blueprint, render_template, request, redirect, url_for, flash
from app.db_connection import get_db_connection

customer_bp = Blueprint("customers", __name__, url_prefix="/customers")

@customer_bp.route("/", methods=["GET", "POST"])
def manage_customers():
    conn = get_db_connection()
    if request.method == "POST":
        cname = request.form.get("cname")
        address = request.form.get("address")
        phone = request.form.get("phone")
        
        if conn and cname:
            cursor = conn.cursor()
            cursor.execute(
                "INSERT INTO customers (cname, address, phone) VALUES (%s, %s, %s)",
                (cname, address, phone)
            )
            conn.commit()
            cursor.close()
            flash("Customer added successfully!", "success")
        return redirect(url_for("customers.manage_customers"))

    customers = []
    if conn:
        cursor = conn.cursor(dictionary=True)
        cursor.execute("SELECT * FROM customers ORDER BY cid DESC")
        customers = cursor.fetchall()
        cursor.close()
        conn.close()

    return render_template("customers.html", customers=customers)
