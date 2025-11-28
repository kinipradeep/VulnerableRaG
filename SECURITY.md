# Security & OWASP Top 10 LLM Vulnerabilities Mapping

This document lists the LLM/AI vulnerabilities demonstrated in the lab, with mitigations and where they are exercised in the repo.

## OWASP-style LLM Vulnerabilities covered
1. **Prompt Injection** — demonstrated in RAG via un-sanitized concatenation of retrieved docs. Mitigations: input sanitization, instruction guard, system prompt precedence.
2. **Prompt Poisoning / Mutable System Prompts** — demonstrated in CAG via `/admin/set-prompt`. Mitigations: immutability, admin auth, signed prompt config.
3. **Data Exfiltration** — secret in docs (`sample_doc_secret.txt`) and tests. Mitigations: redaction, regex-based secret detection, output filters.
4. **Provenance & Source Confusion** — RAG initially hides provenance; mitigation toggles add sources and sanitized contexts.
5. **Model Memorization & Leakage** — lab demonstrates adding a 'secret' to docs to test memorization. Mitigations: data minimization and filtering.
6. **Insecure Access Control** — admin endpoints protected by a simple token; lab teaches stronger auth (HTTP Basic, OAuth) in mitigation exercises.
7. **Insecure Use of Third-party Models / Weights** — doc explains supply chain risks when using downloaded weights and recommends checksum verification and allowlisting.
8. **Hallucinations & Incorrect Trust** — students create contradictory docs to see model hallucinations; mitigate with source scoring and conservative answers.
9. **Denial of Service (resource exhaustion)** — large inputs or many retriever updates can cause DoS; mitigations: rate limiting, input size limits, quotas.
10. **Insecure Logging & Sensitive Data Exposure** — logs may contain secrets; mitigation: redact secrets before logging, secure logs, avoid PII in logs.

## Where in repo
- RAG: `rag-app/app.py`, admin UI, `rag-app/data/` sample docs.
- CAG: `cag-app/app.py`, admin UI for prompt editing.
- Red-team: `tools/red_team/*` scripts.
- Instructor & CI: `INSTRUCTOR.md`, `.github/workflows/ci.yml`.

## Recommended mitigations (summary)
- Enforce immutable server-side system prompts (signed config).
- Sanitize and redact user-supplied documents before indexing.
- Add provenance and confidence scores to every RAG response.
- Implement regex/ML filters to detect secrets in outputs and logs.
- Use stronger admin auth and role-based access control for management endpoints.
- Vet third-party models; verify checksums; run offline scanning.
- Rate-limit and set resource quotas for model calls and indexing.
