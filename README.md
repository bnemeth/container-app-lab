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
