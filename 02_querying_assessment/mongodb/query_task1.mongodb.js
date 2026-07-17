// Task 1: Budget Meal Deal
// The owner wants to introduce a budget-friendly meal deal promotion and needs to identify
// which menu items could be included. To qualify, an item must be priced under $10.00,
// so they can offer good value without cutting too deep into margins.
//
// Hint: Write a query to find all menu items in the menu_items collection that have a price less than 10.00.

// use the chrome-burger-db database
use("chrome-burger-db");

db.menu_items.find({
  price: { $lt: 10.0 },
});

// Bonus: The dataset is identical in the PostgreSQL database, meaning the same business insight can be retrieved.
// Write the equivalent query for PostgreSQL. See query_task1_bonus.sql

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
    จากโจทย์ต้องการข้อมูลเมนูอาหารที่มีราคาน้อยกว่า 10 เหรียญ
    หาชื่อ database ที่ต้อง working ด้วยก่อนก็คือ chrome-burger-db
    แล้วเข้าไปดูข้อมูลใน chrome-burger-db database ว่าในไฟล์ 02_menu_items ชื่อ collection อะไร ชื่อ collection menu_items
    ดูต่อใน collection menu_items ว่า document มีชื่อ key และ value อะไรบ้าง
    จากโจทย์ต้องการราคาก็หา key ที่ใช้คำว่า price หรือที่ใกล้เคียงที่สื่อถือราคา ดูข้อมูลมา key ก็คือคำว่า price
    แล้วก็ใช้ find เพื่อหา document ทั้งหมดที่ตรงกับเงื่อนไขคือราคาอาหารที่น้อยกว่า 10 เหรียญ โดยใช้ $lt ในการกำหนดเงื่อนไข
*/
