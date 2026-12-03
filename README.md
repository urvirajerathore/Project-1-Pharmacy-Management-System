# Pharmacy Management System – Pharmacy Management & Sales System

A Python-based pharmacy management application developed using **Python, Flask and MySQL**. The system manages customer records, medicine details and sales transactions while using SQL queries to generate pharmacy performance reports and medicine expiry insights.

**Project Focus:** Python Programming | Flask Backend Development | MySQL Database Management | SQL Queries | Data Analytics

---

## 1. Project Overview

Pharmacy Management System is a web-based Pharmacy Management and Sales System designed to simplify pharmacy operations and provide useful business insights through database-driven analytics.

The application allows users to:

- Maintain customer records.
- Manage medicine information and categories.
- Store medicine forms, prices and expiry dates.
- Record customer sales transactions.
- View sales history.
- Analyse sales performance using SQL queries.
- Identify best-selling medicines and high-value customers.
- Monitor medicine expiry status.

The project primarily demonstrates the integration of Python, Flask and relational database management using MySQL.

The frontend provides a minimal interface for interacting with the backend and displaying analytical results.

## 2. Technology Stack

| Technology | Purpose |
|---|---|
| Python 3 | Core programming and application logic |
| Flask | Backend web framework |
| MySQL 8.x | Relational database management |
| MySQL Connector/Python | Python–MySQL connectivity |
| SQL | Database operations and analytics |
| Jinja2 | Dynamic template rendering |
| HTML5 | Basic page structure |
| Bootstrap 5 | Minimal interface styling |
| JavaScript | Client-side interactions |
| Chart.js | Data visualization |
| VS Code | Development environment |

## 3. System Architecture

Pharmacy Management System follows a **three-tier architecture**.

```text
                  PRESENTATION LAYER
        -------------------------------------
        HTML | Bootstrap | Jinja2 | JavaScript
        -------------------------------------
                         |
                  HTTP Requests
                         |
                         v
                  APPLICATION LAYER
        -------------------------------------
                   Python + Flask
        -------------------------------------
        Routes | Blueprints | Business Logic
        Request Handling | Data Processing
        Database Connectivity | Analytics
                         |
                  SQL Queries
                         |
                         v
                    DATABASE LAYER
        -------------------------------------
                    MySQL Database
                    pharmacy_db
        -------------------------------------
        customers | medicine | sales
        category | medicine_form
```

### 3.1 Presentation Layer

The presentation layer provides the basic interface for users.

Responsibilities:

- Collecting user input through forms.
- Displaying customer and medicine records.
- Displaying sales information.
- Showing dashboard KPIs and analytics.
- Rendering backend data using Jinja2.

### 3.2 Application Layer

The application layer is the core of the project and is developed using Python and Flask.

Responsibilities:

- Handling HTTP requests.
- Processing form data.
- Performing application-level validation.
- Executing database operations.
- Managing customer, medicine and sales modules.
- Processing analytical query results.
- Passing data to frontend templates.

### 3.3 Database Layer

The database layer uses MySQL to store and retrieve pharmacy information.

It consists of five relational tables connected through primary and foreign keys.

---

## 4. Project Directory Structure

```text
Project 1 Pharmacy Management System/
│
├── app/
│   │
│   ├── __init__.py
│   ├── db_connection.py
│   │
│   ├── routes/
│   │   ├── __init__.py
│   │   ├── main_routes.py
│   │   ├── customer_routes.py
│   │   ├── medicine_routes.py
│   │   ├── sales_routes.py
│   │   └── analytics_routes.py
│   │
│   ├── templates/
│   │   ├── base.html
│   │   ├── index.html
│   │   ├── customers.html
│   │   ├── medicines.html
│   │   ├── sales.html
│   │   └── analytics.html
│   │
│   └── static/
│       ├── css/
│       └── js/
│
├── database/
│   └── pharmacy_setup.sql
│
├── run.py
├── requirements.txt
├── README.md
└── venv/
```

### Important Files

