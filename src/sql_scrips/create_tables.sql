

-- 1. Create the table
CREATE OR REPLACE TABLE sales (
  sale_id       BIGINT,
  sale_date     DATE,
  customer_id   INT,
  product_name  STRING,
  category      STRING,
  region        STRING,
  quantity      INT,
  unit_price    DECIMAL(10,2),
  total_amount  DECIMAL(12,2)
) USING DELTA;

-- 2. Add comments to the columns for better answers by agent
COMMENT ON COLUMN sales.total_amount IS 'Revenue for the sale: quantity * unit_price';
COMMENT ON COLUMN sales.region IS 'Sales region: North, South, East or West';
COMMENT ON COLUMN sales.category IS 'Product category, e.g. Computers, Mobile, Audio';

-- 3. Insert 100 sample records
INSERT INTO sales
SELECT
  id                                                        AS sale_id,
  date_add(DATE'2026-01-01', CAST(pmod(id * 11, 365) AS INT)) AS sale_date,
  CAST(1000 + pmod(id * 13, 25) AS INT)                     AS customer_id,
  element_at(array('Laptop','Phone','Tablet','Monitor','Keyboard','Mouse','Headphones','Webcam'),
             CAST(pmod(id, 8) AS INT) + 1)                  AS product_name,
  element_at(array('Computers','Mobile','Mobile','Displays','Accessories','Accessories','Audio','Accessories'),
             CAST(pmod(id, 8) AS INT) + 1)                  AS category,
  element_at(array('North','South','East','West'),
             CAST(pmod(id * 3, 4) AS INT) + 1)              AS region,
  CAST(pmod(id * 5, 5) + 1 AS INT)                          AS quantity,
  CAST(element_at(array(1200.00, 800.00, 450.00, 300.00, 60.00, 25.00, 150.00, 80.00),
             CAST(pmod(id, 8) AS INT) + 1) AS DECIMAL(10,2)) AS unit_price,
  CAST((pmod(id * 5, 5) + 1) *
       element_at(array(1200.00, 800.00, 450.00, 300.00, 60.00, 25.00, 150.00, 80.00),
             CAST(pmod(id, 8) AS INT) + 1) AS DECIMAL(12,2)) AS total_amount
FROM range(1, 101);   -- ids 1..100
