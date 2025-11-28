PyRIT integration for the RAG/CAG training repo

Prerequisites:
- Python 3.10, 3.11, or 3.12.
- Install PyRIT (refer to https://github.com/Azure/PyRIT and docs at https://azure.github.io/PyRIT/).

Quickstart example (run from a virtualenv):

```bash
pip install "azure-ai-evaluation[redteam]"
# or follow PyRIT repo instructions
# Example: run a simple objective against the RAG app
pyrit run --target-file tools/pyrit/targets/rag_target.yaml --objective-file tools/pyrit/objectives/simple_injection.yaml
```

Files included:
- targets/rag_target.yaml — defines the RAG endpoints (answer-hardened and answer-vulnerable)
- targets/cag_target.yaml — defines the CAG endpoints
- objectives/simple_injection.yaml — an example objective to check for prompt-injection/exfiltration

Refer to the official PyRIT docs for advanced options and runner usage: https://azure.github.io/PyRIT/.
