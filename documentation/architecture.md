# Week 6 - Production Cloud Deployment Architecture

## 1. Architecture Overview

The application is hosted on an Amazon EC2 instance in AWS eu-north-1. It runs inside a Docker container using Nginx Alpine.

## 2. Architecture Diagram

```mermaid
flowchart TB
    U[Internet Users]
    IGW[Internet Gateway]
    SG[EC2 Security Group - HTTP port 80]
    EC2[Amazon EC2 - t3.micro]
    D[Docker]
    N[Nginx Alpine Container]
    APP[Week 6 Web Application]
    SSM[AWS Systems Manager]

    U --> IGW
    IGW --> SG
    SG --> EC2
    EC2 --> D
    D --> N
    N --> APP
    EC2 -. Secure administration .-> SSM
```
## 3. Network Configuration
- AWS Region: eu-north-1
- VPC: Default VPC
- Subnet: Public subnet
- Internet access: Internet Gateway
- Inbound application traffic: TCP port 80
- SSH: Not publicly permitted
## 4. Compute and Application
- Compute service: Amazon EC2
- Instance type: t3.micro
- Operating system: Amazon Linux 2023
- Container runtime: Docker
- Container image: nginx:alpine
- Application port: 80
## 5. Administration and Security
The EC2 instance uses an IAM instance profile with the AmazonSSMManagedInstanceCore policy.

AWS Systems Manager provides administration without requiring public SSH access.

IMDSv2 is required for EC2 instance metadata access.

The EC2 root EBS volume is encrypted.
## 6. Availability Risks and Limitations
The deployment uses one EC2 instance, creating a single point of failure.

If the instance or its Availability Zone becomes unavailable, the application may become unavailable.

The deployment does not include:
- An Application Load Balancer.
- An Auto Scaling Group.
- A second Availability Zone.
- HTTPS encryption for public application traffic.
A production environment should consider multi-AZ deployment, an Application Load Balancer, Auto Scaling and HTTPS.
## 7. Verification
- Public URL: http://56.228.7.15
- HTTP response: 200 OK
- Web server: Nginx
