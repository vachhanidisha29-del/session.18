CREATE DATABASE IF NOT EXISTS society_energy_db;

USE hrdb;

CREATE TABLE IF NOT EXISTS meter_readings (
reading_id INT PRIMARY KEY,
flat_no VARCHAR(10),
wing CHAR(1),
reading_date DATE,
units_kwh INT,
rate_per_unit DECIMAL(4,2)
);

INSERT INTO meter_readings
(reading_id, flat_no, wing, reading_date, units_kwh, rate_per_unit)
VALUES
-- Wing A
(1, 'A-101', 'A', '2026-07-05', 120, 5.50),
(2, 'A-101', 'A', '2026-08-05', 150, 6.00),
(3, 'A-101', 'A', '2026-09-05', 180, 6.50),

(4, 'A-102', 'A', '2026-07-05', 200, 5.75),
(5, 'A-102', 'A', '2026-08-05', 220, 6.25),
(6, 'A-102', 'A', '2026-09-05', 250, 6.75),

(7, 'A-103', 'A', '2026-07-05', 100, 5.50),
(8, 'A-103', 'A', '2026-08-05', 130, 6.00),
(9, 'A-103', 'A', '2026-09-05', 160, 6.50),

(10, 'A-104', 'A', '2026-07-05', 300, 6.00),
(11, 'A-104', 'A', '2026-08-05', 320, 6.50),
(12, 'A-104', 'A', '2026-09-05', 350, 7.00),

-- Wing B
(13, 'B-201', 'B', '2026-07-05', 150, 5.75),
(14, 'B-201', 'B', '2026-08-05', 170, 6.25),
(15, 'B-201', 'B', '2026-09-05', 190, 6.75),

(16, 'B-202', 'B', '2026-07-05', 250, 6.00),
(17, 'B-202', 'B', '2026-08-05', 280, 6.50),
(18, 'B-202', 'B', '2026-09-05', 300, 7.00),

(19, 'B-203', 'B', '2026-07-05', 180, 5.50),
(20, 'B-203', 'B', '2026-08-05', 210, 6.00),
(21, 'B-203', 'B', '2026-09-05', 240, 6.50),

(22, 'B-204', 'B', '2026-07-05', 350, 6.50),
(23, 'B-204', 'B', '2026-08-05', 380, 7.00),
(24, 'B-204', 'B', '2026-09-05', 400, 7.50),

-- Wing C
(25, 'C-301', 'C', '2026-07-05', 90, 5.50),
(26, 'C-301', 'C', '2026-08-05', 110, 6.00),
(27, 'C-301', 'C', '2026-09-05', 140, 6.50),

(28, 'C-302', 'C', '2026-07-05', 220, 6.00),
(29, 'C-302', 'C', '2026-08-05', 250, 6.50),
(30, 'C-302', 'C', '2026-09-05', 280, 7.00),

(31, 'C-303', 'C', '2026-07-05', 320, 6.50),
(32, 'C-303', 'C', '2026-08-05', 350, 7.00),
(33, 'C-303', 'C', '2026-09-05', 380, 7.50),

(34, 'C-304', 'C', '2026-07-05', 400, 7.00),
(35, 'C-304', 'C', '2026-08-05', 420, 7.25),
(36, 'C-304', 'C', '2026-09-05', 450, 7.50);


-- Q2
CREATE OR REPLACE VIEW v_monthly_flat_bill AS
SELECT
flat_no,
wing,
MONTH(reading_date) AS bill_month,
units_kwh,
ROUND(units_kwh * rate_per_unit, 2) AS bill_amount_inr
FROM meter_readings;

SELECT * FROM v_monthly_flat_bill;

-- Q3

CREATE OR REPLACE VIEW v_wing_a_readings AS
SELECT *
FROM meter_readings
WHERE wing = 'A';

SELECT * FROM v_wing_a_readings;

UPDATE v_wing_a_readings
SET units_kwh = 140
WHERE reading_id = 1;


SELECT *
FROM meter_readings
WHERE reading_id = 1;

-- Q4 
SELECT
wing,
SUM(units_kwh) AS total_units,
ROUND(AVG(units_kwh * rate_per_unit), 2) AS average_bill
FROM meter_readings
GROUP BY wing;

SELECT * FROM v_wing_summary;

SHOW FULL TABLES
WHERE Table_type = 'VIEW';

SELECT COUNT(*) AS total_readings
FROM meter_readings;






