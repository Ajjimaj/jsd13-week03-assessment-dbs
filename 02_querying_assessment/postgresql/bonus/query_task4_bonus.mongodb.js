// Task 4 Bonus: Supplier Dependency Check
// The manager has just heard that 'Freshest Farm Produce' may be delayed on their next delivery.
// Before deciding whether to source from an alternative supplier, they need to know exactly
// which ingredients depend on that supplier, so they can assess the impact on the menu.
//
// The dataset is identical in MongoDB — the same business insight can be retrieved.
//
// Hint: In the ingredients collection, supplier references are stored as ObjectIds rather than names.
// Use an aggregation pipeline with $lookup to join the ingredients collection with the suppliers
// collection, then filter where the supplier name is 'Freshest Farm Produce' and return
// only the ingredient names.

// use the chrome-burger-db database
use("chrome-burger-db");

db.ingredients.aggregate([
  {
    $lookup: {
      from: "suppliers",
      localField: "supplier_id",
      foreignField: "_id",
      as: "supplier_info",
    },
  },
  { $unwind: "$supplier_info" },
  { $match: { "supplier_info.name": "Freshest Farm Produce" } },
  {
    $project: {
      _id: 0,
      name: 1,
    },
  },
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
    จากโจทย์ ต้องการชื่อวัตถุดิบทั้งหมดที่มาจาก Freshest Farm Produce supplier
    ต้องใช้ข้อมูลจาก ingredients collection และ suppliers collection
    ด้วยการ join ingredients(supplier_id) กับ suppliers(_id) ด้วย $lookup 
    ต่อด้วยใช้ $unwind สำหรับดึง array ตรงนี้ไม่แน่ใจว่าต้องใช้คำอธิบายยังไงค่ะ
    ใช้ $match สำหรับ filter เพื่อเข้าไปดึง supplier ที่ชื่อ Freshest Farm Produce ออกมาจากข้อมูลที่เรา pack ไว้ใน supplier_info
    สุดท้ายใช้ project เพื่อเลือก field ที่เราต้องการแสดงใน output
*/
