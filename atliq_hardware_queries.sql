CREATE DATABASE atliq_hardware;

USE atliq_hardware;
--Table 1: dim_customer
CREATE TABLE dim_customer ( 
customer_code INT,
customer VARCHAR(100),
platform VARCHAR(50),
channel VARCHAR(50),
market VARCHAR(50),
region VARCHAR(50),
sub_zone VARCHAR(50)
);

--Table 2: dim_product
CREATE TABLE dim_product (
product_code VARCHAR(20),
division VARCHAR(50),
segment VARCHAR(50),
category VARCHAR(50),
product VARCHAR(100),
variant VARCHAR(50)
);

--Table 3: fact_gross_price
CREATE TABLE fact_gross_price(
product_code VARCHAR(20),
fiscal_year INT,
gross_price DECIMAL(10,2)
);

--Table 4: fact_manufacturing_cost
CREATE TABLE fact_manufacturing_cost (
product_code VARCHAR(20),
cost_year INT,
manufacturing_cost DECIMAL(10,2)
);

--Table 5: fact_pre_invoice_deductions
CREATE TABLE fact_pre_invoice_deductions (
customer_code INT,
fiscal_year INT,
pre_invoice_discount_pct DECIMAL(5,4)

);

--Table 6: fact_sales_monthly
CREATE TABLE fact_sales_monthly (
date DATE,
product_code VARCHAR(20),
customer_code INT,
sold_quantity INT,
fiscal_year INT
);

USE atliq_hardware;

SELECT TABLE_NAME 
FROM INFORMATION_SCHEMA.TABLES 
WHERE TABLE_TYPE = 'BASE TABLE';

USE atliq_hardware;

SELECT COUNT(*) AS dim_customer_rows FROM dim_customer;
SELECT COUNT(*) AS dim_product_rows FROM dim_product;
SELECT COUNT(*) AS fact_gross_price_rows FROM fact_gross_price;
SELECT COUNT(*) AS fact_manufacturing_cost_rows FROM fact_manufacturing_cost;
SELECT COUNT(*) AS fact_pre_invoice_deductions_rows FROM fact_pre_invoice_deductions;
SELECT COUNT(*) AS fact_sales_monthly_rows FROM fact_sales_monthly;



USE atliq_hardware;

