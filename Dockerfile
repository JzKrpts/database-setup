# Pull UV binary first
FROM --platform=linux/arm64 ghcr.io/astral-sh/uv:latest AS uv_bin

# Pull base image
FROM --platform=linux/arm64 python:3.10-slim-bullseye

ENV PIP_DISABLE_PIP_VERSION_CHECK=1
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

WORKDIR /database-setup

# Install UV
COPY --from=uv_bin /uv /usr/local/bin/uv 

# Copy dependency files first (better layer caching)
COPY pyproject.toml uv.lock /database-setup/
RUN uv sync --frozen --no-dev 
# Copy project
COPY . .