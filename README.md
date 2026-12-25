
# 🚀 End-to-End DevOps CI/CD Project
## Happy New Year 2027 Website

A complete end-to-end DevOps implementation demonstrating automated application build, containerization, security scanning, image publishing, and cloud deployment using GitHub Actions, Docker, Trivy, Docker Hub, and Microsoft Azure.

---

# 1. Project Overview

This project demonstrates how to develop and deploy a static web application through an automated CI/CD pipeline.

The application is a responsive Happy New Year 2027 greeting website built using HTML5, CSS3, and JavaScript.

The project implements the following DevOps workflow:

1. Develop the application.
2. Push source code to GitHub.
3. Trigger GitHub Actions automatically.
4. Build a Docker image.
5. Scan the image using Trivy.
6. Publish the image to Docker Hub.
7. Connect to Azure VM using SSH.
8. Pull the latest Docker image.
9. Replace the existing application container.
10. Deploy the updated application.
11. Verify the live website.

## Project Objectives

- Implement an end-to-end CI/CD pipeline.
- Automate Docker image building.
- Integrate container security scanning.
- Automate image publishing.
- Configure secure SSH-based deployment.
- Deploy a containerized application on Azure.
- Understand real-world DevOps workflows.

---

# 2. Technology Stack

| Category | Technology |
|---|---|
| Frontend | HTML5, CSS3, JavaScript |
| Web Server | Nginx |
| Containerization | Docker |
| Container Security | Trivy |
| Container Registry | Docker Hub |
| CI/CD | GitHub Actions |
| Cloud Platform | Microsoft Azure |
| Compute | Azure Ubuntu Virtual Machine |
| Remote Access | SSH |
| Version Control | Git and GitHub |
| Development Environment | GitHub Codespaces |

---

# 3. End-to-End Architecture

```text
                 Developer
                     |
                     |
              Application Code
                     |
                     v
              GitHub Repository
                   main
                     |
                  Git Push
                     |
                     v
              GitHub Actions
                     |
                     v
               Docker Build
                     |
                     v
                Trivy Scan
                     |
              Security Validation
                     |
                     v
              Docker Hub Login
                     |
                     v
             Push Docker Image
                     |
                     v
                 Docker Hub
                     |
                     |
                SSH Access
                     |
                     v
              Azure Ubuntu VM
                     |
                 Docker Pull
                     |
              Remove Old Container
                     |
               Run New Container
                     |
                     v
                 Nginx : 80
                     |
                     v
                Live Website
```

## Pipeline Execution Flow

| Event | Build | Scan | Push Image | Deployment |
|---|---|---|---|---|
| Pull Request to main | Yes | Yes | No | No |
| Push to main | Yes | Yes | Yes | Yes |

The deployment job executes only after the Docker build and security scan job completes successfully.

---

# 4. Prerequisites

Before starting the implementation, arrange:

1. GitHub account.
2. Docker Hub account.
3. Microsoft Azure subscription.
4. GitHub Codespaces or local development environment.
5. Git installed.
6. Docker installed locally, if testing locally.
7. SSH client.
8. Basic Linux command knowledge.

## Accounts and Services

- GitHub: Source code management and CI/CD.
- Docker Hub: Container image registry.
- Microsoft Azure: Cloud infrastructure.
- GitHub Actions: Workflow automation.

---

# 5. Step 1 — Create GitHub Repository

1. Log in to GitHub.
2. Click New Repository.
3. Enter a repository name.
4. Select Public or Private visibility.
5. Create the repository.

## Repository Setup

Open the repository and select:

Code → Codespaces → Create codespace on main.

GitHub Codespaces creates a cloud-based development environment.

## Clone Repository (Alternative)

If using a local terminal:

```bash
git clone https://github.com/<GITHUB_USERNAME>/<REPOSITORY_NAME>.git

cd <REPOSITORY_NAME>
```

Verify the current branch:

```bash
git branch
```

---

# 6. Step 2 — Develop the Website

