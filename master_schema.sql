CREATE DATABASE IF NOT EXISTS ccinfom_rental_db;
USE ccinfom_rental_db;

-- ============================================================================
-- DROP TABLES (CHILD / TRANSACTION TABLES FIRST, PARENT TABLES LAST)
-- ============================================================================
DROP TABLE IF EXISTS rental_records;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS vehicles;
DROP TABLE IF EXISTS rental_agents;

-- ============================================================================
-- ZONE 2: PARENT / MASTER TABLES (NO FOREIGN KEYS)
-- ============================================================================

-- [PATRICIA NAUI] vehicles table
CREATE TABLE vehicles (
  vehicle_id bigint NOT NULL,
  make varchar(30) NOT NULL,
  model varchar(30) NOT NULL,
  category enum('CHILLER VAN','FREEZER VAN','MULTI-TEMPERATURE VAN','AMBIENT DRY VAN','REFRIGERATED BOX TRUCK','HEAVY REEFER TRUCK') NOT NULL,
  weight_limit decimal(10,2) NOT NULL,
  volume_limit decimal(10,2) NOT NULL,
  daily_rate decimal(10,2) NOT NULL,
  monthly_rate decimal(10,2) NOT NULL,
  status enum('AVAILABLE','RESERVED','RENTED','UNDER MAINTENANCE','RETIRED') NOT NULL DEFAULT 'AVAILABLE',
  PRIMARY KEY (vehicle_id)
);

-- [AJ BAKING] Paste customers CREATE TABLE statements here
CREATE TABLE customers (
    customer_id BIGINT NOT NULL AUTO_INCREMENT,
    business_name VARCHAR(150) NOT NULL,
    company_type VARCHAR(50) NOT NULL,
    representative_first_name VARCHAR(100) NOT NULL,
    representative_last_name VARCHAR(100) NOT NULL,
    representative_contact_no VARCHAR(30) NOT NULL,
    registration_date DATE NOT NULL,
    PRIMARY KEY (customer_id)
);

-- [NO MEMBER YET] Paste rental_agents CREATE TABLE statements here
CREATE TABLE rental_agents (
    agent_id INT NOT NULL AUTO_INCREMENT,
    full_name VARCHAR(150) NOT NULL,
    phone VARCHAR(30),
    monthly_quota DECIMAL(12,2) NOT NULL DEFAULT 0.00,
    status ENUM('Active', 'Inactive') NOT NULL DEFAULT 'Active',
    PRIMARY KEY (agent_id)
);

-- ============================================================================
-- ZONE 3: CHILD / TRANSACTION TABLES (CONTAIN FOREIGN KEYS)
-- Make sure FK data types match parent PKs (e.g., vehicle_id MUST be BIGINT).
-- ============================================================================

-- [CJ TAN / SHARED] Rental Record Table
CREATE TABLE rental_records (
  rental_id int NOT NULL AUTO_INCREMENT,
  customer_id int NOT NULL,
  vehicle_id bigint NOT NULL,
  agent_id int NOT NULL,
  lease_start_date date NOT NULL,
  lease_end_date date NOT NULL,
  rate_type varchar(20) NOT NULL,
  agreed_rate decimal(10,2) NOT NULL,
  total_contract_value decimal(12,2) NOT NULL,
  PRIMARY KEY (rental_id)
);

-- [GROUPMATE B] Paste child/transaction CREATE TABLE statement here


-- ============================================================================
-- ZONE 4: SAMPLE DATA (INSERT PARENT ROWS FIRST, CHILD ROWS SECOND)
-- ============================================================================

-- [PATRICIA NAUI]
USE ccinfom_rental_db;

