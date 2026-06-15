# Server Info Dashboard

A lightweight Python web application that serves as a dashboard to display environment variables, server states, and application configuration.

## Architecture Diagram
> Will Add

## Features

- **Dashboard**: Displays Application, Environment, and Server info.
- **Health Endpoint**: `/health` returns a JSON health status.
- **Info Endpoint**: `/info` returns all dashboard data as JSON.
- **Graceful Fallbacks**: Missing variables display as "Not Configured".
- **Structured Logging**: All actions and endpoint hits are logged.

## Infrastructure Setup

The infrastructure is provisioned using **Terraform** (`infra/` directory) and deployed on **AWS EC2**. 
It sets up:
- **Deployment Targets**: EC2 instances pre-configured with Octopus Deploy Tentacles for different environments (Development, Staging, Production).
- **Azure DevOps Agents**: EC2 instances configured as Self-Hosted Azure DevOps agents to run the CI/CD pipelines.

![Terraform Terminal](assets/01_terraformTerminal.png)
![AWS EC2 Dashboard](assets/02_aws-Ec2-Dashboard.png)

## CI/CD Pipeline

### Continuous Integration (Azure DevOps)
The CI pipeline (`Pipeline/Build_Push.yaml`) is triggered on commits to the `main` branch. 
It uses a Self-Hosted Azure DevOps agent to:
1. Build the Docker image from the provided `Dockerfile`.
2. Push the Docker image to **Docker Hub** with tags for `latest` and the build ID.

![Azure Self Hosted Agent](assets/03_azureSelfHostedAgent.png)
![Azure Pipeline Dashboard](assets/07_az_pipelineDashboard.png)
![Docker Hub Package](assets/13_dockerHubPkg.png)

### Continuous Deployment (Octopus Deploy)
Once the image is pushed, the pipeline triggers **Octopus Deploy** to create and deploy a release.
- Octopus connects to the EC2 Deployment Targets via Tentacles.
- Deployments happen across multiple environments.
- Supports different channels such as **Default** and **Hotfix release**.

![Octopus Targets](assets/04_octopusTargets.png)
![Octopus Process](assets/14_octo_process.png)
![Octopus Dashboard](assets/17_octo_DashboardWIthAllChannels.png)

## Environments & Dashboards

The application dynamically adjusts its display based on the environment variables passed during deployment by Octopus.

**Development Environment**
![Development Server](assets/10_DeploymentEnvServer.png)

**Staging Environment**
![Staging Server](assets/11_StagingEnvServer.png)

**Production Environment**
![Production Server](assets/12_ProdEnvServer.png)

**Hotfix Environments**
![Hotfix Dev Server](assets/15_HotfixDev_server.png)
![Hotfix Prod Server](assets/16_HotfixProd_server.png)

## Local Development Prerequisites

- Python 3.12+
- Docker (optional)

### Setup & Local Execution

1. **Create a Python Virtual Environment**
   ```bash
   python3 -m venv venv
   source venv/bin/activate
   ```

2. **Install Dependencies**
   ```bash
   pip install -r requirements.txt
   ```

3. **Environment Variables**
   Copy the example environment file and modify it as needed.
   ```bash
   cp .env.example .env
   ```

4. **Running the Application**
   Run the application using the standard Flask development server:
   ```bash
   flask run
   ```
   Access the app at `http://127.0.0.1:5000`

## Running the Application (Production with Gunicorn)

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

This project includes basic tests. Run them using pytest:

```bash
pytest tests/
```

## Endpoints

* **`GET /`**: Renders the main HTML dashboard.
* **`GET /health`**: Returns `{"status": "healthy"}`.
* **`GET /info`**: Returns the complete configuration and server data in JSON format.
