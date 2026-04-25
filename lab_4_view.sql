USE `hot sauce`;

CREATE OR REPLACE VIEW `v_Detailed_Orders` AS
SELECT
    o.id AS `order_id`,
    o.created_at AS `order_date`,
    u.name AS `customer_name`,
    p.name AS `product_name`,
    p.price AS `unit_price`
FROM
    orders AS o
JOIN
    users AS u ON o.user_id = u.id
JOIN
    products AS p ON o.id = p.id 
ORDER BY
    o.id DESC;

-- Test and take screenshot:
SELECT * FROM `v_Detailed_Orders`;