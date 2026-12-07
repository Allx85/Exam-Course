from flask import Flask, json, jsonify
from flask_cors import CORS
import requests

app = Flask(__name__)
cors = CORS(app, resources={r"/api/*": {"origins": "*"}})

@app.route("/api/data")
def test():
    try:
        r = requests.get('http://10.6.67.228:5000/api/data')
        r.raise_for_status()
        return r.json()

    except requests.exceptions.ConnectionError as e:
        return jsonify({"error": str(e)}), 404
        # e = "'msg': 'Cannot connect to db01'"
    
    # return "<p> test </p>"

@app.errorhandler(404)
def not_found(e):
    return jsonify({"msg": "Could not be found", "path": "/api/data"}), 404


# def connect():
#     10.6.67.228
