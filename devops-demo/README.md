# DevOps Demo – Basic Linux Commands Inside Docker

This project demonstrates a simple Docker image that executes basic Linux commands using a shell script.  
It also showcases how Git and GitHub are used to track and publish the project, tying together DevOps, Docker, Linux, and version-control fundamentals.

---

## 1) Five DevOps Concepts

### 1. Continuous Integration (CI)
Continuous Integration is the practice where developers frequently merge their changes into a shared repository, usually several times a day. Each push triggers automated builds and tests to verify that the new code doesn’t break anything. This helps detect issues early, reduces integration conflicts, and ensures the codebase remains stable. CI encourages small, frequent updates instead of large, risky changes.

### 2. Continuous Delivery / Continuous Deployment (CD)
Continuous Delivery extends CI by automatically preparing the application for release after every successful build. The deployment pipeline packages the application and makes it ready for staging or production at any moment. Continuous Deployment goes one step further — after passing tests and checks, the application is automatically deployed to production without human intervention. Both CD practices increase reliability, reduce deployment stress, and shorten development cycles.

### 3. Infrastructure as Code (IaC)
Infrastructure as Code means managing and provisioning infrastructure (servers, networks, databases) using machine-readable configuration files rather than manual setup. Tools like Terraform, Ansible, and CloudFormation allow entire environments to be recreated consistently with a single command. IaC eliminates configuration drift, makes environments reproducible, improves collaboration, and allows infrastructure to be version-controlled just like application code.

### 4. Containerization & Immutable Infrastructure
Containerization packages applications along with their dependencies into lightweight, portable units called containers. Tools like Docker ensure that an application runs the same way on any machine, whether it’s a developer’s laptop or a production server. Immutable infrastructure means once an environment is deployed, it’s never modified — instead, a new container or server is created when changes are needed. This reduces errors, improves consistency, and simplifies rollbacks.

### 5. Monitoring, Logging & Observability
Monitoring and logging help teams understand what’s happening inside systems in real time. Logs record detailed events, monitoring tools track metrics like CPU usage or response time, and observability platforms combine this data to show the overall health of the system. Good observability helps quickly diagnose issues, improve performance, and prevent outages. In DevOps, it’s essential because systems are updated frequently and must remain reliable.


---

## 2) How I Completed This Assignment

1. I created a new project folder to store all required files.  
2. Inside the folder, I created four main files:  
   - `Dockerfile`  
   - `demo.sh`   
   - `.gitignore`  
   - `README.md`  
3. I wrote the Dockerfile so it uses an Ubuntu base image, installs basic tools, copies the script, and runs it by default.  
4. I made the `demo.sh` script executable and ensured it prints Linux filesystem, process, and network commands.  
5. I built the Docker image using `docker build` and tested it with both normal and interactive container runs.  
6. After confirming the container worked, I initialized a Git repository, committed all files, connected the GitHub remote, and pushed the project.  
7. Finally, I documented everything inside this README file to explain DevOps concepts as instructed for the assignment's completion.

---

## 3) Docker Commands Used

```bash
docker build -t devops-demo:1.0 .
docker run --rm devops-demo:1.0
docker run --rm -it devops-demo:1.0 bash
```

---

## *4) Git Commands Used*

```git init
git add .
git commit -m "Initial commit with Dockerfile, script, and README"
git branch -M main
git remote add origin https://github.com/<your-username>/devops-demo.git
git push -u origin main
