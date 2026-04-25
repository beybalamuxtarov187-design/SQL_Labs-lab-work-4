USE `hot sauce`;

-- Part A: Adding a new column to store the last update date
ALTER TABLE `products`
ADD COLUMN `updated_at` TIMESTAMP NULL DEFAULT NULL AFTER `category_id`;

-- Part B: Creating the trigger
DELIMITER //

CREATE TRIGGER `trg_Products_BeforeUpdate`
BEFORE UPDATE ON `products`
FOR EACH ROW
BEGIN
    -- This sets the updated_at column to current time whenever an update happens
    SET NEW.updated_at = NOW();
END //

DELIMITER ;

-- Part C: Testing the Trigger (Updating the price of our new sauce)
UPDATE `products`
SET `price` = 29.99
WHERE `name` = 'Carolina Reaper Extreme';

-- Part D: Verification - Take a screenshot of this result!
SELECT id, name, price, updated_at 
FROM `products` 
WHERE `name` = 'Carolina Reaper Extreme';