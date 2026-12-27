
-- Q1. Find products with a return rate above 10 percent.

SELECT
    p.product_id,
    p.product_name,
    p.sold_quantity,
    SUM(r.return_quantity) AS total_returns,
    ROUND(
        SUM(r.return_quantity) * 100.0 / p.sold_quantity,
        2
    ) AS return_rate
FROM products p
JOIN returns r
ON p.product_id = r.product_id
WHERE p.sold_quantity > 0
GROUP BY p.product_id, p.product_name, p.sold_quantity
HAVING SUM(r.return_quantity) * 100.0 / p.sold_quantity > 10;


-- Q2. Find customers who have returns but have not received any refund.

SELECT
    c.customer_id,
    c.customer_name
FROM customers c
JOIN returns r
ON c.customer_id = r.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(
    CASE
        WHEN r.refund_amount > 0 THEN 1
        ELSE 0
    END
) = 0;


-- Q3. Find the store with the highest total refund value.

SELECT
    s.store_id,
    s.store_name,
    SUM(r.refund_amount) AS total_refund
FROM stores s
JOIN returns r
ON s.store_id = r.store_id
GROUP BY s.store_id, s.store_name
ORDER BY total_refund DESC
LIMIT 1;


-- Q4. Display employees and their manager names using SELF JOIN.

SELECT
    e.employee_id,
    e.employee_name,
    m.employee_id AS manager_id,
    m.employee_name AS manager_name
FROM employees e
LEFT JOIN employees m
ON e.manager_id = m.employee_id;


-- Q5. Find customers who have returned more products
-- than the average number of returns per customer.

SELECT
    c.customer_id,
    c.customer_name,
    SUM(r.return_quantity) AS total_returns
FROM customers c
JOIN returns r
ON c.customer_id = r.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(r.return_quantity) >
(
    SELECT AVG(total)
    FROM
    (
        SELECT
            SUM(return_quantity) AS total
        FROM returns
        GROUP BY customer_id
    ) AS CustomerReturns
);


-- Q6. Find products that have never been returned using NOT IN.

SELECT *
FROM products p
WHERE p.product_id NOT IN
(
    SELECT r.product_id
    FROM returns r
    WHERE r.product_id IS NOT NULL
);


-- Q6 (Alternative). Find products that have never
-- been returned using NOT EXISTS.

SELECT *
FROM products p
WHERE NOT EXISTS
(
    SELECT 1
    FROM returns r
    WHERE p.product_id = r.product_id
);


-- Q6 (NULL PITFALL). Incorrect NOT IN query.
-- If the subquery contains NULL, the result may be empty.

SELECT *
FROM products p
WHERE p.product_id NOT IN
(
    SELECT r.product_id
    FROM returns r
);


-- Q7. Find stores whose refund is greater than
-- at least one other store's refund in the same region.
-- Using ANY.

SELECT
    s.store_id,
    s.store_name,
    s.region,
    SUM(r.refund_amount) AS total_refund
FROM stores s
JOIN returns r
ON s.store_id = r.store_id
GROUP BY s.store_id, s.store_name, s.region
HAVING SUM(r.refund_amount) > ANY
(
    SELECT SUM(r2.refund_amount)
    FROM stores s2
    JOIN returns r2
    ON s2.store_id = r2.store_id
    WHERE s2.region = s.region
    AND s2.store_id <> s.store_id
    GROUP BY s2.store_id
);


-- Q7 (Alternative). Find stores whose refund is greater
-- than every other store's refund in the same region.
-- Using ALL.

SELECT
    s.store_id,
    s.store_name,
    s.region,
    SUM(r.refund_amount) AS total_refund
FROM stores s
JOIN returns r
ON s.store_id = r.store_id
GROUP BY s.store_id, s.store_name, s.region
HAVING SUM(r.refund_amount) > ALL
(
    SELECT SUM(r2.refund_amount)
    FROM stores s2
    JOIN returns r2
    ON s2.store_id = r2.store_id
    WHERE s2.region = s.region
    AND s2.store_id <> s.store_id
    GROUP BY s2.store_id
);


-- Q8. Find the top three customers based on
-- their total refund amount.

SELECT
    c.customer_id,
    c.customer_name,
    SUM(r.refund_amount) AS total_refund
FROM customers c
JOIN returns r
ON c.customer_id = r.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_refund DESC
LIMIT 3;


-- Q9. Find products whose total return quantity
-- is greater than the average return quantity
-- across all products.

SELECT
    p.product_id,
    p.product_name,
    SUM(r.return_quantity) AS total_quantity
FROM products p
JOIN returns r
ON p.product_id = r.product_id
GROUP BY p.product_id, p.product_name
HAVING SUM(r.return_quantity) >
(
    SELECT AVG(total)
    FROM
    (
        SELECT
            SUM(return_quantity) AS total
        FROM returns
        GROUP BY product_id
    ) AS ProductReturns
);


-- Q10. Find stores where every returned product
-- has received a refund.

SELECT
    s.store_id,
    s.store_name
FROM stores s
WHERE EXISTS
(
    SELECT 1
    FROM returns r
    WHERE r.store_id = s.store_id
)
AND NOT EXISTS
(
    SELECT 1
    FROM returns r
    WHERE r.store_id = s.store_id
    AND (
        r.refund_amount IS NULL
        OR r.refund_amount <= 0
    )
);

