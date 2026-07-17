-- Task 4: Supplier Dependency Check
-- The manager has just heard that 'Freshest Farm Produce' may be delayed on their next delivery.
-- Before deciding whether to source from an alternative supplier, they need to know exactly
-- which ingredients depend on that supplier, so they can assess the impact on the menu.
--
-- Hint: Write a query to find the names of all ingredients supplied by 'Freshest Farm Produce'.

-- preview recipt_items
-- SELECT * FROM recipeitems;

SELECT
    ingredients.name ingredient_name
    --suppliers.name
FROM ingredients
JOIN suppliers ON suppliers.supplier_id = ingredients.supplier_id
WHERE suppliers.name = 'Freshest Farm Produce';

-- Bonus: The dataset is identical in the MongoDB database, meaning the same business insight can be retrieved.
-- Write the equivalent query for MongoDB. See query_task4_bonus.mongodb.js

-- ---------------------------------------------------------------
-- Your thinking process (required)
-- ---------------------------------------------------------------
-- Before writing your query, explain in your own words how you
-- interpreted the task, what data you need, which table(s) are
-- involved, and what SQL concepts you plan to use.
-- Write in English or Thai. Do not skip this step.
--
-- Your thinking:
-- ต้องการชื่อวัตถุดิบทั้งหมดที่มาจาก Freshest Farm Produce supplier
-- ตารางที่เกี่ยวข้องที่ต้อง JOIN กันมีอะไรบ้าง? จากที่ดูข้อมูลใน database ก็คือมี Suppliers, Ingredients
-- ดู PK FK จาก ER diagram ว่าต้องใช้ key อะไร ก็คือใช้ supplier_id ในการ JOIN
-- ใช้ SELECT เลือกคอลัมน์ชื่อวัตถุดิบจากตารางวัตถุดิบ และตั้งชื่อใหม่ให้เป็น ingredient_name
-- หลัง JOIN ก็ใช้ WHERE ในการ filter Freshest Farm Produce supplier จากตาราง suppliers