INSERT INTO vehicles (
    vehicle_id, make, model, category,
    weight_limit, volume_limit, daily_rate, monthly_rate, status
) VALUES
(1583920476, 'Toyota', 'Lite Ace Dry Cargo', 'AMBIENT DRY VAN', 800.00, 3.50, 2100.00, 50000.00, 'AVAILABLE'),
(1948273650, 'Mitsubishi', 'L300 FB Freezer', 'FREEZER VAN', 1000.00, 5.50, 3500.00, 85000.00, 'AVAILABLE'),
(2749103856, 'Fuso', 'Canter FE73 Reefer', 'REFRIGERATED BOX TRUCK', 3000.00, 16.50, 6800.00, 165000.00, 'AVAILABLE'),
(3094857162, 'Foton', 'Gratour TM Multi-Temp', 'MULTI-TEMPERATURE VAN', 1200.00, 7.20, 4200.00, 102000.00, 'UNDER MAINTENANCE'),
(3195847260, 'Isuzu', 'Traviz L Aluminum Van', 'AMBIENT DRY VAN', 1400.00, 8.50, 3100.00, 74000.00, 'AVAILABLE'),
(3917462850, 'Nissan', 'NV350 Urvan Freezer', 'FREEZER VAN', 1050.00, 5.80, 3700.00, 89000.00, 'RENTED'),
(4692058173, 'Hino', '500 Series Super Reefer', 'HEAVY REEFER TRUCK', 10500.00, 42.00, 13800.00, 330000.00, 'AVAILABLE'),
(4829104721, 'Toyota', 'Lite Ace Reefer', 'CHILLER VAN', 750.00, 3.20, 2800.00, 68000.00, 'AVAILABLE'),
(5283940176, 'Hino', '300 Series Cold Box', 'REFRIGERATED BOX TRUCK', 3200.00, 18.00, 7000.00, 170000.00, 'AVAILABLE'),
(5729401836, 'Kia', 'K2500 Karga Multi-Temp', 'MULTI-TEMPERATURE VAN', 1300.00, 7.50, 4400.00, 106000.00, 'AVAILABLE'),
(6173829405, 'Isuzu', 'Traviz Dual-Zone', 'MULTI-TEMPERATURE VAN', 1350.00, 7.80, 4500.00, 110000.00, 'AVAILABLE'),
(6204819375, 'Hyundai', 'Staria Cargo Chiller', 'CHILLER VAN', 900.00, 4.50, 3200.00, 76000.00, 'AVAILABLE'),
(6472019384, 'Mitsubishi', 'L300 FB Dry Van', 'AMBIENT DRY VAN', 1050.00, 6.20, 2600.00, 62000.00, 'RENTED'),
(7391048265, 'Suzuki', 'Carry Utility Chiller', 'CHILLER VAN', 650.00, 2.80, 2500.00, 60000.00, 'RENTED'),
(7841920365, 'Isuzu', 'NPR85K Cold Storage', 'REFRIGERATED BOX TRUCK', 3800.00, 21.00, 7800.00, 188000.00, 'RESERVED'),
(8136492057, 'Isuzu', 'FVR34Q Heavy Reefer', 'HEAVY REEFER TRUCK', 9500.00, 38.00, 12500.00, 300000.00, 'RETIRED'),
(8502937461, 'Hyundai', 'H-100 Cold Chain', 'FREEZER VAN', 1100.00, 6.00, 3800.00, 92000.00, 'RESERVED'),
(8750293146, 'Foton', 'Tornado 2E Dry Box', 'AMBIENT DRY VAN', 2000.00, 12.00, 3900.00, 94000.00, 'UNDER MAINTENANCE'),
(9028471635, 'Fuso', 'Fighter FN62 Heavy Reefer', 'HEAVY REEFER TRUCK', 11000.00, 45.00, 14500.00, 348000.00, 'AVAILABLE'),
(9461728304, 'Isuzu', 'NLR77E Refrigerated', 'REFRIGERATED BOX TRUCK', 2500.00, 14.50, 6200.00, 150000.00, 'RENTED'),
(1147283950, 'Toyota', 'Hiace Cargo Chiller', 'CHILLER VAN', 1150.00, 6.40, 3400.00, 82000.00, 'AVAILABLE'),
(1284950371, 'Isuzu', 'QKR77E Chiller Box', 'CHILLER VAN', 1800.00, 10.50, 4600.00, 110000.00, 'AVAILABLE'),
(1429384756, 'Mitsubishi', 'L300 Exceed Chiller', 'CHILLER VAN', 980.00, 5.20, 3100.00, 74000.00, 'RENTED'),
(1693048275, 'Foton', 'View Traveller Chiller', 'CHILLER VAN', 1100.00, 6.10, 3300.00, 79000.00, 'AVAILABLE'),
(1837465920, 'JAC', 'X200 Cold Chiller', 'CHILLER VAN', 1250.00, 6.80, 3450.00, 83000.00, 'RESERVED'),
(2059483716, 'Hino', '200 Series Urban Chiller', 'CHILLER VAN', 1500.00, 8.20, 4100.00, 98000.00, 'AVAILABLE'),
(2194837560, 'Isuzu', 'Traviz S Deep Freezer', 'FREEZER VAN', 1250.00, 7.00, 4000.00, 96000.00, 'AVAILABLE'),
(2375918402, 'Fuso', 'Canter FE71 Freezer', 'FREEZER VAN', 2200.00, 12.00, 5400.00, 130000.00, 'RENTED'),
(2518394760, 'Kia', 'K2500 Sub-Zero Van', 'FREEZER VAN', 1200.00, 6.60, 3900.00, 94000.00, 'AVAILABLE'),
(2894017365, 'Toyota', 'Hiace Commuter Freezer', 'FREEZER VAN', 1080.00, 5.90, 3750.00, 90000.00, 'UNDER MAINTENANCE'),
(3349582017, 'Foton', 'Tornado M2.6 Freezer', 'FREEZER VAN', 1950.00, 11.20, 4900.00, 118000.00, 'AVAILABLE'),
(3582049173, 'Hino', '300 Series Dual-Zone', 'MULTI-TEMPERATURE VAN', 2400.00, 13.50, 5800.00, 140000.00, 'AVAILABLE'),
(3749201856, 'Hyundai', 'HD36L Multi-Temp', 'MULTI-TEMPERATURE VAN', 1850.00, 10.20, 4800.00, 115000.00, 'RENTED'),
(4082937415, 'Mitsubishi', 'Canter Dual-Compartment', 'MULTI-TEMPERATURE VAN', 2100.00, 11.80, 5200.00, 125000.00, 'AVAILABLE'),
(4291837465, 'Nissan', 'NV350 Twin-Temp Van', 'MULTI-TEMPERATURE VAN', 1050.00, 5.70, 4100.00, 98000.00, 'RESERVED'),
(4473829105, 'JAC', 'N35 Dual-Zone Reefer', 'MULTI-TEMPERATURE VAN', 1750.00, 9.60, 4650.00, 112000.00, 'AVAILABLE'),
(4982736451, 'Suzuki', 'Carry Dry Cargo', 'AMBIENT DRY VAN', 700.00, 3.10, 2000.00, 48000.00, 'AVAILABLE'),
(5129384750, 'Hyundai', 'H-100 Shuttle Dry Box', 'AMBIENT DRY VAN', 1150.00, 6.50, 2750.00, 66000.00, 'AVAILABLE'),
(5492837160, 'Kia', 'K2500 Karga Dry Van', 'AMBIENT DRY VAN', 1300.00, 7.40, 2900.00, 70000.00, 'RENTED'),
(5938472610, 'Hino', '300 Series Dry Wingvan', 'AMBIENT DRY VAN', 3500.00, 19.50, 4800.00, 115000.00, 'AVAILABLE'),
(6649201837, 'Isuzu', 'NQR75L Dry Freight', 'AMBIENT DRY VAN', 4200.00, 23.00, 5300.00, 128000.00, 'RETIRED'),
(6893047251, 'Mitsubishi', 'Fuso Fighter FK61 Reefer', 'REFRIGERATED BOX TRUCK', 4800.00, 25.00, 8900.00, 214000.00, 'AVAILABLE'),
(7129384056, 'Hino', '500 Series FC9J Reefer', 'REFRIGERATED BOX TRUCK', 5200.00, 27.50, 9400.00, 226000.00, 'RENTED'),
(7583920146, 'Foton', 'Tornado 4.2C Cold Box', 'REFRIGERATED BOX TRUCK', 3600.00, 20.00, 7400.00, 178000.00, 'AVAILABLE'),
(7964820135, 'Hyundai', 'HD78 Refrigerated Van', 'REFRIGERATED BOX TRUCK', 4100.00, 22.00, 8100.00, 195000.00, 'UNDER MAINTENANCE'),
(8349201756, 'JAC', 'N75 Cold Chain Truck', 'REFRIGERATED BOX TRUCK', 3900.00, 21.50, 7700.00, 185000.00, 'AVAILABLE'),
(8920471638, 'Hino', '700 Series Profia Reefer', 'HEAVY REEFER TRUCK', 14000.00, 52.00, 16800.00, 405000.00, 'AVAILABLE'),
(9184726350, 'Isuzu', 'Giga CYZ52 Heavy Reefer', 'HEAVY REEFER TRUCK', 13500.00, 50.00, 16200.00, 390000.00, 'RENTED'),
(9375820416, 'Fuso', 'Super Great Heavy Reefer', 'HEAVY REEFER TRUCK', 14500.00, 54.00, 17500.00, 420000.00, 'RESERVED'),
(9648201735, 'Foton', 'EST-M Heavy Cold Hauler', 'HEAVY REEFER TRUCK', 9800.00, 39.00, 12900.00, 310000.00, 'AVAILABLE');


