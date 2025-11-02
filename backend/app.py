from flask import Flask, request, jsonify

app = Flask(__name__)

@app.route('/api/data', methods=['POST'])
def handle_data():
    data = request.get_json()
    name = data.get('name')
    email = data.get('email')
    print(f"✅ Received: {name}, {email}")
    return jsonify({"message": f"Received {name} with email {email} successfully!"})

if __name__ == '__main__':
    # Running on all addresses so Docker can reach it
    app.run(host='0.0.0.0', port=7000)
