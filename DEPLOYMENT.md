# Deployment Notes — Linode & Azure

## Linode (small VM)
1. Create an Ubuntu 22.04 Linode instance (2-4 GB RAM recommended for demo without heavy models).
2. SSH into the instance, install Docker and Docker Compose:

```bash
sudo apt update && sudo apt install -y docker.io docker-compose
sudo usermod -aG docker $USER
newgrp docker
```

3. Copy repo files to the VM (git clone or scp). Edit `.env` and set `ADMIN_AUTH_TOKEN`.
4. Run:

```bash
docker compose up --build -d
```

5. Open ports 8001 and 8002 in Linode firewall or use SSH tunnel.

## Azure (Container Instance or VM)
- For quick testing, use Azure Container Instances (ACI) and push images to a container registry (Azure Container Registry or Docker Hub).
- For a VM, follow similar steps to Linode. For production or class use, consider AKS for scaling.

## Model recommendations
- For offline/demo: keep `GPT4ALL_PATH` blank so prompts are returned instead of model calls.
- For local models: use a small GGML model and ensure the VM has sufficient RAM.

## Security
- Do not expose admin UI publicly without proper auth (use an SSH tunnel or VPN for class demos).
- Use `ADMIN_AUTH_TOKEN` and consider adding Basic Auth or OAuth for stronger protection.
