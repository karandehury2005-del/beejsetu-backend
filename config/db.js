const mysql = require('mysql2');

const pool = mysql.createPool({
  host:     process.env.DB_HOST     || 'localhost',
  user:     process.env.DB_USER     || 'root',
  password: process.env.DB_PASSWORD || '',
  database: process.env.DB_NAME     || 'beejsetu_db',
  waitForConnections: true,
  connectionLimit:    10,
  queueLimit:         0
});

const db = pool.promise();

// Test connection
pool.getConnection((err, conn) => {
  if (err) {
    console.error('❌ Database connection failed:', err.message);
  } else {
    console.log('✅ MySQL database connected successfully!');
    conn.release();
  }
});

module.exports = db;
