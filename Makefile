# === Top‑level Makefile ===
MODEL_NAME = llama3
PORT       = 11434

.PHONY: build run serve clean

build:
	brew install ollama || true  # no‑op if already installed

fetch:
	ollama pull $(MODEL_NAME)

serve:
	ollama serve

run-test:
	curl http://localhost:$(PORT)/v1/chat/completions \
	  -H "Content-Type: application/json" \
	  -d '{"model":"$(MODEL_NAME)","messages":[{"role":"user","content":"ping"}]}' 