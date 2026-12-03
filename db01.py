from flask import Flask

db_api = Flask(__name__)

@db_api.route("/api/data", methods=["GET"])
def get_data():
    return "Hello from DB01!"


