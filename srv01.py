from flask import Flask, jsonify
from flask_cors import CORS
import requests

app = Flask(__name__)
cors = CORS(app, resources={r"/api/*": {"origins": "*"}})

@app.route("/api/data")
def test():
    try:
        r = requests.get('http://10.6.67.228:5000/api/data', timeout=5)
        r.raise_for_status()
        return r.json()

    except requests.exceptions.Timeout:
        app.logger.warning("Timed out while connecting to DB01")
        return jsonify({"error": "DB01 did not respond in time"}), 502
    except requests.exceptions.RequestException:
        app.logger.exception("Failed to retrieve data from DB01")
        return jsonify({"error": "Could not retrieve data from DB01"}), 502
    
    # return "<p> test </p>"

@app.errorhandler(404)
def not_found(e):
    return jsonify({"msg": "Could not be found", "path": "/api/data"}), 404


