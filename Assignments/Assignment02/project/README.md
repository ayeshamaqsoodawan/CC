# Assignment 02: Deploy a Multi-Tier Web Stack with Terraform and Nginx

**Student Name:** ayeshamaqsoodawan  
**Course:** Cloud Computing  
**Assignment:** Assignment 02  
**AWS Region:** ap-southeast-1 (Singapore)

## 1. Project Description

This project deploys a multi-tier web infrastructure using Terraform and AWS. It uses an Nginx reverse proxy to distribute incoming requests across three Apache backend web servers.

## 2. Architecture

The infrastructure contains:

- One Nginx reverse proxy server.
- Two primary Apache backend servers (WEB 1 and WEB 2).
- One backup Apache backend server (WEB 3).
- AWS VPC and public subnet.
- Internet Gateway and route table.
- Security groups controlling network access.

## 3. Technologies Used

- Terraform
- Amazon Web Services (AWS)
- Amazon Linux 2023
- Nginx
- Apache HTTP Server
- Bash scripting
- GitHub Codespaces

## 4. Main Features

- Infrastructure provisioning using reusable Terraform modules.
- Nginx reverse proxy.
- Load balancing between primary Apache servers.
- Backup server failover.
- HTTPS using a self-signed SSL certificate.
- HTTP-to-HTTPS redirection.
- Nginx response caching.
- Rate limiting.
- Custom 404 and 502 error pages.
- Security response headers.
- Health-check script and logging.

## 5. Project Structure

```text
project/
├── modules/
│   ├── networking/
│   ├── security/
│   └── webserver/
├── scripts/
│   ├── apache-setup.sh
│   └── nginx-setup.sh
├── main.tf
├── variables.tf
├── outputs.tf
├── locals.tf
├── terraform.tfvars.example
├── README.md
└── .gitignore
```

## 6. Deployment

The infrastructure was provisioned using Terraform.

Main commands:

```bash
terraform init
terraform validate
terraform plan
terraform apply
```

AWS resources were created in the ap-southeast-1 region.

## 7. Testing and Verification

The following features were tested:

1. Nginx server availability.
2. Apache backend responses.
3. Load balancing between WEB 1 and WEB 2.
4. Backup activation when primary servers were unavailable.
5. Restoration of backend services.
6. Cache MISS and HIT responses.
7. Custom 404 and 502 error pages.
8. Rate limiting with HTTP 429 responses.
9. Health-check script and logs.
10. Security headers and HTTPS redirection.

## 8. Security

- SSH access restricted through security groups.
- HTTPS configured using a self-signed certificate.
- Security response headers enabled.
- Nginx rate limiting configured.

## 9. Conclusion

The project successfully demonstrates multi-tier web infrastructure deployment using Terraform and AWS. Nginx provides reverse proxy functionality, load balancing, caching, HTTPS, rate limiting, and backup failover for Apache backend servers.
