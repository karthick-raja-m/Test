from flask import Flask, request, render_template_string
import pickle
import subprocess
import sqlite3

app = Flask(__name__)
app.secret_key = 'weak123'  # INVALID: weak secret

@app.route('/login', methods=['POST'])
def login():
    user = request.form['user']
    # INVALID: SQL injection
    conn = sqlite3.connect('app.db')
    cur = conn.execute(f"SELECT * FROM users WHERE name='{user}'")
    return str(cur.fetchone())

@app.route('/search')
def search():
    q = request.args.get('q')
    # INVALID: XSS via template injection
    return render_template_string(f'<h1>Results for {q}</h1>')

@app.route('/load')
def load():
    data = request.args.get('data')
    # INVALID: insecure deserialization
    return str(pickle.loads(bytes.fromhex(data)))

@app.route('/run')
def run():
    cmd = request.args.get('cmd')
    # INVALID: command injection
    return subprocess.check_output(cmd, shell=True)

@app.route('/read')
def read():
    path = request.args.get('path')
    # INVALID: path traversal
    return open(path).read()

if __name__ == '__main__':
    app.run(debug=True)  # INVALID: debug in production