Create the application file:

```bash
touch index.html
```

Open the file in the editor and add the website HTML, CSS, and JavaScript.

The application contains:

- Responsive website layout.
- White and red festive theme.
- New Year greeting.
- Animated background.
- Snowfall effects.
- Fireworks animation.
- Interactive button.
- Mobile-friendly layout.

The application is static, so a separate backend application server is not required.

---

# 7. Step 3 — Create Dockerfile

Create a file named:

```text
Dockerfile
```

Example configuration:

```dockerfile
FROM nginx:alpine

RUN apk update && apk upgrade --no-cache

COPY index.html /usr/share/nginx/html/index.html

EXPOSE 80
```

## Dockerfile Explanation

### FROM

```dockerfile
FROM nginx:alpine
```

Uses Nginx as the base image.

Nginx serves the static website content.

### RUN

```dockerfile
RUN apk update && apk upgrade --no-cache
```

Updates Alpine package information and upgrades installed packages.

### COPY

```dockerfile
COPY index.html /usr/share/nginx/html/index.html
```

Copies the application file into the Nginx web root.

### EXPOSE

```dockerfile
EXPOSE 80
```

Documents the HTTP port used by the container.

**Production consideration:** Pin the base image to a verified digest, as implemented in the project, for reproducible builds.

---

# 8. Step 4 — Create .dockerignore

Create:

```bash
touch .dockerignore
```

Example:

```text
.git
.github
.env
node_modules
dist
README.md
```

The `.dockerignore` file prevents unnecessary files from being included in the Docker build context.

---

# 9. Step 5 — Build Docker Image

Build the Docker image:

```bash
docker build -t <DOCKERHUB_USERNAME>/<IMAGE_NAME>:v1 .
```

Verify the image:

```bash
docker images
```

## Run Container Locally

```bash
docker run -d \
  --name happy-new-year-local \
  -p 8080:80 \
  <DOCKERHUB_USERNAME>/<IMAGE_NAME>:v1
```

Verify:

```bash
docker ps
```

Open the application:

```text
http://localhost:8080
```

## Useful Docker Commands

```bash
docker ps
docker ps -a
docker images
docker logs happy-new-year-local
docker inspect happy-new-year-local
docker stop happy-new-year-local
docker rm happy-new-year-local
```

---

# 10. Step 6 — Create Docker Hub Repository

1. Open https://hub.docker.com
2. Log in to Docker Hub.
3. Click Create Repository.
4. Enter an image repository name.
5. Select visibility.
6. Create the repository.

Example image name:

```text
<DOCKERHUB_USERNAME>/<IMAGE_NAME>:v1
```

## Create Docker Hub Access Token

1. Open Docker Hub account settings.
2. Navigate to Personal Access Tokens.
3. Generate a new token.
4. Configure the minimum required permissions.
5. Copy the token.
6. Store it securely.

The token will be configured in GitHub Actions secrets.

Never commit the token to GitHub.

---

# 11. Step 7 — Trivy Security Scanning

Trivy is an open-source security scanner.

It identifies vulnerabilities in container images and other software artifacts.

In this project, Trivy scans the Docker image before it is published to Docker Hub.

## Security Scan Command

```bash
docker run --rm \
  -v /var/run/docker.sock:/var/run/docker.sock \
  aquasec/trivy:0.77.0 image \
  --exit-code 1 \
  --severity HIGH,CRITICAL \
  --ignore-unfixed \
  <DOCKERHUB_USERNAME>/<IMAGE_NAME>:v1
```

## Command Explanation

| Option | Purpose |
|---|---|
| `--rm` | Removes the temporary container after execution |
| `-v` | Mounts the Docker socket |
| `image` | Scans a container image |
| `--exit-code 1` | Returns failure when matching vulnerabilities are found |
| `--severity HIGH,CRITICAL` | Checks HIGH and CRITICAL vulnerabilities |
| `--ignore-unfixed` | Ignores vulnerabilities without available fixes |

