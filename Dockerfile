FROM python:3.13-slim

WORKDIR /app

COPY --from=ghcr.io/astral-sh/uv:latest /uv /usr/local/bin/uv

# Install packages into the system Python instead of creating a virtual environment.
# In a container there is no need for isolation, so this keeps the setup simple.
ENV UV_SYSTEM_PYTHON=1

COPY pyproject.toml uv.lock ./
RUN uv sync --frozen --no-dev --no-install-project

COPY README.md ./
COPY src/ ./src/
RUN uv sync --frozen --no-dev

CMD ["uvicorn", "container_app_lab.main:app", "--host", "0.0.0.0", "--port", "8000"]
