-- 1. See your data (optional)
SELECT  
*
FROM fmcg;

-- Step 3: Add calculated insight columns
ALTER TABLE fmcg ADD COLUMN COGS DECIMAL(10,2);
ALTER TABLE fmcg ADD COLUMN EOQ DECIMAL(10,2);
ALTER TABLE fmcg ADD COLUMN delivery_delay INT;
ALTER TABLE fmcg ADD COLUMN stock_used INT;
ALTER TABLE fmcg ADD COLUMN profit_per_order DECIMAL(10,2);
ALTER TABLE fmcg ADD COLUMN delivery_days DECIMAL(10,2);
ALTER TABLE fmcg ADD COLUMN avg_inventory DECIMAL(10,2);
ALTER TABLE fmcg ADD COLUMN inventory_turnover DECIMAL(10,2);

-- Step 4: Update COGS (70% of product_price × quantity_ordered)
UPDATE fmcg
SET COGS = (product_price  * quantity_ordered);

-- Step 5: Update EOQ (√((2 × D × S) / H), S = 50, H = 10% of product_price)
UPDATE fmcg
SET EOQ = SQRT((2 * quantity_ordered * 50) / (product_price * 0.10));



-- Step 6: Update stock used
UPDATE fmcg
SET stock_used = beginning_stock - Ending_stock;

-- Step 7: Update profit per order
UPDATE fmcg
SET profit_per_order = order_value - (COGS + shipping_cost);

-- Step 8: Update delivery days
UPDATE fmcg
SET delivery_days = DATEDIFF(Actual_delivery_date, Estimated_delivery_date);

UPDATE fmcg
SET avg_inventory = (((beginning_stock + Ending_stock)/ (2 )) * product_price);

update fmcg
set inventory_turnover = (COGS / avg_inventory);













