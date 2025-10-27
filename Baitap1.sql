CREATE DATABASE baitap;
USE baitap;

CREATE TABLE Products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    productCode VARCHAR(50) NOT NULL,
    productName VARCHAR(100) NOT NULL,
    productPrice DECIMAL(10,2) NOT NULL,
    productAmount INT NOT NULL,
    productDescription TEXT,
    productStatus VARCHAR(50)
);

INSERT INTO Products (productCode, productName, productPrice, productAmount, productDescription, productStatus)
VALUES
('P001', 'Laptop Dell', 1500.00, 10, 'Laptop hiệu Dell', 'Available'),
('P002', 'Laptop HP', 1300.00, 5, 'Laptop hiệu HP', 'Available'),
('P003', 'Chuột Logitech', 25.00, 100, 'Chuột không dây', 'Available'),
('P004', 'Bàn phím cơ', 45.00, 50, 'Bàn phím cơ LED RGB', 'Available'),
('P005', 'Tai nghe Sony', 85.00, 30, 'Tai nghe chống ồn', 'Out of stock');

CREATE UNIQUE INDEX idx_productCode ON Products(productCode);

CREATE INDEX idx_name_price ON Products(productName, productPrice);

EXPLAIN SELECT * FROM Products WHERE productCode = 'P002';

CREATE VIEW view_products AS
SELECT productCode, productName, productPrice, productStatus
FROM Products;

SELECT * FROM view_products;

ALTER VIEW view_products AS
SELECT productCode, productName, productPrice, productAmount, productStatus
FROM Products;

DROP VIEW view_products;

DELIMITER //
CREATE PROCEDURE GetAllProducts()
BEGIN
    SELECT * FROM Products;
END //
DELIMITER ;

CALL GetAllProducts();

DELIMITER //
CREATE PROCEDURE AddProduct(
    IN pCode VARCHAR(50),
    IN pName VARCHAR(100),
    IN pPrice DECIMAL(10,2),
    IN pAmount INT,
    IN pDescription TEXT,
    IN pStatus VARCHAR(50)
)
BEGIN
    INSERT INTO Products (productCode, productName, productPrice, productAmount, productDescription, productStatus)
    VALUES (pCode, pName, pPrice, pAmount, pDescription, pStatus);
END //
DELIMITER ;

CALL AddProduct('P006', 'Màn hình Samsung', 250.00, 20, 'Màn hình cong 27 inch', 'Available');

DELIMITER //
CREATE PROCEDURE UpdateProductById(
    IN pId INT,
    IN pName VARCHAR(100),
    IN pPrice DECIMAL(10,2),
    IN pAmount INT,
    IN pDescription TEXT,
    IN pStatus VARCHAR(50)
)
BEGIN
    UPDATE Products
    SET productName = pName,
        productPrice = pPrice,
        productAmount = pAmount,
        productDescription = pDescription,
        productStatus = pStatus
    WHERE id = pId;
END //
DELIMITER ;

CALL UpdateProductById(2, 'Laptop HP ProBook', 1400.00, 6, 'Bản nâng cấp', 'Available');

DELIMITER //
CREATE PROCEDURE DeleteProductById(IN pId INT)
BEGIN
    DELETE FROM Products WHERE id = pId;
END //
DELIMITER ;

CALL DeleteProductById(5);



















