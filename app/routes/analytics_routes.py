from flask import Blueprint, redirect, request, url_for


analytics_bp = Blueprint(
    "analytics",
    __name__,
    url_prefix="/analytics"
)


@analytics_bp.route("/")
def analytics_dashboard():

    destination = url_for("main.index")

    if request.query_string:
        destination += "?" + request.query_string.decode("utf-8")

    return redirect(destination)