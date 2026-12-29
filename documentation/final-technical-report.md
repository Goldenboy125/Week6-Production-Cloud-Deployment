# Week 6 Final Technical Report
## Production Cloud Deployment and Operations

### 1. Executive Summary

This project demonstrates the deployment and operational management of a containerised web application on Amazon Web Services (AWS).

The infrastructure was provisioned using Terraform. The application runs in a Docker container using Nginx Alpine on an Amazon EC2 instance.

The project demonstrates cloud architecture design, infrastructure security, monitoring, backup and recovery planning, cost management, deployment verification, and operational handover.

### 2. Cloud Architecture and Infrastructure

**AWS Region:** Europe (Stockholm), `eu-north-1`

The deployed architecture consists of:

| Component | Implementation |
|---|---|
| Compute | Amazon EC2, `t3.micro` |
| Operating system | Amazon Linux 2023 |
| Application runtime | Docker |
| Web server | Nginx Alpine |
| Networking | Default VPC and public subnet |
| Internet connectivity | Internet Gateway |
| Network security | EC2 security group |
| Storage | 8 GB encrypted gp3 EBS volume |
| Administration | AWS Systems Manager |
| Monitoring | Amazon CloudWatch |

#### Traffic flow

1. A user requests the application through its public IP address.
2. Traffic enters through the Internet Gateway.
3. The EC2 security group permits HTTP traffic on TCP port 80.
4. The request reaches the EC2 instance.
5. Docker runs the Nginx container.
6. Nginx serves the static application page.

The application does not currently require a database because it serves static content. If persistent application data is introduced, Amazon RDS could be considered as a managed database service.

#### Availability considerations

The deployment uses one EC2 instance in one Availability Zone. This creates a single point of failure.

A production improvement would introduce an Application Load Balancer, an Auto Scaling group, and EC2 instances across multiple Availability Zones.

The architecture diagram is provided in `architecture.md`.

### 3. Security and IAM

Security controls implemented include:

- An IAM role named `week6-ec2-ssm-role`.
- The `AmazonSSMManagedInstanceCore` managed policy for Systems Manager administration.
- An EC2 instance profile attached to the instance.
- No public SSH access through port 22.
- IMDSv2 required for EC2 instance metadata access.
- Encrypted gp3 EBS root storage.
- A security group allowing inbound HTTP on TCP port 80.

Systems Manager Session Manager provides an administrative access method without exposing SSH to the internet.

The current demonstration uses HTTP rather than HTTPS. A production deployment should configure TLS certificates and HTTPS access.

The IAM managed policy should also be reviewed and narrowed where practical to follow least-privilege principles.

No application secrets are required by the static demonstration. Future sensitive configuration should be stored using AWS Secrets Manager or Systems Manager Parameter Store with encryption.

Further details are provided in `security-and-iam.md`.

### 4. Monitoring and Operations

Amazon CloudWatch was configured with three metric alarms:

| Alarm | Metric | Threshold |
|---|---|---|
| Week6-High-CPU | CPUUtilization | Above 80% |
| Week6-EC2-Status-Check-Failure | StatusCheckFailed | Above 0 |
| Week6-High-Network-In | NetworkIn | Above 10,000,000 bytes |

Each alarm uses two evaluation periods of five minutes.

All three alarms were verified in the `OK` state during testing.

The application was also tested using an HTTP request. The server returned `HTTP/1.1 200 OK`.

The current monitoring configuration uses standard EC2 metrics. Memory and disk utilisation metrics are not configured because the CloudWatch Agent was not installed.

CloudWatch alarm email or SNS notifications were not configured. Application-level HTTP health monitoring is also a recommended improvement.

#### Outage investigation

The operational investigation process is:

1. Test the application URL using curl.
2. Check EC2 instance status.
3. Review CloudWatch alarms and metrics.
4. Connect through Systems Manager Session Manager.
5. Inspect Docker container status and logs.
6. Check Nginx and Docker services.
7. Review security group rules and network routing.
8. Restore service and verify the application response.

See `monitoring-and-operations.md` and `operational-runbook.md`.

### 5. Backup and Disaster Recovery

The EC2 root volume uses encrypted gp3 EBS storage.

The proposed backup strategy is to create daily EBS snapshots and retain them for seven days.

The project also stores application source files and Terraform configuration in Git version control.

Proposed recovery objectives:

- **Recovery Point Objective (RPO):** 24 hours.
- **Recovery Time Objective (RTO):** 4 hours.

These are planning targets, not measured recovery results.

The recovery procedure involves investigating the failure, selecting an appropriate EBS snapshot, provisioning replacement infrastructure through Terraform, restoring the required data, starting the application container, and testing the application.

Automated snapshot scheduling and a live restoration test were not implemented in this demonstration. These remain recommended improvements.

Further details are provided in `backup-and-recovery.md`.

### 6. Cost Management

The deployment uses a small `t3.micro` EC2 instance and an 8 GB gp3 EBS volume.

The main potential cost drivers are:

- EC2 instance running time.
- EBS storage.
- Public IPv4 address usage.
- CloudWatch alarms and monitoring.
- Data transfer.
- Future backup snapshots.

Cost-management controls include:

1. Selecting appropriately sized resources.
2. Reviewing AWS billing and resource usage.
3. Applying project tags to resources.
4. Avoiding unnecessary high-cost services.
5. Destroying unused infrastructure after assessment.
6. Reviewing snapshot retention and monitoring requirements.

An indicative compute-only estimate is documented in `cost-management.md`. Actual AWS charges depend on usage, pricing, and applicable credits or taxes.

### 7. Deployment and Verification

Terraform was used to provision the AWS infrastructure.

The application was deployed as a Docker container running Nginx Alpine on EC2.

**Deployment details:**

- EC2 instance ID: `i-07608e3a9a70ebcfd`
- Public IP: `56.228.7.15`
- Instance type: `t3.micro`
- AWS Region: `eu-north-1`
- Application URL: http://56.228.7.15

The application returned HTTP status `200 OK` during deployment verification.

A browser screenshot is included in:

`screenshots/week6-live-application.png`

The deployment record is provided in `deployment-record.md`.

### 8. Operational Handover

The project includes documentation for:

- Cloud architecture and traffic flow.
- Security and IAM configuration.
- Deployment details.
- Monitoring and alarm configuration.
- Backup and recovery procedures.
- Cost-management controls.
- Operational troubleshooting.

The operational runbook provides practical checks for application availability, EC2 status, Docker container health, service recovery, and resource management.

### 9. Limitations and Future Improvements

The deployment demonstrates core cloud operations but is not a complete highly available production architecture.

Recommended improvements include:

- Multi-AZ deployment.
- Application Load Balancer and Auto Scaling.
- HTTPS using an appropriate TLS certificate.
- Automated EBS backups and tested restoration.
- CloudWatch Agent for memory and disk monitoring.
- Application-level health checks.
- SNS notifications for CloudWatch alarms.
- Further IAM policy refinement.
- More comprehensive application logging.

### 10. Conclusion

This project demonstrates the practical deployment and operational management of a cloud-hosted application using AWS, Docker, Terraform, IAM, Systems Manager, and CloudWatch.

It also documents the security decisions, availability limitations, recovery objectives, cost controls, and operational procedures required for responsible cloud administration.

The project provides a foundation for further development into a more resilient, highly available, and production-ready cloud architecture.
