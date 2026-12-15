-- =====================================================
-- Insurance Claims Database: SETUP FILE
-- Author: Heena Pal | Tool: MySQL / MySQL Workbench
-- All data is FICTIONAL and created for practice only.
--
-- HOW TO USE: open this file in MySQL Workbench and click
-- the first lightning bolt ONCE. It creates the database,
-- the 4 tables and the sample data.
-- (If you run it again, it deletes and recreates everything.)
-- =====================================================

DROP DATABASE IF EXISTS claims_db;
CREATE DATABASE claims_db;
USE claims_db;

-- Tables
CREATE TABLE customers (
  customer_id INT PRIMARY KEY,
  name VARCHAR(50),
  city VARCHAR(50)
);

CREATE TABLE policies (
  policy_id INT PRIMARY KEY,
  customer_id INT,
  policy_type VARCHAR(30),
  premium INT,
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE claims (
  claim_id INT PRIMARY KEY,
  policy_id INT,
  claim_date DATE,
  amount INT,
  status VARCHAR(20),
  FOREIGN KEY (policy_id) REFERENCES policies(policy_id)
);

CREATE TABLE claim_reviews (
  review_id INT PRIMARY KEY,
  claim_id INT,
  reviewer VARCHAR(30),
  error_found INT,
  FOREIGN KEY (claim_id) REFERENCES claims(claim_id)
);

-- Sample data
INSERT INTO customers (customer_id, name, city) VALUES
(1, 'Asha Rao', 'Thane'),
(2, 'Ravi Shah', 'Mumbai'),
(3, 'Meena Iyer', 'Thane'),
(4, 'Kiran Das', 'Pune'),
(5, 'Sana Khan', 'Mumbai'),
(6, 'Dev Patil', 'Pune'),
(7, 'Neha Joshi', 'Thane'),
(8, 'Arjun Nair', 'Nashik'),
(9, 'Isha Kulkarni', 'Pune'),
(10, 'Omkar Pawar', 'Mumbai'),
(11, 'Pooja Mehta', 'Nashik'),
(12, 'Rahul Verma', 'Thane');

INSERT INTO policies (policy_id, customer_id, policy_type, premium) VALUES
(101, 1, 'Health', 12000),
(102, 1, 'Vehicle', 8000),
(103, 2, 'Vehicle', 9500),
(104, 3, 'Health', 15000),
(105, 4, 'Life', 20000),
(106, 5, 'Health', 11000),
(107, 6, 'Vehicle', 7000),
(108, 7, 'Travel', 3000),
(109, 8, 'Health', 13000),
(110, 9, 'Life', 18000),
(111, 10, 'Vehicle', 8500),
(112, 4, 'Health', 14000);

INSERT INTO claims (claim_id, policy_id, claim_date, amount, status) VALUES
(1001, 101, '2026-01-12', 45000, 'Approved'),
(1002, 101, '2026-04-03', 12000, 'Approved'),
(1003, 102, '2026-02-18', 30000, 'Rejected'),
(1004, 103, '2026-03-07', 22000, 'Approved'),
(1005, 104, '2026-03-25', 80000, 'Pending'),
(1006, 105, '2026-05-14', 150000, 'Approved'),
(1007, 106, '2026-06-02', 18000, 'Rejected'),
(1008, 107, '2026-06-20', 9500, 'Approved'),
(1009, 109, '2026-07-11', 60000, 'Pending'),
(1010, 110, '2026-07-29', 200000, 'Approved'),
(1011, 111, '2026-08-05', 15000, 'Approved'),
(1012, 112, '2026-08-19', 35000, 'Pending'),
(1013, 104, '2026-09-02', 25000, 'Approved'),
(1014, 103, '2026-09-15', 40000, 'Rejected'),
(1015, 106, '2026-10-01', 27000, 'Approved'),
(1016, 102, '2026-10-09', 8000, 'Approved');

INSERT INTO claim_reviews (review_id, claim_id, reviewer, error_found) VALUES
(1, 1001, 'Reviewer A', 0),
(2, 1002, 'Reviewer B', 0),
(3, 1003, 'Reviewer A', 1),
(4, 1004, 'Reviewer C', 0),
(5, 1005, 'Reviewer B', 1),
(6, 1006, 'Reviewer A', 0),
(7, 1007, 'Reviewer C', 1),
(8, 1008, 'Reviewer B', 0),
(9, 1009, 'Reviewer A', 0),
(10, 1010, 'Reviewer C', 0),
(11, 1011, 'Reviewer B', 1),
(12, 1012, 'Reviewer A', 0),
(13, 1013, 'Reviewer C', 0),
(14, 1014, 'Reviewer B', 1);

-- Check: these should show 12, 12, 16 and 14
SELECT COUNT(*) AS customers FROM customers;
SELECT COUNT(*) AS policies FROM policies;
SELECT COUNT(*) AS claims FROM claims;
SELECT COUNT(*) AS claim_reviews FROM claim_reviews;