| File | Description |
|---|---|
| `run.py` | Starts the Flask application |
| `app/__init__.py` | Initializes Flask and registers Blueprints |
| `db_connection.py` | Establishes MySQL database connectivity |
| `main_routes.py` | Handles dashboard and analytics operations |
| `customer_routes.py` | Customer registration and listing |
| `medicine_routes.py` | Medicine management |
| `sales_routes.py` | Sales and billing operations |
| `analytics_routes.py` | Analytics route handling |
| `pharmacy_setup.sql` | Database schema and sample data |
| `requirements.txt` | Python dependencies |

---

## 5. Python and Flask Backend Architecture

### 5.1 Flask Application Initialization

The Flask application is initialized using an application factory.

The `run.py` file starts the application:

```python
from app import create_app

app = create_app()

if __name__ == "__main__":
    app.run(debug=True)
```

The application factory:

1. Creates the Flask application.
2. Configures the application.
3. Imports route Blueprints.
4. Registers the Blueprints.
5. Returns the configured application instance.

### 5.2 Flask Blueprints

The application is divided into modular route files using Flask Blueprints.

| Blueprint | Responsibility |
|---|---|
| `main_bp` | Dashboard and analytics |
| `customer_bp` | Customer management |
| `medicine_bp` | Medicine management |
| `sales_bp` | Sales and billing |
| `analytics_bp` | Analytics route handling |

This modular structure separates application functionality and makes the backend easier to maintain.

### 5.3 Database Connectivity

The `db_connection.py` module manages connectivity between Python and MySQL using `mysql-connector-python`.

Example:

```python
import mysql.connector

def get_db_connection():
    try:
        conn = mysql.connector.connect(
            host="localhost",
            user="root",
            password="YOUR_PASSWORD",
            database="pharmacy_db"
        )

        return conn

    except mysql.connector.Error as e:
        print("Database connection error:", e)
        return None
```

The connection helper is imported by route modules whenever database access is required.

*Note: Replace the example password with your own local MySQL credentials. For public deployment, credentials should be stored in environment variables.*

### 5.4 Request Processing Flow

```text
User Request
     |
     v
Flask Route
     |
     v
Read Request Data
     |
     v
Python Processing Logic
     |
     v
Database Connection
     |
     v
Execute SQL Query
     |
     v
Fetch Database Results
     |
     v
Process Results in Python
     |
     v
Render Jinja2 Template
     |
     v
Return Response
```

---

## 6. Database Design

Database Name: `pharmacy_db`

The system contains five relational tables.

### 6.1 Tables

| Table | Primary Key | Purpose |
|---|---|---|
| `category` | `catid` | Stores medicine categories |
| `medicine_form` | `mfid` | Stores medicine forms |
| `customers` | `cid` | Stores customer information |
| `medicine` | `mid` | Stores medicine details |
| `sales` | `sid` | Stores sales transactions |

### 6.2 Table Attributes

**category**

- `catid` – Primary key
- `catname` – Category name

**medicine_form**

- `mfid` – Primary key
- `form_name` – Medicine form

**customers**

- `cid` – Primary key
- `cname` – Customer name
- `address` – Customer address
- `phone` – Contact number

**medicine**

- `mid` – Primary key
- `name` – Medicine name
- `price` – Medicine price
- `exp_dt` – Expiry date
- `is_active` – Active/inactive status
- `catid` – Foreign key referencing category
- `mfid` – Foreign key referencing medicine_form

**sales**

- `sid` – Primary key
- `mid` – Foreign key referencing medicine
- `cid` – Foreign key referencing customers
- `qty` – Quantity sold
- `dt` – Sale date

### 6.3 Entity Relationship Diagram

```mermaid
erDiagram
    CATEGORY ||--o{ MEDICINE : contains
    MEDICINE_FORM ||--o{ MEDICINE : classifies
    CUSTOMERS ||--o{ SALES : makes
    MEDICINE ||--o{ SALES : appears_in

    CATEGORY {
        int catid PK
        varchar catname
    }

    MEDICINE_FORM {
        int mfid PK
        varchar form_name
    }

    CUSTOMERS {
        int cid PK
        varchar cname
        varchar address
        varchar phone
    }

    MEDICINE {
        int mid PK
        varchar name
        decimal price
        date exp_dt
        boolean is_active
        int catid FK
        int mfid FK
    }

    SALES {
        int sid PK
        int mid FK
        int cid FK
        int qty
        date dt
    }
```

