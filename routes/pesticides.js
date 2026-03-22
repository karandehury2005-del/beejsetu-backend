const express = require('express');
const router  = express.Router();
const db      = require('../config/db');
const auth    = require('../middleware/auth');

// GET /api/pesticides
router.get('/', async (req, res) => {
  try {
    const { crop_id } = req.query;
    let sql = 'SELECT * FROM pesticides WHERE 1=1';
    const params = [];
    if (crop_id) { sql += ' AND FIND_IN_SET(?, crop_ids)'; params.push(crop_id); }
    sql += ' ORDER BY name ASC';
    const [rows] = await db.query(sql, params);
    res.json({ success: true, pesticides: rows });
  } catch (err) {
    res.status(500).json({ success: false, message: 'Error fetching pesticides' });
  }
});

// GET /api/pesticides/:id
router.get('/:id', async (req, res) => {
  try {
    const [rows] = await db.query('SELECT * FROM pesticides WHERE id = ?', [req.params.id]);
    if (rows.length === 0)
      return res.status(404).json({ success: false, message: 'Pesticide not found' });
    res.json({ success: true, pesticide: rows[0] });
  } catch (err) {
    res.status(500).json({ success: false, message: 'Error fetching pesticide' });
  }
});

module.exports = router;
