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
INSERT INTO category (catname) VALUES
('Pain Relief'),
('Antibiotics'),
('Antiallergic'),
('Digestive Health'),
('Vitamins and Supplements'),
('Dermatology');
INSERT INTO medicine_form (form_name) VALUES
('Tablet'),
('Syrup'),
('Cream'),
('Solution'),
('Capsule'),
('Ointment');
INSERT INTO customers (cname, address, phone) VALUES
('Aarav Sharma', 'Udaipur, Rajasthan', '9876500001'),
('Priya Singh', 'Pune, Maharashtra', '9876500002'),
('Rohan Mehta', 'Jaipur, Rajasthan', '9876500003'),
('Ananya Patel', 'Ahmedabad, Gujarat', '9876500004'),
('Vikram Joshi', 'Mumbai, Maharashtra', '9876500005'),
('Sneha Verma', 'Delhi, India', '9876500006'),
('Rahul Gupta', 'Kota, Rajasthan', '9876500007'),
('Kavya Rathore', 'Jodhpur, Rajasthan', '9876500008'),
('Arjun Desai', 'Surat, Gujarat', '9876500009'),
('Neha Agarwal', 'Indore, Madhya Pradesh', '9876500010'),
('Aditya Jain', 'Nashik, Maharashtra', '9876500011'),
('Isha Malhotra', 'Chandigarh, India', '9876500012'),
('Manish Yadav', 'Bhopal, Madhya Pradesh', '9876500013'),
('Pooja Kulkarni', 'Nagpur, Maharashtra', '9876500014'),
('Karan Chauhan', 'Ajmer, Rajasthan', '9876500015');
INSERT INTO medicine
(name, catid, mfid, price, exp_dt, is_active) VALUES
('Paracetamol 500mg', 1, 1, 25.00, '2027-12-31', TRUE),
('Ibuprofen 200mg', 1, 1, 45.00, '2027-11-30', TRUE),
('Diclofenac Gel', 1, 3, 85.00, '2027-10-31', TRUE),
('Pain Relief Syrup', 1, 2, 95.00, '2027-09-30', TRUE),
('Amoxicillin 250mg', 2, 5, 65.00, '2027-10-31', TRUE),
('Azithromycin 500mg', 2, 1, 120.00, '2027-12-31', TRUE),
('Cefixime 200mg', 2, 1, 110.00, '2028-01-31', TRUE),
('Antibiotic Suspension', 2, 2, 90.00, '2027-08-31', TRUE),
('Cetirizine 10mg', 3, 1, 30.00, '2028-03-31', TRUE),
('Loratadine 10mg', 3, 1, 55.00, '2027-12-31', TRUE),
('Antiallergic Syrup', 3, 2, 75.00, '2027-11-30', TRUE),
('Antacid Syrup', 4, 2, 90.00, '2027-08-31', TRUE),
('Omeprazole 20mg', 4, 5, 60.00, '2028-02-29', TRUE),
('Digestive Solution', 4, 4, 80.00, '2027-10-31', TRUE),
('Vitamin C 500mg', 5, 1, 70.00, '2028-05-31', TRUE),
('Vitamin D3 Capsules', 5, 5, 150.00, '2028-04-30', TRUE),
('Multivitamin Tablets', 5, 1, 120.00, '2028-06-30', TRUE),
('Iron Supplement', 5, 5, 95.00, '2028-01-31', TRUE),
('Antifungal Cream', 6, 3, 75.00, '2027-12-31', TRUE),
('Moisturizing Ointment', 6, 6, 110.00, '2028-03-31', TRUE),
('Skin Care Solution', 6, 4, 130.00, '2027-11-30', TRUE),
('Hydrocortisone Cream', 6, 3, 85.00, '2027-10-31', TRUE),
('Vitamin B Complex', 5, 1, 65.00, '2028-07-31', TRUE),
('Pain Relief Capsules', 1, 5, 55.00, '2027-09-30', TRUE),
('Digestive Health Tablets', 4, 1, 50.00, '2028-02-29', TRUE);
INSERT INTO sales (mid, cid, qty, dt) VALUES
(1, 1, 2, '2026-10-01 10:15:00'),
(2, 2, 1, '2026-10-01 11:20:00'),
(9, 3, 2, '2026-10-01 12:10:00'),
(12, 4, 1, '2026-10-02 09:30:00'),
(15, 5, 3, '2026-10-02 14:15:00'),
(3, 6, 1, '2026-10-02 16:40:00'),
(17, 7, 2, '2026-10-03 10:00:00'),
(10, 8, 1, '2026-10-03 11:45:00'),
(19, 9, 2, '2026-10-03 13:20:00'),
(5, 10, 1, '2026-10-04 09:50:00'),
(16, 11, 2, '2026-10-04 12:30:00'),
(4, 12, 1, '2026-10-04 15:10:00'),
(13, 13, 3, '2026-10-05 10:25:00'),
(20, 14, 1, '2026-10-05 11:35:00'),
(7, 15, 2, '2026-10-05 17:00:00'),
(6, 1, 1, '2026-10-06 10:10:00'),
(11, 2, 2, '2026-10-06 12:40:00'),
(18, 3, 1, '2026-10-06 14:20:00'),
(21, 4, 1, '2026-10-07 09:45:00'),
(8, 5, 2, '2026-10-07 11:15:00'),
(22, 6, 1, '2026-10-07 13:50:00'),
(23, 7, 2, '2026-10-08 10:35:00'),
(14, 8, 1, '2026-10-08 12:05:00'),
(24, 9, 3, '2026-10-08 15:30:00'),
(25, 10, 2, '2026-10-09 09:20:00'),
(1, 11, 4, '2026-10-09 11:00:00'),
(9, 12, 2, '2026-10-09 13:25:00'),
(15, 13, 1, '2026-10-10 10:45:00'),
(12, 14, 2, '2026-10-10 14:10:00'),
(17, 15, 1, '2026-10-10 16:30:00');