const express = require('express');
const router  = express.Router();
const axios   = require('axios');
const auth    = require('../middleware/auth');

// GET /api/weather?location=Sambalpur
router.get('/',  async (req, res) => {
  try {
    const location = req.query.location || 'Delhi';
    const apiKey   = process.env.OPENWEATHER_API_KEY;

    if (!apiKey || apiKey === 'your_openweather_api_key') {
      // Return mock data if no API key configured
      return res.json({
        success: true,
        location: location,
        temperature: 28,
        feels_like: 30,
        condition: 'Partly Cloudy',
        description: 'partly cloudy',
        humidity: 65,
        wind_speed: 12,
        pressure: 1012,
        visibility: 10,
        uv_index: 5,
        sunrise: '06:15 AM',
        sunset: '06:30 PM',
        mock: true
      });
    }

    const url = `https://api.openweathermap.org/data/2.5/weather?q=${encodeURIComponent(location)}&appid=${apiKey}&units=metric`;
    const response = await axios.get(url);
    const d = response.data;

    res.json({
      success: true,
      location:    d.name + ', ' + d.sys.country,
      temperature: Math.round(d.main.temp),
      feels_like:  Math.round(d.main.feels_like),
      condition:   d.weather[0].main,
      description: d.weather[0].description,
      humidity:    d.main.humidity,
      wind_speed:  Math.round(d.wind.speed * 3.6), // m/s → km/h
      pressure:    d.main.pressure,
      visibility:  (d.visibility / 1000).toFixed(1),
    });
  } catch (err) {
    if (err.response?.status === 404) {
      return res.status(404).json({ success: false, message: 'Location not found' });
    }
    console.error(err.message);
    res.status(500).json({ success: false, message: 'Weather service unavailable' });
  }
});

module.exports = router;
