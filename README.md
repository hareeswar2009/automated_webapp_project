# Automated Web App Deployment Using Terraform, Ansible & Docker

This repository provides a complete implementation scaffold for deploying a simple Flask web application
using Docker, provisioning infrastructure with Terraform (AWS example), and configuring servers with Ansible.

**Contents**
- `app/` - sample Flask application and Dockerfile
- `terraform/` - Terraform configuration (AWS) to provision an EC2 instance and security group
- `ansible/` - Ansible inventory and playbook to install Docker and run the container
- `.github/workflows/` - GitHub Actions example to build Docker image and trigger remote playbook (optional)
- `scripts/` - helper scripts to run the workflow locally

**Important**
- This scaffold **does not** include credentials or secret values.
- Set AWS credentials in environment variables (`AWS_ACCESS_KEY_ID`, `AWS_SECRET_ACCESS_KEY`, `AWS_DEFAULT_REGION`) or use an IAM profile.
- Review and modify Terraform `variables.tf` before `terraform apply`.

**How to use (high-level)**
1. Build and test the app locally:
   ```bash
   cd app
   docker build -t webapp:local .
   docker run -p 5000:5000 webapp:local
   ```
2. Provision infra with Terraform:
   ```bash
   cd terraform
   terraform init
   terraform plan -var="public_key_path=~/.ssh/id_rsa.pub"
   terraform apply -var="public_key_path=~/.ssh/id_rsa.pub"
   ```
   Note the EC2 public IP output from Terraform.
3. Use Ansible to configure the server and deploy:
   ```bash
   cd ../ansible
   ansible-playbook -i hosts.ini deploy.yml --private-key ~/.ssh/id_rsa
   ```
4. Access the app at the EC2 public IP (port 80).

**Files included are for educational/demo use.** Customize for production (security, IAM, state backend, secrets manager).
