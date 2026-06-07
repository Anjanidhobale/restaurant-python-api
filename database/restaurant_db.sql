CREATE DATABASE IF NOT EXISTS restaurant_db;
USE restaurant_db;

CREATE TABLE menus (
  id INT PRIMARY KEY,
  name VARCHAR(100)
);

CREATE TABLE categories (
  id INT PRIMARY KEY,
  name VARCHAR(100),
  menu_id INT,
  FOREIGN KEY (menu_id) REFERENCES menus(id)
);

CREATE TABLE menu_items (
  id INT PRIMARY KEY,
  name VARCHAR(100),
  cat_id INT,
  menu_id INT,
  size VARCHAR(50),
  price VARCHAR(50),
  FOREIGN KEY (cat_id) REFERENCES categories(id),
  FOREIGN KEY (menu_id) REFERENCES menus(id)
);

CREATE TABLE order_history (
  id INT PRIMARY KEY,
  order_date DATE,
  order_id INT,
  item_id INT,
  size VARCHAR(20),
  price DECIMAL(10,5),
  qty INT,
  order_status VARCHAR(50),
  total DECIMAL(10,5),
  FOREIGN KEY (item_id) REFERENCES menu_items(id)
);

CREATE TABLE payments (
  id INT PRIMARY KEY,
  payment_date DATE,
  payment_id INT UNIQUE,
  order_id INT,
  amount_due DECIMAL(10,5),
  tips DECIMAL(10,5) DEFAULT 0,
  discount DECIMAL(10,5) DEFAULT 0,
  total_paid DECIMAL(10,5),
  payment_type VARCHAR(20),
  payment_status VARCHAR(20)
);

-- MENUS
INSERT INTO menus VALUES (1,'Food'),(2,'Drinks');

-- CATEGORIES
INSERT INTO categories VALUES
(1,'Starters',1),(2,'Soft Drinks',2),
(3,'Mains',1),(4,'Desserts',2),(5,'Hot Drinks',2);

-- MENU ITEMS
INSERT INTO menu_items VALUES
(1,'Item1',1,1,'Small,Large','1.50,2.50'),
(2,'Item2',1,1,NULL,'3'),
(3,'Item3',2,2,NULL,'2.5'),
(4,'Item4',2,2,NULL,'1.5'),
(5,'Item5',2,1,NULL,'1'),
(6,'Item6',3,1,'Small,Large','2.50,3.6'),
(7,'Item7',3,1,NULL,'2.5'),
(8,'Item8',4,2,'Small,Large','3.75,6.5'),
(9,'Item9',4,2,NULL,'1.5'),
(10,'Item10',5,2,NULL,'2');

