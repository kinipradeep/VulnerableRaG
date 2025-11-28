Counterfit integration for the training repo

Counterfit is an automation layer for assessing ML security. See https://github.com/Azure/counterfit and the Microsoft blog: https://www.microsoft.com/security/blog/2021/05/03/ai-security-risk-assessment-using-counterfit/.

Quickstart (Counterfit CLI may have been superseded; follow repo docs):

1. Install Counterfit per its README.
2. Create a target using the included JSON below.
3. Run the desired attack modules against the endpoint.

Example (pseudo-commands):

```bash
# start counterfit interactive
counterfit
# within CF: target create --from-file tools/counterfit/targets/rag_target.json
# run an available attack (see counterfit modules)
```