-- Insert dim_customer data
INSERT INTO dim_customer VALUES
(70002017,'Atliq Exclusive','Brick & Mortar','Direct','India','APAC','India'),
(70002018,'Atliq e Store','E-Commerce','Direct','India','APAC','India'),
(70002019,'Flipkart','E-Commerce','Retailer','India','APAC','India'),
(70002020,'Amazon','E-Commerce','Retailer','India','APAC','India'),
(70002021,'Amazon','E-Commerce','Retailer','Bangladesh','APAC','ROA'),
(70002022,'Amazon','E-Commerce','Retailer','Australia','APAC','ANZ'),
(70002023,'Amazon','E-Commerce','Retailer','New Zealand','APAC','ANZ'),
(70002024,'Atliq Exclusive','Brick & Mortar','Direct','Australia','APAC','ANZ'),
(70002025,'Atliq e Store','E-Commerce','Direct','Australia','APAC','ANZ'),
(70002026,'Croma','Brick & Mortar','Retailer','India','APAC','India'),
(70002027,'Reliance Digital','Brick & Mortar','Retailer','India','APAC','India'),
(70002028,'Vijay Sales','Brick & Mortar','Retailer','India','APAC','India'),
(70002029,'Synthetic','Brick & Mortar','Retailer','Philippines','APAC','ROA'),
(70002030,'Atliq Exclusive','Brick & Mortar','Direct','Japan','APAC','ROA'),
(70002031,'Atliq e Store','E-Commerce','Direct','Japan','APAC','ROA'),
(70002032,'Neptune','Brick & Mortar','Retailer','Japan','APAC','ROA'),
(70002033,'Atliq Exclusive','Brick & Mortar','Direct','South Korea','APAC','ROA'),
(70002034,'Atliq e Store','E-Commerce','Direct','South Korea','APAC','ROA'),
(70002035,'Atliq Exclusive','Brick & Mortar','Direct','New Zealand','APAC','ANZ'),
(70002036,'Atliq e Store','E-Commerce','Direct','New Zealand','APAC','ANZ'),
(70002037,'Atliq Exclusive','Brick & Mortar','Direct','Bangladesh','APAC','ROA'),
(70002038,'Atliq e Store','E-Commerce','Direct','Bangladesh','APAC','ROA'),
(70002039,'Atliq Exclusive','Brick & Mortar','Direct','USA','NA','USA'),
(70002040,'Atliq e Store','E-Commerce','Direct','USA','NA','USA'),
(70002041,'Amazon','E-Commerce','Retailer','USA','NA','USA'),
(70002042,'BestBuy','Brick & Mortar','Retailer','USA','NA','USA'),
(70002043,'Staples','Brick & Mortar','Retailer','USA','NA','USA'),
(70002044,'Walmart','Brick & Mortar','Retailer','USA','NA','USA'),
(70002045,'Atliq Exclusive','Brick & Mortar','Direct','Canada','NA','Canada'),
(70002046,'Atliq e Store','E-Commerce','Direct','Canada','NA','Canada'),
(70002047,'Amazon','E-Commerce','Retailer','Canada','NA','Canada'),
(70002048,'Atliq Exclusive','Brick & Mortar','Direct','UK','EU','Northern Europe'),
(70002049,'Atliq e Store','E-Commerce','Direct','UK','EU','Northern Europe'),
(70002050,'Amazon','E-Commerce','Retailer','UK','EU','Northern Europe'),
(70002051,'Atliq Exclusive','Brick & Mortar','Direct','France','EU','Southern Europe'),
(70002052,'Atliq e Store','E-Commerce','Direct','France','EU','Southern Europe'),
(70002053,'Amazon','E-Commerce','Retailer','France','EU','Southern Europe'),
(70002054,'Atliq Exclusive','Brick & Mortar','Direct','Germany','EU','Northern Europe'),
(70002055,'Atliq e Store','E-Commerce','Direct','Germany','EU','Northern Europe'),
(70002056,'Amazon','E-Commerce','Retailer','Germany','EU','Northern Europe'),
(70002057,'Atliq Exclusive','Brick & Mortar','Direct','South Africa','LATAM','LATAM'),
(70002058,'Atliq e Store','E-Commerce','Direct','South Africa','LATAM','LATAM'),
(70002059,'Amazon','E-Commerce','Retailer','South Africa','LATAM','LATAM'),
(70002060,'Atliq Exclusive','Brick & Mortar','Direct','Brazil','LATAM','LATAM'),
(70002061,'Atliq e Store','E-Commerce','Direct','Brazil','LATAM','LATAM'),
(70002062,'Amazon','E-Commerce','Retailer','Brazil','LATAM','LATAM'),
(70002063,'Atliq Exclusive','Brick & Mortar','Direct','Mexico','LATAM','LATAM'),
(70002064,'Atliq e Store','E-Commerce','Direct','Mexico','LATAM','LATAM'),
(70002065,'Amazon','E-Commerce','Retailer','Mexico','LATAM','LATAM'),
(70002066,'Atliq Exclusive','Brick & Mortar','Direct','Spain','EU','Southern Europe'),
(70002067,'Atliq e Store','E-Commerce','Direct','Spain','EU','Southern Europe'),
(70002068,'Amazon','E-Commerce','Retailer','Spain','EU','Southern Europe'),
(70002069,'Atliq Exclusive','Brick & Mortar','Direct','Italy','EU','Southern Europe'),
(70002070,'Atliq e Store','E-Commerce','Direct','Italy','EU','Southern Europe'),
(70002071,'Amazon','E-Commerce','Retailer','Italy','EU','Southern Europe'),
(70002072,'Atliq Exclusive','Brick & Mortar','Direct','Netherlands','EU','Northern Europe'),
(70002073,'Atliq e Store','E-Commerce','Direct','Netherlands','EU','Northern Europe'),
(70002074,'Amazon','E-Commerce','Retailer','Netherlands','EU','Northern Europe'),
(70002075,'Atliq Exclusive','Brick & Mortar','Direct','Norway','EU','Northern Europe'),
(70002076,'Atliq e Store','E-Commerce','Direct','Norway','EU','Northern Europe'),
(70002077,'Atliq Exclusive','Brick & Mortar','Direct','Austria','EU','Northern Europe'),
(70002078,'Atliq e Store','E-Commerce','Direct','Austria','EU','Northern Europe'),
(70002079,'Atliq Exclusive','Brick & Mortar','Direct','Sweden','EU','Northern Europe'),
(70002080,'Atliq e Store','E-Commerce','Direct','Sweden','EU','Northern Europe'),
(70002081,'Atliq Exclusive','Brick & Mortar','Direct','Denmark','EU','Northern Europe'),
(70002082,'Atliq e Store','E-Commerce','Direct','Denmark','EU','Northern Europe'),
(70002083,'Atliq Exclusive','Brick & Mortar','Direct','Poland','EU','Northern Europe'),
(70002084,'Atliq e Store','E-Commerce','Direct','Poland','EU','Northern Europe'),
(70002085,'Atliq Exclusive','Brick & Mortar','Direct','Switzerland','EU','Northern Europe'),
(70002086,'Atliq e Store','E-Commerce','Direct','Switzerland','EU','Northern Europe'),
(70002087,'Atliq Exclusive','Brick & Mortar','Direct','Portugal','EU','Southern Europe'),
(70002088,'Atliq e Store','E-Commerce','Direct','Portugal','EU','Southern Europe'),
(70002089,'Atliq Exclusive','Brick & Mortar','Direct','Turkey','EU','Southern Europe'),
(70002090,'Atliq e Store','E-Commerce','Direct','Turkey','EU','Southern Europe'),
(70002091,'Atliq Exclusive','Brick & Mortar','Direct','Indonesia','APAC','ROA'),
(70002092,'Atliq e Store','E-Commerce','Direct','Indonesia','APAC','ROA'),
(70002093,'Amazon','E-Commerce','Retailer','Indonesia','APAC','ROA'),
(70002094,'Atliq Exclusive','Brick & Mortar','Direct','Nigeria','LATAM','LATAM'),
(70002095,'Atliq e Store','E-Commerce','Direct','Nigeria','LATAM','LATAM');


