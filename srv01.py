from flask import Flask, jsonify
from flask_cors import CORS
import requests

app = Flask(__name__)
cors = CORS(app, resources={r"/api/*": {"origins": "*"}})

@app.route("/api/data")
def test():
    r = requests.get('http://10.6.67.228:5000/api/data')
    return jsonify(r)
    # return "<p> test </p>"

# def connect():
#     10.6.67.228
