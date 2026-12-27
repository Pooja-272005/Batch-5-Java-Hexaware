USE BankLoanDB;

-- Q1. Display loan details with customer and branch names.

SELECT
    l.loan_id,
    c.customer_name,
    b.branch_name,
    l.loan_amount,
    l.loan_date,
    l.loan_status
FROM Loans l
JOIN Customers c
    ON l.customer_id = c.customer_id
JOIN Branches b
    ON l.branch_id = b.branch_id;


-- Q2. Find loans overdue by more than three instalments.

SELECT
    l.loan_id,
    c.customer_name,
    COUNT(li.installment_id) AS overdue_installments
FROM Loans l
JOIN Customers c
    ON l.customer_id = c.customer_id
JOIN Loan_Installments li
    ON l.loan_id = li.loan_id
WHERE li.due_date < CURDATE()
  AND li.paid_date IS NULL
GROUP BY l.loan_id, c.customer_name
HAVING COUNT(li.installment_id) > 3;


-- Q3. Find customers who have loans in more than one branch.

SELECT
    c.customer_id,
    c.customer_name,
    COUNT(DISTINCT l.branch_id) AS branch_count
FROM Customers c
JOIN Loans l
    ON c.customer_id = l.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(DISTINCT l.branch_id) > 1;


-- Q4. Find guarantors who are also borrowers.


SELECT DISTINCT
    g.customer_id AS guarantor_id,
    g.customer_name AS guarantor_name,
    b.customer_id AS borrower_id,
    b.customer_name AS borrower_name
FROM Loan_Guarantors lg
JOIN Customers g
    ON lg.guarantor_customer_id = g.customer_id
JOIN Loans l
    ON lg.loan_id = l.loan_id
JOIN Customers b
    ON l.customer_id = b.customer_id
WHERE EXISTS
(
    SELECT 1
    FROM Loans l2
    WHERE l2.customer_id = g.customer_id
);


-- Q5. Find branches that have no loans.

SELECT
    b.branch_id,
    b.branch_name,
    b.city
FROM Branches b
LEFT JOIN Loans l
    ON b.branch_id = l.branch_id
WHERE l.loan_id IS NULL;


-- Q6. Find total loan amount issued by each branch.

SELECT
    b.branch_id,
    b.branch_name,
    COALESCE(SUM(l.loan_amount), 0) AS total_loan_amount
FROM Branches b
LEFT JOIN Loans l
    ON b.branch_id = l.branch_id
GROUP BY b.branch_id, b.branch_name;


-- Q7. Find customers who have taken more than one loan.

SELECT
    c.customer_id,
    c.customer_name,
    COUNT(l.loan_id) AS total_loans
FROM Customers c
JOIN Loans l
    ON c.customer_id = l.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(l.loan_id) > 1;


-- Q8. Find total repayment amount for each loan.

SELECT
    l.loan_id,
    c.customer_name,
    l.loan_amount,
    COALESCE(SUM(r.repayment_amount), 0) AS total_repaid
FROM Loans l
JOIN Customers c
    ON l.customer_id = c.customer_id
LEFT JOIN Repayments r
    ON l.loan_id = r.loan_id
GROUP BY l.loan_id, c.customer_name, l.loan_amount;


-- Q9. Find customers whose total loan exposure exceeds


WITH CustomerExposure AS
(
    SELECT
        l.customer_id,
        l.branch_id,
        SUM(l.loan_amount) AS total_exposure
    FROM Loans l
    GROUP BY l.customer_id, l.branch_id
)
SELECT
    c.customer_id,
    c.customer_name,
    ce.branch_id,
    ce.total_exposure
FROM CustomerExposure ce
JOIN Customers c
    ON ce.customer_id = c.customer_id
WHERE ce.total_exposure >
(
    SELECT AVG(ce2.total_exposure)
    FROM CustomerExposure ce2
    WHERE ce2.branch_id = ce.branch_id
);


-- Q10. Find branches whose highest loan amount is greater
-- than the average of all branches' highest loan amounts.

SELECT
    b.branch_id,
    b.branch_name,
    MAX(l.loan_amount) AS highest_loan
FROM Branches b
JOIN Loans l
    ON b.branch_id = l.branch_id
GROUP BY b.branch_id, b.branch_name
HAVING MAX(l.loan_amount) >
(
    SELECT AVG(branch_max)
    FROM
    (
        SELECT
            MAX(loan_amount) AS branch_max
        FROM Loans
        GROUP BY branch_id
    ) AS branch_totals
);


-- TASK 2: UNCORRELATED SUBQUERY
-- Find customers whose total loan exposure is greater
-- than the average customer loan exposure in their branch.

WITH CustomerExposure AS
(
    SELECT
        l.customer_id,
        l.branch_id,
        SUM(l.loan_amount) AS total_exposure
    FROM Loans l
    GROUP BY l.customer_id, l.branch_id
),
BranchAverage AS
(
    SELECT
        branch_id,
        AVG(total_exposure) AS average_exposure
    FROM CustomerExposure
    GROUP BY branch_id
)
SELECT
    c.customer_id,
    c.customer_name,
    ce.branch_id,
    ce.total_exposure,
    ba.average_exposure
FROM CustomerExposure ce
JOIN Customers c
    ON ce.customer_id = c.customer_id
JOIN BranchAverage ba
    ON ce.branch_id = ba.branch_id
WHERE ce.total_exposure > ba.average_exposure;


-- TASK 3: EXISTS AND NOT EXISTS
-- Find customers who have a loan but no repayment
-- in the last 60 days.

SELECT
    c.customer_id,
    c.customer_name
FROM Customers c
WHERE EXISTS
(
    SELECT 1
    FROM Loans l
    WHERE l.customer_id = c.customer_id
)
AND NOT EXISTS
(
    SELECT 1
    FROM Loans l
    JOIN Repayments r
        ON l.loan_id = r.loan_id
    WHERE l.customer_id = c.customer_id
      AND r.repayment_date >= CURDATE() - INTERVAL 60 DAY
      AND r.repayment_date <= CURDATE()
);
