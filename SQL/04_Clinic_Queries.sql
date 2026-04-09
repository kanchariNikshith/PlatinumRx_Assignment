-- Q1: Revenue by sales channel (optimized date filter)
SELECT 
    sales_channel,
    SUM(amount) AS total_revenue
FROM clinic_sales
WHERE sale_datetime >= '2021-01-01'
  AND sale_datetime < '2022-01-01'
GROUP BY sales_channel;


-- Q2: Top 10 most valuable customers
SELECT 
    cs.uid,
    c.name,
    SUM(cs.amount) AS total_spent
FROM clinic_sales cs
JOIN customer c 
    ON cs.uid = c.uid
WHERE cs.sale_datetime >= '2021-01-01'
  AND cs.sale_datetime < '2022-01-01'
GROUP BY cs.uid, c.name
ORDER BY total_spent DESC
LIMIT 10;


-- Q3: Month-wise revenue, expense, profit, status
WITH revenue AS (
    SELECT 
        MONTH(sale_datetime) AS month,
        SUM(amount) AS total_revenue
    FROM clinic_sales
    WHERE sale_datetime >= '2021-01-01'
      AND sale_datetime < '2022-01-01'
    GROUP BY MONTH(sale_datetime)
),
expense AS (
    SELECT 
        MONTH(expense_datetime) AS month,
        SUM(amount) AS total_expense
    FROM expenses
    WHERE expense_datetime >= '2021-01-01'
      AND expense_datetime < '2022-01-01'
    GROUP BY MONTH(expense_datetime)
)
SELECT 
    r.month,
    r.total_revenue,
    IFNULL(e.total_expense, 0) AS total_expense,
    (r.total_revenue - IFNULL(e.total_expense, 0)) AS profit,
    CASE 
        WHEN (r.total_revenue - IFNULL(e.total_expense, 0)) > 0 
        THEN 'Profitable'
        ELSE 'Not Profitable'
    END AS status
FROM revenue r
LEFT JOIN expense e 
    ON r.month = e.month;


-- Q4: Most profitable clinic per city (November 2021)
WITH revenue AS (
    SELECT 
        cid,
        MONTH(sale_datetime) AS month,
        SUM(amount) AS total_revenue
    FROM clinic_sales
    WHERE sale_datetime >= '2021-01-01'
      AND sale_datetime < '2022-01-01'
    GROUP BY cid, MONTH(sale_datetime)
),
expense AS (
    SELECT 
        cid,
        MONTH(expense_datetime) AS month,
        SUM(amount) AS total_expense
    FROM expenses
    WHERE expense_datetime >= '2021-01-01'
      AND expense_datetime < '2022-01-01'
    GROUP BY cid, MONTH(expense_datetime)
),
profit_calc AS (
    SELECT 
        c.cid,
        c.clinic_name,
        c.city,
        r.month,
        (r.total_revenue - IFNULL(e.total_expense, 0)) AS profit
    FROM revenue r
    JOIN clinics c 
        ON r.cid = c.cid
    LEFT JOIN expense e 
        ON r.cid = e.cid AND r.month = e.month
),
ranked AS (
    SELECT *,
        DENSE_RANK() OVER (PARTITION BY city ORDER BY profit DESC) AS rnk
    FROM profit_calc
    WHERE month = 11
)
SELECT 
    city,
    clinic_name,
    profit
FROM ranked
WHERE rnk = 1;


-- Q5: Second least profitable clinic per state (November 2021)
WITH revenue AS (
    SELECT 
        cid,
        MONTH(sale_datetime) AS month,
        SUM(amount) AS total_revenue
    FROM clinic_sales
    WHERE sale_datetime >= '2021-01-01'
      AND sale_datetime < '2022-01-01'
    GROUP BY cid, MONTH(sale_datetime)
),
expense AS (
    SELECT 
        cid,
        MONTH(expense_datetime) AS month,
        SUM(amount) AS total_expense
    FROM expenses
    WHERE expense_datetime >= '2021-01-01'
      AND expense_datetime < '2022-01-01'
    GROUP BY cid, MONTH(expense_datetime)
),
profit_calc AS (
    SELECT 
        c.cid,
        c.clinic_name,
        c.state,
        r.month,
        (r.total_revenue - IFNULL(e.total_expense, 0)) AS profit
    FROM revenue r
    JOIN clinics c 
        ON r.cid = c.cid
    LEFT JOIN expense e 
        ON r.cid = e.cid AND r.month = e.month
),
ranked AS (
    SELECT *,
        DENSE_RANK() OVER (PARTITION BY state ORDER BY profit ASC) AS rnk
    FROM profit_calc
    WHERE month = 11
)
SELECT 
    state,
    clinic_name,
    profit
FROM ranked
WHERE rnk = 2;