-- [AJ BAKING] Paste customers INSERT statements here
USE ccinfom_rental_db;

INSERT INTO customers (
    business_name, company_type,
    representative_first_name, representative_last_name,
    representative_contact_no, registration_date
) VALUES
('Bella Italia Restaurant', 'Restaurant', 'Maria', 'Santos', '09171234567', '2026-01-15'),
('Grill House', 'Restaurant', 'Juan', 'Reyes', '09181234567', '2026-02-10'),
('Sunrise Cafe', 'Restaurant', 'Ana', 'Cruz', '09191234567', '2026-03-05'),
('Fresh Mart Grocery', 'Grocery', 'Pedro', 'Garcia', '09201234567', '2026-01-20'),
('Daily Goods Market', 'Grocery', 'Sofia', 'Lopez', '09211234567', '2026-02-18'),
('Green Basket Grocery', 'Grocery', 'Carlo', 'Mendoza', '09221234567', '2026-04-12'),
('Food Fiesta Catering', 'Catering', 'Lea', 'Torres', '09231234567', '2026-01-25'),
('Golden Plate Catering', 'Catering', 'Miguel', 'Flores', '09241234567', '2026-03-22'),
('Party Feast Catering', 'Catering', 'Nicole', 'Dela Cruz', '09251234567', '2026-05-08'),
('Metro Food Services', 'Restaurant', 'Daniel', 'Lim', '09261234567', '2026-06-10'),
('Prime Grocery Hub', 'Grocery', 'Rachel', 'Tan', '09271234567', '2026-06-15'),
('Savory Catering Co.', 'Catering', 'Kevin', 'Chua', '09281234567', '2026-06-20'),
('Urban Eats Restaurant', 'Restaurant', 'Grace', 'Wong', '09291234567', '2026-06-25'),
('Fresh Harvest Market', 'Grocery', 'Patrick', 'Yu', '09301234567', '2026-07-01'),
('Grand Feast Catering', 'Catering', 'Michelle', 'Lee', '09311234567', '2026-07-05');

