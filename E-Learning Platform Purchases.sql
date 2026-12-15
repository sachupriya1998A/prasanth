CREATE DATABASE elearning_db;
USE elearning_db;
CREATE TABLE learners (
    learner_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    country VARCHAR(50)
);
create TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    category VARCHAR(50),
    unit_price DECIMAL(10,2)
);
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
(3, 'John', 'USA'),
(4, 'David', 'UK'),
(5, 'Meena', 'India');
INSERT INTO courses
(course_id, course_name, category, unit_price)
VALUES
(101, 'Excel', 'Data Analytics', 2000.00),
(102, 'Power BI', 'Data Analytics', 3000.00),
(103, 'Python', 'Programming', 4000.00),
(104, 'SQL', 'Programming', 2500.00),
(105, 'Digital Marketing', 'Marketing', 1500.00);
iNSERT INTO purchases
(purchase_id, learner_id, course_id, quantity, purchase_date)
VALUES
(1, 1, 101, 2, '2026-12-01'),
(2, 1, 102, 1, '2026-12-02'),
(3, 2, 103, 1, '2026-12-03'),
(4, 2, 104, 2, '2026-12-04'),
(5, 3, 101, 1, '2026-12-05'),
(6, 4, 105, 3, '2026-12-06'),
(7, 5, 102, 2, '2026-12-07'),
(8, 3, 104, 1, '2026-12-08');
SELECT
    l.full_name,
    c.course_name,
    c.category,
    p.quantity,
    ROUND(p.quantity * c.unit_price, 2) AS total_amount,
    p.purchase_date
FROM learners l
INNER JOIN purchases p
ON l.learner_id = p.learner_id
INNER JOIN courses c
ON p.course_id = c.course_id;


select
    l.full_name,
    l.country,
    ROUND(SUM(p.quantity * c.unit_price), 2) AS total_spending
FROM learners l
INNER JOIN purchases p
ON l.learner_id = p.learner_id
INNER JOIN courses c
ON p.course_id = c.course_id
GROUP BY l.learner_id, l.full_name, l.country
ORDER BY total_spending DESC;
SELECT
    c.course_name,
    SUM(p.quantity) AS total_quantity_sold
FROM courses c
INNER JOIN purchases p
ON c.course_id = p.course_id
GROUP BY c.course_id, c.course_name
ORDER BY total_quantity_sold DESC
LIMIT 3;
SELECT
    c.category,
    ROUND(SUM(p.quantity * c.unit_price), 2) AS total_revenue,
    COUNT(DISTINCT p.learner_id) AS unique_learners
FROM courses c
INNER JOIN purchases p
ON c.course_id = p.course_id
GROUP BY c.category
ORDER BY total_revenue DESC;
SELECT
    l.full_name,
    COUNT(DISTINCT c.category) AS total_categories
FROM learners l
INNER JOIN purchases p
ON l.learner_id = p.learner_id
INNER JOIN courses c
ON p.course_id = c.course_id
GROUP BY l.learner_id, l.full_name
HAVING COUNT(DISTINCT c.category) > 1;
SELECT
    c.course_id,
    c.course_name,
    c.category
FROM courses c
LEFT JOIN purchases p
ON c.course_id = p.course_id
WHERE p.purchase_id IS NULL;