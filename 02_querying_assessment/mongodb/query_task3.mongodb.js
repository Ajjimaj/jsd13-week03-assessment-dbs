// Task 3: Stock Replenishment Check
// Before placing the weekly supply order, the manager wants to avoid over-ordering ingredients
// that are already well-stocked. They need a list of every ingredient with a stock level
// of 100 or more so those can be deprioritised in this week's order.
//
// Hint: Write a query to find all ingredients in the ingredients collection that have a stock_level of 100.00 or more.
use("chrome-burger-db");

db.ingredients
  .find({
    stock_level: { $gte: 100.0 },
  })
  .sort({ stock_level: 1 });

// Bonus: The dataset is identical in the PostgreSQL database, meaning the same business insight can be retrieved.
// Write the equivalent query for PostgreSQL. See query_task3_bonus.sql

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
   จากโจทย์ต้องการให้ดึง collection ของ ingredients ที่มี stock เหลือมากกว่าหรือเท่ากับ 100 
    เข้าไปดูข้อมูลใน 01_ingredients เพื่อดูชื่อของ collection ก็ได้ชื่อมาว่า ingredients
    และก็ดู key ต่อว่าต้องใช้ key อะไรในการดึงข้อมูล stock จากข้อมูลก็ต้องชื่อ stock_level และใช่ find ในการหาข้อมูลทั้งหมด
    แล้วใส่เงื่อนไข >=100 ด้วย $gte แล้วก็ลองใช้ sort เรียงข้อมูลจากน้อยไปมากเพื่อให้ดูข้อมูลง่ายขึ้น
*/
