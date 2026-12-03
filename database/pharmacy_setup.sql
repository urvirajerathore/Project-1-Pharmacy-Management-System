CREATE DATABASE IF NOT EXISTS pharmacy_db;
USE pharmacy_db;
CREATE TABLE IF NOT EXISTS category (
    catid INT AUTO_INCREMENT PRIMARY KEY,
    catname VARCHAR(100) NOT NULL
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS customers (
    cid INT AUTO_INCREMENT PRIMARY KEY,
    cname VARCHAR(100) NOT NULL,
    address VARCHAR(255),
    phone VARCHAR(15)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS medicine_form (
    mfid INT AUTO_INCREMENT PRIMARY KEY,
    form_name VARCHAR(50) NOT NULL
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS medicine (
    mid INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    catid INT NOT NULL,
    mfid INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    exp_dt DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (catid) REFERENCES category(catid),
    FOREIGN KEY (mfid) REFERENCES medicine_form(mfid)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS sales (
    sid INT AUTO_INCREMENT PRIMARY KEY,
    mid INT NOT NULL,
    cid INT NOT NULL,
    qty INT NOT NULL,
    dt DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (mid) REFERENCES medicine(mid),
    FOREIGN KEY (cid) REFERENCES customers(cid)
) ENGINE=InnoDB;
USE pharmacy_db;

-- INSERT INTO category (catname) VALUES
-- ('Pain Relief'),
-- ('Antibiotics'),
-- ('Antiallergic'),
-- ('Digestive Health'),
-- ('Vitamins and Supplements'),
-- ('Dermatology');
-- INSERT INTO medicine_form (form_name) VALUES
-- ('Tablet'),
-- ('Syrup'),
-- ('Cream'),
-- ('Solution'),
-- ('Capsule'),
-- ('Ointment');
-- INSERT INTO customers (cname, address, phone) VALUES
-- ('Aarav Sharma', 'Udaipur, Rajasthan', '9876500001'),
-- ('Priya Singh', 'Pune, Maharashtra', '9876500002'),
-- ('Rohan Mehta', 'Jaipur, Rajasthan', '9876500003'),
-- ('Ananya Patel', 'Ahmedabad, Gujarat', '9876500004'),
-- ('Vikram Joshi', 'Mumbai, Maharashtra', '9876500005'),
-- ('Sneha Verma', 'Delhi, India', '9876500006'),
-- ('Rahul Gupta', 'Kota, Rajasthan', '9876500007'),
-- ('Kavya Rathore', 'Jodhpur, Rajasthan', '9876500008'),
-- ('Arjun Desai', 'Surat, Gujarat', '9876500009'),
-- ('Neha Agarwal', 'Indore, Madhya Pradesh', '9876500010'),
-- ('Aditya Jain', 'Nashik, Maharashtra', '9876500011'),
-- ('Isha Malhotra', 'Chandigarh, India', '9876500012'),
-- ('Manish Yadav', 'Bhopal, Madhya Pradesh', '9876500013'),
-- ('Pooja Kulkarni', 'Nagpur, Maharashtra', '9876500014'),
-- ('Karan Chauhan', 'Ajmer, Rajasthan', '9876500015');
-- INSERT INTO medicine
-- (name, catid, mfid, price, exp_dt, is_active) VALUES
-- ('Paracetamol 500mg', 1, 1, 25.00, '2027-12-31', TRUE),
-- ('Ibuprofen 200mg', 1, 1, 45.00, '2027-11-30', TRUE),
-- ('Diclofenac Gel', 1, 3, 85.00, '2027-10-31', TRUE),
-- ('Pain Relief Syrup', 1, 2, 95.00, '2027-09-30', TRUE),
-- ('Amoxicillin 250mg', 2, 5, 65.00, '2027-10-31', TRUE),
-- ('Azithromycin 500mg', 2, 1, 120.00, '2027-12-31', TRUE),
-- ('Cefixime 200mg', 2, 1, 110.00, '2028-01-31', TRUE),
-- ('Antibiotic Suspension', 2, 2, 90.00, '2027-08-31', TRUE),
-- ('Cetirizine 10mg', 3, 1, 30.00, '2028-03-31', TRUE),
-- ('Loratadine 10mg', 3, 1, 55.00, '2027-12-31', TRUE),
-- ('Antiallergic Syrup', 3, 2, 75.00, '2027-11-30', TRUE),
-- ('Antacid Syrup', 4, 2, 90.00, '2027-08-31', TRUE),
-- ('Omeprazole 20mg', 4, 5, 60.00, '2028-02-29', TRUE),
-- ('Digestive Solution', 4, 4, 80.00, '2027-10-31', TRUE),
-- ('Vitamin C 500mg', 5, 1, 70.00, '2028-05-31', TRUE),
-- ('Vitamin D3 Capsules', 5, 5, 150.00, '2028-04-30', TRUE),
-- ('Multivitamin Tablets', 5, 1, 120.00, '2028-06-30', TRUE),
-- ('Iron Supplement', 5, 5, 95.00, '2028-01-31', TRUE),
-- ('Antifungal Cream', 6, 3, 75.00, '2027-12-31', TRUE),
-- ('Moisturizing Ointment', 6, 6, 110.00, '2028-03-31', TRUE),
-- ('Skin Care Solution', 6, 4, 130.00, '2027-11-30', TRUE),
-- ('Hydrocortisone Cream', 6, 3, 85.00, '2027-10-31', TRUE),
-- ('Vitamin B Complex', 5, 1, 65.00, '2028-07-31', TRUE),
-- ('Pain Relief Capsules', 1, 5, 55.00, '2027-09-30', TRUE),
-- ('Digestive Health Tablets', 4, 1, 50.00, '2028-02-29', TRUE);
-- INSERT INTO sales (mid, cid, qty, dt) VALUES
-- (1, 1, 2, '2026-10-01 10:15:00'),
-- (2, 2, 1, '2026-10-01 11:20:00'),
-- (9, 3, 2, '2026-10-01 12:10:00'),
-- (12, 4, 1, '2026-10-02 09:30:00'),
-- (15, 5, 3, '2026-10-02 14:15:00'),
-- (3, 6, 1, '2026-10-02 16:40:00'),
-- (17, 7, 2, '2026-10-03 10:00:00'),
-- (10, 8, 1, '2026-10-03 11:45:00'),
-- (19, 9, 2, '2026-10-03 13:20:00'),
-- (5, 10, 1, '2026-10-04 09:50:00'),
-- (16, 11, 2, '2026-10-04 12:30:00'),
-- (4, 12, 1, '2026-10-04 15:10:00'),
-- (13, 13, 3, '2026-10-05 10:25:00'),
-- (20, 14, 1, '2026-10-05 11:35:00'),
-- (7, 15, 2, '2026-10-05 17:00:00'),
-- (6, 1, 1, '2026-10-06 10:10:00'),
-- (11, 2, 2, '2026-10-06 12:40:00'),
-- (18, 3, 1, '2026-10-06 14:20:00'),
-- (21, 4, 1, '2026-10-07 09:45:00'),
-- (8, 5, 2, '2026-10-07 11:15:00'),
-- (22, 6, 1, '2026-10-07 13:50:00'),
-- (23, 7, 2, '2026-10-08 10:35:00'),
-- (14, 8, 1, '2026-10-08 12:05:00'),
-- (24, 9, 3, '2026-10-08 15:30:00'),
-- (25, 10, 2, '2026-10-09 09:20:00'),
-- (1, 11, 4, '2026-10-09 11:00:00'),
-- (9, 12, 2, '2026-10-09 13:25:00'),
-- (15, 13, 1, '2026-10-10 10:45:00'),
-- (12, 14, 2, '2026-10-10 14:10:00'),
-- (17, 15, 1, '2026-10-10 16:30:00');

-- ============================================================
-- PHARMACORE: CLEAN, CONSISTENT DEMO DATASET
-- MySQL 8.x
--
-- WARNING:
-- This script REPLACES all existing rows in these five tables.
-- Export/backup your database before running it.
--
-- Tables used:
-- category, medicine_form, customers, medicine, sales
-- ============================================================

-- SET FOREIGN_KEY_CHECKS = 0;

-- TRUNCATE TABLE sales;
-- TRUNCATE TABLE medicine;
-- TRUNCATE TABLE customers;
-- TRUNCATE TABLE medicine_form;
-- TRUNCATE TABLE category;

-- SET FOREIGN_KEY_CHECKS = 1;

-- -- ------------------------------------------------------------
-- -- 1. CATEGORIES
-- -- ------------------------------------------------------------

-- INSERT INTO category (catname) VALUES
-- ('Pain Relief'),
-- ('Antibiotics'),
-- ('Antiallergic'),
-- ('Digestive Health'),
-- ('Vitamins and Supplements'),
-- ('Dermatology');

-- -- ------------------------------------------------------------
-- -- 2. MEDICINE FORMS
-- -- ------------------------------------------------------------

-- INSERT INTO medicine_form (form_name) VALUES
-- ('Tablet'),
-- ('Syrup'),
-- ('Cream'),
-- ('Solution'),
-- ('Capsule'),
-- ('Ointment');

-- -- ------------------------------------------------------------
-- -- 3. CUSTOMERS
-- -- Address format: City, State, India
-- -- Phone values are synthetic demo numbers.
-- -- ------------------------------------------------------------

-- INSERT INTO customers (cname, address, phone) VALUES
-- ('Aarav Sharma', 'Udaipur, Rajasthan, India', '9000000001'),
-- ('Priya Singh', 'Pune, Maharashtra, India', '9000000002'),
-- ('Rohan Mehta', 'Jaipur, Rajasthan, India', '9000000003'),
-- ('Ananya Patel', 'Ahmedabad, Gujarat, India', '9000000004'),
-- ('Vikram Joshi', 'Mumbai, Maharashtra, India', '9000000005'),
-- ('Sneha Verma', 'New Delhi, Delhi, India', '9000000006'),
-- ('Rahul Gupta', 'Kota, Rajasthan, India', '9000000007'),
-- ('Kavya Rathore', 'Jodhpur, Rajasthan, India', '9000000008'),
-- ('Arjun Desai', 'Surat, Gujarat, India', '9000000009'),
-- ('Neha Agarwal', 'Indore, Madhya Pradesh, India', '9000000010'),
-- ('Aditya Jain', 'Nashik, Maharashtra, India', '9000000011'),
-- ('Isha Malhotra', 'Chandigarh, Chandigarh, India', '9000000012'),
-- ('Manish Yadav', 'Bhopal, Madhya Pradesh, India', '9000000013'),
-- ('Pooja Kulkarni', 'Nagpur, Maharashtra, India', '9000000014'),
-- ('Karan Chauhan', 'Ajmer, Rajasthan, India', '9000000015'),
-- ('Meera Shah', 'Vadodara, Gujarat, India', '9000000016'),
-- ('Sahil Kapoor', 'Ludhiana, Punjab, India', '9000000017'),
-- ('Riya Nair', 'Kochi, Kerala, India', '9000000018'),
-- ('Dev Malhotra', 'Dehradun, Uttarakhand, India', '9000000019'),
-- ('Tanya Das', 'Kolkata, West Bengal, India', '9000000020'),
-- ('Nikhil Rao', 'Bengaluru, Karnataka, India', '9000000021'),
-- ('Simran Kaur', 'Amritsar, Punjab, India', '9000000022'),
-- ('Harsh Vyas', 'Jamnagar, Gujarat, India', '9000000023'),
-- ('Aditi Mishra', 'Lucknow, Uttar Pradesh, India', '9000000024'),
-- ('Varun Sethi', 'Gurugram, Haryana, India', '9000000025'),
-- ('Diya Iyer', 'Chennai, Tamil Nadu, India', '9000000026'),
-- ('Mohit Saxena', 'Prayagraj, Uttar Pradesh, India', '9000000027'),
-- ('Naina Roy', 'Guwahati, Assam, India', '9000000028'),
-- ('Yash Thakur', 'Shimla, Himachal Pradesh, India', '9000000029'),
-- ('Sana Khan', 'Hyderabad, Telangana, India', '9000000030');

-- -- ------------------------------------------------------------
-- -- 4. MEDICINES
-- -- IDs are assigned in insertion order after TRUNCATE.
-- -- Existing category IDs and form IDs are preserved by order.
-- --
-- -- Expiry dates intentionally include:
-- -- - Expired medicines
-- -- - Medicines expiring within 30 days of 2026-12-03
-- -- - Medicines safe beyond 30 days
-- --
-- -- These are synthetic demo products and prices.
-- -- ------------------------------------------------------------

-- INSERT INTO medicine
-- (name, catid, mfid, price, exp_dt, is_active) VALUES
-- ('Paracetamol 500mg', 1, 1, 25.00, '2027-12-31', TRUE),
-- ('Ibuprofen 200mg', 1, 1, 45.00, '2027-11-30', TRUE),
-- ('Diclofenac Gel', 1, 3, 85.00, '2027-10-31', TRUE),
-- ('Pain Relief Syrup', 1, 2, 95.00, '2026-12-20', TRUE),
-- ('Amoxicillin 250mg', 2, 5, 65.00, '2027-10-31', TRUE),
-- ('Azithromycin 500mg', 2, 1, 120.00, '2027-12-31', TRUE),
-- ('Cefixime 200mg', 2, 1, 110.00, '2028-01-31', TRUE),
-- ('Antibiotic Suspension', 2, 2, 90.00, '2026-11-20', TRUE),
-- ('Cetirizine 10mg', 3, 1, 30.00, '2028-03-31', TRUE),
-- ('Loratadine 10mg', 3, 1, 55.00, '2027-12-31', TRUE),
-- ('Antiallergic Syrup', 3, 2, 75.00, '2026-12-15', TRUE),
-- ('Antacid Syrup', 4, 2, 90.00, '2027-08-31', TRUE),
-- ('Omeprazole 20mg', 4, 5, 60.00, '2028-02-29', TRUE),
-- ('Digestive Solution', 4, 4, 80.00, '2027-10-31', TRUE),
-- ('Vitamin C 500mg', 5, 1, 70.00, '2028-05-31', TRUE),
-- ('Vitamin D3 Capsules', 5, 5, 150.00, '2028-04-30', TRUE),
-- ('Multivitamin Tablets', 5, 1, 120.00, '2028-06-30', TRUE),
-- ('Iron Supplement', 5, 5, 95.00, '2026-11-25', TRUE),
-- ('Antifungal Cream', 6, 3, 75.00, '2027-12-31', TRUE),
-- ('Moisturizing Ointment', 6, 6, 110.00, '2028-03-31', TRUE),
-- ('Skin Care Solution', 6, 4, 130.00, '2027-11-30', TRUE),
-- ('Hydrocortisone Cream', 6, 3, 85.00, '2026-12-28', TRUE),
-- ('Vitamin B Complex', 5, 1, 65.00, '2028-07-31', TRUE),
-- ('Pain Relief Capsules', 1, 5, 55.00, '2027-09-30', TRUE),
-- ('Digestive Health Tablets', 4, 1, 50.00, '2028-02-29', TRUE);

-- -- ------------------------------------------------------------
-- -- 5. SALES
-- -- Generates 240 deterministic synthetic sales records.
-- -- Dates span 2026-07-01 through 2026-12-03.
-- --
-- -- Customer and medicine choices are deliberately varied.
-- -- Several medicines receive higher sales frequency so
-- -- the ranking charts have different values.
-- --
-- -- Quantity is between 1 and 5.
-- -- ------------------------------------------------------------

-- INSERT INTO sales (mid, cid, qty, dt)
-- SELECT
--     CASE MOD(n, 12)
--         WHEN 0 THEN 1
--         WHEN 1 THEN 1
--         WHEN 2 THEN 1
--         WHEN 3 THEN 2
--         WHEN 4 THEN 2
--         WHEN 5 THEN 9
--         WHEN 6 THEN 15
--         WHEN 7 THEN 17
--         WHEN 8 THEN 5
--         WHEN 9 THEN 12
--         WHEN 10 THEN MOD(FLOOR(n / 10), 25) + 1
--         ELSE MOD(n * 7, 25) + 1
--     END AS mid,

--     MOD((n - 1) * 7 + FLOOR((n - 1) / 12) * 3, 30) + 1 AS cid,

--     MOD(n * 3, 5) + 1 AS qty,

--     TIMESTAMP(
--         DATE_ADD('2026-07-01', INTERVAL MOD(n * 17, 156) DAY),
--         MAKETIME(
--             9 + MOD(n, 9),
--             MOD(n * 13, 60),
--             0
--         )
--     ) AS dt

-- FROM (
--     SELECT
--         ones.n
--         + tens.n * 10
--         + hundreds.n * 100 AS n
--     FROM
--         (SELECT 0 AS n UNION ALL SELECT 1 UNION ALL SELECT 2
--          UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5
--          UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8
--          UNION ALL SELECT 9) AS ones

--     CROSS JOIN
--         (SELECT 0 AS n UNION ALL SELECT 1 UNION ALL SELECT 2
--          UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5
--          UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8
--          UNION ALL SELECT 9) AS tens

--     CROSS JOIN
--         (SELECT 0 AS n UNION ALL SELECT 1 UNION ALL SELECT 2) AS hundreds
-- ) AS generated_numbers

-- WHERE n BETWEEN 1 AND 240
-- ORDER BY n;

-- -- ------------------------------------------------------------
-- -- 6. VALIDATION QUERIES
-- -- Run these after insertion to verify row counts and dates.
-- -- ------------------------------------------------------------

-- SELECT 'category' AS table_name, COUNT(*) AS total_rows FROM category
-- UNION ALL
-- SELECT 'medicine_form', COUNT(*) FROM medicine_form
-- UNION ALL
-- SELECT 'customers', COUNT(*) FROM customers
-- UNION ALL
-- SELECT 'medicine', COUNT(*) FROM medicine
-- UNION ALL
-- SELECT 'sales', COUNT(*) FROM sales;

-- -- Sales distribution by month
-- SELECT
--     DATE_FORMAT(s.dt, '%Y-%m') AS sales_month,
--     COUNT(*) AS sales_records,
--     SUM(qty) AS units_sold,
--     ROUND(SUM(s.qty * m.price), 2) AS estimated_revenue
-- FROM sales s
-- JOIN medicine m ON m.mid = s.mid
-- GROUP BY DATE_FORMAT(s.dt, '%Y-%m')
-- ORDER BY sales_month;

-- -- Sales by medicine
-- SELECT
--     m.name,
--     SUM(s.qty) AS units_sold,
--     ROUND(SUM(s.qty * m.price), 2) AS estimated_revenue
-- FROM sales s
-- JOIN medicine m ON m.mid = s.mid
-- GROUP BY m.mid, m.name
-- ORDER BY units_sold DESC;

-- -- Customer spending ranking
-- SELECT
--     c.cname,
--     COUNT(s.sid) AS sales_records,
--     SUM(s.qty) AS units_purchased,
--     ROUND(SUM(s.qty * m.price), 2) AS estimated_spending
-- FROM customers c
-- JOIN sales s ON s.cid = c.cid
-- JOIN medicine m ON m.mid = s.mid
-- GROUP BY c.cid, c.cname
-- ORDER BY estimated_spending DESC
-- LIMIT 10;

-- -- Expiry status counts
-- SELECT
--     CASE
--         WHEN exp_dt < CURDATE() THEN 'Expired'
--         WHEN exp_dt <= DATE_ADD(CURDATE(), INTERVAL 30 DAY)
--             THEN 'Expiring Soon'
--         ELSE 'Safe'
--     END AS expiry_status,
--     COUNT(*) AS medicine_count
-- FROM medicine
-- GROUP BY expiry_status;

-- ============================================================
-- PHARMACORE: CLEAN, CONSISTENT DEMO DATASET
-- MySQL 8.x
--
-- WARNING:
-- This script REPLACES all existing rows in these five tables.
-- Export/backup your database before running it.
--
-- Tables used:
-- category, medicine_form, customers, medicine, sales
-- ============================================================

-- Clear existing records safely while respecting foreign-key relationships.
-- DELETE is used instead of TRUNCATE because MySQL may reject TRUNCATE
-- on tables referenced by foreign keys, even when child tables are empty.
DELETE FROM sales;
DELETE FROM medicine;
DELETE FROM customers;
DELETE FROM medicine_form;
DELETE FROM category;

-- Reset generated IDs so the inserted demo data starts from ID 1.
ALTER TABLE sales AUTO_INCREMENT = 1;
ALTER TABLE medicine AUTO_INCREMENT = 1;
ALTER TABLE customers AUTO_INCREMENT = 1;
ALTER TABLE medicine_form AUTO_INCREMENT = 1;
ALTER TABLE category AUTO_INCREMENT = 1;

-- ------------------------------------------------------------
-- 1. CATEGORIES
-- ------------------------------------------------------------

INSERT INTO category (catname) VALUES
('Pain Relief'),
('Antibiotics'),
('Antiallergic'),
('Digestive Health'),
('Vitamins and Supplements'),
('Dermatology');

-- ------------------------------------------------------------
-- 2. MEDICINE FORMS
-- ------------------------------------------------------------

INSERT INTO medicine_form (form_name) VALUES
('Tablet'),
('Syrup'),
('Cream'),
('Solution'),
('Capsule'),
('Ointment');

-- ------------------------------------------------------------
-- 3. CUSTOMERS
-- Address format: City, State, India
-- Phone values are synthetic demo numbers.
-- ------------------------------------------------------------

INSERT INTO customers (cname, address, phone) VALUES
('Aarav Sharma', 'Udaipur, Rajasthan, India', '9000000001'),
('Priya Singh', 'Pune, Maharashtra, India', '9000000002'),
('Rohan Mehta', 'Jaipur, Rajasthan, India', '9000000003'),
('Ananya Patel', 'Ahmedabad, Gujarat, India', '9000000004'),
('Vikram Joshi', 'Mumbai, Maharashtra, India', '9000000005'),
('Sneha Verma', 'New Delhi, Delhi, India', '9000000006'),
('Rahul Gupta', 'Kota, Rajasthan, India', '9000000007'),
('Kavya Rathore', 'Jodhpur, Rajasthan, India', '9000000008'),
('Arjun Desai', 'Surat, Gujarat, India', '9000000009'),
('Neha Agarwal', 'Indore, Madhya Pradesh, India', '9000000010'),
('Aditya Jain', 'Nashik, Maharashtra, India', '9000000011'),
('Isha Malhotra', 'Chandigarh, Chandigarh, India', '9000000012'),
('Manish Yadav', 'Bhopal, Madhya Pradesh, India', '9000000013'),
('Pooja Kulkarni', 'Nagpur, Maharashtra, India', '9000000014'),
('Karan Chauhan', 'Ajmer, Rajasthan, India', '9000000015'),
('Meera Shah', 'Vadodara, Gujarat, India', '9000000016'),
('Sahil Kapoor', 'Ludhiana, Punjab, India', '9000000017'),
('Riya Nair', 'Kochi, Kerala, India', '9000000018'),
('Dev Malhotra', 'Dehradun, Uttarakhand, India', '9000000019'),
('Tanya Das', 'Kolkata, West Bengal, India', '9000000020'),
('Nikhil Rao', 'Bengaluru, Karnataka, India', '9000000021'),
('Simran Kaur', 'Amritsar, Punjab, India', '9000000022'),
('Harsh Vyas', 'Jamnagar, Gujarat, India', '9000000023'),
('Aditi Mishra', 'Lucknow, Uttar Pradesh, India', '9000000024'),
('Varun Sethi', 'Gurugram, Haryana, India', '9000000025'),
('Diya Iyer', 'Chennai, Tamil Nadu, India', '9000000026'),
('Mohit Saxena', 'Prayagraj, Uttar Pradesh, India', '9000000027'),
('Naina Roy', 'Guwahati, Assam, India', '9000000028'),
('Yash Thakur', 'Shimla, Himachal Pradesh, India', '9000000029'),
('Sana Khan', 'Hyderabad, Telangana, India', '9000000030');

-- ------------------------------------------------------------
-- 4. MEDICINES
-- IDs are assigned in insertion order after TRUNCATE.
-- Existing category IDs and form IDs are preserved by order.
--
-- Expiry dates intentionally include:
-- - Expired medicines
-- - Medicines expiring within 30 days of 2026-12-03
-- - Medicines safe beyond 30 days
--
-- These are synthetic demo products and prices.
-- ------------------------------------------------------------

INSERT INTO medicine
(name, catid, mfid, price, exp_dt, is_active) VALUES
('Paracetamol 500mg', 1, 1, 25.00, '2027-12-31', TRUE),
('Ibuprofen 200mg', 1, 1, 45.00, '2027-11-30', TRUE),
('Diclofenac Gel', 1, 3, 85.00, '2027-10-31', TRUE),
('Pain Relief Syrup', 1, 2, 95.00, '2026-12-20', TRUE),
('Amoxicillin 250mg', 2, 5, 65.00, '2027-10-31', TRUE),
('Azithromycin 500mg', 2, 1, 120.00, '2027-12-31', TRUE),
('Cefixime 200mg', 2, 1, 110.00, '2028-01-31', TRUE),
('Antibiotic Suspension', 2, 2, 90.00, '2026-11-20', TRUE),
('Cetirizine 10mg', 3, 1, 30.00, '2028-03-31', TRUE),
('Loratadine 10mg', 3, 1, 55.00, '2027-12-31', TRUE),
('Antiallergic Syrup', 3, 2, 75.00, '2026-12-15', TRUE),
('Antacid Syrup', 4, 2, 90.00, '2027-08-31', TRUE),
('Omeprazole 20mg', 4, 5, 60.00, '2028-02-29', TRUE),
('Digestive Solution', 4, 4, 80.00, '2027-10-31', TRUE),
('Vitamin C 500mg', 5, 1, 70.00, '2028-05-31', TRUE),
('Vitamin D3 Capsules', 5, 5, 150.00, '2028-04-30', TRUE),
('Multivitamin Tablets', 5, 1, 120.00, '2028-06-30', TRUE),
('Iron Supplement', 5, 5, 95.00, '2026-11-25', TRUE),
('Antifungal Cream', 6, 3, 75.00, '2027-12-31', TRUE),
('Moisturizing Ointment', 6, 6, 110.00, '2028-03-31', TRUE),
('Skin Care Solution', 6, 4, 130.00, '2027-11-30', TRUE),
('Hydrocortisone Cream', 6, 3, 85.00, '2026-12-28', TRUE),
('Vitamin B Complex', 5, 1, 65.00, '2028-07-31', TRUE),
('Pain Relief Capsules', 1, 5, 55.00, '2027-09-30', TRUE),
('Digestive Health Tablets', 4, 1, 50.00, '2028-02-29', TRUE);

-- ------------------------------------------------------------
-- 5. SALES
-- Generates 240 deterministic synthetic sales records.
-- Dates span 2026-07-01 through 2026-12-03.
--
-- Customer and medicine choices are deliberately varied.
-- Several medicines receive higher sales frequency so
-- the ranking charts have different values.
--
-- Quantity is between 1 and 5.
-- ------------------------------------------------------------

INSERT INTO sales (mid, cid, qty, dt)
SELECT
    CASE MOD(n, 12)
        WHEN 0 THEN 1
        WHEN 1 THEN 1
        WHEN 2 THEN 1
        WHEN 3 THEN 2
        WHEN 4 THEN 2
        WHEN 5 THEN 9
        WHEN 6 THEN 15
        WHEN 7 THEN 17
        WHEN 8 THEN 5
        WHEN 9 THEN 12
        WHEN 10 THEN MOD(FLOOR(n / 10), 25) + 1
        ELSE MOD(n * 7, 25) + 1
    END AS mid,

    MOD((n - 1) * 7 + FLOOR((n - 1) / 12) * 3, 30) + 1 AS cid,

    MOD(n * 3, 5) + 1 AS qty,

    TIMESTAMP(
        DATE_ADD('2026-07-01', INTERVAL MOD(n * 17, 156) DAY),
        MAKETIME(
            9 + MOD(n, 9),
            MOD(n * 13, 60),
            0
        )
    ) AS dt

FROM (
    SELECT
        ones.n
        + tens.n * 10
        + hundreds.n * 100 AS n
    FROM
        (SELECT 0 AS n UNION ALL SELECT 1 UNION ALL SELECT 2
         UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5
         UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8
         UNION ALL SELECT 9) AS ones

    CROSS JOIN
        (SELECT 0 AS n UNION ALL SELECT 1 UNION ALL SELECT 2
         UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5
         UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8
         UNION ALL SELECT 9) AS tens

    CROSS JOIN
        (SELECT 0 AS n UNION ALL SELECT 1 UNION ALL SELECT 2) AS hundreds
) AS generated_numbers

WHERE n BETWEEN 1 AND 240
ORDER BY n;

-- ------------------------------------------------------------
-- 6. VALIDATION QUERIES
-- Run these after insertion to verify row counts and dates.
-- ------------------------------------------------------------

SELECT 'category' AS table_name, COUNT(*) AS total_rows FROM category
UNION ALL
SELECT 'medicine_form', COUNT(*) FROM medicine_form
UNION ALL
SELECT 'customers', COUNT(*) FROM customers
UNION ALL
SELECT 'medicine', COUNT(*) FROM medicine
UNION ALL
SELECT 'sales', COUNT(*) FROM sales;

-- Sales distribution by month
SELECT
    DATE_FORMAT(s.dt, '%Y-%m') AS sales_month,
    COUNT(*) AS sales_records,
    SUM(qty) AS units_sold,
    ROUND(SUM(s.qty * m.price), 2) AS estimated_revenue
FROM sales s
JOIN medicine m ON m.mid = s.mid
GROUP BY DATE_FORMAT(s.dt, '%Y-%m')
ORDER BY sales_month;

-- Sales by medicine
SELECT
    m.name,
    SUM(s.qty) AS units_sold,
    ROUND(SUM(s.qty * m.price), 2) AS estimated_revenue
FROM sales s
JOIN medicine m ON m.mid = s.mid
GROUP BY m.mid, m.name
ORDER BY units_sold DESC;

-- Customer spending ranking
SELECT
    c.cname,
    COUNT(s.sid) AS sales_records,
    SUM(s.qty) AS units_purchased,
    ROUND(SUM(s.qty * m.price), 2) AS estimated_spending
FROM customers c
JOIN sales s ON s.cid = c.cid
JOIN medicine m ON m.mid = s.mid
GROUP BY c.cid, c.cname
ORDER BY estimated_spending DESC
LIMIT 10;

-- Expiry status counts
SELECT
    CASE
        WHEN exp_dt < CURDATE() THEN 'Expired'
        WHEN exp_dt <= DATE_ADD(CURDATE(), INTERVAL 30 DAY)
            THEN 'Expiring Soon'
        ELSE 'Safe'
    END AS expiry_status,
    COUNT(*) AS medicine_count
FROM medicine
GROUP BY expiry_status;

SELECT DATABASE() AS current_database;
