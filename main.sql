CREATE TABLE employees (
  id INT PRIMARY KEY,
  name VARCHAR(255),
  manager_id INT,
  salary DECIMAL(10, 2)
);

INSERT INTO employees (id, name, manager_id, salary)
VALUES
(1, 'John', NULL, 5000.00),
(2, 'Jane', 1, 4000.00),
(3, 'Bob', 1, 4500.00),
(4, 'Alice', 2, 3500.00),
(5, 'Mike', 3, 3000.00),
(6, 'Emily', 2, 3200.00),
(7, 'Tom', 4, 2800.00),
(8, 'Linda', 5, 2500.00),
(9, 'David', 6, 2200.00),
(10, 'Sarah', 7, 2000.00);

SELECT e1.name AS employee, e2.name AS manager
FROM employees e1
JOIN employees e2 ON e1.manager_id = e2.id;

SELECT e1.name, e2.name AS manager, e3.name AS manager_of_manager
FROM employees e1
JOIN employees e2 ON e1.manager_id = e2.id
JOIN employees e3 ON e2.manager_id = e3.id;

SELECT e1.name, e2.name AS manager, e3.name AS manager_of_manager, e4.name AS manager_of_manager_of_manager
FROM employees e1
JOIN employees e2 ON e1.manager_id = e2.id
JOIN employees e3 ON e2.manager_id = e3.id
JOIN employees e4 ON e3.manager_id = e4.id;

SELECT e1.name, e2.name AS manager, e3.name AS manager_of_manager, e4.name AS manager_of_manager_of_manager, e5.name AS manager_of_manager_of_manager_of_manager
FROM employees e1
JOIN employees e2 ON e1.manager_id = e2.id
JOIN employees e3 ON e2.manager_id = e3.id
JOIN employees e4 ON e3.manager_id = e4.id
JOIN employees e5 ON e4.manager_id = e5.id;

SELECT e1.name, e2.name AS manager, e3.name AS manager_of_manager, e4.name AS manager_of_manager_of_manager, e5.name AS manager_of_manager_of_manager_of_manager, e6.name AS manager_of_manager_of_manager_of_manager_of_manager
FROM employees e1
JOIN employees e2 ON e1.manager_id = e2.id
JOIN employees e3 ON e2.manager_id = e3.id
JOIN employees e4 ON e3.manager_id = e4.id
JOIN employees e5 ON e4.manager_id = e5.id
JOIN employees e6 ON e5.manager_id = e6.id;

SELECT e1.name, e2.name AS manager, e3.name AS manager_of_manager, e4.name AS manager_of_manager_of_manager, e5.name AS manager_of_manager_of_manager_of_manager, e6.name AS manager_of_manager_of_manager_of_manager_of_manager, e7.name AS manager_of_manager_of_manager_of_manager_of_manager_of_manager
FROM employees e1
JOIN employees e2 ON e1.manager_id = e2.id
JOIN employees e3 ON e2.manager_id = e3.id
JOIN employees e4 ON e3.manager_id = e4.id
JOIN employees e5 ON e4.manager_id = e5.id
JOIN employees e6 ON e5.manager_id = e6.id
JOIN employees e7 ON e6.manager_id = e7.id;