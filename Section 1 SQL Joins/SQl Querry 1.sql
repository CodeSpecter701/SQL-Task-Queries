create database TNT


------Exercise 1: List All Clothing Items-----

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(30),
    last_name VARCHAR(30),
    favorite_color VARCHAR(20)
);

CREATE TABLE clothing (
    clothing_id INT PRIMARY KEY,
    name VARCHAR(100),
    color VARCHAR(30)
);

CREATE TABLE purchases (
    purchase_id INT PRIMARY KEY,
    customer_id INT,
    clothing_id INT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (clothing_id) REFERENCES clothing(clothing_id)
);


INSERT INTO customers (customer_id, first_name, last_name, favorite_color)
VALUES
(1, 'Noah', 'Adams', 'Yellow'),
(2, 'Sophia', 'Martinez', 'Purple'),
(3, 'Liam', 'Khan', 'Gray'),
(4, 'Olivia', 'Patel', 'Pink'),
(5, 'James', 'Nguyen', 'Orange');


INSERT INTO clothing (clothing_id, name, color)
VALUES
(1, 'Hoodie', 'Yellow'),
(2, 'Skirt', 'Purple'),
(3, 'Blazer', 'Gray'),
(4, 'Scarf', 'Pink'),
(5, 'Sneakers', 'Orange'),
(6, 'Gloves', 'Blue'),
(7, 'Jumpsuit', 'White');


INSERT INTO purchases (purchase_id, customer_id, clothing_id)
VALUES
(1, 1, 1),  
(2, 2, 2),  
(3, 3, 3),  
(4, 4, 4),  
(5, 5, 5),  
(6, 1, 6),  
(7, 2, 7); 


SELECT 
    cth.name AS clothes,
    cth.color AS color,
    cust.last_name,
    cust.first_name
FROM purchases p
JOIN customers cust ON p.customer_id = cust.customer_id
JOIN clothing cth ON p.clothing_id = cth.clothing_id
WHERE cth.color = cust.favorite_color
ORDER BY cth.color ASC;



--------Exercise 2: Get All Non-Buying Customers-------


SELECT 
    c.first_name,
    c.last_name,
    c.favorite_color
FROM customers c
LEFT JOIN purchases p 
    ON c.customer_id = p.customer_id
WHERE p.customer_id IS NULL;


DELETE FROM purchases WHERE customer_id = 5;


SELECT 
    c.first_name,
    c.last_name,
    c.favorite_color
FROM customers c
LEFT JOIN purchases p 
    ON c.customer_id = p.customer_id
WHERE p.customer_id IS NULL;



--------Exercise 3: Select All Main Categories and Their Subcategories------

---for this queery it gives error so we have to create seprate table to run this---
CREATE TABLE categories (
    category_id INT PRIMARY KEY,
    name VARCHAR(50),
    parent_id INT
);

INSERT INTO categories (category_id, name, parent_id)
VALUES
(1, 'Clothing', NULL),
(2, 'Men', 1),
(3, 'Women', 1),
(4, 'Accessories', NULL),
(5, 'Hats', 4),
(6, 'Scarves', 4);



SELECT 
    main.name AS category,
    sub.name AS subcategory
FROM categories AS main
LEFT JOIN categories AS sub
    ON main.category_id = sub.parent_id
WHERE main.parent_id IS NULL;





