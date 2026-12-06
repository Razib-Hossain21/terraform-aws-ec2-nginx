# AWS EC2 & Nginx Infrastructure Automation with Terraform

This project provisions a complete, modular AWS network and deploys an Nginx web server on an Ubuntu EC2 instance using **Terraform (Infrastructure as Code)**.

## Architecture & Resources Created
- **Custom VPC** (`10.0.0.0/16`) with DNS support enabled
- **Public Subnet** (`10.0.1.0/24`) with auto-assign public IP
- **Internet Gateway & Route Table** for internet connectivity
- **Security Group** allowing SSH (Port 22) and HTTP (Port 80)
- **Automated SSH Key Pair** generated via `tls` and `local` providers
- **EC2 Instance (`t3.micro`)** with **20 GiB `gp3` SSD** and automated Nginx installation via `user_data`

## Usage
```bash
terraform init
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
terraform destroy