### 6.4 Database Relationships

| Relationship | Type |
|---|---|
| Category → Medicine | One-to-Many |
| Medicine Form → Medicine | One-to-Many |
| Customer → Sales | One-to-Many |
| Medicine → Sales | One-to-Many |

The `sales` table connects customers with medicines through foreign keys.

This relational structure reduces unnecessary duplication and allows information to be retrieved using SQL JOIN operations.

---

## 7. SQL Concepts Implemented

The project uses SQL for database creation, data manipulation, retrieval and analytics.

### DDL – Data Definition Language

Used for creating database structures.

Examples:

```sql
CREATE DATABASE pharmacy_db;

CREATE TABLE customers (
    cid INT AUTO_INCREMENT PRIMARY KEY,
    cname VARCHAR(100) NOT NULL,
    address VARCHAR(255),
    phone VARCHAR(15)
);
```

### DML – Data Manipulation Language

Used for inserting, updating and deleting records.

Examples:

```sql
INSERT INTO customers (cname, address, phone)
VALUES (%s, %s, %s);
```

```sql
UPDATE medicine
SET price = 150
WHERE mid = 1;
```

### DQL – Data Query Language

Used for retrieving information.

```sql
SELECT *
FROM customers
ORDER BY cid DESC;
```

### SQL Concepts Used

- Primary Keys
- Foreign Keys
- INNER JOIN
- LEFT JOIN
- WHERE
- GROUP BY
- ORDER BY
- LIMIT
- COUNT()
- SUM()
- COALESCE()
- CASE
- DATE_FORMAT()
- DATEDIFF()
- DATE_ADD()
- Aggregate Functions
- Data Filtering

---

## 8. Functional Modules

### 8.1 Customer Management

Functionalities:

- Register new customers.
- Store customer details.
- Retrieve customer records.
- Display customer information.

Python handles form processing and MySQL performs customer record insertion and retrieval.

### 8.2 Medicine Management

Functionalities:

- Add new medicines.
- Assign medicine categories.
- Assign medicine forms.
- Store medicine prices.
- Maintain expiry dates.
- Manage active/inactive status.
- Retrieve medicine information.

Medicine records are connected to category and medicine-form tables through foreign keys.

### 8.3 Sales and Billing

Functionalities:

- Select a customer.
- Select a medicine.
- Enter the quantity.
- Calculate the bill amount.
- Validate medicine status and expiry.
- Store sales records.
- Display sales history.

The backend checks whether the selected medicine exists, is active and has not expired before recording a sale.

The current bill calculation uses:

```text
Total Amount = Quantity × Medicine Price
```

The sales table stores the medicine ID, customer ID, quantity and date.

### 8.4 Dashboard

The dashboard displays database-derived key performance indicators:

| KPI | Calculation |
|---|---|
| Total Customers | COUNT(*) from customers |
| Active Medicines | COUNT(*) where is_active = TRUE |
| Total Sales | COUNT(*) from sales |
| Total Revenue | SUM(quantity × medicine price) |

The KPI cards represent all-time totals in the current implementation.

---

## 9. SQL-Based Analytics

The analytics module is one of the major components of PharmaCore.

It uses SQL JOINs, aggregation functions, grouping, sorting and date functions to generate business insights.

### 9.1 Top 5 Customers

**Objective:** Identify the five customers with the highest estimated spending.

SQL concepts:

- JOIN
- SUM()
- COUNT()
- GROUP BY
- ORDER BY
- LIMIT

Revenue calculation:

```sql
SUM(s.qty * m.price) AS total_spent
```

### 9.2 Monthly Revenue Trend

**Objective:** Analyse revenue generated during different months.

SQL concepts:

- DATE_FORMAT()
- SUM()
- COUNT()
- GROUP BY
- ORDER BY

Example query:

```sql
SELECT
    DATE_FORMAT(s.dt, '%Y-%m') AS month,
    SUM(s.qty * m.price) AS monthly_revenue
FROM sales s
JOIN medicine m
    ON s.mid = m.mid
GROUP BY DATE_FORMAT(s.dt, '%Y-%m')
ORDER BY month;
```