## Pipeline Behavior

- If the scan passes, the workflow continues.
- If matching vulnerabilities are detected, the scan returns a non-zero exit code.
- The Docker build job fails.
- Subsequent publishing and deployment jobs do not execute.

The project runs Trivy using a temporary Docker container.

---

# 12. Step 8 — Create Azure Virtual Machine

The application is deployed on an Azure Ubuntu Virtual Machine.

## Create VM in Azure Portal

1. Log in to https://portal.azure.com
2. Search for Virtual Machines.
3. Click Create.
4. Select Azure Virtual Machine.
5. Select an existing resource group or create a new one.
6. Enter a VM name.
7. Select Ubuntu 24.04 LTS.
8. Select an appropriate VM size.
9. Configure administrator username.
10. Configure SSH authentication.
11. Configure virtual network and subnet.
12. Configure inbound networking.
13. Review the configuration.
14. Create the VM.

## Network Security Group

Configure the required inbound rules:

| Port | Protocol | Purpose |
|---|---|---|
| 22 | TCP | SSH access |
| 80 | TCP | HTTP website access |

For security, restrict SSH access to trusted source IP addresses.

Avoid exposing unnecessary ports.

## Find VM Public IP

1. Open the VM in Azure Portal.
2. Navigate to Overview.
3. Copy the assigned public IP.

Use this address in your local SSH command and GitHub Actions secret.

---

# 13. Step 9 — Connect to Azure VM

Connect using SSH:

```bash
ssh <VM_USERNAME>@<VM_PUBLIC_IP>
```

Update Ubuntu packages:

```bash
sudo apt update
sudo apt upgrade -y
```

## Install Docker

```bash
sudo apt install docker.io -y
```

Enable Docker:

```bash
sudo systemctl enable docker
```

Start Docker:

```bash
sudo systemctl start docker
```

Verify Docker:

```bash
docker --version
```

Check Docker service:

```bash
sudo systemctl status docker
```

Docker must be installed and running before application deployment.

---

# 14. Step 10 — Configure SSH Key Authentication

GitHub Actions requires secure remote access to the Azure VM.

SSH key-based authentication is used.

## Generate SSH Key Pair

Run from the Codespace terminal:

```bash
ssh-keygen -t ed25519 \
  -f ~/.ssh/azure_vm_deploy \
  -C "github-actions-deploy"
```

Two files are generated:

```text
~/.ssh/azure_vm_deploy
~/.ssh/azure_vm_deploy.pub
```

- Private key: Used by GitHub Actions.
- Public key: Installed on the Azure VM.

Never share the private key.

## Copy Public Key

Display the public key:

```bash
cat ~/.ssh/azure_vm_deploy.pub
```

Copy its complete contents.

Connect to the Azure VM:

```bash
ssh <VM_USERNAME>@<VM_PUBLIC_IP>
```

Create the SSH directory:

```bash
mkdir -p ~/.ssh
```

Set permissions:

```bash
chmod 700 ~/.ssh
```

Open the authorized keys file:

```bash
nano ~/.ssh/authorized_keys
```

Paste the public key on a new line.

Save the file and set permissions:

```bash
chmod 600 ~/.ssh/authorized_keys
```

Exit the VM.

## Test SSH Authentication

From the Codespace:

```bash
ssh -i ~/.ssh/azure_vm_deploy \
  <VM_USERNAME>@<VM_PUBLIC_IP>
```

Verify that SSH authentication works.

## Verify SSH Host Fingerprint

Run:

```bash
ssh-keyscan -t ecdsa <VM_PUBLIC_IP> 2>/dev/null | ssh-keygen -lf -
```

Compare the returned fingerprint with the trusted fingerprint obtained directly from the VM.

Do not blindly trust a fingerprint returned by an unverified connection.

---

# 15. Step 11 — Configure GitHub Actions Secrets

Open:

GitHub Repository → Settings → Secrets and variables → Actions.

