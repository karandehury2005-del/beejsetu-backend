require('dotenv').config();
const express = require('express');
const cors = require('cors');
const app = express();

// Middleware
//app.use(cors());
//const cors = require('cors');

app.use(cors({
  origin: "*",
  methods: ["GET", "POST", "PUT", "DELETE"],
  allowedHeaders: ["Content-Type", "Authorization"]
}));

app.options('*', cors());
app.use(express.json());
app.use(express.urlencoded({ extended: true }));

// Routes
app.use('/api/auth',       require('./routes/auth'));
app.use('/api/crops',      require('./routes/crops'));
app.use('/api/soil',       require('./routes/soil'));
app.use('/api/fertilizers',require('./routes/fertilizers'));
app.use('/api/pesticides', require('./routes/pesticides'));
app.use('/api/calendar',   require('./routes/calendar'));
app.use('/api/weather',    require('./routes/weather'));
app.use('/api/user',       require('./routes/user'));

// Health check
app.get('/', (req, res) => res.json({ message: 'BeejSetu Agriculture API is running!', version: '1.0.0' }));

// 404 handler
app.use((req, res) => res.status(404).json({ success: false, message: 'Route not found' }));

// Error handler
app.use((err, req, res, next) => {
  console.error(err.stack);
  res.status(500).json({ success: false, message: 'Internal server error' });
});

const PORT = process.env.PORT || 3000;
//const PORT = 5000;
//app.listen(PORT, '0.0.0.0',() => console.log(`✅ BeejSetu API running on http://0.0.0.0:${PORT}`));
app.listen(PORT, '0.0.0.0', () => {
  console.log(`BeejSetu API running on http://0.0.0.0:${PORT}`);
});
