-- Select the database
USE `hot sauce`;

-- 1. Creating the "Add New Product" procedure
DELIMITER //

CREATE PROCEDURE `sp_AddNewProduct`(
    IN p_name VARCHAR(255),
    IN p_description TEXT,
    IN p_price DECIMAL(10,2),
    IN p_stock_quantity INT,
    IN p_category_id INT
)
BEGIN
    INSERT INTO `products`
        (`name`, `description`, `price`, `stock_quantity`, `category_id`)
    VALUES
        (p_name, p_description, p_price, p_stock_quantity, p_category_id);
END //

DELIMITER ;

-- 2. Testing the procedure
CALL sp_AddNewProduct('Carolina Reaper Extreme', 'World hottest pepper sauce', 25.00, 50, 1);

-- 3. Verification - Take a screenshot of this result!
SELECT * FROM `products` ORDER BY id DESC LIMIT 1;