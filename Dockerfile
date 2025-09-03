# Use a Python base image with a Debian OS for compatibility with Ollama
FROM python:3.12-slim-bookworm

# Install build dependencies, curl, and uv
RUN apt-get update && apt-get install -y \
    build-essential \
    curl \
    gcc \
    && rm -rf /var/lib/apt/lists/*

# Install uv using the official image
COPY --from=ghcr.io/astral-sh/uv:0.5.29 /uv /uvx /bin/

# Install the Ollama binary
# Using curl to download the Linux AMD64 binary and making it executable
RUN curl -L https://ollama.com/download/ollama-linux-amd64 -o /usr/bin/ollama && \
    chmod +x /usr/bin/ollama

# Pull the desired Ollama model during the build process
# This ensures the model is available at runtime.
# Feel free to change 'llama3' to the model you need.
RUN ollama pull llama3

# Copy the project into the image
ADD . /app

# Sync the project dependencies
WORKDIR /app
# The 'uv sync' command will install the dependencies from your requirements.txt
# Make sure you have a requirements.txt file in your project root with your dependencies.
RUN uv sync --frozen

# Expose the ports for both FastAPI and Ollama
EXPOSE 8000
EXPOSE 11434

# The entrypoint will be a shell script that starts both services
CMD ["/app/run.sh"]