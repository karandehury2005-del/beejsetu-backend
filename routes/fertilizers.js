const express = require('express');
const router  = express.Router();
const db      = require('../config/db');
const auth    = require('../middleware/auth');

// GET /api/fertilizers
router.get('/', async (req, res) => {
  try {
    const { crop_id } = req.query;
    let sql = 'SELECT * FROM fertilizers WHERE 1=1';
    const params = [];
    if (crop_id) { sql += ' AND FIND_IN_SET(?, crop_ids)'; params.push(crop_id); }
    sql += ' ORDER BY name ASC';
    const [rows] = await db.query(sql, params);
    res.json({ success: true, fertilizers: rows });
  } catch (err) {
    res.status(500).json({ success: false, message: 'Error fetching fertilizers' });
  }
});

// GET /api/fertilizers/:id
router.get('/:id', async (req, res) => {
  try {
    const [rows] = await db.query('SELECT * FROM fertilizers WHERE id = ?', [req.params.id]);
    if (rows.length === 0)
      return res.status(404).json({ success: false, message: 'Fertilizer not found' });
    res.json({ success: true, fertilizer: rows[0] });
  } catch (err) {
    res.status(500).json({ success: false, message: 'Error fetching fertilizer' });
  }
});

module.exports = router;
