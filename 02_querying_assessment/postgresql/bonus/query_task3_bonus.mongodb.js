// Task 3 Bonus: Staff Performance Review
// At the end of the month, the owner wants to reward the hardest-working cashiers.
// To decide fairly, they want to see how many orders each staff member has processed,
// with the busiest staff member appearing at the top of the list.
//
// The dataset is identical in MongoDB — the same business insight can be retrieved.
//
// Hint: Write an aggregation query on the orders collection to count the number of orders
// per staff member. Each order embeds the staff member's first and last name directly.
// The result should show each staff member's full name and their total order count,
// ordered by the count in descending order.

// use the chrome-burger-db database
use("chrome-burger-db");

db.orders.aggregate([
  {
    $group: {
      _id: { fname: "$staff.first_name", lname: "$staff.last_name" },
      total_order_count: { $sum: 1 },
    },
  },
  { $sort: { total_order_count: -1 } },
]);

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
    จากโจทย์ต้องการข้อมูลของ แสดงชื่อ-สกุลของพนักงานที่มียอดขายสูงที่สุด จนถึงพนักงานที่มียอดขายน้อยสุด
    ใช้ aggreate สำหรับจัดกลุ่ม order ตามชื่อของพนักงาน
    และเรียงข้อมูล total order count ด้วย .sort โดยเรียงจากมากไปน้อย
*/