--Insert dim_product data
INSERT INTO dim_product VALUES
('A0118150101','N & S','Notebook','Personal Laptop','AQ Laptop','Plus 1'),
('A0118150102','N & S','Notebook','Personal Laptop','AQ Laptop','Plus 2'),
('A0118150103','N & S','Notebook','Personal Laptop','AQ Laptop','Plus 3'),
('A0118150201','N & S','Notebook','Business Laptop','AQ Zion','Plus 1'),
('A0118150202','N & S','Notebook','Business Laptop','AQ Zion','Plus 2'),
('A0118150203','N & S','Notebook','Business Laptop','AQ Zion','Plus 3'),
('A0118150301','N & S','Notebook','Gaming Laptop','AQ Qwerty','Plus 1'),
('A0118150302','N & S','Notebook','Gaming Laptop','AQ Qwerty','Plus 2'),
('A0118150303','N & S','Notebook','Gaming Laptop','AQ Qwerty','Plus 3'),
('A0218150101','N & S','Desktop','Personal Desktop','AQ Desktop','Plus 1'),
('A0218150102','N & S','Desktop','Personal Desktop','AQ Desktop','Plus 2'),
('A0218150103','N & S','Desktop','Personal Desktop','AQ Desktop','Plus 3'),
('A0218150201','N & S','Desktop','Gaming Desktop','AQ Zion Desktop','Plus 1'),
('A0218150202','N & S','Desktop','Gaming Desktop','AQ Zion Desktop','Plus 2'),
('A0218150203','N & S','Desktop','Gaming Desktop','AQ Zion Desktop','Plus 3'),
('A0318150101','N & S','Storage','USB Flash Drives','AQ Pen Drive','Plus 1'),
('A0318150102','N & S','Storage','USB Flash Drives','AQ Pen Drive','Plus 2'),
('A0318150103','N & S','Storage','USB Flash Drives','AQ Pen Drive','Plus 3'),
('A0418150101','N & S','Networking','Wi-Fi Extender','AQ Wi Fi Extender','Plus 1'),
('A0418150102','N & S','Networking','Wi-Fi Extender','AQ Wi Fi Extender','Plus 2'),
('A0518150101','P & A','Peripherals','Personal Mouse','AQ Master','Plus 1'),
('A0518150102','P & A','Peripherals','Personal Mouse','AQ Master','Plus 2'),
('A0518150103','P & A','Peripherals','Personal Mouse','AQ Master','Plus 3'),
('A0518150201','P & A','Peripherals','Gaming Mouse','AQ Gamers Ms','Plus 1'),
('A0518150202','P & A','Peripherals','Gaming Mouse','AQ Gamers Ms','Plus 2'),
('A0518150203','P & A','Peripherals','Gaming Mouse','AQ Gamers Ms','Plus 3'),
('A0618150101','P & A','Peripherals','Personal Keyboard','AQ Keyboard','Plus 1'),
('A0618150102','P & A','Peripherals','Personal Keyboard','AQ Keyboard','Plus 2'),
('A0618150103','P & A','Peripherals','Personal Keyboard','AQ Keyboard','Plus 3'),
('A0618150201','P & A','Peripherals','Gaming Keyboard','AQ Gamers Kb','Plus 1'),
('A0618150202','P & A','Peripherals','Gaming Keyboard','AQ Gamers Kb','Plus 2'),
('A0618150203','P & A','Peripherals','Gaming Keyboard','AQ Gamers Kb','Plus 3'),
('A0718150101','P & A','Accessories','Internal HDD','AQ HDDs','Plus 1'),
('A0718150102','P & A','Accessories','Internal HDD','AQ HDDs','Plus 2'),
('A0718150103','P & A','Accessories','Internal HDD','AQ HDDs','Plus 3'),
('A0818150101','P & A','Accessories','Batteries','AQ Smash','Plus 1'),
('A0818150102','P & A','Accessories','Batteries','AQ Smash','Plus 2'),
('A0818150103','P & A','Accessories','Batteries','AQ Smash','Plus 3'),
('A0918150101','PC','PC','Personal PC','AQ Personal','Plus 1'),
('A0918150102','PC','PC','Personal PC','AQ Personal','Plus 2'),
('A0918150103','PC','PC','Personal PC','AQ Personal','Plus 3'),
('A0918150201','PC','PC','Gaming PC','AQ Gaming','Plus 1'),
('A0918150202','PC','PC','Gaming PC','AQ Gaming','Plus 2'),
('A0918150203','PC','PC','Gaming PC','AQ Gaming','Plus 3');

USE atliq_hardware;

