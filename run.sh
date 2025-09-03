#!/bin/bash

# Start the Ollama server in the background. The '&' sends the process to the background.
/usr/bin/ollama serve &

# Wait for a few seconds for the Ollama server to initialize and be ready.
# This is a critical step to ensure FastAPI can connect.
sleep 5

# Start the FastAPI application with Uvicorn.
# This will be the main process of the container.
exec uvicorn src.main:app --host 0.0.0.0 --port 8000
