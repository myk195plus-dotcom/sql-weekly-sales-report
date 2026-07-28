-- =========================================================
-- UK Online Retail - Weekly Sales Snapshot Report
-- Step 1: Database setup and data load
-- =========================================================
-- Dataset: "Online Retail" (UK-based online gift retailer)
-- ~541,909 transaction rows, Dec 2010 - Dec 2011
-- Source columns: InvoiceNo, StockCode, Description, Quantity,
--                 InvoiceDate, UnitPrice, CustomerID, Country
-- =========================================================

CREATE DATABASE IF NOT EXISTS kaggle_retail;
USE kaggle_retail;

DROP TABLE IF EXISTS online_retail;

CREATE TABLE online_retail (
    InvoiceNo    VARCHAR(20),
    StockCode    VARCHAR(20),
    Description  VARCHAR(255),
    Quantity     INT,
    InvoiceDate  DATETIME,
    UnitPrice    DECIMAL(10,2),
    CustomerID   INT,
    Country      VARCHAR(50)
);

-- Load the CSV. File must sit inside the server's secure_file_priv
-- directory. Check the path on your machine with:
--   SHOW VARIABLES LIKE 'secure_file_priv';
-- Then copy your CSV into that folder before running this.

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/data.csv'
INTO TABLE online_retail
CHARACTER SET latin1                 -- source file uses Latin-1 encoding (£ symbol etc.)
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(InvoiceNo, StockCode, Description, Quantity, @InvoiceDate, UnitPrice, @CustomerID, Country)
SET
    InvoiceDate = STR_TO_DATE(@InvoiceDate, '%m/%d/%Y %H:%i'),   -- convert US-style date text to DATETIME
    CustomerID  = IF(@CustomerID = '', NULL, @CustomerID);       -- blank CustomerID -> NULL (guest orders)

-- Sanity checks
SELECT COUNT(*) AS total_rows FROM online_retail;                -- expect 541909
SELECT * FROM online_retail LIMIT 10;
SELECT COUNT(*) AS guest_orders FROM online_retail WHERE CustomerID IS NULL;
SELECT COUNT(*) AS cancelled_orders FROM online_retail WHERE InvoiceNo LIKE 'C%';
