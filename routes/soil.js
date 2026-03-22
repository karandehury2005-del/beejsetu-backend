const express = require('express');
const router  = express.Router();
const db      = require('../config/db');
const auth    = require('../middleware/auth');

// GET /api/soil
router.get('/', async (req, res) => {
  try {
    const [rows] = await db.query('SELECT * FROM soil_types ORDER BY name');
    res.json({ success: true, soils: rows });
  } catch (err) {
    res.status(500).json({ success: false, message: 'Error fetching soil types' });
  }
});

// POST /api/soil/recommend  — body: { ph, texture, moisture }
router.post('/recommend',  async (req, res) => {
  try {
    const { ph, texture, moisture } = req.body;

    // Build SQL filter based on pH compatibility
    // ph 4-6 = acidic, 6-7.5 = neutral, 7.5-10 = alkaline
    let phRange = ph <= 6 ? 'acidic' : ph <= 7.5 ? 'neutral' : 'alkaline';

    // Crop recommendation logic based on params
    const recommendations = getCropRecommendations(parseFloat(ph), texture, moisture);

    // Look them up in DB
    const placeholders = recommendations.map(() => '?').join(',');
    let crops = [];
    if (recommendations.length > 0) {
      const [rows] = await db.query(
        `SELECT * FROM crops WHERE LOWER(name) IN (${placeholders}) LIMIT 10`,
        recommendations.map(n => n.toLowerCase())
      );
      crops = rows;
    }

    // Fallback: return general recommendations if no DB matches
    if (crops.length === 0) {
      const [fallback] = await db.query('SELECT * FROM crops LIMIT 5');
      crops = fallback;
    }

    res.json({ success: true, recommended_crops: crops, ph_category: phRange });
  } catch (err) {
    console.error(err);
    res.status(500).json({ success: false, message: 'Error getting recommendations' });
  }
});

function getCropRecommendations(ph, texture, moisture) {
  const map = [];

  if (ph >= 5.5 && ph <= 7.0) {
    map.push('Wheat', 'Rice', 'Maize', 'Tomato');
  }
  if (ph >= 6.0 && ph <= 7.5) {
    map.push('Cotton', 'Soybean', 'Groundnut', 'Potato');
  }
  if (ph >= 4.5 && ph <= 6.0) {
    map.push('Tea', 'Blueberry', 'Potato');
  }
  if (ph >= 7.0 && ph <= 8.5) {
    map.push('Barley', 'Sugar Beet', 'Sugarcane');
  }

  if (texture === 'Sandy') map.push('Groundnut', 'Carrot', 'Watermelon');
  if (texture === 'Loamy') map.push('Wheat', 'Tomato', 'Cabbage', 'Onion');
  if (texture === 'Clay')  map.push('Rice', 'Sugarcane', 'Brinjal');

  if (moisture === 'Wet')      map.push('Rice', 'Taro', 'Lotus');
  if (moisture === 'Moderate') map.push('Tomato', 'Wheat', 'Maize');
  if (moisture === 'Dry')      map.push('Millet', 'Sorghum', 'Groundnut');

  // Deduplicate
  return [...new Set(map)];
}

module.exports = router;
