// routes/calendar.js
const express = require('express');
const router  = express.Router();
const db      = require('../config/db');
const auth    = require('../middleware/auth');

router.get('/', async (req, res) => {
  try {
    const { month } = req.query;
    let sql = 'SELECT * FROM season_calendar WHERE 1=1';
    const params = [];
    if (month) { sql += ' AND month_number = ?'; params.push(parseInt(month)); }
    sql += ' ORDER BY month_number, crop_name';
    const [rows] = await db.query(sql, params);
    res.json({ success: true, calendar: rows });
  } catch (err) {
    res.status(500).json({ success: false, message: 'Error fetching calendar' });
  }
});

module.exports = router;
