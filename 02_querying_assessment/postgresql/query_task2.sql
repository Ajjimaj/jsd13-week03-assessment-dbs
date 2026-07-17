-- Task 2: Kitchen Staff Contact List
-- The manager has a last-minute change to the kitchen prep schedule and needs to notify
-- all cooks as soon as possible. They need the full names of every staff member
-- whose role is 'Cook' so they can be contacted directly.
--
-- Hint: Write a query to list the first_name and last_name of all staff members whose role is 'Cook'.
SELECT
    first_name,
    last_name
FROM staff
WHERE role = 'Cook'
-- Bonus: The dataset is identical in the MongoDB database, meaning the same business insight can be retrieved.
-- Write the equivalent query for MongoDB. See query_task2_bonus.mongodb.js

-- ---------------------------------------------------------------
-- Your thinking process (required)
-- ---------------------------------------------------------------
-- Before writing your query, explain in your own words how you
-- interpreted the task, what data you need, which table(s) are
-- involved, and what SQL concepts you plan to use.
-- Write in English or Thai. Do not skip this step.
--
-- Your thinking:
-- โจทย์ต้องการ ชื่อ-สกุล ของพนักงานทุกคนที่อยู่ในตำแหน่ง cook
-- เข้าไปดูข้อมูลใน database 02_staff ว่าชื่อตารางคืออะไร มีข้อมูลอะไรบ้าง พบว่ามีคอลัมน์ staff_id, first_name, last_name และ role
-- ดังนั้น เราจะใช้ SELECT ในการดึงข้อมูลชื่อ และนามสกุลของพนักงานจากตารางชื่อ staff และ filter role cook ด้วย WHERE
-- วิธีเช็คข้อมูลว่าถูกมั้ยของเรา วิธีแรกคือเข้าไปดูข้อมูลใน database ว่าคนที่อยู่ใน role cook ชื่ออะไร
-- วิธีที่สองคือเราจะเรียก column role ขึ้นมาดูก่อนด้วยว่าถูกมั้ย
-- แต่ก็คิดว่าถ้าข้อมูลเยอะมากกก เราจะตรวจสอบยังไง? อาจจะ count cook ว่ามีกี่คน และตรงกับผลลัพธ์ที่เราเขียน query มั้ย ขอไปศึกษาเพิ่มเติมอีกทีค่ะ