-- [NO MEMBER YET] Paste rental_agents INSERT INTO statements here
USE ccinfom_rental_db;

INSERT INTO rental_agents (
    full_name, phone, monthly_quota, status
) VALUES
('Juan Dela Cruz', '09171234567', 500000.00, 'Active'),
('Ana Reyes', '09181234567', 450000.00, 'Active'),
('Mark Santos', '09191234567', 600000.00, 'Active'),
('Carlo Bautista', '09321234567', 400000.00, 'Active'),
('Jessa Navarro', '09331234567', 550000.00, 'Active');

-- [PATRICIA NAUI] Paste rental_records INSERT statements here
USE ccinfom_rental_db;

INSERT INTO rental_records (
    customer_id, vehicle_id, agent_id,
    lease_start_date, lease_end_date,
    rate_type, agreed_rate, total_contract_value
) VALUES
-- Q1-Q2 2025
(1, 1583920476, 1, '2025-02-01', '2025-04-30', 'MONTHLY', 50000.00, 150000.00),
(2, 1948273650, 1, '2025-02-15', '2025-08-14', 'MONTHLY', 85000.00, 510000.00),
(3, 8136492057, 2, '2025-03-01', '2025-08-31', 'MONTHLY', 300000.00, 1800000.00),
(4, 4829104721, 2, '2025-03-10', '2025-03-25', 'DAILY', 2800.00, 42000.00),
(5, 2749103856, 3, '2025-04-01', '2025-09-30', 'MONTHLY', 165000.00, 990000.00),
(1, 6173829405, 1, '2025-05-01', '2025-10-31', 'MONTHLY', 110000.00, 660000.00),
(6, 6649201837, 3, '2025-05-15', '2025-11-14', 'MONTHLY', 128000.00, 768000.00),
(7, 4982736451, 4, '2025-06-05', '2025-06-19', 'DAILY', 2000.00, 28000.00),