-- Insert fact_gross_price data
INSERT INTO fact_gross_price VALUES
('A0118150101',2018,992.82),('A0118150101',2019,1041.35),('A0118150101',2020,1093.42),('A0118150101',2021,1148.09),
('A0118150102',2018,1025.34),('A0118150102',2019,1076.61),('A0118150102',2020,1130.44),('A0118150102',2021,1187.00),
('A0118150103',2018,1100.22),('A0118150103',2019,1155.23),('A0118150103',2020,1212.99),('A0118150103',2021,1273.64),
('A0118150201',2018,1200.50),('A0118150201',2019,1260.53),('A0118150201',2020,1323.56),('A0118150201',2021,1389.74),
('A0118150202',2018,1350.00),('A0118150202',2019,1417.50),('A0118150202',2020,1488.38),('A0118150202',2021,1562.80),
('A0118150203',2018,1450.75),('A0118150203',2019,1523.29),('A0118150203',2020,1599.46),('A0118150203',2021,1679.44),
('A0118150301',2018,1600.00),('A0118150301',2019,1680.00),('A0118150301',2020,1764.00),('A0118150301',2021,1852.20),
('A0118150302',2018,1750.00),('A0118150302',2019,1837.50),('A0118150302',2020,1929.38),('A0118150302',2021,2025.84),
('A0118150303',2018,1900.00),('A0118150303',2019,1995.00),('A0118150303',2020,2094.75),('A0118150303',2021,2199.49),
('A0218150101',2018,850.00),('A0218150101',2019,892.50),('A0218150101',2020,937.13),('A0218150101',2021,983.98),
('A0218150102',2018,920.00),('A0218150102',2019,966.00),('A0218150102',2020,1014.30),('A0218150102',2021,1065.02),
('A0218150103',2018,990.00),('A0218150103',2019,1039.50),('A0218150103',2020,1091.48),('A0218150103',2021,1146.05),
('A0218150201',2018,1100.00),('A0218150201',2019,1155.00),('A0218150201',2020,1212.75),('A0218150201',2021,1273.39),
('A0218150202',2018,1250.00),('A0218150202',2019,1312.50),('A0218150202',2020,1378.13),('A0218150202',2021,1447.03),
('A0218150203',2018,1400.00),('A0218150203',2019,1470.00),('A0218150203',2020,1543.50),('A0218150203',2021,1620.68),
('A0318150101',2018,25.50),('A0318150101',2019,26.78),('A0318150101',2020,28.12),('A0318150101',2021,29.52),
('A0318150102',2018,35.00),('A0318150102',2019,36.75),('A0318150102',2020,38.59),('A0318150102',2021,40.52),
('A0318150103',2018,45.00),('A0318150103',2019,47.25),('A0318150103',2020,49.61),('A0318150103',2021,52.09),
('A0418150101',2018,55.00),('A0418150101',2019,57.75),('A0418150101',2020,60.64),('A0418150101',2021,63.67),
('A0418150102',2018,75.00),('A0418150102',2019,78.75),('A0418150102',2020,82.69),('A0418150102',2021,86.82),
('A0518150101',2018,18.50),('A0518150101',2019,19.43),('A0518150101',2020,20.40),('A0518150101',2021,21.42),
('A0518150102',2018,25.00),('A0518150102',2019,26.25),('A0518150102',2020,27.56),('A0518150102',2021,28.94),
('A0518150103',2018,35.00),('A0518150103',2019,36.75),('A0518150103',2020,38.59),('A0518150103',2021,40.52),
('A0518150201',2018,45.00),('A0518150201',2019,47.25),('A0518150201',2020,49.61),('A0518150201',2021,52.09),
('A0518150202',2018,55.00),('A0518150202',2019,57.75),('A0518150202',2020,60.64),('A0518150202',2021,63.67),
('A0518150203',2018,65.00),('A0518150203',2019,68.25),('A0518150203',2020,71.66),('A0518150203',2021,75.25),
('A0618150101',2018,22.00),('A0618150101',2019,23.10),('A0618150101',2020,24.26),('A0618150101',2021,25.47),
('A0618150102',2018,32.00),('A0618150102',2019,33.60),('A0618150102',2020,35.28),('A0618150102',2021,37.04),
('A0618150103',2018,42.00),('A0618150103',2019,44.10),('A0618150103',2020,46.31),('A0618150103',2021,48.62),
('A0618150201',2018,52.00),('A0618150201',2019,54.60),('A0618150201',2020,57.33),('A0618150201',2021,60.20),
('A0618150202',2018,62.00),('A0618150202',2019,65.10),('A0618150202',2020,68.36),('A0618150202',2021,71.77),
('A0618150203',2018,72.00),('A0618150203',2019,75.60),('A0618150203',2020,79.38),('A0618150203',2021,83.35),
('A0718150101',2018,80.00),('A0718150101',2019,84.00),('A0718150101',2020,88.20),('A0718150101',2021,92.61),
('A0718150102',2018,95.00),('A0718150102',2019,99.75),('A0718150102',2020,104.74),('A0718150102',2021,109.97),
('A0718150103',2018,110.00),('A0718150103',2019,115.50),('A0718150103',2020,121.28),('A0718150103',2021,127.34),
('A0818150101',2018,12.00),('A0818150101',2019,12.60),('A0818150101',2020,13.23),('A0818150101',2021,13.89),
('A0818150102',2018,18.00),('A0818150102',2019,18.90),('A0818150102',2020,19.85),('A0818150102',2021,20.84),
('A0818150103',2018,24.00),('A0818150103',2019,25.20),('A0818150103',2020,26.46),('A0818150103',2021,27.78),
('A0918150101',2018,500.00),('A0918150101',2019,525.00),('A0918150101',2020,551.25),('A0918150101',2021,578.81),
('A0918150102',2018,650.00),('A0918150102',2019,682.50),('A0918150102',2020,716.63),('A0918150102',2021,752.46),
('A0918150103',2018,800.00),('A0918150103',2019,840.00),('A0918150103',2020,882.00),('A0918150103',2021,926.10),
('A0918150201',2018,950.00),('A0918150201',2019,997.50),('A0918150201',2020,1047.38),('A0918150201',2021,1099.74),
('A0918150202',2018,1100.00),('A0918150202',2019,1155.00),('A0918150202',2020,1212.75),('A0918150202',2021,1273.39),
('A0918150203',2018,1250.00),('A0918150203',2019,1312.50),('A0918150203',2020,1378.13),('A0918150203',2021,1447.03);

