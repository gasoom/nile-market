const express = require('express');
const { Pool } = require('pg');
const { createClient } = require('redis');

const app = express();
const pool = new Pool({ connectionString: process.env.DATABASE_URL });
const redis = createClient({ url: process.env.REDIS_URL });
redis.on('error', (e) => console.error('redis:', e.message));
redis.connect().catch((e) => console.error('redis connect:', e.message));

app.get('/health', async (req, res) => {
  try {
    await pool.query('SELECT 1');
    res.json({ status: 'ok' });
  } catch (e) {
    res.status(503).json({ status: 'db_unavailable' });
  }
});

app.get('/api/products', async (req, res) => {
  try {
    if (redis.isOpen) {
      const cached = await redis.get('products');
      if (cached) return res.json(JSON.parse(cached));
    }
    const { rows } = await pool.query('SELECT id, name, price FROM products ORDER BY id');
    if (redis.isOpen) await redis.set('products', JSON.stringify(rows), { EX: 60 });
    res.json(rows);
  } catch (e) {
    console.error('products:', e.message);
    res.status(500).json({ error: 'failed to load products' });
  }
});

const port = process.env.PORT || 3000;
app.listen(port, '0.0.0.0', () => console.log(`api listening on ${port}`));
