-- Task 2 Bonus: Shift Activity Report
-- Jane Doe has an upcoming performance review and the manager wants to look at her order history
-- ahead of the meeting. They only need to see when each order was placed and what it was worth —
-- no other details are required for this particular review.
--
-- The dataset is identical in PostgreSQL — the same business insight can be retrieved.
--
-- Hint: Write a query to find the order_date and total_price from the Orders table
-- for all orders handled by Jane Doe. You will need to join with the Staff table
-- to filter by the staff member's name.

SELECT
    orders.order_date,
    orders.total_price
FROM orders
JOIN staff ON orders.staff_id = staff.staff_id
WHERE staff.first_name = 'Jane' AND staff.last_name = 'Doe'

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
    จากโจทย์ข้อมูลที่ต้องการคือ order_date และ total_price ของที่ดูแลโดยพนักงานชื่อ Jane Doe
    ต้องเข้าไปดึงข้อมูลจากตาราง orders และ staff
    โดยใช้ SELECT เลือกคอลัมน์ order_date และ total_price จากตารางชื่อ orders
    จาก ER Diagram ต้อง JOIN ตาราง orders และตาราง staff ด้วย staff_id เพื่อดึงข้อมูลของพนักงานมารวมกับ order
    และใช้ WHERE เป็นเงื่อนไขในการ filter ชื่อของพนักงานที่ชื่อ Jane Doe 
    เนื่องจากใน database เก็บข้อมูลชื่อและนามสกุลแยกคอลัมน์กันจึงใช้ AND operator เข้ามาช่วยในการกรองเงื่อนไขให้ทั้งชื่อและนามสกุลต้องเป็นจริงทั้งคู่
*/
