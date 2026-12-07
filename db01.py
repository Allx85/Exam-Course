from flask import Flask, jsonify
from flask_cors import CORS

# Create Flask API
db_api = Flask(__name__)

#Allow requests from SRV01
CORS(db_api, origins=["http://10.6.67.227"])

#Create GET endpoint
@db_api.route("/api/data", methods=["GET"])
def get_data():
    # Return string as JSON
    return jsonify({
        "company": "Avtalsbyrån AB",
        "server": "DB01",
        "status": "online",
        "message": "Database connection successful",
        "data": {
            "customer_id": 1001,
            "customer_name": "Testkund AB",
            "contract": "IT Service Agreement",
            "active": True
        }
    })


