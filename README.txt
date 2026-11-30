# 💊 PharmaCore — Pharmacy Management & Sales System

![Python](https://shields.io)
![Flask](https://shields.io)
![MySQL](https://shields.io)
![Bootstrap](https://shields.io)

A full-stack web application built with **Python (Flask)**, **MySQL**, and **Bootstrap 5** to manage pharmacy inventory, customer records, and point-of-sale billing with real-time database validation.

---

## 📑 Table of Contents

- [Key Features](#-key-features)
- [Tech Stack](#️-tech-stack)
- [Project Structure](#-project-structure)
- [Setup & Installation Guide](#-setup--installation-guide-for-team-members)
- [Database Schema Overview](#️-database-schema-overview)
- [Contributors](#-contributors)

---

## ✨ Key Features

- **Live Executive Dashboard:** Displays real-time KPIs including total registered customers, active medicines, total sales transactions, and cumulative revenue (`₹`).
- **Customer Directory Management:** Register new customers and search existing records dynamically by name, address, or phone number.
- **Medicine Inventory Management:** Add medicines categorized by therapeutic category (`category`) and dosage form (`medicine_form`), track unit pricing, and monitor expiration dates.
- **Smart Sales & Billing Module:**
  - Live client-side bill calculator (`Unit Price × Quantity`).
  - Server-side validation that prevents selling **expired** or **inactive** medicines.
  - Complete searchable sales history ledger.
- **Offline-Ready UI:** Local Bootstrap 5 CSS & JS assets bundled in `app/static/` so the interface renders cleanly even without external CDN access.

---

## 🛠️ Tech Stack

| Layer | Technology |
| :--- | :--- |
| **Backend** | Python 3.10+, Flask (Blueprints Architecture) |
| **Database** | MySQL 8.0+ (`mysql-connector-python`) |
| **Frontend** | HTML5, Jinja2 Templates, Bootstrap 5 (Local), Vanilla JavaScript |

---

## 📂 Project Structure

```text
Project 1 Pharmacy Management System/
├── app/
│   ├── __init__.py              # Flask app factory & Blueprint registration
│   ├── db_connection.py         # MySQL database connection helper
│   ├── routes/
│   │   ├── main_routes.py       # Dashboard overview & KPI queries
│   │   ├── customer_routes.py   # Customer CRUD & directory
│   │   ├── medicine_routes.py   # Medicine inventory & category/form joins
│   │   └── sales_routes.py      # Billing, expiry validation & sales history
│   ├── static/
│   │   ├── css/bootstrap.min.css
│   │   └── js/bootstrap.bundle.min.js
│   └── templates/
│       ├── base.html            # Shared navbar, flash alerts & table filter script
│       ├── index.html           # Dashboard UI
│       ├── customers.html       # Customers UI
│       ├── medicines.html       # Medicines UI
│       └── sales.html           # Sales & billing UI
├── database/
│   └── pharmacy_setup.sql       # Schema creation & sample seed data
├── requirements.txt             # Python dependencies
├── run.py                       # Application entry point
└── README.md                    # Project documentation
```

---

## 🚀 Setup & Installation Guide (For Team Members)

### 1. Prerequisites
Ensure the following tools are installed on your machine:
- **Python 3.10+**
- **MySQL Server 8.0+** (with MySQL Workbench or MySQL Command Line Client)
- **VS Code** (recommended)

### 2. Clone or Download the Repository
```bash
git clone <your-github-repo-url>
cd "Project 1 Pharmacy Management System"
```

### 3. Set Up the MySQL Database
1. Open **MySQL Command Line Client** or **MySQL Workbench**.
2. Run the SQL script located at `database/pharmacy_setup.sql` to create the `pharmacy_db` database, its 5 relational tables (`category`, `medicine_form`, `customers`, `medicine`, `sales`), and sample records:
   ```sql
   SOURCE database/pharmacy_setup.sql;
   ```

### 4. Configure Database Credentials
1. Open `app/db_connection.py`.
2. Replace `YOUR_MYSQL_PASSWORD` with your local MySQL `root` password:
   ```python
   connection = mysql.connector.connect(
       host="localhost",
       user="root",
       password="YOUR_MYSQL_PASSWORD",
       database="pharmacy_db"
   )
   ```
   > **Security Note:** Never commit your personal MySQL password to a public GitHub repository.

### 5. Create Virtual Environment & Install Dependencies
Open a terminal inside the project root folder and run:

- **Windows (PowerShell):**
  ```powershell
  python -m venv venv
  .\venv\Scripts\python.exe -m pip install -r requirements.txt
  ```

- **macOS / Linux:**
  ```bash
  python3 -m venv venv
  source venv/bin/activate
  pip install -r requirements.txt
  ```

### 6. Run the Application
- **Windows (PowerShell):**
  ```powershell
  .\venv\Scripts\python.exe run.py
  ```

- **macOS / Linux:**
  ```bash
  python run.py
  ```

Open your browser and visit **`http://127.0.0.1:5000`**.

---

## 🗄️ Database Schema Overview

| Table Name | Primary Key | Description |
| :--- | :--- | :--- |
| `category` | `catid` | Therapeutic categories (e.g., Analgesic, Antibiotic, Antacid) |
| `medicine_form` | `mfid` | Physical dosage forms (e.g., Tablet, Capsule, Syrup, Injection) |
| `customers` | `cid` | Registered pharmacy customer details |
| `medicine` | `mid` | Medicine catalog linked to `category` and `medicine_form`, with price, expiry date (`exp_dt`), and active status (`is_active`) |
| `sales` | `sid` | Transaction ledger linking `customers` and `medicine` with quantity sold (`qty`) and timestamp (`dt`) |

---

## 👥 Contributors

- **Team Member 1** — Role / Module
- **Team Member 2** — Role / Module
- **Team Member 3** — Role / Module
