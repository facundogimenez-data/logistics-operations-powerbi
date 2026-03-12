-- ============================================
-- Logistics Operations - SQL Queries
-- Data preparation and business analysis
-- Source: Kaggle Logistics Company Dataset
-- ============================================

-- 1. Overview of shipment status distribution
SELECT
    s.status_name,
    COUNT(sd.shipment_id) AS total_shipments
FROM shipment_details sd
JOIN status s ON sd.status_id = s.status_id
GROUP BY s.status_name
ORDER BY total_shipments DESC;

-- 2. Employee workload analysis
SELECT
    e.employee_name,
    e.branch,
    COUNT(ems.shipment_id) AS shipments_managed
FROM employee_details e
JOIN employee_manages_shipment ems ON e.employee_id = ems.employee_id
GROUP BY e.employee_name, e.branch
ORDER BY shipments_managed DESC;

-- 3. Revenue by membership type
SELECT
    m.membership_type,
    COUNT(c.customer_id) AS total_customers,
    SUM(p.amount) AS total_revenue,
    ROUND(AVG(p.amount), 2) AS avg_payment
FROM customer c
JOIN membership m ON c.membership_id = m.membership_id
JOIN payment_details p ON c.customer_id = p.customer_id
GROUP BY m.membership_type
ORDER BY total_revenue DESC;

-- 4. Shipment delivery performance
SELECT
    s.status_name,
    COUNT(*) AS count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM shipment_details), 2) AS percentage
FROM shipment_details sd
JOIN status s ON sd.status_id = s.status_id
GROUP BY s.status_name;

-- 5. Monthly shipment trends
SELECT
    YEAR(sd.shipment_date) AS year,
    MONTH(sd.shipment_date) AS month,
    COUNT(*) AS total_shipments
FROM shipment_details sd
GROUP BY YEAR(sd.shipment_date), MONTH(sd.shipment_date)
ORDER BY year, month;

-- 6. Top customers by payment volume
SELECT
    c.customer_name,
    m.membership_type,
    SUM(p.amount) AS total_paid,
    COUNT(p.payment_id) AS num_payments
FROM customer c
JOIN payment_details p ON c.customer_id = p.customer_id
JOIN membership m ON c.membership_id = m.membership_id
GROUP BY c.customer_name, m.membership_type
ORDER BY total_paid DESC
LIMIT 10;