-- Insert fact_manufacturing_cost data
INSERT INTO fact_manufacturing_cost VALUES
('A0118150101',2018,500.00),('A0118150101',2019,515.00),('A0118150101',2020,530.45),('A0118150101',2021,546.36),
('A0118150102',2018,520.00),('A0118150102',2019,535.60),('A0118150102',2020,551.67),('A0118150102',2021,568.22),
('A0118150103',2018,550.00),('A0118150103',2019,566.50),('A0118150103',2020,583.50),('A0118150103',2021,601.00),
('A0118150201',2018,600.00),('A0118150201',2019,618.00),('A0118150201',2020,636.54),('A0118150201',2021,655.64),
('A0118150202',2018,680.00),('A0118150202',2019,700.40),('A0118150202',2020,721.41),('A0118150202',2021,743.05),
('A0118150203',2018,730.00),('A0118150203',2019,751.90),('A0118150203',2020,774.46),('A0118150203',2021,797.69),
('A0118150301',2018,800.00),('A0118150301',2019,824.00),('A0118150301',2020,848.72),('A0118150301',2021,874.18),
('A0118150302',2018,875.00),('A0118150302',2019,901.25),('A0118150302',2020,928.29),('A0118150302',2021,956.14),
('A0118150303',2018,950.00),('A0118150303',2019,978.50),('A0118150303',2020,1007.86),('A0118150303',2021,1038.09),
('A0218150101',2018,420.00),('A0218150101',2019,432.60),('A0218150101',2020,445.58),('A0218150101',2021,458.95),
('A0218150102',2018,460.00),('A0218150102',2019,473.80),('A0218150102',2020,488.01),('A0218150102',2021,502.65),
('A0218150103',2018,495.00),('A0218150103',2019,509.85),('A0218150103',2020,525.15),('A0218150103',2021,540.90),
('A0218150201',2018,550.00),('A0218150201',2019,566.50),('A0218150201',2020,583.50),('A0218150201',2021,601.00),
('A0218150202',2018,625.00),('A0218150202',2019,643.75),('A0218150202',2020,663.06),('A0218150202',2021,682.95),
('A0218150203',2018,700.00),('A0218150203',2019,721.00),('A0218150203',2020,742.63),('A0218150203',2021,764.91),
('A0318150101',2018,12.00),('A0318150101',2019,12.36),('A0318150101',2020,12.73),('A0318150101',2021,13.11),
('A0318150102',2018,17.00),('A0318150102',2019,17.51),('A0318150102',2020,18.03),('A0318150102',2021,18.57),
('A0318150103',2018,22.00),('A0318150103',2019,22.66),('A0318150103',2020,23.34),('A0318150103',2021,24.04),
('A0418150101',2018,27.00),('A0418150101',2019,27.81),('A0418150101',2020,28.64),('A0418150101',2021,29.50),
('A0418150102',2018,37.00),('A0418150102',2019,38.11),('A0418150102',2020,39.25),('A0418150102',2021,40.43),
('A0518150101',2018,9.00),('A0518150101',2019,9.27),('A0518150101',2020,9.55),('A0518150101',2021,9.83),
('A0518150102',2018,12.00),('A0518150102',2019,12.36),('A0518150102',2020,12.73),('A0518150102',2021,13.11),
('A0518150103',2018,17.00),('A0518150103',2019,17.51),('A0518150103',2020,18.03),('A0518150103',2021,18.57),
('A0518150201',2018,22.00),('A0518150201',2019,22.66),('A0518150201',2020,23.34),('A0518150201',2021,24.04),
('A0518150202',2018,27.00),('A0518150202',2019,27.81),('A0518150202',2020,28.64),('A0518150202',2021,29.50),
('A0518150203',2018,32.00),('A0518150203',2019,32.96),('A0518150203',2020,33.95),('A0518150203',2021,34.97),
('A0618150101',2018,10.00),('A0618150101',2019,10.30),('A0618150101',2020,10.61),('A0618150101',2021,10.93),
('A0618150102',2018,15.00),('A0618150102',2019,15.45),('A0618150102',2020,15.91),('A0618150102',2021,16.39),
('A0618150103',2018,20.00),('A0618150103',2019,20.60),('A0618150103',2020,21.22),('A0618150103',2021,21.85),
('A0618150201',2018,25.00),('A0618150201',2019,25.75),('A0618150201',2020,26.52),('A0618150201',2021,27.32),
('A0618150202',2018,30.00),('A0618150202',2019,30.90),('A0618150202',2020,31.83),('A0618150202',2021,32.78),
('A0618150203',2018,35.00),('A0618150203',2019,36.05),('A0618150203',2020,37.13),('A0618150203',2021,38.24),
('A0718150101',2018,40.00),('A0718150101',2019,41.20),('A0718150101',2020,42.44),('A0718150101',2021,43.71),
('A0718150102',2018,47.00),('A0718150102',2019,48.41),('A0718150102',2020,49.86),('A0718150102',2021,51.36),
('A0718150103',2018,54.00),('A0718150103',2019,55.62),('A0718150103',2020,57.29),('A0718150103',2021,59.01),
('A0818150101',2018,6.00),('A0818150101',2019,6.18),('A0818150101',2020,6.37),('A0818150101',2021,6.56),
('A0818150102',2018,9.00),('A0818150102',2019,9.27),('A0818150102',2020,9.55),('A0818150102',2021,9.83),
('A0818150103',2018,12.00),('A0818150103',2019,12.36),('A0818150103',2020,12.73),('A0818150103',2021,13.11),
('A0918150101',2018,250.00),('A0918150101',2019,257.50),('A0918150101',2020,265.23),('A0918150101',2021,273.18),
('A0918150102',2018,325.00),('A0918150102',2019,334.75),('A0918150102',2020,344.79),('A0918150102',2021,355.14),
('A0918150103',2018,400.00),('A0918150103',2019,412.00),('A0918150103',2020,424.36),('A0918150103',2021,437.09),
('A0918150201',2018,475.00),('A0918150201',2019,489.25),('A0918150201',2020,503.93),('A0918150201',2021,519.04),
('A0918150202',2018,550.00),('A0918150202',2019,566.50),('A0918150202',2020,583.50),('A0918150202',2021,601.00),
('A0918150203',2018,625.00),('A0918150203',2019,643.75),('A0918150203',2020,663.06),('A0918150203',2021,682.95);

