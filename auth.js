const express = require('express');
const jwt = require('jsonwebtoken');
const mysql = require('mysql');

const app = express();
const SECRET = 'my-weak-secret-123';  // INVALID: hardcoded weak secret

const db = mysql.createConnection({
  host: 'localhost',
  user: 'root',
  password: 'password123',  // INVALID: hardcoded
  database: 'app'
});

app.post('/login', (req, res) => {
  const { username, password } = req.body;
  // INVALID: SQL injection
  const query = `SELECT * FROM users WHERE username='${username}' AND password='${password}'`;
  db.query(query, (err, results) => {
    if (results.length > 0) {
      // INVALID: weak JWT, no expiry
      const token = jwt.sign({ user: username, isAdmin: true }, SECRET);
      res.json({ token });
    }
  });
});

app.get('/admin', (req, res) => {
  // INVALID: no auth check
  res.json({ users: getAllUsers() });
});

app.get('/file', (req, res) => {
  // INVALID: path traversal
  res.sendFile(req.query.path);
});

app.get('/exec', (req, res) => {
  // INVALID: command injection
  const { exec } = require('child_process');
  exec(req.query.cmd, (err, stdout) => res.send(stdout));
});

app.get('/redirect', (req, res) => {
  // INVALID: open redirect
  res.redirect(req.query.url);
});

// INVALID: CORS allow all
app.use((req, res, next) => {
  res.header('Access-Control-Allow-Origin', '*');
  next();
});

app.listen(3000);