Select New repository secret.

Create the following secrets:

| Secret Name | Purpose |
|---|---|
| `DOCKERHUB_USERNAME` | Docker Hub username |
| `DOCKERHUB_TOKEN` | Docker Hub access token |
| `VM_HOST` | Azure VM public IP |
| `VM_USERNAME` | Azure VM administrator username |
| `VM_SSH_PRIVATE_KEY` | Complete SSH private key |
| `VM_HOST_FINGERPRINT` | Verified SSH host fingerprint |

The actual values must be entered directly into GitHub Secrets.

Example:

```text
DOCKERHUB_USERNAME = <DOCKERHUB_USERNAME>
DOCKERHUB_TOKEN = <DOCKERHUB_ACCESS_TOKEN>
VM_HOST = <AZURE_VM_PUBLIC_IP>
VM_USERNAME = <AZURE_VM_USERNAME>
VM_SSH_PRIVATE_KEY = <SSH_PRIVATE_KEY_CONTENT>
VM_HOST_FINGERPRINT = <VERIFIED_SSH_FINGERPRINT>
```

These are placeholders, not actual credentials.

## Security Rules

- Never write secret values in workflow YAML.
- Never commit private keys.
- Never expose tokens in terminal output or screenshots.
- Use restricted access tokens.
- Restrict SSH access at the network level.

---

# 16. Step 12 — Create GitHub Actions Workflow

Create the workflow directory:

```bash
mkdir -p .github/workflows
```

Create the workflow file:

```bash
touch .github/workflows/ci-cd.yml
```

The following is a reusable workflow example based on the project's implementation.

Replace the repository and image placeholders with your own configuration.

```yaml
name: Happy New Year 2027 - CI/CD

on:
  push:
    branches:
      - main
  pull_request:
    branches:
      - main

jobs:
  docker-build:
    name: Build, Scan and Push Docker Image
    runs-on: ubuntu-latest

    env:
      IMAGE_NAME: <DOCKERHUB_USERNAME>/<IMAGE_NAME>:v4

    steps:
      - name: Checkout source code
        uses: actions/checkout@v4

      - name: Set up Docker Buildx
        uses: docker/setup-buildx-action@v3

      - name: Build Docker image
        run: |
          docker build -t "$IMAGE_NAME" .

      - name: Trivy Security Scan
        run: |
          docker run --rm \
            -v /var/run/docker.sock:/var/run/docker.sock \
            aquasec/trivy:0.77.0 image \
            --exit-code 1 \
            --severity HIGH,CRITICAL \
            --ignore-unfixed \
            "$IMAGE_NAME"

      - name: Login to Docker Hub
        if: github.event_name == 'push'
        uses: docker/login-action@v3
        with:
          username: ${{ secrets.DOCKERHUB_USERNAME }}
          password: ${{ secrets.DOCKERHUB_TOKEN }}

      - name: Push Docker image to Docker Hub
        if: github.event_name == 'push'
        run: |
          docker push "$IMAGE_NAME"

  deploy-to-vm:
    name: Deploy to Azure VM
    runs-on: ubuntu-latest
    needs: docker-build
    if: github.event_name == 'push'

    steps:
      - name: Deploy Docker container on Azure VM
        uses: appleboy/ssh-action@v1.2.0
        with:
          host: ${{ secrets.VM_HOST }}
          username: ${{ secrets.VM_USERNAME }}
          key: ${{ secrets.VM_SSH_PRIVATE_KEY }}
          fingerprint: ${{ secrets.VM_HOST_FINGERPRINT }}
          script: |
            sudo docker pull <DOCKERHUB_USERNAME>/<IMAGE_NAME>:v4

            sudo docker rm -f happy-new-year || true

            sudo docker run -d \
              --name happy-new-year \
              -p 80:80 \
              --restart unless-stopped \
              <DOCKERHUB_USERNAME>/<IMAGE_NAME>:v4
```