-- Insert fact_pre_invoice_deductions data
INSERT INTO fact_pre_invoice_deductions VALUES
(70002017,2018,0.0824),(70002017,2019,0.0898),(70002017,2020,0.0907),(70002017,2021,0.0965),
(70002018,2018,0.0762),(70002018,2019,0.0823),(70002018,2020,0.0845),(70002018,2021,0.0897),
(70002019,2018,0.0634),(70002019,2019,0.0712),(70002019,2020,0.0745),(70002019,2021,0.0812),
(70002020,2018,0.0589),(70002020,2019,0.0645),(70002020,2020,0.0698),(70002020,2021,0.0756),
(70002021,2018,0.0534),(70002021,2019,0.0589),(70002021,2020,0.0623),(70002021,2021,0.0678),
(70002022,2018,0.0478),(70002022,2019,0.0523),(70002022,2020,0.0567),(70002022,2021,0.0612),
(70002023,2018,0.0423),(70002023,2019,0.0467),(70002023,2020,0.0512),(70002023,2021,0.0556),
(70002024,2018,0.0389),(70002024,2019,0.0423),(70002024,2020,0.0467),(70002024,2021,0.0512),
(70002025,2018,0.0345),(70002025,2019,0.0389),(70002025,2020,0.0423),(70002025,2021,0.0467),
(70002026,2018,0.0712),(70002026,2019,0.0756),(70002026,2020,0.0801),(70002026,2021,0.0845),
(70002027,2018,0.0656),(70002027,2019,0.0712),(70002027,2020,0.0756),(70002027,2021,0.0801),
(70002028,2018,0.0601),(70002028,2019,0.0656),(70002028,2020,0.0712),(70002028,2021,0.0756),
(70002039,2018,0.0534),(70002039,2019,0.0578),(70002039,2020,0.0623),(70002039,2021,0.0667),
(70002040,2018,0.0489),(70002040,2019,0.0534),(70002040,2020,0.0578),(70002040,2021,0.0623),
(70002041,2018,0.0445),(70002041,2019,0.0489),(70002041,2020,0.0534),(70002041,2021,0.0578),
(70002042,2018,0.0401),(70002042,2019,0.0445),(70002042,2020,0.0489),(70002042,2021,0.0534),
(70002043,2018,0.0356),(70002043,2019,0.0401),(70002043,2020,0.0445),(70002043,2021,0.0489),
(70002048,2018,0.0712),(70002048,2019,0.0756),(70002048,2020,0.0801),(70002048,2021,0.0845),
(70002049,2018,0.0667),(70002049,2019,0.0712),(70002049,2020,0.0756),(70002049,2021,0.0801),
(70002050,2018,0.0623),(70002050,2019,0.0667),(70002050,2020,0.0712),(70002050,2021,0.0756);

USE atliq_hardware;

-- Insert fact_sales_monthly data
INSERT INTO fact_sales_monthly VALUES
('2018-09-01','A0118150101',70002017,100,2019),
('2018-09-01','A0118150102',70002018,150,2019),
('2018-09-01','A0118150103',70002019,200,2019),
('2018-10-01','A0118150201',70002020,120,2019),
('2018-10-01','A0118150202',70002017,180,2019),
('2018-10-01','A0118150203',70002018,220,2019),
('2018-11-01','A0118150301',70002019,300,2019),
('2018-11-01','A0118150302',70002020,250,2019),
('2018-11-01','A0118150303',70002017,190,2019),
('2018-12-01','A0218150101',70002018,140,2019),
('2018-12-01','A0218150102',70002019,160,2019),
('2018-12-01','A0218150103',70002020,210,2019),
('2019-01-01','A0218150201',70002017,130,2019),
('2019-01-01','A0218150202',70002018,170,2019),
('2019-01-01','A0218150203',70002019,240,2019),
('2019-02-01','A0318150101',70002020,500,2019),
('2019-02-01','A0318150102',70002017,420,2019),
('2019-02-01','A0318150103',70002018,380,2019),
('2019-03-01','A0418150101',70002019,280,2019),
('2019-03-01','A0418150102',70002020,320,2019),
('2019-04-01','A0518150101',70002017,600,2019),
('2019-04-01','A0518150102',70002018,550,2019),
('2019-04-01','A0518150103',70002019,480,2019),
('2019-05-01','A0518150201',70002020,420,2019),
('2019-05-01','A0518150202',70002017,380,2019),
('2019-05-01','A0518150203',70002018,340,2019),
('2019-06-01','A0618150101',70002019,700,2019),
('2019-06-01','A0618150102',70002020,650,2019),
('2019-06-01','A0618150103',70002017,580,2019),
('2019-07-01','A0618150201',70002018,520,2019),
('2019-07-01','A0618150202',70002019,460,2019),
('2019-07-01','A0618150203',70002020,400,2019),
('2019-08-01','A0718150101',70002017,350,2019),
('2019-08-01','A0718150102',70002018,300,2019),
('2019-08-01','A0718150103',70002019,280,2019),
('2019-09-01','A0818150101',70002020,800,2019),
('2019-09-01','A0818150102',70002017,750,2019),
('2019-09-01','A0818150103',70002018,700,2019),
('2019-10-01','A0918150101',70002019,90,2020),
('2019-10-01','A0918150102',70002020,110,2020),
('2019-10-01','A0918150103',70002017,130,2020),
('2019-11-01','A0918150201',70002018,80,2020),
('2019-11-01','A0918150202',70002019,100,2020),
('2019-11-01','A0918150203',70002020,120,2020),
('2019-12-01','A0118150101',70002017,200,2020),
('2019-12-01','A0118150102',70002018,250,2020),
('2019-12-01','A0118150103',70002019,300,2020),
('2020-01-01','A0118150201',70002020,220,2020),
('2020-01-01','A0118150202',70002017,270,2020),
('2020-01-01','A0118150203',70002018,320,2020),
('2020-02-01','A0218150101',70002019,180,2020),
('2020-02-01','A0218150102',70002020,230,2020),
('2020-02-01','A0218150103',70002017,280,2020),
('2020-03-01','A0218150201',70002018,150,2020),
('2020-03-01','A0218150202',70002019,200,2020),
('2020-03-01','A0218150203',70002020,250,2020),
('2020-04-01','A0318150101',70002017,600,2020),
('2020-04-01','A0318150102',70002018,550,2020),
('2020-04-01','A0318150103',70002019,500,2020),
('2020-05-01','A0418150101',70002020,350,2020),
('2020-05-01','A0418150102',70002017,400,2020),
('2020-06-01','A0518150101',70002018,750,2020),
('2020-06-01','A0518150102',70002019,700,2020),
('2020-06-01','A0518150103',70002020,650,2020),
('2020-07-01','A0518150201',70002017,580,2020),
('2020-07-01','A0518150202',70002018,530,2020),
('2020-07-01','A0518150203',70002019,480,2020),
('2020-08-01','A0618150101',70002020,820,2020),
('2020-08-01','A0618150102',70002017,770,2020),
('2020-08-01','A0618150103',70002018,720,2020),
('2020-09-01','A0618150201',70002019,660,2020),
('2020-09-01','A0618150202',70002020,610,2020),
('2020-09-01','A0618150203',70002017,560,2020),
('2020-10-01','A0718150101',70002018,450,2021),
('2020-10-01','A0718150102',70002019,400,2021),
('2020-10-01','A0718150103',70002020,380,2021),
('2020-11-01','A0818150101',70002017,900,2021),
('2020-11-01','A0818150102',70002018,850,2021),
('2020-11-01','A0818150103',70002019,800,2021),
('2020-12-01','A0918150101',70002020,140,2021),
('2020-12-01','A0918150102',70002017,160,2021),
('2020-12-01','A0918150103',70002018,180,2021),
('2021-01-01','A0918150201',70002019,120,2021),
('2021-01-01','A0918150202',70002020,140,2021),
('2021-01-01','A0918150203',70002017,160,2021),
('2021-02-01','A0118150101',70002018,300,2021),
('2021-02-01','A0118150102',70002019,350,2021),
('2021-02-01','A0118150103',70002020,400,2021),
('2021-03-01','A0118150201',70002017,280,2021),
('2021-03-01','A0118150202',70002018,330,2021),
('2021-03-01','A0118150203',70002019,380,2021),
('2021-04-01','A0218150101',70002020,250,2021),
('2021-04-01','A0218150102',70002017,300,2021),
('2021-04-01','A0218150103',70002018,350,2021),
('2021-05-01','A0218150201',70002019,220,2021),
('2021-05-01','A0218150202',70002020,270,2021),
('2021-05-01','A0218150203',70002017,320,2021),
('2021-06-01','A0318150101',70002018,700,2021),
('2021-06-01','A0318150102',70002019,650,2021),
('2021-06-01','A0318150103',70002020,600,2021),
('2021-07-01','A0418150101',70002017,480,2021),
('2021-07-01','A0418150102',70002018,520,2021),
('2021-08-01','A0518150101',70002019,850,2021),
('2021-08-01','A0518150102',70002020,800,2021),
('2021-08-01','A0518150103',70002017,750,2021);

