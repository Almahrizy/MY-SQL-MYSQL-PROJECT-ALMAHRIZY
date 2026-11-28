
CREATE TABLE Sales (
    sale_id INT PRIMARY KEY,
    department VARCHAR(50),
    sales_amount DECIMAL(10,2)
);

INSERT INTO Sales VALUES
(1, 'IT', 500),
(2, 'HR', 300),
(3, 'IT', 700),
(4, 'HR', 400),
(5, 'IT', 600);

SELECT
    sale_id,
    department,
    sales_amount,

    SUM(sales_amount) OVER (
        PARTITION BY department
        ORDER BY sale_id
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS running_total

FROM Sales;

