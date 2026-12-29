# Week 6 Monitoring and Operations

## 1. Monitoring Overview

Amazon CloudWatch is used to monitor the health and performance of the Week 6 EC2 web server in AWS eu-north-1.

The monitoring configuration uses standard Amazon EC2 metrics to identify possible performance problems and instance failures.

## 2. Monitored Metrics

The following metrics are monitored:

| Metric | Purpose |
|---|---|
| CPUUtilization | Measures EC2 processor utilisation. |
| StatusCheckFailed | Identifies EC2 system or instance status-check failures. |
| NetworkIn | Measures incoming network traffic. |
| NetworkOut | Measures outgoing network traffic. |

The EC2 instance uses basic monitoring, which provides standard metrics at five-minute intervals.

Memory and operating-system disk utilisation are not currently monitored because the CloudWatch Agent has not been configured.

## 3. CloudWatch Alarm Configuration

Three CloudWatch metric alarms were created successfully.

| Alarm | Metric | Threshold | Evaluation |
|---|---|---|---|
| Week6-High-CPU | CPUUtilization | Greater than 80% | 2 periods of 5 minutes |
| Week6-EC2-Status-Check-Failure | StatusCheckFailed | Greater than 0 | 2 periods of 5 minutes |
| Week6-High-Network-In | NetworkIn | Greater than 10,000,000 bytes | 2 periods of 5 minutes |

The alarms monitor the EC2 instance using its Instance ID.

## 4. Monitoring Verification

The alarms were verified using the AWS CLI.

All three alarms returned an OK state.

- CPU utilisation was approximately 0.33–0.36% during the reported measurements.
- EC2 status checks returned 0, indicating no reported status-check failures.
- Incoming network traffic remained below the configured threshold.

The results confirm that CloudWatch is receiving the monitored EC2 metrics and evaluating the alarms.

## 5. Application Health Limitations

The configured alarms monitor EC2 infrastructure metrics. They do not directly test whether the Nginx web application responds successfully to HTTP requests.

Application availability can be checked manually using:

`curl -I http://56.228.7.15`

An HTTP 200 response indicates that the web server is responding successfully.

A future improvement would be to configure an application-level health check and an appropriate CloudWatch alarm.

## 6. Outage Investigation Procedure

If the website becomes unavailable, the following investigation procedure should be followed.

### Step 1: Check application availability

Run:

`curl -I --max-time 15 http://56.228.7.15`

Check whether the application returns HTTP 200.

### Step 2: Check EC2 instance health

Use:

`aws ec2 describe-instance-status --instance-ids i-07608e3a9a70ebcfd --include-all-instances --profile startup-challenge --region eu-north-1`

Check the instance and system status checks.

### Step 3: Connect securely

Use AWS Systems Manager Session Manager to access the EC2 instance without opening public SSH access.

### Step 4: Check Docker

Run:

`sudo docker ps -a`

Confirm that the week6-app container is running.

### Step 5: Inspect application logs

Run:

`sudo docker logs week6-app`

Check for container startup errors or Nginx problems.

### Step 6: Check Docker service

Run:

`sudo systemctl status docker`

Confirm that Docker is running.

### Step 7: Investigate network configuration

Check the EC2 security group, public IP address, subnet routing and Internet Gateway configuration.

### Step 8: Review CloudWatch

Review CPU utilisation, incoming network traffic and EC2 status-check alarms to identify possible infrastructure problems.

## 7. Alert Notifications

Three CloudWatch alarms have been configured and verified.

No Amazon SNS notification topic or email subscription has been configured. Therefore, the alarms currently provide monitoring and alarm-state visibility in CloudWatch but do not send email notifications.

SNS email notifications can be added as a future improvement.

## 8. Operational Improvements

Recommended improvements include:

- Configure CloudWatch Agent for memory and disk monitoring.
- Add an application-level HTTP health check.
- Configure SNS email notifications for critical alarms.
- Introduce an Application Load Balancer and Auto Scaling for improved availability.
- Review CloudWatch alarms regularly and investigate any ALARM state.
