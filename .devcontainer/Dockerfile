# The pinned Python 3.12 image matches the project requirements.
FROM mcr.microsoft.com/devcontainers/python:3.12-bookworm
ENV DEBIAN_FRONTEND=noninteractive
WORKDIR /workspace

# Install system dependencies required by the course environment.
RUN apt-get update && apt-get install -y --no-install-recommends \
    curl \
    jq \
    wget \
    unzip \
    ca-certificates \
    python3-tk \
    && rm -rf /var/lib/apt/lists/*