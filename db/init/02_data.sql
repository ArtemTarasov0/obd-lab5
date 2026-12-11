SET NAMES utf8mb4;
USE TechShop;
INSERT INTO categories (name) VALUES
('Смартфони'), ('Ноутбуки'), ('Аксесуари'), ('Телевіри'), ('Планшети'),
('Навушники'), ('Смарт-годинники'), ('Комплектуючі'), ('Монітори'), ('Мережеве обладнання');
INSERT INTO products (category_id, name, price, stock_quantity) VALUES
(1, 'iPhone 15 Pro', 45000.00, 10),
(1, 'Samsung Galaxy S24', 40000.00, 15),
(2, 'MacBook Air M2', 50000.00, 5),
(3, 'Чохол для iPhone 15', 500.00, 50),
(1, 'Google Pixel 8', 35000.00, 20),
(2, 'ASUS ROG Strix', 65000.00, 8),
(3, 'Зарядний пристрій 30W', 800.00, 100),
(5, 'Apple iPad Air', 25000.00, 12),
(6, 'Sony WH-1000XM5', 15000.00, 15),
(7, 'Apple Watch Series 9', 18000.00, 25),
(9, 'LG UltraGear 27', 12000.00, 10),
(10, 'Маршрутизатор TP-Link', 1500.00, 30);
INSERT INTO customers (full_name, email, phone) VALUES
('Іван Петренко', 'ivan@example.com', '+380501234567'),
('Марія Савченко', 'maria@example.com', '+380671234567'),
('Олексій Коваленко', 'oleksiy@example.com', '+380501111111'),
('Олена Петренко', 'olena@example.com', '+380672222222'),
('Андрій Шевченко', 'andriy@example.com', '+380633333333'),
('Анна Бойко', 'anna@example.com', '+380994444444'),
('Максим Мельник', 'maksym@example.com', '+380975555555'),
('Вікторія Коваль', 'viktoria@example.com', '+380666666666'),
('Дмитро Кравченко', 'dmytro@example.com', '+380937777777'),
('Юлія Савченко', 'yulia@example.com', '+380508888888');
INSERT INTO orders (customer_id, status) VALUES
(1, 'виконано'), (2, 'нове'), (3, 'в обробці'), (4, 'відправлено'), (5, 'нове'),
(6, 'виконано'), (7, 'скасовано'), (8, 'в обробці'), (9, 'нове'), (10, 'відправлено');
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(1, 1, 1, 45000.00), (1, 4, 2, 500.00), (2, 3, 1, 50000.00), (3, 5, 1, 35000.00),
(4, 6, 1, 65000.00), (5, 7, 2, 800.00), (6, 8, 1, 25000.00), (7, 9, 1, 15000.00),
(8, 10, 1, 18000.00), (9, 11, 2, 12000.00), (10, 12, 1, 1500.00);