from flask import Flask, request, jsonify
import psycopg2, os

app = Flask(__name__)

def get_db():
    return psycopg2.connect(
        host='postgres-service',
        database='djangodb',
        user='user123',
        password=os.environ['DB_PASS']
    )

@app.route('/api/save')
def save():
    msg = request.args.get('msg', '')
    try:
        conn = get_db()
        cur = conn.cursor()
        cur.execute('CREATE TABLE IF NOT EXISTS messages (id serial PRIMARY KEY, content text);')
        cur.execute('INSERT INTO messages (content) VALUES (%s)', (msg,))
        conn.commit()
        cur.close()
        conn.close()
        return f'Sucesso: A mensagem "{msg}" foi guardada!'
    except Exception as e:
        return f'Erro na DB: {str(e)}', 500

@app.route('/api/messages')
def list_messages():
    try:
        conn = get_db()
        cur = conn.cursor()
        cur.execute('CREATE TABLE IF NOT EXISTS messages (id serial PRIMARY KEY, content text);')
        cur.execute('SELECT content FROM messages ORDER BY id DESC;')
        rows = cur.fetchall()
        cur.close()
        conn.close()
        return jsonify([r[0] for r in rows])
    except Exception as e:
        return f'Erro na DB: {str(e)}', 500

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)
