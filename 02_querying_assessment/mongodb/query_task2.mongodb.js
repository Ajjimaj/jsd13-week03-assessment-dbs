// Task 2: Shift Activity Report
// Jane Doe has an upcoming performance review and the manager wants to look at her order history
// ahead of the meeting. They only need to see when each order was placed and what it was worth —
// no other details are required for this particular review.
//
// Hint: Write a query to find all orders handled by the staff member "Jane Doe".
// Your query should only return the order_date and total_price fields for these orders.

// use the chrome-burger-db database
use("chrome-burger-db");

db.orders.find(
  {
    "staff.first_name": "Jane",
    "staff.last_name": "Doe",
  },
  { _id: 0, order_date: 1, total_price: 1 },
);

// Bonus: The dataset is identical in the PostgreSQL database, meaning the same business insight can be retrieved.
// Write the equivalent query for PostgreSQL. See query_task2_bonus.sql

// ---------------------------------------------------------------
// Your thinking process (required)
// ---------------------------------------------------------------
// Before writing your query, explain in your own words how you
// interpreted the task, what data you need, which collection(s)
// are involved, and what MongoDB concepts you plan to use.
// Write in English or Thai. Do not skip this step.
//
// Your thinking:
/*
    โจทย์ต้องการให้ดึงเฉพาะข้อมูลของ order_date และ total price ทั้งหมดที่ Jane Doe เป็นคนดูแล
    เข้าไปดูข้อมูลใน 03_orders เพื่อดูชื่อของ collection ก็ได้ชื่อมาว่า orders และก็ดู key ต่อว่าต้องใช้ key อะไรในการดึงชื่อ
    ชื่อ staff ถูกเก็บข้อมูลแบบ Embedding ใน document ตอนแรกเราเขียนผิดเป็น staff:{ {first_name: "Jane", last_name: "Doe"} รันแล้วไม่ออก
    เลยมาทวนดู syntax ว่าถ้าเก็บข้อมูลเป็นแบบ Embedding ต้องดึงข้อมูลแบบไหน ก็คือต้องดึงข้อมูลแบบใช้เครื่องหมายจุด (Dot Notation)
    ในการดึงข้อมูลที่อยู่ข้างในอีกชั้นหนึ่ง
*/
