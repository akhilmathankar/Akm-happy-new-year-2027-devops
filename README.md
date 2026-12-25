# Akm Happy New Year 2027

A Docker-based web application built using HTML, CSS and JavaScript.

## Project Overview

This project displays a Happy New Year 2027 greeting website and demonstrates containerization and DevOps practices.

## Technology Stack

- HTML5
- CSS3
- JavaScript
- Docker
- Nginx
- Git and GitHub

## Docker Image

`akm-happy-new-year-2027:v1`

## Run Locally

Build Docker image:

```bash
docker build -t akm-happy-new-year-2027:v1 .
```

Run container:

```bash
docker run -d --name akm-happy-new-year-2027-container -p 8080:80 akm-happy-new-year-2027:v1
```

Open: `http://localhost:8080`

## DevOps Roadmap

- GitHub Actions CI/CD
- Docker Hub image publishing
- Trivy container security scanning
- Automated deployment
- Monitoring and logging

## Project Status

Docker containerization completed. CI/CD and automated deployment are planned.
