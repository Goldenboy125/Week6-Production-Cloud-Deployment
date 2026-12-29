# Week 6 - Application Deployment Record

## Application
Week 6 Production Cloud Deployment

## Deployment Technology
- Docker
- Nginx Alpine
- HTML

## Container Configuration
- Image: week6-cloud-app
- Container: week6-app
- Internal port: 80
- Host port: 8080

## Deployment Verification
The Docker container started successfully.
The application was tested using:

curl -I http://localhost:8080

Result: HTTP 200 OK.

## Application Files
- app/Dockerfile
- app/index.html

## Deployment Status
Local container deployment successful.

## Limitation
This is currently a local deployment. Cloud deployment and production monitoring are separate project stages.

## AWS Cloud Deployment

- Platform: Amazon Web Services (AWS)
- Service: Amazon EC2
- Instance ID: i-07608e3a9a70ebcfd
- Instance type: t3.micro
- Region: eu-north-1
- Public IP: 56.228.7.15
- Web server: Nginx running in Docker
- Access protocol: HTTP
- Application port: 80

## Cloud Deployment Verification

Test command:

curl -I --max-time 15 http://56.228.7.15

Result: HTTP 200 OK.

The application is publicly accessible through the EC2 instance.

## Operational Limitation

The deployment uses a single EC2 instance. It does not provide high availability or automatic failover. HTTPS has not yet been configured.

## AWS Cloud Deployment

- Platform: Amazon Web Services (AWS)
- Region: eu-north-1
- Service: Amazon EC2
- Instance ID: i-07608e3a9a70ebcfd
- Instance type: t3.micro
- Public IP: 56.228.7.15
- Web server: Nginx Alpine
- Container runtime: Docker
- Public application URL: http://56.228.7.15

## Cloud Deployment Verification

The application was tested from the Ubuntu terminal using:

curl -I --max-time 15 http://56.228.7.15

Result: HTTP 200 OK.

The application is publicly accessible through the EC2 instance.

## Security Notes and Limitations

- HTTP traffic is currently allowed on port 80.
- SSH access is not publicly allowed.
- AWS Systems Manager is configured for instance administration.
- EC2 metadata access requires IMDSv2.
- The deployment uses one EC2 instance, so it is not highly available.
- HTTPS and multi-AZ deployment are recommended for production.
