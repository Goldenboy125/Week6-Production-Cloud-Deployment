# Week 6 Operational Runbook

## 1. Purpose

This runbook provides operational instructions for managing and troubleshooting the Week 6 AWS cloud deployment.

The application runs inside a Docker container using Nginx on an Amazon EC2 instance in eu-north-1.

## 2. Deployment Information

| Item | Configuration |
|---|---|
| AWS Region | eu-north-1 |
| EC2 Instance ID | i-07608e3a9a70ebcfd |
| Instance Type | t3.micro |
| Operating System | Amazon Linux 2023 |
| Public IP | 56.228.7.15 |
| Application URL | http://56.228.7.15 |
| Container Name | week6-app |
| Container Image | nginx:alpine |
| Application Port | 80 |

## 3. Application Availability Check

To check whether the application is responding, run:

`curl -I --max-time 15 http://56.228.7.15`

Expected result:

`HTTP/1.1 200 OK`

If the application does not respond, continue with the troubleshooting procedure.

## 4. EC2 Health Check

Check the EC2 instance status using:

`aws ec2 describe-instance-status --instance-ids i-07608e3a9a70ebcfd --include-all-instances --profile startup-challenge --region eu-north-1`

Review the system and instance status checks.

## 5. Secure Administrative Access

Use AWS Systems Manager Session Manager to connect to the instance.

The EC2 security group does not permit public SSH access.

Access requires an authorised IAM identity and a functioning Systems Manager agent.

## 6. Docker Operations

After connecting to the EC2 instance through Session Manager, use the following commands.

### Check running containers

`sudo docker ps`

### Check all containers

`sudo docker ps -a`

### View application logs

`sudo docker logs week6-app`

### Restart the application container

`sudo docker restart week6-app`

### Check Docker service

`sudo systemctl status docker`

## 7. Troubleshooting Procedure

If the application becomes unavailable:

1. Check the application URL.
2. Check the EC2 instance status.
3. Review CloudWatch alarm states.
4. Connect through Systems Manager.
5. Check whether Docker is running.
6. Check whether the week6-app container is running.
7. Inspect the container logs.
8. Check the security group and network configuration.
9. Restart the container if appropriate.
10. Test the application again.

If the instance itself has failed, follow the documented backup and disaster recovery procedure.

## 8. Monitoring

Review the following CloudWatch alarms:

- Week6-High-CPU
- Week6-EC2-Status-Check-Failure
- Week6-High-Network-In

Investigate alarms that enter the ALARM state.

These alarms monitor EC2 metrics and do not independently verify HTTP application availability.

## 9. Security Operations

- Use Systems Manager instead of public SSH.
- Keep IAM permissions restricted.
- Maintain encrypted EBS storage.
- Avoid storing passwords or API keys in source code.
- Review security group rules.
- Plan HTTPS implementation before production use.

## 10. Cost Management

- Review AWS billing regularly.
- Avoid leaving unused resources running.
- Monitor EC2 and EBS usage.
- Review CloudWatch monitoring charges.
- Destroy Terraform-managed resources when the project is no longer required.

## 11. Recovery and Escalation

If normal troubleshooting does not restore the application:

1. Review the CloudWatch metrics and instance status.
2. Identify whether the issue is related to the application, EC2 or networking.
3. Follow the backup and recovery procedure if necessary.
4. Record the incident, investigation and recovery actions.

## 12. Operational Conclusion

This runbook provides a repeatable procedure for checking application availability, investigating failures, administering the EC2 instance and managing the deployed application.
