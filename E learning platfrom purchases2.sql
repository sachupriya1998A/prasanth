CREATE DATABASE e_learning_platform;
USE e_learning_platform;
CREATE TABLE learners (
    learner_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    country VARCHAR(50));
    CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    category VARCHAR(50),
    unit_price DECIMAL(10,2));
    CREATE TABLE purchases (
    purchase_id INT PRIMARY KEY,
    learner_id INT,
    course_id INT,
    quantity INT,
    purchase_date DATE,
    FOREIGN KEY (learner_id) REFERENCES learners(learner_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);
INSERT INTO learners
(learner_id, full_name, country)
VALUES
(1, 'Arun', 'India'),
(2, 'Priya', 'India'),
(3, 'Rahul', 'USA'),
(4, 'Meena', 'UK'),
(5, 'Kumar', 'India');
SELECT * FROM learners;
INSERT INTO courses
(course_id, course_name, category, unit_price)
VALUES
(101, 'Python Basics', 'Beginner', 5000),
(102, 'SQL Masterclass', 'Intermediate', 8000),
(103, 'Power BI', 'Analytics', 12000),
(104, 'Excel Basics', 'Beginner', 4000),
(105, 'Data Analytics', 'Advanced', 15000);
select* from courses;
INSERT INTO purchases
(purchase_id, learner_id, course_id, quantity, purchase_date)
VALUES
(1, 1, 101, 2, '2026-01-10'),
(2, 2, 102, 1, '2026-01-12'),
(3, 3, 103, 1, '2026-01-15'),
(4, 1, 104, 2, '2026-01-18'),
(5, 4, 105, 1, '2026-01-20'),
(6, 5, 102, 2, '2026-01-22'),
(7, 2, 103, 1, '2026-01-25'),
(8, 3, 101, 1, '2026-01-28');
SELECT * FROM purchases;
SELECT
    l.full_name AS Learner_Name,
    c.course_name AS Course_Name,
    c.category AS Category,
    p.quantity AS Quantity,
    FORMAT(c.unit_price * p.quantity, 2) AS Total_Amount,
    p.purchase_date AS Purchase_Date
FROM learners l
INNER JOIN purchases p
    ON l.learner_id = p.learner_id
INNER JOIN courses c
    ON p.course_id = c.course_id
ORDER BY c.unit_price * p.quantity DESC;
UPDATE purchases
SET course_id = 101
WHERE purchase_id = 5;
SELECT * FROM purchases;
SELECT
    l.full_name AS Learner_Name,
    c.course_name AS Course_Name,
    c.category AS Category,
    p.quantity AS Quantity,
    FORMAT(c.unit_price * p.quantity, 2) AS Total_Amount,
    p.purchase_date AS Purchase_Date
FROM learners l
RIGHT JOIN purchases p
    ON l.learner_id = p.learner_id
RIGHT JOIN courses c
    ON p.course_id = c.course_id
ORDER BY c.unit_price * p.quantity DESC;
SELECT
    l.learner_id,
    l.full_name AS Learner_Name,
    l.country AS Country,
    FORMAT(COALESCE(SUM(c.unit_price * p.quantity), 0), 2) AS Total_Spending
FROM learners l
LEFT JOIN purchases p
    ON l.learner_id = p.learner_id
LEFT JOIN courses c
    ON p.course_id = c.course_id
GROUP BY
    l.learner_id, l.full_name, l.country
ORDER BY SUM(c.unit_price * p.quantity) DESC;
SELECT
    c.course_id,
    c.course_name AS Course_Name,
    SUM(p.quantity) AS Total_Quantity_Purchased
FROM courses c
INNER JOIN purchases p
    ON c.course_id = p.course_id
GROUP BY c.course_id, c.course_name
ORDER BY Total_Quantity_Purchased DESC
LIMIT 3;
SELECT
    c.category AS Category,
    FORMAT(SUM(c.unit_price * p.quantity), 2) AS Total_Revenue,
    COUNT(DISTINCT p.learner_id) AS Unique_Learners
FROM courses c
INNER JOIN purchases p
    ON c.course_id = p.course_id
GROUP BY c.category
ORDER BY SUM(c.unit_price * p.quantity) DESC;
SELECT
    l.learner_id,
    l.full_name AS Learner_Name,
    COUNT(DISTINCT c.category) AS Category_Count
FROM learners l
INNER JOIN purchases p
    ON l.learner_id = p.learner_id
INNER JOIN courses c
    ON p.course_id = c.course_id
GROUP BY l.learner_id, l.full_name
HAVING COUNT(DISTINCT c.category) > 1;
SELECT
    c.course_id,
    c.course_name AS Course_Name
FROM courses c
LEFT JOIN purchases p
    ON c.course_id = p.course_id
WHERE p.purchase_id IS NULL;
WITH learner_spending AS (
    SELECT
        l.learner_id,
        l.full_name,
        COALESCE(SUM(c.unit_price * p.quantity), 0) AS total_spending
    FROM learners l
    LEFT JOIN purchases p
        ON l.learner_id = p.learner_id
    LEFT JOIN courses c
        ON p.course_id = c.course_id
    GROUP BY l.learner_id, l.full_name
)
SELECT
    learner_id,
    full_name AS Learner_Name,
    FORMAT(total_spending, 2) AS Total_Spending
FROM learner_spending
WHERE total_spending > (
    SELECT AVG(total_spending)
    FROM learner_spending
);
SELECT
    course_id,
    course_name AS Course_Name,
    category AS Category,
    unit_price AS Course_Price
FROM courses
WHERE unit_price > ANY (
    SELECT unit_price
    FROM courses
    WHERE category = 'Beginner'
);
WITH learner_spending AS (
    SELECT
        l.learner_id,
        l.full_name,
        l.country,
        COALESCE(SUM(c.unit_price * p.quantity), 0) AS total_spending
    FROM learners l
    LEFT JOIN purchases p
        ON l.learner_id = p.learner_id
    LEFT JOIN courses c
        ON p.course_id = c.course_id
    GROUP BY l.learner_id, l.full_name, l.country
)
SELECT
    ls.learner_id,
    ls.full_name AS Learner_Name,
    ls.country AS Country,
    FORMAT(ls.total_spending, 2) AS Total_Spending
FROM learner_spending ls
WHERE ls.total_spending > (
    SELECT AVG(ls2.total_spending)
    FROM learner_spending ls2
    WHERE ls2.country = ls.country
);
WITH learner_spending AS (
    SELECT
        l.learner_id,
        l.full_name,
        SUM(c.unit_price * p.quantity) AS total_spending
    FROM learners l
    INNER JOIN purchases p
        ON l.learner_id = p.learner_id
    INNER JOIN courses c
        ON p.course_id = c.course_id
    GROUP BY l.learner_id, l.full_name
)
SELECT
    learner_id,
    full_name AS Learner_Name,
    FORMAT(total_spending, 2) AS Total_Spending
FROM learner_spending
WHERE total_spending > 10000;
SELECT
    l.learner_id,
    l.full_name AS Learner_Name,
    FORMAT(SUM(c.unit_price * p.quantity), 2) AS Total_Spending,
    CASE
        WHEN SUM(c.unit_price * p.quantity) > 15000
            THEN 'High Value'
        WHEN SUM(c.unit_price * p.quantity) >= 8000
            THEN 'Medium Value'
        ELSE 'Low Value'
    END AS Spending_Category
FROM learners l
INNER JOIN purchases p
    ON l.learner_id = p.learner_id
INNER JOIN courses c
    ON p.course_id = c.course_id
GROUP BY l.learner_id, l.full_name;
SELECT
    c.course_id,
    c.course_name AS Course_Name,
    COALESCE(COUNT(p.purchase_id), 0) AS Purchase_Count
FROM courses c
LEFT JOIN purchases p
    ON c.course_id = p.course_id
GROUP BY c.course_id, c.course_name
ORDER BY c.course_id;
CREATE VIEW category_performance_view AS
SELECT
    c.category AS Category,
    SUM(c.unit_price * p.quantity) AS Total_Revenue,
    COUNT(p.purchase_id) AS Number_of_Purchases,
    ROUND(
        SUM(c.unit_price * p.quantity) / COUNT(p.purchase_id),
        2
    ) AS Average_Revenue_Per_Purchase
FROM courses c
INNER JOIN purchases p
    ON c.course_id = p.course_id
GROUP BY c.category;
SELECT * FROM category_performance_view;
