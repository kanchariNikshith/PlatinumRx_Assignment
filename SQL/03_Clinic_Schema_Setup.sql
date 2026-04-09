-- Clinics Table
CREATE TABLE clinics (
    cid VARCHAR(50) PRIMARY KEY,
    clinic_name VARCHAR(100) NOT NULL,
    city VARCHAR(100) NOT NULL,
    state VARCHAR(100) NOT NULL,
    country VARCHAR(100) NOT NULL
);

-- Customers Table
CREATE TABLE customer (
    uid VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    mobile VARCHAR(20) NOT NULL
);

-- Clinic Sales Table
CREATE TABLE clinic_sales (
    oid VARCHAR(50) PRIMARY KEY,
    uid VARCHAR(50) NOT NULL,
    cid VARCHAR(50) NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    sale_datetime DATETIME NOT NULL,
    sales_channel VARCHAR(50),
    FOREIGN KEY (uid) REFERENCES customer(uid),
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

-- Expenses Table
CREATE TABLE expenses (
    eid VARCHAR(50) PRIMARY KEY,
    cid VARCHAR(50) NOT NULL,
    description VARCHAR(255),
    amount DECIMAL(10,2) NOT NULL,
    expense_datetime DATETIME NOT NULL,
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

-- Sample Data Inserts
INSERT INTO clinics (cid, clinic_name, city, state, country) VALUES
('C1', 'ABC Clinic', 'Hyderabad', 'Telangana', 'India'),
('C2', 'XYZ Clinic', 'Bangalore', 'Karnataka', 'India');

INSERT INTO customer (uid, name, mobile) VALUES
('U1', 'John Doe', '9999999999'),
('U2', 'Jane Smith', '8888888888');

INSERT INTO clinic_sales (oid, uid, cid, amount, sale_datetime, sales_channel) VALUES
('O1', 'U1', 'C1', 5000, '2021-11-10 10:00:00', 'online'),
('O2', 'U2', 'C1', 7000, '2021-11-15 12:00:00', 'offline'),
('O3', 'U1', 'C2', 3000, '2021-10-05 09:00:00', 'online');

INSERT INTO expenses (eid, cid, description, amount, expense_datetime) VALUES
('E1', 'C1', 'Medicines', 2000, '2021-11-10 11:00:00'),
('E2', 'C1', 'Rent', 1000, '2021-11-15 13:00:00'),
('E3', 'C2', 'Supplies', 500, '2021-10-05 10:00:00');