# Week 6 – Production Cloud Deployment and Operations

## Project Overview

This project demonstrates the deployment and operational management of a containerised web application on Amazon Web Services (AWS), using Terraform for infrastructure provisioning.

The project covers cloud architecture, security, monitoring, backup and recovery planning, cost management, and operational procedures.

## Live Application

**Application URL:** http://56.228.7.15

The application was deployed on an Amazon EC2 instance and served using an Nginx Docker container.

## Architecture

The application uses the following AWS components:

- **Compute:** Amazon EC2 (`t3.micro`)
- **Networking:** Default VPC, public subnet, Internet Gateway, and security group
- **Storage:** Encrypted 8 GB gp3 EBS root volume
- **Administration:** IAM instance role and AWS Systems Manager Session Manager
- **Monitoring:** Amazon CloudWatch metrics and three metric alarms
- **Application:** Docker container running Nginx Alpine

The application is a static web demonstration and does not require a database. A managed database such as Amazon RDS could be introduced if future application requirements include persistent data.

See `documentation/architecture.md` for the architecture diagram and traffic flow.

## Security

- No public SSH access.
- Administrative access through AWS Systems Manager.
- IMDSv2 required for EC2 instance metadata.
- Encrypted EBS storage.
- HTTP access restricted through the EC2 security group to the application port.

HTTPS and additional production security controls are documented as future improvements.

## Monitoring

Three CloudWatch alarms were configured:

1. High CPU utilisation.
2. EC2 instance status check failure.
3. High incoming network traffic.

All three alarms were verified in the OK state during testing.

## Backup and Recovery

The project documents an EBS snapshot strategy, proposed recovery point objective (RPO) of 24 hours, and recovery time objective (RTO) of 4 hours.

Automated backups and a live restoration test were not implemented in this demonstration.

## Cost Management

The project uses a small EC2 instance and an 8 GB EBS volume. Cost controls include resource tagging, right-sizing, monitoring resource usage, and destroying unused resources after assessment.

## Project Structure

- `app/` – Application HTML and Dockerfile.
- `terraform/` – Infrastructure and CloudWatch alarm configuration.
- `documentation/` – Architecture, security, monitoring, backup, cost, deployment, and operational documents.
- `screenshots/` – Deployment evidence.

## Deployment Verification

The application was tested using an HTTP request and returned `HTTP/1.1 200 OK`.

A browser screenshot is available at `screenshots/week6-live-application.png`.

## Limitations and Future Improvements

- Deploy across multiple Availability Zones.
- Introduce an Application Load Balancer and Auto Scaling.
- Configure HTTPS.
- Configure automated EBS backups and perform a restoration test.
- Add application-level health checks and memory/disk monitoring.
- Configure notification delivery for CloudWatch alarms.

## Infrastructure Management

Infrastructure was provisioned using Terraform. Terraform state files and local credentials are excluded from version control.

**AWS Region:** `eu-north-1`

**Instance type:** `t3.micro`

**Application server:** Nginx Alpine running in Docker