**Important:** Replace the image placeholders in the workflow with your Docker Hub repository path before running it. The `IMAGE_NAME` environment value and deployment image must match.

The fingerprint secret must contain the verified fingerprint in the format expected by the SSH action.

---

# 17. Step 13 — Understand the CI/CD Workflow

## Workflow Trigger

```yaml
on:
  push:
    branches:
      - main
  pull_request:
    branches:
      - main
```

The pipeline triggers when:

- Code is pushed to main.
- A pull request targets main.

## Job 1 — Docker Build and Security Scan

```yaml
docker-build:
  runs-on: ubuntu-latest
```

Runs the first job on a GitHub-hosted Ubuntu runner.

### Checkout Source Code

```yaml
uses: actions/checkout@v4
```

Downloads the source code into the runner workspace.

### Docker Buildx Setup

```yaml
uses: docker/setup-buildx-action@v3
```

Configures Docker Buildx.

### Build Docker Image

```bash
docker build -t "$IMAGE_NAME" .
```

Builds the Docker image.

### Trivy Security Scan

Scans the Docker image for HIGH and CRITICAL vulnerabilities.

If matching vulnerabilities are detected, the job fails.

### Docker Hub Login

```yaml
if: github.event_name == 'push'
```

Authentication happens only during push events.

Credentials are retrieved from GitHub Secrets.

### Docker Image Push

```bash
docker push "$IMAGE_NAME"
```

Publishes the image to Docker Hub.

This step is skipped for pull requests.

## Job 2 — Deploy to Azure VM

```yaml
needs: docker-build
```

Ensures the first job completes successfully before deployment.

```yaml
if: github.event_name == 'push'
```

Deployment is performed only for push events.

### SSH Connection

```yaml
uses: appleboy/ssh-action@v1.2.0
```

Connects to Azure VM through SSH.

### Pull Latest Image

```bash
sudo docker pull <DOCKERHUB_USERNAME>/<IMAGE_NAME>:v4
```

Downloads the published image.

### Remove Old Container

```bash
sudo docker rm -f happy-new-year || true
```

Removes the previous application container if it exists.

### Start New Container

```bash
sudo docker run -d \
  --name happy-new-year \
  -p 80:80 \
  --restart unless-stopped \
  <DOCKERHUB_USERNAME>/<IMAGE_NAME>:v4
```

Starts the new application container.

| Option | Purpose |
|---|---|
| `-d` | Detached mode |
| `--name` | Container name |
| `-p 80:80` | Host-to-container port mapping |
| `--restart unless-stopped` | Automatic restart policy |

---

# 18. Step 14 — Validate and Push Code

Check Git changes:

```bash
git status
```

Validate whitespace:

```bash
git diff --check
```

Review modifications:

```bash
git diff
```

Add files:

```bash
git add .
```

Commit:

```bash
git commit -m "Implement DevOps CI/CD pipeline"
```

Push:

```bash
git push origin main
```

---

# 19. Step 15 — Monitor GitHub Actions

Open:

```text
https://github.com/<GITHUB_USERNAME>/<REPOSITORY_NAME>/actions
```

Open the latest workflow run.

Verify:

1. Checkout source code.
2. Docker Buildx setup.
3. Docker image build.
4. Trivy security scan.
5. Docker Hub login.
6. Docker image push.
7. Azure VM deployment.

A successful workflow should show green status indicators.

If any job fails, inspect the failed step's logs.

---

# 20. Step 16 — Verify Deployment on Azure VM

Connect to the VM:

```bash
ssh <VM_USERNAME>@<VM_PUBLIC_IP>
```

Check running containers:

```bash
sudo docker ps
```

Check all containers:

```bash
sudo docker ps -a
```

Check Docker images:

```bash
sudo docker images
```

Check application logs:

```bash
sudo docker logs happy-new-year
```

Inspect container:

```bash
sudo docker inspect happy-new-year
```

Verify port mapping:

```bash
sudo docker port happy-new-year
```

Expected mapping:

