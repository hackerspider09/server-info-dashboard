import os
import logging
from flask import Flask, render_template, jsonify
from dotenv import load_dotenv
from utils.system_info import get_system_info

# Load environment variables
load_dotenv()

# Configure logging
logging.basicConfig(
    level=logging.INFO,
    format='%(asctime)s - %(name)s - %(levelname)s - %(message)s'
)
logger = logging.getLogger(__name__)

app = Flask(__name__)

def get_app_config():
    """Retrieve application configuration from environment variables."""
    return {
        "app_name": os.getenv("APP_NAME", "Not Configured"),
        "app_version": os.getenv("APP_VERSION", "Not Configured"),
        "build_number": os.getenv("BUILD_NUMBER", "Not Configured"),
        "deployment_time": os.getenv("DEPLOYMENT_TIME", "Not Configured"),
        "environment_name": os.getenv("ENVIRONMENT_NAME", "Not Configured"),
        "environment_type": os.getenv("ENVIRONMENT_TYPE", "Not Configured"),
        "api_url": os.getenv("API_URL", "Not Configured"),
        "aws_region": os.getenv("AWS_REGION", "Not Configured"),
        "welcome_message": os.getenv("WELCOME_MESSAGE", "Not Configured")
    }

@app.route('/')
def dashboard():
    logger.info("Accessing dashboard endpoint")
    config = get_app_config()
    sys_info = get_system_info()
    return render_template('index.html', config=config, sys_info=sys_info)

@app.route('/health')
def health():
    logger.info("Accessing health endpoint")
    return jsonify({"status": "healthy"}), 200

@app.route('/info')
def info():
    logger.info("Accessing info endpoint")
    config = get_app_config()
    sys_info = get_system_info()
    return jsonify({
        "application": config,
        "system": sys_info
    }), 200

if __name__ == '__main__':
    logger.info("Starting Server Info Dashboard application")
    app.run(host='0.0.0.0', port=5000)