### 9.3 Best-Selling Medicine

**Objective:** Identify medicines with the highest total quantity sold.

The query joins sales with medicine and medicine-form tables.

The results can be filtered by medicine form.

Main SQL operations:

- JOIN
- SUM()
- GROUP BY
- ORDER BY

### 9.4 Category-Wise Revenue

**Objective:** Identify revenue generated by different medicine categories.

The query connects:

```text
sales → medicine → category
```

Revenue is calculated using:

```sql
SUM(s.qty * m.price)
```

Results are grouped category-wise.

### 9.5 Medicine Revenue Ranking

**Objective:** Rank medicines based on their sales performance.

Supported ranking modes:

- Revenue-wise
- Quantity-wise
- Category-wise

The dashboard displays the top five results and supports category filtering.

### 9.6 Medicine Expiry Analysis

**Objective:** Identify medicines based on their expiry dates.

The system classifies medicines into three categories:

| Status | Condition |
|---|---|
| Expired | Expiry date is before the current date |
| Expiring Soon | Expiry date falls within the next 30 days |
| Safe | Expiry date is beyond the next 30 days |

SQL functions used:

- CASE
- DATEDIFF()
- DATE_ADD()
- CURDATE()

Example:

```sql
CASE
    WHEN exp_dt < CURDATE()
        THEN 'Expired'

    WHEN exp_dt <= DATE_ADD(CURDATE(), INTERVAL 30 DAY)
        THEN 'Expiring Soon'

    ELSE 'Safe'
END AS expiry_status
```

The expiry analysis is independent of the sales date filter because it analyses medicine expiry dates rather than historical sales.

---

## 10. Data Flow and Application Workflow

### 10.1 Customer Registration

```text
Customer Form
     |
     v
Flask POST Route
     |
     v
Python Reads Form Values
     |
     v
MySQL INSERT Query
     |
     v
Customer Record Stored
     |
     v
Redirect to Customer Page
```

### 10.2 Medicine Registration

```text
Medicine Form
     |
     v
Flask Route
     |
     v
Validate Medicine Details
     |
     v
Retrieve Category and Form IDs
     |
     v
INSERT INTO medicine
     |
     v
Medicine Stored in MySQL
```

### 10.3 Sales Processing

```text
Select Customer and Medicine
             |
             v
       Enter Quantity
             |
             v
      Flask POST Route
             |
             v
       Python Validation
             |
             v
  Check Medicine Active Status
             |
             v
      Check Expiry Date
             |
             v
       Execute INSERT
             |
             v
       Commit Transaction
             |
             v
       Update Sales History
```

### 10.4 Analytics Processing

```text
        MySQL Database
               |
               v
       SQL JOIN Operations
               |
               v
      Aggregate Calculations
               |
               v
      Grouping and Filtering
               |
               v
       Flask Backend
               |
               v
       Process Results
               |
               v
      Dashboard Visualization
```

---

## 11. Installation and Setup

### Prerequisites

- Python 3.x
- MySQL Server 8.x
- VS Code
- MySQL command-line client or MySQL Workbench

### Step 1: Clone the Repository

```bash
git clone YOUR_GITHUB_REPOSITORY_URL
```

Navigate into the project directory:

```bash
cd "Project 1 Pharmacy Management System"
```

### Step 2: Create a Virtual Environment

Windows:

```powershell
python -m venv venv
```

Activate it:

```powershell
.\venv\Scripts\Activate.ps1
```

### Step 3: Install Dependencies

```bash
python -m pip install -r requirements.txt
```

### Step 4: Create and Populate the Database

The database setup script is located at:

```text
database/pharmacy_setup.sql
```

Execute it using MySQL Workbench or the MySQL command-line client.

Example:

```sql
SOURCE path/to/database/pharmacy_setup.sql;
```

**Important:** The setup script clears existing records in the five project tables before inserting demonstration data. Back up any records you need before executing it.

### Step 5: Configure Database Connectivity

Open:

```text
app/db_connection.py
```

Configure the following values according to your local MySQL installation:

- Host
- Username
- Password
- Database name

