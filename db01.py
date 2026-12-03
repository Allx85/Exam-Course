from flask import Flask
from flask_cors import CORS

db_api = Flask(__name__)
CORS(db_api, origins=["http://10.6.67.226"]
     )
@db_api.route("/api/data", methods=["GET"])
def get_data():
    return "Hello from DB01!"


