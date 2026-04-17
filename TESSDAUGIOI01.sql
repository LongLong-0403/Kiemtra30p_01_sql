-- TẠO CƠ SỞ DỮ LIỆU 
CREATE DATABASE ShopManager; 
USE ShopManager; -- SỬ DỤNG CƠ SỞ DỮ LIỆU 

CREATE TABLE Categories( -- TẠO BẢNG 1 
	category_id INT PRIMARY KEY AUTO_INCREMENT , 
    category_name VARCHAR(50) NOT NULL UNIQUE 

); 
-- DROP TABLE Products; 
CREATE TABLE Products ( -- TẠO BẢNG 2 
	product_id INT PRIMARY KEY AUTO_INCREMENT ,
    product_name  VARCHAR(50) NOT NULL UNIQUE, 
    price DECIMAL(10,2) NOT NULL CHECK(price>=0), 
    stock INT NOT NULL CHECK(  stock>=0)  , 
    category_id INT , 
    FOREIGN KEY (category_id) REFERENCES Categories(category_id)
); 
-- THÊM DANH MỤC 
INSERT INTO Categories
VALUES(NULL,'Điện tử'),
	(NULL,'Thời trang'); 
-- THÊM SẢN PHẨM 
INSERT INTO Products
VALUES(1,'iPhone 15',25000000, 10,1),
(2,'Samsung S23',20000000, 5 ,1),
(3,'Áo sơ mi nam',500000 , 50,2),
(4,'Giày thể thao',1200000, 20,2); 

-- CẬP NHẬT SẢN PHẨM 
UPDATE Products 
SET price = 26000000 -- CẬP NHẬT GIÁ SẢN PHẨM 
WHERE product_id =1 ; 

UPDATE Products
SET stock = stock+10 
WHERE category_id = 1 ; 


SET SQL_SAFE_UPDATES = 0; -- XÓA SAFE UPDATE MODE CỦA HỆ THỐNG 
DELETE FROM  Products WHERE  product_id = 4 ; -- XÓA SẢN PHẨM 
DELETE FROM  Products WHERE  price < 100000; 
-- HIỂN THỊ SẢN PHẨM 
SELECT * FROM Products; -- LẤY TẤT CẢ SẢN PHẨM 
SELECT *  FROM Products WHERE stock>15; 
SELECT *  FROM Products WHERE  price>1000000 AND price<25000000; 
SELECT *  FROM Products WHERE  product_name != 'iPhone 15' AND stock>0 ; 
SELECT *  FROM Products WHERE  category_id = 1 AND price> 500000; 





    


