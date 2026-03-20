from flask import Flask, jsonify
import os
import socket

app = Flask(__name__)
APP_VERSION = os.getenv("APP_VERSION", "1.0.0")


@app.get("/")
def root():
    return jsonify(
        {
            "message": "Hello from Docker!",
            "version": APP_VERSION,
            "hostname": socket.gethostname(),
        }
    )


@app.get("/health")
def health():
    return jsonify({"status": "ok"})


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
