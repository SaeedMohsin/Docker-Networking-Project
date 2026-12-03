import os
import psycopg
from flask import Flask, jsonify

app = Flask(__name__)

DB_CONFIG = {
    "host": os.getenv("DB_HOST", "taskmanager-db"),
    "port": os.getenv("DB_PORT", "5432"),
    "dbname": os.getenv("DB_NAME", "taskmanager"),
    "user": os.getenv("DB_USER", "taskuser"),
    "password": os.getenv("DB_PASSWORD"),
}


@app.route("/")
def home():
    return jsonify({
        "message": "Docker Networking Backend API",
        "status": "running"
    })


@app.route("/health")
def health():
    return jsonify({"status": "healthy"})


@app.route("/api/tasks")
def get_tasks():
    try:
        with psycopg.connect(**DB_CONFIG) as conn:
            with conn.cursor() as cur:
                cur.execute(
                    "SELECT id, title, description, status FROM tasks ORDER BY id"
                )
                rows = cur.fetchall()

        tasks = [
            {
                "id": row[0],
                "title": row[1],
                "description": row[2],
                "status": row[3]
            }
            for row in rows
        ]

        return jsonify(tasks)

    except Exception as error:
        return jsonify({"error": str(error)}), 500


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)