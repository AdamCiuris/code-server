# Briar Black Rose Dev Environment

Self-hosted coding environment powered by Docker Compose.

## Access the IDE

Open the VS Code server in your browser:

👉 https://code.briarblackrose.online

## Stack

- Docker
- Docker Compose
- VS Code Server
- Cloudflare Tunnel

## Start the Environment

```bash
docker compose up -d
```

## Stop the Environment

```bash
docker compose down
```

## Cloudflare Tunnel

External access is provided through a **Cloudflare Tunnel**, which securely exposes the local VS Code server without opening ports on the host.

The tunnel routes traffic from:

`code.briarblackrose.online` → local Docker service

Benefits:
- No public ports required
- Automatic HTTPS via Cloudflare
- Additional protection through Cloudflare security features

## Notes

- Ensure the Cloudflare tunnel is running and mapped to the correct container/service.
- DNS for `code.briarblackrose.online` should point to the tunnel in Cloudflare.