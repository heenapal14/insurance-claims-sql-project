-- =====================================================
-- Insurance Claims Database: 20 QUERIES
-- Author: Heena Pal | Tool: MySQL / MySQL Workbench
--
-- HOW TO USE: run 01_setup.sql first. Then, in this file,
-- highlight ONE query at a time and click the lightning bolt.
-- =====================================================

USE claims_db;

-- -----------------------------------------------------
-- PART A: SELECT, WHERE, ORDER BY, LIMIT, DISTINCT
-- -----------------------------------------------------

-- Q1. Show all claims
SELECT * FROM claims;

-- Q2. Claims above 50,000
SELECT claim_id, amount, status FROM claims WHERE amount > 50000;

-- Q3. Approved claims above 20,000
SELECT claim_id, amount FROM claims WHERE status = 'Approved' AND amount > 20000;

-- Q4. Pending or rejected claims
SELECT claim_id, amount, status FROM claims WHERE status IN ('Pending', 'Rejected');

-- Q5. Claims filed between April and June 2026
SELECT claim_id, claim_date, amount FROM claims WHERE claim_date BETWEEN '2026-04-01' AND '2026-06-30';

-- Q6. Thane customers whose name starts with A
SELECT name, city FROM customers WHERE city = 'Thane' AND name LIKE 'A%';

-- Q7. The 3 largest claims
SELECT claim_id, amount FROM claims ORDER BY amount DESC LIMIT 3;

-- Q8. Which policy types exist
SELECT DISTINCT policy_type FROM policies;

-- -----------------------------------------------------
-- PART B: COUNT, SUM, AVG, MAX, GROUP BY, HAVING
-- -----------------------------------------------------

-- Q9. Total claims, total amount, average and largest claim
SELECT COUNT(*) AS total_claims, SUM(amount) AS total_amount, AVG(amount) AS avg_amount, MAX(amount) AS largest_claim FROM claims;

-- Q10. Number of claims by status
SELECT status, COUNT(*) AS total_claims FROM claims GROUP BY status;

-- Q11. Number of customers in each city
SELECT city, COUNT(*) AS total_customers FROM customers GROUP BY city;

-- Q12. Statuses that have more than 3 claims
SELECT status, COUNT(*) AS total_claims FROM claims GROUP BY status HAVING COUNT(*) > 3;

-- -----------------------------------------------------
-- PART C: JOINS (INNER JOIN and LEFT JOIN)
-- -----------------------------------------------------

-- Q13. Claim details with customer name and policy type (3 tables)
SELECT cl.claim_id, c.name, p.policy_type, cl.amount, cl.status
FROM claims cl
INNER JOIN policies p ON cl.policy_id = p.policy_id
INNER JOIN customers c ON p.customer_id = c.customer_id
ORDER BY cl.claim_id;

-- Q14. Total claim amount for each policy type, highest first
SELECT p.policy_type, SUM(cl.amount) AS total_claimed
FROM claims cl
INNER JOIN policies p ON cl.policy_id = p.policy_id
GROUP BY p.policy_type
ORDER BY total_claimed DESC;

-- Q15. Customers who made more than one claim
SELECT c.name, COUNT(*) AS total_claims
FROM customers c
INNER JOIN policies p ON c.customer_id = p.customer_id
INNER JOIN claims cl ON p.policy_id = cl.policy_id
GROUP BY c.customer_id, c.name
HAVING COUNT(*) > 1;

-- Q16. Customers who have never made a claim
SELECT c.name, c.city
FROM customers c
LEFT JOIN policies p ON c.customer_id = p.customer_id
LEFT JOIN claims cl ON p.policy_id = cl.policy_id
WHERE cl.claim_id IS NULL;

-- Q17. Claims that have not been reviewed yet
SELECT cl.claim_id, cl.amount, cl.status
FROM claims cl
LEFT JOIN claim_reviews r ON cl.claim_id = r.claim_id
WHERE r.review_id IS NULL;

-- -----------------------------------------------------
-- PART D: QUALITY REVIEW (similar to Human-in-the-Loop checking)
-- -----------------------------------------------------

-- Q18. Claims reviewed and errors found by each reviewer
SELECT reviewer, COUNT(*) AS claims_reviewed, SUM(error_found) AS errors_found
FROM claim_reviews
GROUP BY reviewer;

-- Q19. Error rate (%) of each reviewer, highest first
SELECT reviewer, ROUND(SUM(error_found) * 100 / COUNT(*), 1) AS error_rate_pct
FROM claim_reviews
GROUP BY reviewer
ORDER BY error_rate_pct DESC;

-- Q20. Rejected claims where the reviewer found an error
SELECT cl.claim_id, cl.amount, r.reviewer
FROM claims cl
INNER JOIN claim_reviews r ON cl.claim_id = r.claim_id
WHERE cl.status = 'Rejected' AND r.error_found = 1;
