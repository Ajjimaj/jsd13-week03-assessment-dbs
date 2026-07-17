// Task 4: Total Revenue Summary
// At the end of the trading period, the owner wants a single figure that shows how much revenue
// the truck has generated across all recorded orders. This number will be used in their
// financial summary report, so the result should be returned as a single value named total_revenue.
//
// Hint: Write an aggregation query on the orders collection to calculate the total revenue from all orders combined.
// The result should be a single document with a field named total_revenue.

// use the chrome-burger-db database
use("chrome-burger-db");

db.orders.aggregate([
  {
    $group: {
      _id: null,
      total_revenue: { $sum: "$total_price" },
    },
  },
  { $project: { _id: 0, total_revenue: 1 } },
]);
// total_revenue = 485.50

// Bonus: The dataset is identical in the PostgreSQL database, meaning the same business insight can be retrieved.
// Write the equivalent query for PostgreSQL. See query_task4_bonus.sql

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
    result ที่ได้ต้องเป็น field ที่ชื่อว่า total_revenue 
    ดูว่าต้องไปดึงข้อมูลจาก collection ไหนบ้าง? ก็คือต้องไปดึงข้อมูลยอดขายจาก orders collection 
    ใช้ key total_price ในการหาผลรวม total_revenue 
    ใช้ .aggregate ใช้ในการคำนวณหาผลรวมของยอดขาย
    ส่วน group ดู syntax (page 95) และข้อมูลจาก silde page 88-111 บอกว่าใช้สำหรับ group เอกสารที่มีคีย์เดียวกัน ใช้สำหรับ + - * /
    และการ group ไม่ได้แยกตาม id จึงใส่ระบุ id: null
    พอรันออกมาพบว่ายังมี field _id: null ออกมาอยู่ เลยถามเพื่อนคู่คิด สอนมาว่าต้องใช้ project สำหรับการเลือกแสดง field ที่เรา aggregate ขึ้นมาใหม่
*/
