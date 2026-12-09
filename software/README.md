# ThermoScan Software

Contains the cloud backend and mobile application for ThermoScan.

## Structure

- `backend/` — Go REST API + PostgreSQL (`software/backend/README.md`)
- `app/thermoscan/` — Flutter mobile app (`software/app/README.md`)
- `Makefile` — Shortcuts for backend and mobile APK builds (`make help`)

## Running the Backend Quickly

From the **repository root**, you only need Docker (with Compose) and `make`:

```bash
make up     # Starts PostgreSQL, API (:8080) and Mailpit (:8025)
make seed   # (Optional) Seeds base users + admin@thermoscan.local (password: teste123)
```

## Development Prerequisites (Linux)

Only needed if you want to run Go locally outside Docker or install Docker itself.

### Ubuntu / Debian

```bash
# Docker & Docker Compose
sudo apt update && sudo apt install -y ca-certificates curl
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu $(. /etc/os-release && echo "$VERSION_CODENAME") stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
sudo apt update && sudo apt install -y docker-ce docker-ce-cli containerd.io docker-compose-plugin
sudo systemctl enable --now docker
sudo usermod -aG docker $USER

# Go (optional, only for local Go commands)
sudo apt install -y golang-go
```

### Fedora

```bash
# Docker & Docker Compose
sudo tee /etc/yum.repos.d/docker-ce.repo <<-'EOF'
[docker-ce-stable]
name=Docker CE Stable - $basearch
baseurl=https://download.docker.com/linux/fedora/$releasever/$basearch/stable
enabled=1
gpgcheck=1
gpgkey=https://download.docker.com/linux/fedora/gpg
EOF
sudo dnf install -y docker-ce docker-ce-cli containerd.io docker-compose-plugin
sudo systemctl enable --now docker
sudo usermod -aG docker $USER

# Go (optional, only for local Go commands)
sudo dnf install -y golang
```

> Log out and log back in (or run `newgrp docker`) after adding your user to the `docker` group.
