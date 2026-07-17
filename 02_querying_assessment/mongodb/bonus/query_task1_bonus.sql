-- Task 1 Bonus: Budget Meal Deal
-- The owner wants to introduce a budget-friendly meal deal promotion and needs to identify
-- which menu items could be included. To qualify, an item must be priced under $10.00,
-- so they can offer good value without cutting too deep into margins.
--
-- The dataset is identical in PostgreSQL — the same business insight can be retrieved.
--
-- Hint: Write a query to find the name and price of all rows in the MenuItems table
-- where the price is less than 10.

SELECT
    name,
    price
FROM menuitems
WHERE price < 10;

-- ---------------------------------------------------------------
-- Your thinking process (required)
-- ---------------------------------------------------------------
-- Before writing your query, explain in your own words how you
-- interpreted the task, what data you need, which table(s) are
-- involved, and what SQL concepts you plan to use.
-- Write in English or Thai. Do not skip this step.
--
-- Your thinking:
/*  จากโจทย์ข้อมูลที่ต้องการคือ ชื่อเมนู และ ราคาของเมนู ที่มีราคาน้อยกว่า 10 เหรียญ
    ต้องเข้าไปดึงข้อมูลจากตาราง menuitems
    โดยใช้ SELECT ในการเลือกคอลัมน์ที่ต้องการก็คือ ชื่อเมนูคือคอลัมน์ name และราคาชื่อคอลัมน์ price
    ใช้ WHERE เป็นเงื่อนไขในการ filter ราคาของเมนู
*/
