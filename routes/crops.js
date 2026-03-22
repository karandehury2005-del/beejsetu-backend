const express = require('express');
const router  = express.Router();
const db      = require('../config/db');
const auth    = require('../middleware/auth');

// GET /api/crops  — list all crops with optional ?type=vegetable&search=tomato
router.get('/', async (req, res) => {
  try {
    const { type, search } = req.query;
    let sql = 'SELECT * FROM crops WHERE 1=1';
    const params = [];

    if (type) { sql += ' AND LOWER(type) = ?'; params.push(type.toLowerCase()); }
    if (search) { sql += ' AND name LIKE ?'; params.push(`%${search}%`); }
    sql += ' ORDER BY name ASC';

    const [rows] = await db.query(sql, params);
    res.json({ success: true, crops: rows });
  } catch (err) {
    console.error(err);
    res.status(500).json({ success: false, message: 'Error fetching crops' });
  }
});

// GET /api/crops/:id — single crop detail
router.get('/:id', async (req, res) => {
  try {
    const [rows] = await db.query('SELECT * FROM crops WHERE id = ?', [req.params.id]);
    if (rows.length === 0)
      return res.status(404).json({ success: false, message: 'Crop not found' });
    res.json({ success: true, crop: rows[0] });
  } catch (err) {
    console.error(err);
    res.status(500).json({ success: false, message: 'Error fetching crop detail' });
  }
});

module.exports = router;