-- Q3-Q4 2025
(8, 4692058173, 1, '2025-07-01', '2025-12-31', 'MONTHLY', 330000.00, 1980000.00),
(2, 5283940176, 2, '2025-08-01', '2026-01-31', 'MONTHLY', 170000.00, 1020000.00),
(9, 5729401836, 3, '2025-09-01', '2026-02-28', 'MONTHLY', 106000.00, 636000.00),
(10, 6204819375, 4, '2025-09-12', '2025-09-27', 'DAILY', 3200.00, 48000.00),
(3, 9028471635, 1, '2025-10-01', '2026-03-31', 'MONTHLY', 348000.00, 2088000.00),
(11, 3195847260, 2, '2025-10-15', '2026-04-14', 'MONTHLY', 74000.00, 444000.00),
(4, 1147283950, 5, '2025-11-10', '2025-11-30', 'DAILY', 3400.00, 68000.00),
(12, 6893047251, 3, '2025-11-15', '2026-05-14', 'MONTHLY', 214000.00, 1284000.00),
(5, 2194837560, 4, '2025-12-01', '2025-12-26', 'DAILY', 4000.00, 100000.00),
(6, 8920471638, 1, '2025-12-01', '2026-05-31', 'MONTHLY', 405000.00, 2430000.00),

-- Q1-Q3 2026
(1, 1583920476, 1, '2026-01-15', '2026-07-14', 'MONTHLY', 50000.00, 300000.00),
(7, 2059483716, 2, '2026-02-01', '2026-07-31', 'MONTHLY', 98000.00, 588000.00),
(8, 3582049173, 3, '2026-03-01', '2026-08-31', 'MONTHLY', 140000.00, 840000.00),
(9, 2518394760, 5, '2026-03-10', '2026-03-22', 'DAILY', 3900.00, 46800.00),
(10, 4082937415, 2, '2026-04-01', '2026-09-30', 'MONTHLY', 125000.00, 750000.00),
(11, 5938472610, 4, '2026-05-01', '2026-10-31', 'MONTHLY', 115000.00, 690000.00),
(12, 7583920146, 3, '2026-06-01', '2026-08-31', 'MONTHLY', 178000.00, 534000.00),
(13, 9648201735, 1, '2026-06-15', '2026-09-14', 'MONTHLY', 310000.00, 930000.00),
(14, 1284950371, 5, '2026-07-05', '2026-07-20', 'DAILY', 4600.00, 69000.00),
(15, 3349582017, 4, '2026-08-01', '2026-10-31', 'MONTHLY', 118000.00, 354000.00),

-- Q4 2026
(1, 3917462850, 1, '2026-09-01', '2027-02-28', 'MONTHLY', 89000.00, 534000.00),
(2, 9461728304, 2, '2026-09-15', '2027-03-14', 'MONTHLY', 150000.00, 900000.00),
(3, 7129384056, 1, '2026-10-01', '2027-03-31', 'MONTHLY', 226000.00, 1356000.00),
(4, 9184726350, 3, '2026-10-01', '2027-09-30', 'MONTHLY', 390000.00, 4680000.00),
(5, 3749201856, 2, '2026-10-15', '2027-04-14', 'MONTHLY', 115000.00, 690000.00),
(6, 6472019384, 4, '2026-11-01', '2027-01-31', 'MONTHLY', 62000.00, 186000.00),
(7, 2375918402, 3, '2026-11-01', '2027-04-30', 'MONTHLY', 130000.00, 780000.00),
(8, 7391048265, 5, '2026-11-15', '2027-02-14', 'MONTHLY', 60000.00, 180000.00),
(9, 1429384756, 2, '2026-11-15', '2027-05-14', 'MONTHLY', 74000.00, 444000.00),
(10, 5492837160, 4, '2026-11-20', '2027-02-19', 'MONTHLY', 70000.00, 210000.00),
(11, 1693048275, 5, '2026-11-25', '2026-12-10', 'DAILY', 3300.00, 49500.00),
(12, 5129384750, 1, '2026-11-28', '2026-12-18', 'DAILY', 2750.00, 55000.00),

-- Upcoming Reserved Leases
(13, 7841920365, 2, '2026-12-15', '2027-06-14', 'MONTHLY', 188000.00, 1128000.00),
(14, 8502937461, 3, '2026-12-15', '2027-03-14', 'MONTHLY', 92000.00, 276000.00),
(15, 1837465920, 4, '2026-12-20', '2027-01-04', 'DAILY', 3450.00, 51750.00),
(1, 4291837465, 1, '2027-01-01', '2027-06-30', 'MONTHLY', 98000.00, 588000.00),
(3, 9375820416, 3, '2027-01-01', '2027-12-31', 'MONTHLY', 420000.00, 5040000.00);
