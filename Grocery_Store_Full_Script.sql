CREATE DATABASE Grocery_Store;

USE Grocery_Store;
GO

   /*
   =========================
   1. CREATE ALL 11 TABLES
   ========================= 
   */

CREATE TABLE CUSTOMERS (
    CUSTOMER_ID INT IDENTITY(1,1) PRIMARY KEY,
    CUSTOMER_NAME VARCHAR(100) NOT NULL,
    EMAIL VARCHAR(100) UNIQUE,
    PHONE VARCHAR(15),
    CITY VARCHAR(50),
    CUSTOMER_TYPE VARCHAR(20) DEFAULT 'REGULAR'
        CHECK (CUSTOMER_TYPE IN ('REGULAR','PREMIUM','WHOLESALE')),
    CREATED_DATE DATE DEFAULT GETDATE()
);

CREATE TABLE CATEGORIES (
    CATEGORY_ID INT IDENTITY(1,1) PRIMARY KEY,
    CATEGORY_NAME VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE PRODUCTS (
    PRODUCT_ID INT IDENTITY(1,1) PRIMARY KEY,
    PRODUCT_NAME VARCHAR(100) NOT NULL,
    CATEGORY_ID INT FOREIGN KEY REFERENCES CATEGORIES(CATEGORY_ID),
    UNIT_PRICE DECIMAL(10,2) NOT NULL CHECK (UNIT_PRICE > 0),
    STOCK_QTY INT NOT NULL DEFAULT 0 CHECK (STOCK_QTY >= 0)
);

CREATE TABLE ORDERS (
    ORDER_ID INT IDENTITY(1,1) PRIMARY KEY,
    CUSTOMER_ID INT FOREIGN KEY REFERENCES CUSTOMERS(CUSTOMER_ID),
    ORDER_DATE DATETIME2 DEFAULT SYSDATETIME(),
    STATUS VARCHAR(20) DEFAULT 'COMPLETED'
        CHECK (STATUS IN ('PENDING','COMPLETED','CANCELLED'))
);

CREATE TABLE ORDER_ITEMS (
    ORDER_ITEM_ID INT IDENTITY(1,1) PRIMARY KEY,
    ORDER_ID INT FOREIGN KEY REFERENCES ORDERS(ORDER_ID),
    PRODUCT_ID INT FOREIGN KEY REFERENCES PRODUCTS(PRODUCT_ID),
    QUANTITY INT NOT NULL CHECK (QUANTITY > 0),
    DISCOUNT_PCT DECIMAL(5,2) DEFAULT 0.00
        CHECK (DISCOUNT_PCT BETWEEN 0 AND 100)
);

CREATE TABLE SUPPLIERS (
    SUPPLIER_ID INT IDENTITY(1,1) PRIMARY KEY,
    SUPPLIER_NAME VARCHAR(100) NOT NULL,
    EMAIL VARCHAR(100) UNIQUE,
    PHONE VARCHAR(15),
    CITY VARCHAR(50),
    SUPPLIER_STATUS VARCHAR(20) DEFAULT 'ACTIVE'
);

CREATE TABLE PRODUCT_SUPPLIERS (
    PRODUCT_ID INT NOT NULL,
    SUPPLIER_ID INT NOT NULL,
    SUPPLIER_PRICE DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (PRODUCT_ID,SUPPLIER_ID),
    FOREIGN KEY (PRODUCT_ID) REFERENCES PRODUCTS(PRODUCT_ID),
    FOREIGN KEY (SUPPLIER_ID) REFERENCES SUPPLIERS(SUPPLIER_ID),
    CHECK (SUPPLIER_PRICE >= 0)
);

CREATE TABLE PURCHASES (
    PURCHASE_ID INT IDENTITY(1,1) PRIMARY KEY,
    SUPPLIER_ID INT NOT NULL,
    PURCHASE_DATE DATE DEFAULT GETDATE(),
    TOTAL_AMOUNT DECIMAL(12,2) NOT NULL,
    PURCHASE_STATUS VARCHAR(20) DEFAULT 'RECEIVED',
    FOREIGN KEY (SUPPLIER_ID) REFERENCES SUPPLIERS(SUPPLIER_ID),
    CHECK (TOTAL_AMOUNT >= 0),
    CHECK (PURCHASE_STATUS IN ('PENDING','RECEIVED','CANCELLED'))
);

CREATE TABLE PURCHASE_ITEMS (
    PURCHASE_ITEM_ID INT IDENTITY(1,1) PRIMARY KEY,
    PURCHASE_ID INT NOT NULL,
    PRODUCT_ID INT NOT NULL,
    QUANTITY INT NOT NULL,
    UNIT_COST DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (PURCHASE_ID) REFERENCES PURCHASES(PURCHASE_ID),
    FOREIGN KEY (PRODUCT_ID) REFERENCES PRODUCTS(PRODUCT_ID),
    CHECK (QUANTITY > 0),
    CHECK (UNIT_COST >= 0)
);

CREATE TABLE PAYMENTS (
    PAYMENT_ID INT IDENTITY(1,1) PRIMARY KEY,
    ORDER_ID INT NOT NULL,
    PAYMENT_DATE DATETIME2 DEFAULT SYSDATETIME(),
    PAYMENT_METHOD VARCHAR(20),
    PAYMENT_AMOUNT DECIMAL(12,2) NOT NULL,
    PAYMENT_STATUS VARCHAR(20) DEFAULT 'SUCCESS',
    FOREIGN KEY (ORDER_ID) REFERENCES ORDERS(ORDER_ID),
    CHECK (PAYMENT_AMOUNT >= 0),
    CHECK (PAYMENT_METHOD IN ('CASH','CARD','UPI','ONLINE')),
    CHECK (PAYMENT_STATUS IN ('SUCCESS','PENDING','FAILED'))
);

CREATE TABLE STOCK_TRANSACTIONS (
    TRANSACTION_ID INT IDENTITY(1,1) PRIMARY KEY,
    PRODUCT_ID INT NOT NULL,
    TRANSACTION_TYPE VARCHAR(20) NOT NULL,
    QUANTITY INT NOT NULL,
    TRANSACTION_DATE DATETIME2 DEFAULT SYSDATETIME(),
    REFERENCE_NOTE VARCHAR(200),
    FOREIGN KEY (PRODUCT_ID) REFERENCES PRODUCTS(PRODUCT_ID),
    CHECK (QUANTITY > 0),
    CHECK (TRANSACTION_TYPE IN ('IN','OUT','ADJUSTMENT'))
);
GO



   /* 
   =========================================================
     INSERT SAMPLE DATA 
   ========================================================= 
   */

-- 1. CATEGORIES (8 rows)
INSERT INTO CATEGORIES (CATEGORY_NAME)
VALUES
('Dairy & Eggs'),('Fruits & Vegetables'),('Grains & Pulses'),
('Beverages'),('Snacks'),('Bakery'),('Personal Care'),('Household');

-- 2. CUSTOMERS (20 rows)
INSERT INTO CUSTOMERS
(CUSTOMER_NAME,EMAIL,PHONE,CITY,CUSTOMER_TYPE,CREATED_DATE)
VALUES
('Aarav Sharma','aarav.s@example.com','9876543210','Kolkata','PREMIUM','2026-01-15'),
('Priya Patel','priya.p@example.com','9876543211','Mumbai','REGULAR','2026-02-10'),
('Rohan Verma','rohan.v@example.com','9876543212','Kolkata','WHOLESALE','2026-03-05'),
('Sneha Nair','sneha.n@example.com','9876543213','Bengaluru','PREMIUM','2026-04-20'),
('Vikram Das','vikram.d@example.com','9876543214','Delhi','REGULAR','2026-06-12'),
('Karan Mehta','karan@gmail.com','9876543220','Kolkata','REGULAR','2026-05-10'),
('Neha Gupta','neha@gmail.com','9876543221','Mumbai','PREMIUM','2026-05-15'),
('Aditya Roy','aditya@gmail.com','9876543222','Delhi','REGULAR','2026-06-01'),
('Pooja Singh','pooja@gmail.com','9876543223','Bengaluru','WHOLESALE','2026-06-10'),
('Rahul Das','rahul.das@gmail.com','9876543224','Kolkata','PREMIUM','2026-06-15'),
('Isha Kapoor','isha@gmail.com','9876543225','Mumbai','REGULAR','2026-07-01'),
('Arjun Mehta','arjun@gmail.com','9876543226','Delhi','WHOLESALE','2026-07-10'),
('Simran Kaur','simran@gmail.com','9876543227','Kolkata','REGULAR','2026-07-15'),
('Dev Patel','dev@gmail.com','9876543228','Ahmedabad','PREMIUM','2026-08-01'),
('Anjali Roy','anjali@gmail.com','9876543229','Bengaluru','REGULAR','2026-08-10'),
('Mohit Jain','mohit@gmail.com','9876543230','Mumbai','WHOLESALE','2026-08-15'),
('Riya Sharma','riya.sharma@gmail.com','9876543231','Delhi','PREMIUM','2026-09-01'),
('Sahil Khan','sahil@gmail.com','9876543232','Kolkata','REGULAR','2026-09-10'),
('Tanya Bose','tanya@gmail.com','9876543233','Pune','REGULAR','2026-09-15'),
('Nikhil Das','nikhil@gmail.com','9876543234','Kolkata','WHOLESALE','2026-10-01');

-- 3. SUPPLIERS (8 rows)
INSERT INTO SUPPLIERS (SUPPLIER_NAME,EMAIL,PHONE,CITY)
VALUES
('Fresh Dairy Distributors','freshdairy@gmail.com','9810000001','Kolkata'),
('Bengal Food Suppliers','bengalfood@gmail.com','9810000002','Kolkata'),
('Green Farm Traders','greenfarm@gmail.com','9810000003','Howrah'),
('Premium Grocery Wholesale','premium@gmail.com','9810000004','Delhi'),
('Daily Essentials Ltd','dailyessentials@gmail.com','9810000005','Mumbai'),
('Eastern Foods','eastern@gmail.com','9810000010','Kolkata'),
('Fresh Basket Ltd','freshbasket@gmail.com','9810000011','Mumbai'),
('National Grocery','national@gmail.com','9810000012','Delhi');

-- 4. PRODUCTS (25 rows)
INSERT INTO PRODUCTS (PRODUCT_NAME,CATEGORY_ID,UNIT_PRICE,STOCK_QTY)
SELECT V.PRODUCT_NAME,C.CATEGORY_ID,V.UNIT_PRICE,V.STOCK_QTY
FROM (VALUES
('Organic Milk 1L','Dairy & Eggs',65.00,40),
('Farm Fresh Eggs (12 pcs)','Dairy & Eggs',90.00,25),
('Alphonso Mangoes (1 kg)','Fruits & Vegetables',250.00,15),
('Basmati Rice (5 kg)','Grains & Pulses',550.00,30),
('Toor Dal (1 kg)','Grains & Pulses',160.00,50),
('Green Tea Bags (25 pcs)','Beverages',180.00,10),
('Roasted Almonds (250g)','Snacks',320.00,8),
('Dark Chocolate Bar','Snacks',120.00,0),
('Whole Wheat Bread','Bakery',45.00,50),
('Croissant','Bakery',80.00,25),
('Peanut Butter','Snacks',210.00,30),
('Oats 1kg','Grains & Pulses',180.00,40),
('Corn Flakes','Grains & Pulses',160.00,35),
('Cooking Oil 1L','Grains & Pulses',140.00,60),
('Orange Soda','Beverages',55.00,45),
('Apple Juice','Beverages',95.00,30),
('Dishwash Liquid','Household',110.00,25),
('Floor Cleaner','Household',150.00,20),
('Toothpaste','Personal Care',85.00,40),
('Hand Wash','Personal Care',75.00,35),
('Bath Soap','Personal Care',40.00,60),
('Potato Chips Large','Snacks',50.00,70),
('Cashew Nuts 250g','Snacks',280.00,15),
('Brown Sugar 1kg','Grains & Pulses',90.00,50),
('Fresh Paneer 200g','Dairy & Eggs',95.00,30)
) V(PRODUCT_NAME,CATEGORY_NAME,UNIT_PRICE,STOCK_QTY)
JOIN CATEGORIES C ON C.CATEGORY_NAME=V.CATEGORY_NAME;

-- 5. ORDERS (21 rows)
INSERT INTO ORDERS (CUSTOMER_ID,ORDER_DATE,STATUS)
SELECT C.CUSTOMER_ID,V.ORDER_DATE,V.STATUS
FROM (VALUES
('aarav.s@example.com','2026-11-01T10:15:00','COMPLETED'),
('aarav.s@example.com','2026-11-18T18:30:00','COMPLETED'),
('priya.p@example.com','2026-11-20T12:00:00','COMPLETED'),
('rohan.v@example.com','2026-11-25T09:45:00','COMPLETED'),
('rohan.v@example.com','2026-12-02T16:20:00','CANCELLED'),
('sneha.n@example.com','2026-12-05T14:10:00','COMPLETED'),
('karan@gmail.com','2026-12-13T10:00:00','COMPLETED'),
('neha@gmail.com','2026-12-13T12:00:00','COMPLETED'),
('aditya@gmail.com','2026-12-14T11:30:00','COMPLETED'),
('pooja@gmail.com','2026-12-14T15:00:00','PENDING'),
('rahul.das@gmail.com','2026-12-15T09:00:00','COMPLETED'),
('isha@gmail.com','2026-12-15T14:00:00','CANCELLED'),
('arjun@gmail.com','2026-12-16T10:30:00','COMPLETED'),
('simran@gmail.com','2026-12-16T16:00:00','COMPLETED'),
('dev@gmail.com','2026-12-17T11:00:00','PENDING'),
('anjali@gmail.com','2026-12-17T13:00:00','COMPLETED'),
('mohit@gmail.com','2026-12-18T10:00:00','COMPLETED'),
('riya.sharma@gmail.com','2026-12-18T17:00:00','COMPLETED'),
('sahil@gmail.com','2026-12-19T09:30:00','CANCELLED'),
('tanya@gmail.com','2026-12-19T14:30:00','COMPLETED'),
('nikhil@gmail.com','2026-12-20T12:00:00','COMPLETED')
) V(EMAIL,ORDER_DATE,STATUS)
JOIN CUSTOMERS C ON C.EMAIL=V.EMAIL;

-- 6. ORDER_ITEMS (38 rows)
INSERT INTO ORDER_ITEMS (ORDER_ID,PRODUCT_ID,QUANTITY,DISCOUNT_PCT)
SELECT O.ORDER_ID,P.PRODUCT_ID,V.QUANTITY,V.DISCOUNT_PCT
FROM (VALUES
('aarav.s@example.com','2026-11-01T10:15:00','Organic Milk 1L',2,0.00),
('aarav.s@example.com','2026-11-01T10:15:00','Basmati Rice (5 kg)',1,10.00),
('aarav.s@example.com','2026-11-18T18:30:00','Alphonso Mangoes (1 kg)',3,5.00),
('aarav.s@example.com','2026-11-18T18:30:00','Roasted Almonds (250g)',2,0.00),
('priya.p@example.com','2026-11-20T12:00:00','Farm Fresh Eggs (12 pcs)',2,0.00),
('priya.p@example.com','2026-11-20T12:00:00','Toor Dal (1 kg)',3,0.00),
('rohan.v@example.com','2026-11-25T09:45:00','Basmati Rice (5 kg)',10,15.00),
('rohan.v@example.com','2026-11-25T09:45:00','Toor Dal (1 kg)',10,10.00),
('rohan.v@example.com','2026-12-02T16:20:00','Green Tea Bags (25 pcs)',5,0.00),
('sneha.n@example.com','2026-12-05T14:10:00','Organic Milk 1L',4,0.00),
('sneha.n@example.com','2026-12-05T14:10:00','Green Tea Bags (25 pcs)',2,5.00),
('karan@gmail.com','2026-12-13T10:00:00','Organic Milk 1L',3,0),
('karan@gmail.com','2026-12-13T10:00:00','Whole Wheat Bread',2,5),
('neha@gmail.com','2026-12-13T12:00:00','Alphonso Mangoes (1 kg)',2,10),
('neha@gmail.com','2026-12-13T12:00:00','Cashew Nuts 250g',1,0),
('aditya@gmail.com','2026-12-14T11:30:00','Basmati Rice (5 kg)',2,5),
('aditya@gmail.com','2026-12-14T11:30:00','Toor Dal (1 kg)',3,0),
('pooja@gmail.com','2026-12-14T15:00:00','Cooking Oil 1L',5,10),
('rahul.das@gmail.com','2026-12-15T09:00:00','Fresh Paneer 200g',4,0),
('rahul.das@gmail.com','2026-12-15T09:00:00','Organic Milk 1L',2,0),
('isha@gmail.com','2026-12-15T14:00:00','Orange Soda',3,0),
('arjun@gmail.com','2026-12-16T10:30:00','Oats 1kg',4,5),
('arjun@gmail.com','2026-12-16T10:30:00','Corn Flakes',2,0),
('simran@gmail.com','2026-12-16T16:00:00','Potato Chips Large',5,0),
('simran@gmail.com','2026-12-16T16:00:00','Dark Chocolate Bar',3,10),
('dev@gmail.com','2026-12-17T11:00:00','Dishwash Liquid',2,0),
('dev@gmail.com','2026-12-17T11:00:00','Floor Cleaner',1,5),
('anjali@gmail.com','2026-12-17T13:00:00','Hand Wash',3,0),
('anjali@gmail.com','2026-12-17T13:00:00','Toothpaste',2,0),
('mohit@gmail.com','2026-12-18T10:00:00','Brown Sugar 1kg',10,10),
('mohit@gmail.com','2026-12-18T10:00:00','Cooking Oil 1L',8,5),
('riya.sharma@gmail.com','2026-12-18T17:00:00','Croissant',4,0),
('riya.sharma@gmail.com','2026-12-18T17:00:00','Peanut Butter',2,5),
('sahil@gmail.com','2026-12-19T09:30:00','Bath Soap',5,0),
('tanya@gmail.com','2026-12-19T14:30:00','Apple Juice',3,0),
('tanya@gmail.com','2026-12-19T14:30:00','Orange Soda',2,0),
('nikhil@gmail.com','2026-12-20T12:00:00','Basmati Rice (5 kg)',5,15),
('nikhil@gmail.com','2026-12-20T12:00:00','Toor Dal (1 kg)',10,10)
) V(EMAIL,ORDER_DATE,PRODUCT_NAME,QUANTITY,DISCOUNT_PCT)
JOIN CUSTOMERS C ON C.EMAIL=V.EMAIL
JOIN ORDERS O ON O.CUSTOMER_ID=C.CUSTOMER_ID AND O.ORDER_DATE=CONVERT(DATETIME2,V.ORDER_DATE)
JOIN PRODUCTS P ON P.PRODUCT_NAME=V.PRODUCT_NAME;

-- 7. PRODUCT_SUPPLIERS (28 unique mappings)
INSERT INTO PRODUCT_SUPPLIERS (PRODUCT_ID,SUPPLIER_ID,SUPPLIER_PRICE)
SELECT P.PRODUCT_ID,S.SUPPLIER_ID,V.SUPPLIER_PRICE
FROM (VALUES
('Organic Milk 1L','Fresh Dairy Distributors',42),
('Farm Fresh Eggs (12 pcs)','Fresh Dairy Distributors',60),
('Alphonso Mangoes (1 kg)','Green Farm Traders',180),
('Basmati Rice (5 kg)','Bengal Food Suppliers',420),
('Toor Dal (1 kg)','Bengal Food Suppliers',110),
('Green Tea Bags (25 pcs)','Premium Grocery Wholesale',120),
('Roasted Almonds (250g)','Daily Essentials Ltd',240),
('Dark Chocolate Bar','Daily Essentials Ltd',80),
('Organic Milk 1L','Green Farm Traders',45),
('Basmati Rice (5 kg)','Premium Grocery Wholesale',430),
('Toor Dal (1 kg)','Premium Grocery Wholesale',115),
('Whole Wheat Bread','Eastern Foods',32),
('Croissant','Eastern Foods',55),
('Peanut Butter','National Grocery',160),
('Oats 1kg','National Grocery',130),
('Corn Flakes','National Grocery',115),
('Cooking Oil 1L','Fresh Basket Ltd',110),
('Orange Soda','Eastern Foods',40),
('Apple Juice','Fresh Basket Ltd',70),
('Dishwash Liquid','National Grocery',80),
('Floor Cleaner','National Grocery',110),
('Toothpaste','Fresh Basket Ltd',60),
('Hand Wash','Fresh Basket Ltd',50),
('Bath Soap','Fresh Basket Ltd',25),
('Potato Chips Large','Eastern Foods',35),
('Cashew Nuts 250g','National Grocery',220),
('Brown Sugar 1kg','National Grocery',65),
('Fresh Paneer 200g','Eastern Foods',70)
) V(PRODUCT_NAME,SUPPLIER_NAME,SUPPLIER_PRICE)
JOIN PRODUCTS P ON P.PRODUCT_NAME=V.PRODUCT_NAME
JOIN SUPPLIERS S ON S.SUPPLIER_NAME=V.SUPPLIER_NAME;

-- 8. PURCHASES (12 rows)
INSERT INTO PURCHASES (SUPPLIER_ID,PURCHASE_DATE,TOTAL_AMOUNT,PURCHASE_STATUS)
SELECT S.SUPPLIER_ID,V.PURCHASE_DATE,V.TOTAL_AMOUNT,V.PURCHASE_STATUS
FROM (VALUES
('Fresh Dairy Distributors','2026-10-20',3900,'RECEIVED'),
('Bengal Food Suppliers','2026-10-25',12000,'RECEIVED'),
('Green Farm Traders','2026-11-05',6800,'RECEIVED'),
('Daily Essentials Ltd','2026-11-15',6000,'RECEIVED'),
('Premium Grocery Wholesale','2026-12-10',5000,'PENDING'),
('Fresh Dairy Distributors','2026-12-01',8000,'RECEIVED'),
('Bengal Food Suppliers','2026-12-03',12000,'RECEIVED'),
('Green Farm Traders','2026-12-05',6500,'RECEIVED'),
('Daily Essentials Ltd','2026-12-08',9000,'RECEIVED'),
('Eastern Foods','2026-12-11',5500,'RECEIVED'),
('Fresh Basket Ltd','2026-12-12',6800,'RECEIVED'),
('National Grocery','2026-12-13',10000,'PENDING')
) V(SUPPLIER_NAME,PURCHASE_DATE,TOTAL_AMOUNT,PURCHASE_STATUS)
JOIN SUPPLIERS S ON S.SUPPLIER_NAME=V.SUPPLIER_NAME;

-- 9. PURCHASE_ITEMS (25 rows)
INSERT INTO PURCHASE_ITEMS (PURCHASE_ID,PRODUCT_ID,QUANTITY,UNIT_COST)
SELECT PU.PURCHASE_ID,P.PRODUCT_ID,V.QUANTITY,V.UNIT_COST
FROM (VALUES
('Fresh Dairy Distributors','2026-10-20','Organic Milk 1L',50,42),
('Fresh Dairy Distributors','2026-10-20','Farm Fresh Eggs (12 pcs)',30,60),
('Bengal Food Suppliers','2026-10-25','Alphonso Mangoes (1 kg)',20,180),
('Bengal Food Suppliers','2026-10-25','Basmati Rice (5 kg)',20,420),
('Green Farm Traders','2026-11-05','Toor Dal (1 kg)',40,110),
('Green Farm Traders','2026-11-05','Green Tea Bags (25 pcs)',20,120),
('Daily Essentials Ltd','2026-11-15','Roasted Almonds (250g)',15,240),
('Daily Essentials Ltd','2026-11-15','Dark Chocolate Bar',30,80),
('Premium Grocery Wholesale','2026-12-10','Basmati Rice (5 kg)',10,420),
('Premium Grocery Wholesale','2026-12-10','Toor Dal (1 kg)',20,110),
('Fresh Dairy Distributors','2026-12-01','Organic Milk 1L',100,42),
('Fresh Dairy Distributors','2026-12-01','Farm Fresh Eggs (12 pcs)',50,60),
('Bengal Food Suppliers','2026-12-03','Basmati Rice (5 kg)',30,420),
('Bengal Food Suppliers','2026-12-03','Toor Dal (1 kg)',50,110),
('Green Farm Traders','2026-12-05','Alphonso Mangoes (1 kg)',30,180),
('Green Farm Traders','2026-12-05','Fresh Paneer 200g',40,70),
('Daily Essentials Ltd','2026-12-08','Roasted Almonds (250g)',20,240),
('Daily Essentials Ltd','2026-12-08','Dishwash Liquid',50,80),
('Premium Grocery Wholesale','2026-12-10','Green Tea Bags (25 pcs)',30,120),
('Eastern Foods','2026-12-11','Whole Wheat Bread',100,32),
('Eastern Foods','2026-12-11','Croissant',50,55),
('Fresh Basket Ltd','2026-12-12','Cooking Oil 1L',50,110),
('Fresh Basket Ltd','2026-12-12','Hand Wash',40,50),
('National Grocery','2026-12-13','Oats 1kg',40,130),
('National Grocery','2026-12-13','Corn Flakes',30,115)
) V(SUPPLIER_NAME,PURCHASE_DATE,PRODUCT_NAME,QUANTITY,UNIT_COST)
JOIN SUPPLIERS S ON S.SUPPLIER_NAME=V.SUPPLIER_NAME
JOIN PURCHASES PU ON PU.SUPPLIER_ID=S.SUPPLIER_ID AND PU.PURCHASE_DATE=CONVERT(DATE,V.PURCHASE_DATE)
JOIN PRODUCTS P ON P.PRODUCT_NAME=V.PRODUCT_NAME;

-- 10. PAYMENTS (17 rows)
INSERT INTO PAYMENTS
(ORDER_ID,PAYMENT_DATE,PAYMENT_METHOD,PAYMENT_AMOUNT,PAYMENT_STATUS)
SELECT O.ORDER_ID,V.PAYMENT_DATE,V.PAYMENT_METHOD,V.PAYMENT_AMOUNT,V.PAYMENT_STATUS
FROM (VALUES
('aarav.s@example.com','2026-11-01T10:20:00','UPI',625,'SUCCESS'),
('aarav.s@example.com','2026-11-18T18:35:00','CARD',1352.50,'SUCCESS'),
('priya.p@example.com','2026-11-20T12:05:00','CASH',660,'SUCCESS'),
('rohan.v@example.com','2026-11-25T10:00:00','ONLINE',6115,'SUCCESS'),
('sneha.n@example.com','2026-12-05T14:15:00','UPI',602,'SUCCESS'),
('karan@gmail.com','2026-12-13T10:00:00','UPI',225,'SUCCESS'),
('neha@gmail.com','2026-12-13T12:00:00','CARD',820,'SUCCESS'),
('aditya@gmail.com','2026-12-14T11:30:00','CASH',1500,'SUCCESS'),
('rahul.das@gmail.com','2026-12-15T09:00:00','UPI',500,'SUCCESS'),
('arjun@gmail.com','2026-12-16T10:30:00','ONLINE',1000,'SUCCESS'),
('simran@gmail.com','2026-12-16T16:00:00','CASH',500,'SUCCESS'),
('dev@gmail.com','2026-12-17T11:00:00','UPI',300,'PENDING'),
('anjali@gmail.com','2026-12-17T13:00:00','CARD',400,'SUCCESS'),
('mohit@gmail.com','2026-12-18T10:00:00','ONLINE',1800,'SUCCESS'),
('riya.sharma@gmail.com','2026-12-18T17:00:00','UPI',700,'SUCCESS'),
('tanya@gmail.com','2026-12-19T14:30:00','CASH',350,'SUCCESS'),
('nikhil@gmail.com','2026-12-20T12:00:00','ONLINE',4000,'PENDING')
) V(EMAIL,PAYMENT_DATE,PAYMENT_METHOD,PAYMENT_AMOUNT,PAYMENT_STATUS)
JOIN CUSTOMERS C ON C.EMAIL=V.EMAIL
JOIN ORDERS O ON O.CUSTOMER_ID=C.CUSTOMER_ID AND O.ORDER_DATE=CONVERT(DATETIME2,V.PAYMENT_DATE);

-- 11. STOCK_TRANSACTIONS (50 rows)
INSERT INTO STOCK_TRANSACTIONS
(PRODUCT_ID,TRANSACTION_TYPE,QUANTITY,REFERENCE_NOTE)
SELECT P.PRODUCT_ID,V.TRANSACTION_TYPE,V.QUANTITY,V.REFERENCE_NOTE
FROM (VALUES
('Organic Milk 1L','IN',50,'Purchase 1 - Fresh Dairy'),
('Farm Fresh Eggs (12 pcs)','IN',30,'Purchase 1 - Fresh Dairy'),
('Alphonso Mangoes (1 kg)','IN',20,'Purchase 2 - Bengal Food'),
('Basmati Rice (5 kg)','IN',20,'Purchase 2 - Bengal Food'),
('Toor Dal (1 kg)','IN',40,'Purchase 3 - Green Farm'),
('Green Tea Bags (25 pcs)','IN',20,'Purchase 3 - Green Farm'),
('Roasted Almonds (250g)','IN',15,'Purchase 4 - Daily Essentials'),
('Dark Chocolate Bar','IN',30,'Purchase 4 - Daily Essentials'),
('Organic Milk 1L','OUT',2,'Order 1'),
('Basmati Rice (5 kg)','OUT',1,'Order 1'),
('Alphonso Mangoes (1 kg)','OUT',3,'Order 2'),
('Roasted Almonds (250g)','OUT',2,'Order 2'),
('Farm Fresh Eggs (12 pcs)','OUT',2,'Order 3'),
('Toor Dal (1 kg)','OUT',3,'Order 3'),
('Whole Wheat Bread','IN',100,'Purchase December'),
('Croissant','IN',50,'Purchase December'),
('Peanut Butter','IN',30,'Purchase December'),
('Oats 1kg','IN',40,'Purchase December'),
('Corn Flakes','IN',30,'Purchase December'),
('Cooking Oil 1L','IN',50,'Purchase December'),
('Orange Soda','IN',40,'Purchase December'),
('Apple Juice','IN',30,'Purchase December'),
('Dishwash Liquid','IN',50,'Purchase December'),
('Floor Cleaner','IN',20,'Purchase December'),
('Toothpaste','IN',40,'Purchase December'),
('Hand Wash','IN',40,'Purchase December'),
('Bath Soap','IN',60,'Purchase December'),
('Potato Chips Large','IN',70,'Purchase December'),
('Cashew Nuts 250g','IN',20,'Purchase December'),
('Brown Sugar 1kg','IN',50,'Purchase December'),
('Fresh Paneer 200g','IN',40,'Purchase December'),
('Organic Milk 1L','OUT',3,'Additional order dispatch'),
('Whole Wheat Bread','OUT',2,'Additional order dispatch'),
('Alphonso Mangoes (1 kg)','OUT',2,'Additional order dispatch'),
('Cashew Nuts 250g','OUT',1,'Additional order dispatch'),
('Basmati Rice (5 kg)','OUT',2,'Additional order dispatch'),
('Toor Dal (1 kg)','OUT',3,'Additional order dispatch'),
('Cooking Oil 1L','OUT',5,'Additional order dispatch'),
('Fresh Paneer 200g','OUT',4,'Additional order dispatch'),
('Oats 1kg','OUT',4,'Additional order dispatch'),
('Corn Flakes','OUT',2,'Additional order dispatch'),
('Potato Chips Large','OUT',5,'Additional order dispatch'),
('Dark Chocolate Bar','OUT',3,'Additional order dispatch'),
('Dishwash Liquid','OUT',2,'Additional order dispatch'),
('Floor Cleaner','OUT',1,'Additional order dispatch'),
('Hand Wash','OUT',3,'Additional order dispatch'),
('Toothpaste','OUT',2,'Additional order dispatch'),
('Brown Sugar 1kg','OUT',10,'Additional order dispatch'),
('Cooking Oil 1L','OUT',8,'Additional order dispatch'),
('Croissant','OUT',4,'Additional order dispatch')
) V(PRODUCT_NAME,TRANSACTION_TYPE,QUANTITY,REFERENCE_NOTE)
JOIN PRODUCTS P ON P.PRODUCT_NAME=V.PRODUCT_NAME;
GO

--  RECORD COUNTS
SELECT 'CUSTOMERS' AS TABLE_NAME,COUNT(*) AS TOTAL FROM CUSTOMERS
UNION ALL SELECT 'CATEGORIES',COUNT(*) FROM CATEGORIES
UNION ALL SELECT 'PRODUCTS',COUNT(*) FROM PRODUCTS
UNION ALL SELECT 'ORDERS',COUNT(*) FROM ORDERS
UNION ALL SELECT 'ORDER_ITEMS',COUNT(*) FROM ORDER_ITEMS
UNION ALL SELECT 'SUPPLIERS',COUNT(*) FROM SUPPLIERS
UNION ALL SELECT 'PRODUCT_SUPPLIERS',COUNT(*) FROM PRODUCT_SUPPLIERS
UNION ALL SELECT 'PURCHASES',COUNT(*) FROM PURCHASES
UNION ALL SELECT 'PURCHASE_ITEMS',COUNT(*) FROM PURCHASE_ITEMS
UNION ALL SELECT 'PAYMENTS',COUNT(*) FROM PAYMENTS
UNION ALL SELECT 'STOCK_TRANSACTIONS',COUNT(*) FROM STOCK_TRANSACTIONS;
GO



----- customization

ALTER TABLE ORDER_ITEMS
ADD UNIT_PRICE DECIMAL(10,2);

UPDATE ORDER_ITEMS
SET UNIT_PRICE = (
    SELECT P.UNIT_PRICE
    FROM PRODUCTS P
    WHERE P.PRODUCT_ID = ORDER_ITEMS.PRODUCT_ID
);