-- ORDER HISTORY
INSERT INTO order_history VALUES
(1,'2025-10-01',10,2,NULL,2.5,1,'Completed',2.5),
(2,'2025-10-01',10,3,NULL,1.5,2,'Completed',3),
(3,'2025-10-01',10,1,'Small',3.75,1,'Completed',3.75),
(4,'2025-10-01',11,5,NULL,2.75,1,'Completed',2.75),
(5,'2025-10-01',11,6,NULL,1.75,2,'Completed',3.5),
(6,'2025-10-01',11,2,NULL,2.5,1,'Completed',2.5),
(7,'2025-10-01',11,3,NULL,3.5,1,'Completed',3.5),
(8,'2025-10-01',11,4,NULL,3.75,2,'Completed',7.5),
(9,'2025-10-01',11,5,NULL,1.5,1,'Completed',1.5),
(10,'2025-10-01',12,6,'Large',5.5,2,'Completed',11),
(11,'2025-10-01',12,7,NULL,2.5,1,'Completed',2.5),
(12,'2025-10-01',12,1,'Large',3.5,1,'Completed',3.5),
(13,'2025-10-01',13,1,'Small',2.75,2,'Completed',5.5),
(14,'2025-10-01',13,6,'Small',1.5,1,'Completed',1.5),
(15,'2025-10-01',13,8,'Small',3.5,1,'Completed',3.5),
(16,'2025-10-01',13,1,'Small',2.5,2,'Completed',5),
(17,'2025-10-01',14,6,'Large',2.75,1,'Completed',2.75),
(18,'2025-10-01',14,1,'Large',2.75655,2,'Completed',5.5131),
(19,'2025-10-01',14,8,'Large',2.75,2,'Completed',5.5),
(20,'2025-10-01',14,1,'Large',2.7556,2,'Completed',5.5112),
(21,'2025-10-01',14,4,NULL,5.5,1,'Completed',5.5),
(22,'2025-10-01',14,3,NULL,2.75,2,'Completed',5.5),
(23,'2025-10-01',14,2,NULL,3.5,1,'Completed',3.5),
(24,'2025-10-01',14,6,'Large',3.015,3,'Completed',9.045),
(25,'2025-10-02',15,2,NULL,2.568,2,'Completed',5.136),
(26,'2025-10-03',16,6,'Large',6.586,3,'Completed',19.758),
(27,'2025-10-01',17,10,NULL,2.5,1,'Completed',2.5),
(28,'2025-10-01',17,9,NULL,2.75636,1,'Completed',2.75636),
(29,'2025-10-01',17,7,NULL,5.63982,1,'Completed',5.63982),
(30,'2025-10-05',18,1,'Small',2.5698,2,'Completed',5.1396),
(31,'2025-10-05',18,6,'Small',5.36245,2,'Completed',10.7249),
(32,'2025-10-05',18,8,'Small',5.23569,2,'Completed',10.47138),
(33,'2025-10-01',19,2,NULL,2.75698,1,'Completed',2.75698),
(34,'2025-10-01',19,4,NULL,2.356,1,'Completed',2.356),
(35,'2025-10-01',19,5,NULL,2.457,2,'Completed',4.914),
(36,'2025-10-01',19,7,NULL,2.6359,1,'Completed',2.6359),
(37,'2025-10-01',19,9,NULL,6.523,1,'Completed',6.523),
(38,'2025-10-01',19,10,NULL,8.5412,3,'Completed',25.6236),
(39,'2025-10-01',19,6,'Large',5.683,2,'Completed',11.366),
(41,'2025-10-01',19,2,NULL,6.3564,1,'Completed',6.3564),
(42,'2025-10-01',19,5,NULL,7.235,1,'Completed',7.235),
(43,'2025-10-01',19,7,NULL,2.365,1,'Completed',2.365),
(44,'2025-10-01',20,1,'Large',2.3658,1,'Completed',2.3658),
(45,'2025-10-01',20,3,NULL,2.356,1,'Completed',2.356),
(46,'2025-10-01',20,6,'Large',1.256,1,'Completed',1.256),
(47,'2025-10-01',20,4,NULL,2.635,1,'Completed',2.635),
(48,'2025-10-01',20,5,NULL,5.21,1,'Completed',5.21),
(49,'2025-10-01',20,7,NULL,6.325,2,'Completed',12.65),
(50,'2025-10-01',20,8,'Small',7.2514,1,'Completed',7.2514),
(51,'2025-10-01',20,9,NULL,2.3999,1,'Completed',2.3999),
(52,'2025-10-01',20,4,NULL,2.356,3,'Completed',7.068),
(53,'2025-10-01',20,6,'Small',4.5326,2,'Completed',9.0652);

-- PAYMENTS
INSERT INTO payments VALUES
(1,'2025-10-01',100,10,9.25,0,0,9.25,'Card','Completed'),
(2,'2025-10-01',101,11,21.25,0,0,10,'Cash','Completed'),
(3,'2025-10-01',102,11,21.25,0,0,11.25,'Card','Completed'),
(4,'2025-10-02',103,12,17,3,4,16,'Card','Completed'),
(5,'2025-10-03',104,13,15.5,0,2,13.5,'Card','Completed'),
(6,'2025-10-01',105,14,42.8193,0,0,20,'Cash','Completed'),
(7,'2025-10-01',106,14,42.8193,0,0,22.82,'Card','Completed'),
(8,'2025-10-02',107,15,5.136,0,0,5.14,'Card','Refunded'),
(9,'2025-10-03',108,16,19.758,0,0,10,'Cash','Completed'),
(10,'2025-10-03',109,16,19.758,0,0,9.76,'Card','Completed'),
(11,'2025-10-01',110,17,10.8918,0,0,10.9,'Card','Completed'),
(12,'2025-10-05',111,18,26.33588,2,0,25,'Cash','Completed'),
(13,'2025-10-05',115,18,26.33588,0,0,3.34,'Card','Completed'),
(14,'2025-10-01',116,19,72.13188,0,0,50,'Cash','Completed'),
(15,'2025-10-01',119,19,72.13188,0,0,22.13,'Card','Completed'),
(16,'2025-10-01',120,20,52.2573,0,0,25,'Cash','Completed'),
(17,'2025-10-01',121,20,52.2573,0,0,27.28,'Card','Completed');