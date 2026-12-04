from flask import Flask, jsonify
from flask_cors import CORS

#CORS enable connection from 10.6.67.225
db_api = Flask(__name__)
CORS(db_api, origins=["http://10.6.67.227"]
     )
@db_api.route("/api/data", methods=["GET"])
def get_data():
    return jsonify("Hello from DB01!")


