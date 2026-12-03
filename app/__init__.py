from flask import Flask


def create_app():
    app = Flask(__name__)

    app.secret_key = "pharmacy_secret_key_change_in_prod"

    from app.routes.main_routes import main_bp
    from app.routes.customer_routes import customer_bp
    from app.routes.medicine_routes import medicine_bp
    from app.routes.sales_routes import sales_bp
    from app.routes.analytics_routes import analytics_bp

    app.register_blueprint(main_bp)
    app.register_blueprint(customer_bp)
    app.register_blueprint(medicine_bp)
    app.register_blueprint(sales_bp)
    app.register_blueprint(analytics_bp)

    return app