-- Task 1: Sides Menu Board
-- The owner wants to update the printed menu board that displays only the side dishes.
-- They need a list of every item in the 'Side' category along with its current price,
-- so the designer can produce an accurate board without having to check each item manually.
--
-- Hint: Write a query to find the name and price of all menu items that are in the 'Side' category.
SELECT 
    name,
    price,
    category
FROM menuitems
WHERE category = 'Side'


-- Bonus: The dataset is identical in the MongoDB database, meaning the same business insight can be retrieved.
-- Write the equivalent query for MongoDB. See query_task1_bonus.mongodb.js

-- ---------------------------------------------------------------
-- Your thinking process (required)
-- ---------------------------------------------------------------
-- Before writing your query, explain in your own words how you
-- interpreted the task, what data you need, which table(s) are
-- involved, and what SQL concepts you plan to use.
-- Write in English or Thai. Do not skip this step.
--
-- Your thinking:
-- โจทย์ต้องการทราบ price ของเมนู side dishes เราเลยเข้าไปดูข้อมูลใน database ว่ามีตารางอะไรบ้าง
-- ตารางที่เก็บข้อมูลรายการอาหารชื่อตารางว่าอะไร ตารางที่เก็บรายการอาหารชื่อว่า menuitems แล้วก็เข้าไปดูว่ามี field ที่เก็บข้อมูลที่เราต้องการมีชื่อว่าอะไร
-- ข้อมูลที่ต้องการก็คือ ชื่อเมนูอาหารที่อยู่ใน side dishes category และราคาของ side dishes
-- เข้าไปดึงข้อมูล name, price จากตาราง menuitems ใน field ที่เก็บข้อมูลของ name, price และ side dishes
-- ใช้ SELECT ในการเลือกคอลัมน์ name price และ category WHERE ในการ filter category
-- ตอนแรกเราไม่แน่ใจว่าใน category ของ side dishes record ใช้คำว่าอะไรเราเลยเข้าไปดูใน mock-db-sql 04_menu_items ก่อน
-- แล้วค่อยใช้ WHERE category = 'Side' เพื่อ filter 