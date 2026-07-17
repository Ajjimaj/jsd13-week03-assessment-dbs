-- Task 3: Staff Performance Review
-- At the end of the month, the owner wants to reward the hardest-working cashiers.
-- To decide fairly, they want to see how many orders each staff member has processed,
-- with the busiest staff member appearing at the top of the list.
--
-- Hint: Write a query to find the total number of orders processed by each staff member.
-- The result should show the staff member's full name (concatenated) and their total order count,
-- ordered by the count in descending order.
SELECT
    concat(st.first_name, ' ', st.last_name) AS full_name,
    SUM(od.total_price) AS total_order_count
FROM staff AS st
LEFT JOIN orders AS od ON od.staff_id = st.staff_id
GROUP BY 1
ORDER BY 2 DESC NULLS LAST;

-- Bonus: The dataset is identical in the MongoDB database, meaning the same business insight can be retrieved.
-- Write the equivalent query for MongoDB. See query_task3_bonus.mongodb.js

-- ---------------------------------------------------------------
-- Your thinking process (required)
-- ---------------------------------------------------------------
-- Before writing your query, explain in your own words how you
-- interpreted the task, what data you need, which table(s) are
-- involved, and what SQL concepts you plan to use.
-- Write in English or Thai. Do not skip this step.
--
-- Your thinking:
-- จากโจทย์ต้องการ ชื่อเต็มของ staff แต่ละคนให้อยู่ใน field เดียวกัน และยอดขายของ staff แต่ละคน โดยเรียงยอดจากมากไปน้อย
-- ดูว่าต้องใช้ table ไหน join กับ table ไหน และดู PK FK จาก ER Diagram ในเว็บ supabase
-- หลังจากดูข้อมูลใน database ต้อง join 02_staff เข้ากับ 06_orders จาก ER Diagram ต้องเชื่อมด้วย staff_id
-- ตอนแรกเราตั้ง order table เป็นฝั่งซ้ายและ join ด้วย (INNER) JOIN พอกลับไปอ่านโจทย์บอกว่า each staff member
-- เลยเปลี่ยนเป็นตั้ง staff table ไว้ฝั่งซ้ายแทนและใช้ LEFT JOIN เพื่อให้ข้อมูล staff ทุกคนแสดงใน result set
-- ตอนแรกเห็นค่า NULL มันขึ้นด้านบนเลยไปหาข้อมูลกับแอบถามผู้ช่วยเลยใส่ NULLS LAST เพื่อให้ค่า NULL อยู่ล่างสุดของ result set
-- SELECT เลือกคอลัมน์ชื่อกับสกุลในตาราง staff ที่ย่อชื่อไว้ว่า st โดยใช้ concat ในการเชื่อม string ให้ชื่อและนามสกุลอยู่ในคอลัมน์เดียวกัน และตั้งชื่อหัวตารางใหม่เป็น full_name 
-- และเลือกคอลัมน์ total_price จากตาราง orders ตั้งชื่อเล่นไว้ว่า od เพื่อหาผลรวมของยอดขาย
-- ตอนแรกรันไม่ออกเพราว่าเราลืม GROUP BY เลยมาใส่เพื่อบอกว่าต้องจัดกลุ่มของยอดขายด้วย 1 ก็คือชื่อของพนักงาน
-- และเราก็ใช้ ORDER BY เพื่อเรียงข้อมูลยอดขายจากมากไปน้อย