SELECT COUNT(*) AS dim_customer_rows FROM dim_customer;
SELECT COUNT(*) AS dim_product_rows FROM dim_product;
SELECT COUNT(*) AS fact_gross_price_rows FROM fact_gross_price;
SELECT COUNT(*) AS fact_manufacturing_cost_rows FROM fact_manufacturing_cost;
SELECT COUNT(*) AS fact_pre_invoice_deductions_rows FROM fact_pre_invoice_deductions;
SELECT COUNT(*) AS fact_sales_monthly_rows FROM fact_sales_monthly;


USE atliq_hardware;

-- Create dim_date table
CREATE TABLE dim_date (
    date DATE,
    fiscal_year INT,
    quarter VARCHAR(10)
);

-- Insert dim_date data
INSERT INTO dim_date VALUES
('2018-09-01',2019,'Q1'),
('2018-10-01',2019,'Q1'),
('2018-11-01',2019,'Q1'),
('2018-12-01',2019,'Q2'),
('2019-01-01',2019,'Q2'),
('2019-02-01',2019,'Q2'),
('2019-03-01',2019,'Q3'),
('2019-04-01',2019,'Q3'),
('2019-05-01',2019,'Q3'),
('2019-06-01',2019,'Q4'),
('2019-07-01',2019,'Q4'),
('2019-08-01',2019,'Q4'),
('2019-09-01',2020,'Q1'),
('2019-10-01',2020,'Q1'),
('2019-11-01',2020,'Q1'),
('2019-12-01',2020,'Q2'),
('2020-01-01',2020,'Q2'),
('2020-02-01',2020,'Q2'),
('2020-03-01',2020,'Q3'),
('2020-04-01',2020,'Q3'),
('2020-05-01',2020,'Q3'),
('2020-06-01',2020,'Q4'),
('2020-07-01',2020,'Q4'),
('2020-08-01',2020,'Q4'),
('2020-09-01',2021,'Q1'),
('2020-10-01',2021,'Q1'),
('2020-11-01',2021,'Q1'),
('2020-12-01',2021,'Q2'),
('2021-01-01',2021,'Q2'),
('2021-02-01',2021,'Q2'),
('2021-03-01',2021,'Q3'),
('2021-04-01',2021,'Q3'),
('2021-05-01',2021,'Q3'),
('2021-06-01',2021,'Q4'),
('2021-07-01',2021,'Q4'),
('2021-08-01',2021,'Q4');

SELECT COUNT(*) AS dim_date_rows FROM dim_date;



USE atliq_hardware;

-- Which markets does Atliq Exclusive operate in within the APAC region?

SELECT DISTINCT market 
FROM dim_customer
WHERE customer = 'Atliq Exclusive' 
AND region = 'APAC'
ORDER BY market; 


