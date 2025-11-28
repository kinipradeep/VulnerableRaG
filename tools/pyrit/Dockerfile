FROM python:3.11-slim
WORKDIR /pyrit
RUN apt-get update && apt-get install -y git build-essential curl && rm -rf /var/lib/apt/lists/*
# Install PyRIT and dependencies (may require extra OS libs depending on pyrit extras)
RUN pip install --no-cache-dir "azure-ai-evaluation[redteam]"
COPY . /pyrit
ENTRYPOINT ["/pyrit/run_pyrit_container.sh"]
