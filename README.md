
# DevOps Engineer Local Environment Setup

## 1. Project Overview

This project establishes a local DevOps development environment using Windows 11, Oracle VirtualBox, Vagrant and Ubuntu 24.04 LTS.

The environment provides the essential tools required for containerization, Kubernetes orchestration, infrastructure as code, configuration management, cloud operations and automation.

## 2. Environment Configuration

| Component | Configuration |
|---|---|
| Host Operating System | Windows 11 |
| Virtualization | Oracle VirtualBox |
| Virtual Machine Manager | Vagrant (Windows host) |
| Guest Operating System | Ubuntu 24.04.5 LTS |
| Shell | Bash |
| Package Manager | APT |
| Docker Engine | Installed and running |
| Docker Compose | Installed |
| Kubernetes | Minikube and kubectl |
| Container Runtime | Docker |

## 3. Installed DevOps Tools

| Tool | Verified Version |
|---|---|
| Git | 2.43.0 |
| Docker | 29.9.3 |
| Docker Compose | 5.7.1 |
| kubectl | 1.37.2 |
| Minikube | 1.39.0 |
| Helm | 3.22.1 |
| Terraform | 1.17.2 |
| Ansible | 2.16.3 |
| AWS CLI | 2.40.2 |
| Azure CLI | 2.92.0 |
| Node.js | 24.22.3 |
| npm | 11.19.1 |
| jq | 1.7 |

Vagrant is installed on the Windows host and is used to manage the Ubuntu virtual machine.

## 4. Package Management

APT (Advanced Package Tool) is the package manager used to install and manage software packages on Ubuntu.

Update package information:

```bash
sudo apt update
```

Upgrade installed packages:

```bash
sudo apt upgrade -y
```

Install a package:

```bash
sudo apt install git -y
```

Remove a package:

```bash
sudo apt remove package-name
```

## 5. Environment Configuration

The `.bashrc` file contains the Bash shell configuration for the Ubuntu environment.

It is included in this repository to document the shell configuration used during setup.

To apply changes made to `.bashrc`:

```bash
source ~/.bashrc
```

## 6. Docker Verification

Docker Engine was installed and verified successfully.

Verification commands:

```bash
docker --version
docker compose version
sudo systemctl status docker
docker run hello-world
```

Practical exercises completed:

- Ran the Docker Hello World container.
- Ran an NGINX container.
- Tested the container using curl.
- Built and ran a multi-service Docker Compose application.
- Verified frontend, API and Redis services.

## 7. Kubernetes Verification

Minikube and kubectl were installed for local Kubernetes orchestration.

Verification commands:

```bash
minikube start --driver=docker
minikube status
kubectl get nodes -o wide
```

The expected Kubernetes node status is Ready.

## 8. Tooling Verification

Run the verification script:

```bash
chmod +x verify-tools.sh
./verify-tools.sh
```

The script checks installed tool versions, system memory, available disk space and Docker service status.

The generated report is saved in:

`tooling-verification.txt`

## 9. Troubleshooting

### Docker service is not running

```bash
sudo systemctl start docker
sudo systemctl enable docker
```

### Permission denied when running Docker

```bash
sudo usermod -aG docker $USER
newgrp docker
```

### Update Ubuntu packages

```bash
sudo apt update
sudo apt upgrade -y
```

### Check Kubernetes cluster

```bash
minikube status
kubectl get nodes
```

## 10. Repository Structure

```text
devops-local-environment/
│
├── README.md
├── .bashrc
├── verify-tools.sh
├── tooling-verification.txt
├── .gitignore
│
└── Screenshots/
    │
    ├── environment-proof.png
    ├── docker-proof.png
    ├── kubernetes-cluster-proof.png
    │
    ├── git-version.png
    ├── vscode-installed.png
    ├── github-account.png
    │
    ├── aws-console.png
    ├── azure-portal.png
    │
    ├── aws-cli-version.png
    └── azure-cli-version.png
```

## 11. Project Outcome

The project establishes a local Ubuntu-based DevOps environment with tools for source control, containerization, Kubernetes, infrastructure automation and cloud management.

The environment has been verified through tooling checks and practical Docker exercises.