-- What is the percentage of unique products increase in 2021 vs 2020?

WITH product_count AS (
    SELECT 
        SUM(CASE WHEN fiscal_year = 2020 THEN 1 ELSE 0 END) AS unique_products_2020,
        SUM(CASE WHEN fiscal_year = 2021 THEN 1 ELSE 0 END) AS unique_products_2021
    FROM (
        SELECT DISTINCT product_code, fiscal_year
        FROM fact_sales_monthly
    ) AS unique_products
)
SELECT 
    unique_products_2020,
    unique_products_2021,
    ROUND((unique_products_2021 - unique_products_2020) * 100.0 / unique_products_2020, 2) 
    AS percentage_change
FROM product_count;


-- Provide a report with all the unique product counts for each segment, sorted by product count descending.

SELECT segment,
COUNT(DISTINCT product_code) AS product_count
FROM dim_product
GROUP BY segment
ORDER BY product_count DESC; 


-- Which segment had the most increase in unique products in 2021 vs 2020?

WITH product_2020 AS (
    SELECT p.segment, 
           COUNT(DISTINCT s.product_code) AS product_count_2020
    FROM fact_sales_monthly s
    JOIN dim_product p ON s.product_code = p.product_code
    WHERE s.fiscal_year = 2020
    GROUP BY p.segment
),
product_2021 AS (
    SELECT p.segment, 
           COUNT(DISTINCT s.product_code) AS product_count_2021
    FROM fact_sales_monthly s
    JOIN dim_product p ON s.product_code = p.product_code
    WHERE s.fiscal_year = 2021
    GROUP BY p.segment
)
SELECT 
    p20.segment,
    p20.product_count_2020,
    p21.product_count_2021,
    (p21.product_count_2021 - p20.product_count_2020) AS difference
FROM product_2020 p20
JOIN product_2021 p21 ON p20.segment = p21.segment
ORDER BY difference DESC;


-- Get the products that have the highest and lowest manufacturing costs.

SELECT 
    f.product_code,
    p.product,
    f.manufacturing_cost
FROM fact_manufacturing_cost f
JOIN dim_product p ON f.product_code = p.product_code
WHERE f.manufacturing_cost = (SELECT MAX(manufacturing_cost) FROM fact_manufacturing_cost)
   OR f.manufacturing_cost = (SELECT MIN(manufacturing_cost) FROM fact_manufacturing_cost)
ORDER BY f.manufacturing_cost DESC;


-- Top 5 customers with highest average pre invoice discount percentage in 2021 in the Indian market.

SELECT TOP 5
    c.customer_code,
    c.customer,
    ROUND(AVG(f.pre_invoice_discount_pct) * 100, 2) AS average_discount_percentage
FROM fact_pre_invoice_deductions f
JOIN dim_customer c ON f.customer_code = c.customer_code
WHERE f.fiscal_year = 2021
AND c.market = 'India'
GROUP BY c.customer_code, c.customer
ORDER BY average_discount_percentage DESC;


-- Complete report of gross sales amount for Atliq Exclusive each month.

SELECT 
    DATENAME(MONTH, s.date) AS month_name,
    MONTH(s.date) AS month_number,
    s.fiscal_year,
    ROUND(SUM(s.sold_quantity * g.gross_price) / 1000000, 2) AS gross_sales_amount_mln
FROM fact_sales_monthly s
JOIN fact_gross_price g ON s.product_code = g.product_code 
    AND s.fiscal_year = g.fiscal_year
JOIN dim_customer c ON s.customer_code = c.customer_code
WHERE c.customer = 'Atliq Exclusive'
GROUP BY DATENAME(MONTH, s.date), MONTH(s.date), s.fiscal_year
ORDER BY s.fiscal_year, month_number;


-- Which quarter of 2020 had the maximum total sold quantity?

SELECT 
    d.quarter,
    SUM(s.sold_quantity) AS total_sold_quantity
FROM fact_sales_monthly s
JOIN dim_date d ON s.date = d.date
WHERE s.fiscal_year = 2020
GROUP BY d.quarter
ORDER BY total_sold_quantity DESC;

-- Which channel brought the most gross sales in 2021 and what was its contribution percentage?

WITH channel_sales AS (
    SELECT 
        c.channel,
        ROUND(SUM(s.sold_quantity * g.gross_price) / 1000000, 2) AS gross_sales_mln
    FROM fact_sales_monthly s
    JOIN fact_gross_price g ON s.product_code = g.product_code 
        AND s.fiscal_year = g.fiscal_year
    JOIN dim_customer c ON s.customer_code = c.customer_code
    WHERE s.fiscal_year = 2021
    GROUP BY c.channel
)
SELECT 
    channel,
    gross_sales_mln,
    ROUND(gross_sales_mln * 100.0 / SUM(gross_sales_mln) OVER(), 2) AS percentage
FROM channel_sales
ORDER BY gross_sales_mln DESC;


-- Top 3 products in each division with highest sold quantity in 2021.

WITH ranked_products AS (
    SELECT 
        p.division,
        p.product_code,
        p.product,
        SUM(s.sold_quantity) AS total_sold_quantity,
        RANK() OVER(PARTITION BY p.division ORDER BY SUM(s.sold_quantity) DESC) AS rank_order
    FROM fact_sales_monthly s
    JOIN dim_product p ON s.product_code = p.product_code
    WHERE s.fiscal_year = 2021
    GROUP BY p.division, p.product_code, p.product
)
SELECT 
    division,
    product_code,
    product,
    total_sold_quantity,
    rank_order
FROM ranked_products
WHERE rank_order <= 3
ORDER BY division, rank_order;