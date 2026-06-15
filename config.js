import mysql from "mysql2";

const db = mysql.createConnection({
  host: "localhost",
  user: "root",          // 👈 your MySQL username
  password: "tiger",          // 👈 your MySQL password (keep blank if none)
  database: "OrganLink", // 👈 must match the database name you created
});

db.connect((err) => {
  if (err) {
    console.error("❌ Database connection failed:", err);
  } else {
    console.log("✅ Connected to MySQL Database!");
  }
});

export default db;
