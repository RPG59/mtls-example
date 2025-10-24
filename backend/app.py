from flask import Flask, request, jsonify
import os

app = Flask(__name__)

@app.route('/')
def hello():
    client_cn = request.headers.get('X-Client-CN', 'Unknown')
    client_verify = request.headers.get('X-Client-Verify')
    client_dn = request.headers.get('X-Client-DN')
    client_email = request.headers.get('X-Client-Email')
    
    response_data = {
        "message": f"Hello {client_cn}!",
        "certificate_verified": client_verify == "SUCCESS",
        "client_info": {
            "common_name": client_cn,
            "email": client_email,
            "distinguished_name": client_dn,
            "verification_status": client_verify
        },
        "headers_received": {
            "X-Client-CN": client_cn,
            "X-Client-Verify": client_verify,
            "X-Client-Email": client_email,
            "X-Client-DN": client_dn,
            "X-Client-Serial": request.headers.get('X-Client-Serial'),
            "X-Client-Fingerprint": request.headers.get('X-Client-Fingerprint')
        }
    }
    
    return jsonify(response_data)

@app.route('/health')
def health():
    return jsonify({"status": "healthy"})

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=8000, debug=True)