Database name:

```text
pharmacy_db
```

Do not publish actual database credentials in a public repository. Use environment variables for credentials and the Flask secret key before deployment.

### Step 6: Run the Flask Application

```bash
python run.py
```

Open the application in your browser:

```text
http://127.0.0.1:5000
```

---

## 12. Dependencies

The project uses the following Python packages:

| Package | Purpose |
|---|---|
| Flask | Backend web framework |
| mysql-connector-python | MySQL database connectivity |
| Jinja2 | Template rendering |
| Werkzeug | Flask utilities |
| Click | Command-line utilities |
| Blinker | Signalling support |
| itsdangerous | Secure signing |
| MarkupSafe | Safe string handling |

Install all dependencies:

```bash
pip install -r requirements.txt
```

---

## 13. Testing and Verification

### Database Verification

After executing the setup script, verify the records:

```sql
USE pharmacy_db;

SELECT COUNT(*) FROM customers;
SELECT COUNT(*) FROM medicine;
SELECT COUNT(*) FROM sales;
SELECT COUNT(*) FROM category;
SELECT COUNT(*) FROM medicine_form;
```

Expected counts for the supplied cleaned demonstration dataset:

| Table | Expected Records |
|---|---:|
| customers | 30 |
| medicine | 25 |
| sales | 240 |
| category | 6 |
| medicine_form | 6 |

These are demonstration-data counts, not application limits.

### Application Testing

1. Verify database connectivity.
2. Register a new customer.
3. Add a new medicine.
4. Record a sale for a valid medicine.
5. Verify the sales history.
6. Test inactive and expired medicine validation.
7. Check dashboard KPI calculations.
8. Test the analytics date filters.
9. Test category and medicine-form filters.
10. Test medicine expiry status selection.

---

## 14. Current Implementation Limitations

The following are limitations of the current database design and implementation:

- No separate invoice and invoice-items tables.
- No stock quantity or inventory deduction mechanism.
- No historical selling-price field in the sales table.
- No supplier or purchase-order module.
- No user authentication or role-based access control.
- Revenue is calculated using the medicine's current catalogue price.
- Dashboard KPI cards display all-time totals; the date filters apply to sales analytics.
- Expiry status is based on the current date and expiry date.
- The system records sales but does not implement complete inventory management.

The sample sales dataset is synthetic and is intended for development, testing and demonstration purposes only.

---

## 15. Future Enhancements

Potential future improvements include:

- Inventory and stock management.
- Automatic stock deduction after sales.
- Invoice and invoice-item management.
- Historical sale-price tracking.
- Supplier management.
- User authentication and role-based access.
- Low-stock alerts.
- Automated database backups.
- Advanced sales forecasting.
- Automated unit and integration testing.
- Environment-based configuration and deployment.

---

## 16. Key Learning Outcomes

This project demonstrates practical implementation of:

**Python**
- Functions and modular programming.
- Conditional statements and loops.
- Exception handling.
- Lists and dictionaries.
- Database connectivity.
- Data processing.

**Flask**
- Application initialization.
- Application factory pattern.
- Blueprints.
- URL routing.
- GET and POST methods.
- Request and response handling.
- Jinja2 template rendering.

**MySQL and SQL**
- Relational database design.
- Primary and foreign keys.
- CRUD operations.
- JOIN operations.
- Aggregate functions.
- GROUP BY and ORDER BY.
- Date functions.
- Conditional SQL expressions.
- Analytical queries.

**Integration**
- Python–MySQL connectivity.
- Backend request processing.
- Database-driven reporting.
- Dynamic presentation of analytical results.

---

## 17. Project Summary

PharmaCore is a database-driven pharmacy management application developed using Python, Flask and MySQL.

Python handles application logic and data processing, Flask manages backend routing and request handling, and MySQL stores relational data. SQL queries perform data retrieval, joins, aggregations and analytical calculations to generate pharmacy business insights.

The project demonstrates the practical integration of backend programming, relational database management and SQL-based analytics in a single application.

---


**PharmaCore MS – Pharmacy Management & Sales System**  
*Developed as part of the CDAC PG Certificate Programme in Big Data Analytics.*
