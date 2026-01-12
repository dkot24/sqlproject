INSERT INTO customers (name, email, country) VALUES
('Jan Kowalski', 'jan.kowalski@gmail.com', 'Poland'),
('Anna Nowak', 'anna.nowak@gmail.com', 'Poland'),
('Peter Smith', 'p.smith@yahoo.com', 'UK'),
('Emily Johnson', 'emily.j@gmail.com', 'USA'),
('Carlos Martinez', 'c.martinez@hotmail.com', 'Spain'),
('Sophie Dubois', 'sophie.d@orange.fr', 'France'),
('Lukas Müller', 'lukas.m@gmail.com', 'Germany'),
('Marco Rossi', 'marco.rossi@gmail.com', 'Italy'),
('Olga Ivanova', 'olga.i@mail.ru', 'Russia'),
('Ahmed Hassan', 'ahmed.h@gmail.com', 'Egypt'),
('Yuki Tanaka', 'yuki.t@gmail.com', 'Japan'),
('Lucas Pereira', 'lucas.p@gmail.com', 'Brazil'),
('Marta Zielinska', 'marta.z@gmail.com', 'Poland'),
('David Brown', 'david.b@gmail.com', 'USA'),
('Nina Svensson', 'nina.s@gmail.com', 'Sweden');

INSERT INTO products (name, category, size, price) VALUES
('T-shirt Basic', 'T-Shirts', 'M', 59.99),
('T-shirt Basic', 'T-Shirts', 'L', 59.99),
('T-shirt Premium', 'T-Shirts', 'XL', 79.99),
('Hoodie Classic', 'Hoodies', 'M', 149.99),
('Hoodie Premium', 'Hoodies', 'XL', 179.99),
('Jeans Slim', 'Jeans', '32', 199.99),
('Jeans Regular', 'Jeans', '34', 199.99),
('Jacket Winter', 'Jackets', 'L', 349.99),
('Jacket Spring', 'Jackets', 'M', 279.99),
('Sweatpants', 'Pants', 'L', 129.99),
('Running Shorts', 'Shorts', 'M', 79.99),
('Dress Casual', 'Dresses', 'S', 189.99),
('Skirt Classic', 'Skirts', 'M', 119.99),
('Socks Pack', 'Accessories', 'L', 39.99),
('Cap Sport', 'Accessories', 'One Size', 49.99);

INSERT INTO orders (customer_id, status) VALUES
(1, 'Completed'),
(2, 'Completed'),
(3, 'Pending'),
(4, 'Cancelled'),
(5, 'Completed'),
(6, 'Completed'),
(7, 'Pending'),
(8, 'Completed'),
(9, 'Completed'),
(10, 'Completed'),
(11, 'Pending'),
(12, 'Completed'),
(13, 'Cancelled'),
(14, 'Completed'),
(15, 'Completed');

INSERT INTO ordered_items (order_id, product_id, quantity) VALUES
(1, 1, 2),
(1, 7, 1),
(2, 3, 1),
(2, 13, 3),
(3, 5, 1),
(3, 15, 2),
(4, 10, 1),
(5, 9, 1),
(5, 11, 1),
(6, 6, 1),
(6, 7, 2),
(7, 4, 1),
(8, 8, 1),
(8, 15, 1),
(9, 12, 1),
(10, 2, 2),
(10, 14, 1),
(11, 5, 1),
(12, 1, 3),
(13, 10, 1),
(14, 11, 2),
(15, 9, 1);

INSERT INTO orders (customer_id, status) VALUES
(1, 'Completed'),
(1, 'Completed'),
(3, 'Pending'),
(3, 'Completed'),
(5, 'Completed'),
(5, 'Cancelled'),
(7, 'Completed'),
(7, 'Completed'),
(10, 'Pending'),
(10, 'Completed');

INSERT INTO ordered_items (order_id, product_id, quantity) VALUES
(16, 1, 2),
(16, 5, 1),

(17, 3, 1),
(17, 7, 2),

(18, 2, 1),
(18, 4, 1),

(19, 6, 2),

(20, 1, 1),
(20, 8, 1),

(21, 9, 1),

(22, 10, 1),

(23, 3, 2),
(23, 5, 1),

(24, 7, 1),
(24, 2, 2),

(25, 4, 1);