from fastapi import FastAPI
from pydantic import BaseModel
import ollama

app = FastAPI(title="Ollama FastAPI Service")

class PromptRequest(BaseModel):
    prompt: str
    model: str = "llama3"

@app.get("/")
def read_root():
    return {"message": "Ollama service is running. Use the /generate endpoint to get a response."}

@app.post("/generate")
def generate_response(request: PromptRequest):
    """
    Generates a response from the specified Ollama model based on the provided prompt.
    """
    try:
        # Generate a response using the Ollama client
        response = ollama.generate(
            model=request.model,
            prompt=request.prompt
        )
        return {"response": response}
    except Exception as e:
        return {"error": str(e)}
