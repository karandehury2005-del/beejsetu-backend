const express = require('express');
const router  = express.Router();
const bcrypt  = require('bcryptjs');
const db      = require('../config/db');
const auth    = require('../middleware/auth');

// GET /api/user/profile
router.get('/profile', async (req, res) => {
  try {
    const [rows] = await db.query(
      'SELECT id, name, email, phone, location, preferred_language, created_at FROM users WHERE id = ?',
      [req.user.id]
    );
    if (rows.length === 0) return res.status(404).json({ success: false, message: 'User not found' });
    res.json({ success: true, user: rows[0] });
  } catch (err) {
    res.status(500).json({ success: false, message: 'Error fetching profile' });
  }
});

// PUT /api/user/profile
router.put('/profile',  async (req, res) => {
  try {
    const { name, phone, location, preferred_language } = req.body;
    await db.query(
      'UPDATE users SET name=?, phone=?, location=?, preferred_language=? WHERE id=?',
      [name, phone, location, preferred_language || 'English', req.user.id]
    );
    const [rows] = await db.query(
      'SELECT id, name, email, phone, location, preferred_language FROM users WHERE id = ?',
      [req.user.id]
    );
    res.json({ success: true, message: 'Profile updated', user: rows[0] });
  } catch (err) {
    res.status(500).json({ success: false, message: 'Error updating profile' });
  }
});

// PUT /api/user/change-password
router.put('/change-password',  async (req, res) => {
  try {
    const { old_password, new_password } = req.body;
    const [rows] = await db.query('SELECT password FROM users WHERE id = ?', [req.user.id]);
    const valid = await bcrypt.compare(old_password, rows[0].password);
    if (!valid) return res.status(400).json({ success: false, message: 'Old password is incorrect' });
    const hash = await bcrypt.hash(new_password, 10);
    await db.query('UPDATE users SET password = ? WHERE id = ?', [hash, req.user.id]);
    res.json({ success: true, message: 'Password changed successfully' });
  } catch (err) {
    res.status(500).json({ success: false, message: 'Error changing password' });
  }
});

// GET /api/user/saved-crops
router.get('/saved-crops',  async (req, res) => {
  try {
    const [rows] = await db.query(
      `SELECT c.* FROM crops c
       INNER JOIN user_saved_crops usc ON c.id = usc.crop_id
       WHERE usc.user_id = ?
       ORDER BY usc.saved_at DESC`,
      [req.user.id]
    );
    res.json({ success: true, saved_crops: rows });
  } catch (err) {
    res.status(500).json({ success: false, message: 'Error fetching saved crops' });
  }
});

// POST /api/user/saved-crops
router.post('/saved-crops',  async (req, res) => {
  try {
    const { crop_id } = req.body;
    // Avoid duplicates
    const [existing] = await db.query(
      'SELECT id FROM user_saved_crops WHERE user_id = ? AND crop_id = ?',
      [req.user.id, crop_id]
    );
    if (existing.length > 0) return res.json({ success: true, message: 'Already saved' });

    await db.query(
      'INSERT INTO user_saved_crops (user_id, crop_id) VALUES (?, ?)',
      [req.user.id, crop_id]
    );
    res.json({ success: true, message: 'Crop saved successfully' });
  } catch (err) {
    res.status(500).json({ success: false, message: 'Error saving crop' });
  }
});

// DELETE /api/user/saved-crops/:cropId
router.delete('/saved-crops/:cropId',  async (req, res) => {
  try {
    await db.query(
      'DELETE FROM user_saved_crops WHERE user_id = ? AND crop_id = ?',
      [req.user.id, req.params.cropId]
    );
    res.json({ success: true, message: 'Crop removed from saved list' });
  } catch (err) {
    res.status(500).json({ success: false, message: 'Error removing crop' });
  }
});

module.exports = router;