```text
80/tcp -> 0.0.0.0:80
```

Open the website:

```text
http://<AZURE_VM_PUBLIC_IP>
```

Perform a browser hard refresh:

```text
Ctrl + F5
```

---

# 21. Complete Deployment Lifecycle

Whenever a developer changes the application:

1. Modify the application source code.
2. Save the changes.
3. Validate Git changes.
4. Add modified files.
5. Commit changes.
6. Push changes to the main branch.
7. GitHub Actions starts automatically.
8. Source code is checked out.
9. Docker image is built.
10. Trivy scans the image.
11. Docker Hub authentication takes place.
12. Docker image is published.
13. Deployment job starts after the build job succeeds.
14. SSH connects to Azure VM.
15. Azure VM pulls the new image.
16. Old application container is removed.
17. New application container starts.
18. Nginx serves the updated website.
19. Developer verifies the deployment.

This completes the source-code-to-cloud-deployment workflow.

---

# 22. Troubleshooting

| Issue | Possible Solution |
|---|---|
| Docker build failure | Check Dockerfile and build logs |
| Trivy scan failure | Inspect vulnerability report |
| Docker Hub login failure | Verify credentials and secrets |
| Docker push failure | Verify repository and permissions |
| SSH connection failure | Check VM networking and SSH key |
| Host fingerprint mismatch | Verify the trusted VM fingerprint |
| Docker pull failure | Check image name and registry access |
| Container not running | Inspect `docker ps -a` and logs |
| Website not accessible | Check NSG port 80 and Docker mapping |
| Old website displayed | Verify deployment and hard-refresh browser |

## Useful Azure VM Commands

```bash
sudo systemctl status docker
sudo docker ps -a
sudo docker images
sudo docker logs happy-new-year
sudo docker restart happy-new-year
sudo journalctl -u docker
```

---

# 23. Security Best Practices

- Store credentials in GitHub Actions Secrets.
- Never commit passwords or private keys.
- Use restricted Docker Hub access tokens.
- Verify SSH host fingerprints.
- Restrict SSH access to trusted IP addresses.
- Use pinned container image versions or digests.
- Scan images before publishing.
- Review vulnerability reports regularly.
- Follow least-privilege access.
- Expose only required network ports.
- Rotate credentials when necessary.

---

# 24. Current Project Status

| Component | Status |
|---|---|
| Website development | Completed |
| Docker containerization | Completed |
| Local Docker testing | Completed |
| Docker Hub repository | Configured |
| Trivy security scanning | Implemented |
| Azure VM provisioning | Completed |
| Docker installation | Completed |
| SSH authentication | Configured |
| GitHub Actions secrets | Configured |
| Automated Docker build | Implemented |
| Security scanning | Implemented |
| Docker image publishing | Implemented |
| SSH-based deployment | Implemented |
| Live website verification | Completed |

---

# 25. Future Improvements

The following enhancements can improve the project:

1. Implement Docker image tagging using Git commit SHA.
2. Add deployment rollback using previous image tags.
3. Implement Docker health checks.
4. Configure HTTPS using a domain and TLS certificate.
5. Add application monitoring.
6. Integrate centralized logging.
7. Add production deployment approvals.
8. Introduce development, staging and production environments.
9. Add image signing and software supply-chain security.
10. Implement a deployment strategy that minimizes downtime.

---

# 26. Project Information

**Project:** Happy New Year 2027 — End-to-End DevOps CI/CD

**Author:** Project Maintainer

**Source Code:**
https://github.com/<GITHUB_USERNAME>/<REPOSITORY_NAME>

**Docker Hub:**
https://hub.docker.com/r/<DOCKERHUB_USERNAME>/<IMAGE_NAME>

**Cloud Platform:** Microsoft Azure

**CI/CD Platform:** GitHub Actions

---

⭐ This project demonstrates a complete DevOps workflow using GitHub Actions, Docker, Trivy, Docker Hub, SSH, and Microsoft Azure.
