# AWS Web Server Infrastructure with Terraform
This project uses Terraform to provision and configure an Ubuntu web server on AWS. It creates an EC2 instance,
SSH key pair, security group, and supporting networking rules, then installs Apache and deploys a web template
automatically using a shell provisioning script.
The infrastructure is configured for the `us-east-1` AWS region and uses an S3 backend for remote Terraform
state management. Terraform outputs the instance’s public and private IP addresses after deployment.

## Features
- Creates an Ubuntu EC2 instance using Terraform.
- Configures SSH access through an AWS key pair.
- Allows inbound SSH and HTTP traffic.
- Installs and configures Apache automatically.
- Deploys the Infinite Loop website template.
- Stores Terraform state remotely in Amazon S3.
- Outputs the EC2 instance ID, public IP, and private IP.
- 
## Technologies Used
- Terraform
- Amazon Web Services (AWS)
- Amazon EC2
- Amazon S3
- Ubuntu Server 22.04
- Apache Web Server
- Bash
  
> Before deploying, review the security group rules and restrict SSH access to a trusted IP address instead of
allowing access from `0.0.0.0/0`. Also ensure that AWS credentials, private keys, and sensitive state files are
not committed to the repository.
