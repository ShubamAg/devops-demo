# DevOps Demo - Basic Linux Commands in Docker

This repo contains a Dockerfile and a demo script (demo.sh) that runs basic Linux commands inside a Docker container.

## 1) Five DevOps concepts
1. Continuous Integration (CI)  
2. Continuous Delivery/Deployment (CD)  
3. Infrastructure as Code (IaC)  
4. Immutable Infrastructure & Containers  
5. Observability & Logging

## 2) How I completed this assignment (commands used)
# Create files and build image
docker build -t devops-demo:1.0 .
docker run --rm devops-demo:1.0
# Git push instructions below

## 3) How this helps learning
- Docker: write Dockerfile, build image, run containers.
- Linux: practice filesystem, process, network commands inside container.
- Git: init, add, commit, remote push workflows.
- DevOps: packaging reproducible environments used in CI/CD.

