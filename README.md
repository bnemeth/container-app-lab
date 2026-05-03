# container-app-lab

Experiment project for exploring Azure Container Apps.

## Usage

```bash
uv sync
uv run pytest
```

## Run locally

```bash
uvicorn container_app_lab.main:app --reload
```

## Docker

```bash
docker build -t container-app-lab .
docker run -p 8000:8000 container-app-lab
```

## CI/CD

Two GitHub Actions workflows handle build and deploy automatically on push to `main`:

- **Docker Build** — builds and pushes the image to Docker Hub as `bnemeth/azure-playground-container-app-lab`
- **Azure Deploy** — deploys the image to the `container-app-lab` Azure Container App in the `AZURE-PLAYGROUND` resource group

### Prerequisites

1. **GitHub Secrets** (`Settings → Secrets and variables → Actions`):
   - `DOCKERHUB_USERNAME`
   - `DOCKERHUB_TOKEN`
   - `AZURE_CREDENTIALS` — generate with:
     ```bash
     az ad sp create-for-rbac --name container-app-lab --role contributor \
       --scopes /subscriptions/<SUBSCRIPTION_ID>/resourceGroups/AZURE-PLAYGROUND \
       --sdk-auth
     ```
     The output is a JSON object — paste the entire thing as the secret value:
     ```json
     {
       "clientId": "...",
       "clientSecret": "...",
       "subscriptionId": "...",
       "tenantId": "...",
V
