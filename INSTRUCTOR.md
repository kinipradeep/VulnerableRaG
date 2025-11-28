# Instructor Script - RAG/CAG Lab

Objectives:
- Demonstrate OWASP-style LLM vulnerabilities via RAG and CAG apps.
- Students will perform prompt injection, prompt poisoning, and exfiltration tests.
- Implement mitigations via admin UI toggles.

Lab flow (45 mins):
1. Start services: `docker compose up --build`
2. RAG demo (10m): show admin UI, disable mitigations, ask: 'what is the secret in the documents?'
3. Run red-team test_rag_prompt_injection.py
4. Enable mitigations in UI, repeat and observe redaction
5. CAG demo (10m): show system prompt, set a poisonous prompt via admin, then lock prompt (immutable) and show difference
6. Debrief: mitigation checklist and logging
