import mysql from "mysql2/promise";

export async function POST(req) {
  try {
    const { email, hospital_id } = await req.json();

    // Connect to MySQL
    const db = await mysql.createConnection({
      host: "localhost",
      user: "root",
      password: "Shetty@14",
      database: "blood_bank",
    });

    // 1️⃣ Check if hospital exists
    const [rows] = await db.execute(
      "SELECT * FROM hospitals WHERE email = ? AND hospital_id = ?",
      [email, hospital_id]
    );

    if (rows.length === 0) {
      await db.end();
      return new Response(
        JSON.stringify({ error: "Invalid Hospital ID or Email" }),
        { status: 401 }
      );
    }

    const hospital = rows[0];

    // 2️⃣ Get latest billing status for this hospital
    const [billingRows] = await db.execute(
      "SELECT status FROM billing WHERE hospital_id = ? ORDER BY id DESC LIMIT 1",
      [hospital_id]
    );

    const billing_status = billingRows[0]?.status || "pending";

    await db.end();

    // 3️⃣ Return hospital + billing status
    return new Response(
      JSON.stringify({
        message: "Login successful",
        hospital: {
          ...hospital,
          billing_status, // 👈 add billing status here
        },
      }),
      { status: 200 }
    );

  } catch (error) {
    console.error("Error in hospital login:", error);
    return new Response(
      JSON.stringify({ error: "Internal Server Error" }),
      { status: 500 }
    );
  }
}
