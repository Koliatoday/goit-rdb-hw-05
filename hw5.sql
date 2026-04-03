USE mydb;


-- 1. Subquery in SELECT
SELECT
    od.*,
    (
        SELECT o.customer_id
        FROM orders AS o
        WHERE o.id = od.order_id
    ) AS customer_id
FROM order_details AS od;


-- 2. Subquery in WHERE
SELECT
    od.*
FROM order_details AS od
WHERE od.order_id IN (
    SELECT o.id
    FROM orders o
    WHERE o.shipper_id = 3
);


-- 3. Subquery in FROM
SELECT
    t.order_id,
    AVG(t.quantity) AS avg_quantity
FROM (
    SELECT
        order_id,
        quantity
    FROM order_details
    WHERE quantity > 10
) AS t
GROUP BY t.order_id;


-- 4. The same as in task 3 but WITH temp
WITH temp AS (
    SELECT
        order_id,
        quantity
    FROM order_details
    WHERE quantity > 10
)
SELECT
    order_id,
    AVG(quantity) AS avg_quantity
FROM temp
GROUP BY order_id;


-- 5. Function creation
DROP FUNCTION IF EXISTS divide_float;

DELIMITER //

CREATE FUNCTION divide_float(a FLOAT, b FLOAT)
RETURNS FLOAT
DETERMINISTIC
BEGIN
    IF b = 0 THEN
        RETURN NULL;
    END IF;

    RETURN a / b;
END //

DELIMITER ;

SELECT
    id,
    order_id,
    product_id,
    quantity,
    divide_float(quantity, 2) AS divided_quantity
FROM order_details;
