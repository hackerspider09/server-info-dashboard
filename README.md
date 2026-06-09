# Server Info Dashboard

A lightweight, production-ready Python web application.

The application will intentionally return env variables and server states which will help in learning.

## Features

- **Dashboard**: Displays Application, Environment, and Server info.
- **Health Endpoint**: `/health` returns a JSON health status.
- **Info Endpoint**: `/info` returns all dashboard data as JSON.
- **Graceful Fallbacks**: Missing variables display as "Not Configured".
- **Structured Logging**: All actions and endpoint hits are logged.

## Prerequisites

- Python 3.12+

## Setup & Local Execution

### 1. Create a Python Virtual Environment

```bash
python3 -m venv venv
source venv/bin/activate
```

### 2. Install Dependencies

```bash
pip install -r requirements.txt
```

### 3. Environment Variables

Copy the example environment file and modify it as needed.

```bash
cp .env.example .env
```

| Variable | Description |
|---|---|
| `APP_NAME` | The name of the application |
| `APP_VERSION` | The version of the application |
| `BUILD_NUMBER` | The build number |
| `DEPLOYMENT_TIME` | The timestamp of the deployment |
| `ENVIRONMENT_NAME` | The descriptive name of the environment (e.g., QA Environment) |
| `ENVIRONMENT_TYPE` | The type of environment (e.g., Dev, QA, Prod) |
| `API_URL` | The mock backend API URL |
| `AWS_REGION` | The mock AWS deployment region |
| `WELCOME_MESSAGE` | A custom welcome message for the dashboard |

### 4. Running the Application (Local Development)

Run the application using the standard Flask development server:

```bash
flask run
```

Access the app at `http://127.0.0.1:5000`

### 5. Running the Application (Production with Gunicorn)

For production deployments, use Gunicorn:

```bash
gunicorn -w 4 -b 0.0.0.0:5000 app:app
```


| Part              | Meaning                                              |
| ----------------- | ---------------------------------------------------- |
| `gunicorn`        | Start the Gunicorn WSGI server                       |
| `-w 4`            | Run **4 worker processes**                           |
| `-b 0.0.0.0:5000` | Bind/listen on IP `0.0.0.0` port `5000`              |
| `app:app`         | Import `app.py` and use the Flask object named `app` |


## Running Tests

This project includes basic tests.

Run tests using pytest:

```bash
pytest tests/
```

## Endpoints

* **`GET /`**: Renders the main HTML dashboard.
* **`GET /health`**: Returns `{"status": "healthy"}`.
* **`GET /info`**: Returns the complete configuration and server data in JSON format.
