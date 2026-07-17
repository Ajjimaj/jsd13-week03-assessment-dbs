-- Task 4 Bonus: Total Revenue Summary
-- At the end of the trading period, the owner wants a single figure that shows how much revenue
-- the truck has generated across all recorded orders. This number will be used in their
-- financial summary report, so the result should be returned as a single value named total_revenue.
--
-- The dataset is identical in PostgreSQL — the same business insight can be retrieved.
--
-- Hint: Write a query that uses an aggregate function on the Orders table
-- to sum the total_price across all orders, returning the result as total_revenue.
SELECT
    SUM(total_price) total_revenue
FROM orders;

-- ---------------------------------------------------------------
-- Your thinking process (required)
-- ---------------------------------------------------------------
-- Before writing your query, explain in your own words how you
-- interpreted the task, what data you need, which table(s) are
-- involved, and what SQL concepts you plan to use.
-- Write in English or Thai. Do not skip this step.
--
-- Your thinking:
/*
    จากโจทย์ result ที่ได้ต้องเป็นคอลัมน์ที่ชื่อว่า total_revenue
    ต้องเข้าไปดึงข้อมูลจากตาราง Orders มา เพื่อดึงข้อมูล total_price มา
    ใช้ SELECT เพื่อเลือกคอลัมน์ total_price และคลอบด้วย function SUM() เพื่อหาผลรวมของ total_price
    และตั้งชื่อใหม่ให้คอลัมน์ว่า total_revenue
*/
