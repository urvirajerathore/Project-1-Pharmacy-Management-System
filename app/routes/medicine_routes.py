from flask import Blueprint, render_template, request, redirect, url_for, flash
from app.db_connection import get_db_connection

medicine_bp = Blueprint("medicines", __name__, url_prefix="/medicines")

@medicine_bp.route("/", methods=["GET", "POST"])
def manage_medicines():
    conn = get_db_connection()
    if request.method == "POST":
        name = request.form.get("name")
        catid = request.form.get("catid")
        mfid = request.form.get("mfid")
        price = request.form.get("price")
        exp_dt = request.form.get("exp_dt")

        if conn and name:
            cursor = conn.cursor()
            cursor.execute(
                """INSERT INTO medicine (name, catid, mfid, price, exp_dt, is_active) 
                   VALUES (%s, %s, %s, %s, %s, TRUE)""",
                (name, catid, mfid, price, exp_dt)
            )
            conn.commit()
            cursor.close()
            flash("Medicine added successfully!", "success")
        return redirect(url_for("medicines.manage_medicines"))

    medicines, categories, forms = [], [], []
    if conn:
        cursor = conn.cursor(dictionary=True)
        cursor.execute("""
            SELECT m.*, c.catname, mf.form_name 
            FROM medicine m
            JOIN category c ON m.catid = c.catid
            JOIN medicine_form mf ON m.mfid = mf.mfid
            ORDER BY m.mid DESC
        """)
        medicines = cursor.fetchall()

        cursor.execute("SELECT * FROM category")
        categories = cursor.fetchall()

        cursor.execute("SELECT * FROM medicine_form")
        forms = cursor.fetchall()

        cursor.close()
        conn.close()

    return render_template("medicines.html", medicines=medicines, categories=categories, forms=forms)
