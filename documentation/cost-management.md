# Week 6 Cost Management Report

## 1. Overview

Cost management is important when deploying and operating cloud infrastructure.

The Week 6 application uses AWS resources in the eu-north-1 (Stockholm) region.

The deployment uses a small EC2 instance and limited supporting resources to keep the demonstration affordable.

## 2. Deployed Resources and Cost Drivers

| Resource | Configuration | Cost consideration |
|---|---|---|
| Amazon EC2 | One t3.micro instance | Compute charges while running |
| Amazon EBS | 8 GB encrypted gp3 volume | Provisioned storage charges |
| Public IPv4 | One public address | Public IPv4 usage charges may apply |
| CloudWatch | Three metric alarms | Alarm and monitoring charges may apply |
| Data transfer | Internet traffic | Outbound data transfer may incur charges |
| EBS snapshots | Not configured | Future backups may introduce storage charges |

The t3.micro instance is suitable for this small demonstration application.

A published indicative Stockholm Linux On-Demand price is approximately $0.0108 per hour. At 730 hours, this is approximately $7.88 per month for compute alone.

This is not the total deployment cost. Storage, public IPv4, monitoring, data transfer, applicable taxes and any credits or free-tier benefits must also be considered.

Actual charges should be checked in AWS Billing and Cost Management.

## 3. Cost-Control Measures

The following measures help control cloud expenditure.

### Measure 1: Remove Unused Resources

Stop or terminate resources that are no longer needed.

For this training project, Terraform-managed AWS resources will be destroyed after assessment submission.

This prevents unnecessary ongoing compute and associated resource charges.

### Measure 2: Right-Size Resources

Select instance types based on actual application requirements.

The t3.micro instance is used because the demonstration application has low CPU utilisation and does not require significant computing capacity.

CloudWatch metrics can help identify when an instance needs more or less capacity.

### Measure 3: AWS Budgets and Spending Alerts

Configure an AWS monthly budget and email notifications.

Notifications should be triggered when actual or forecasted expenditure approaches the spending limit.

AWS Budgets has not been configured in this demonstration. It is a recommended cost-management improvement.

## 4. Additional Cost Optimisation Practices

- Apply consistent resource tags to identify project resources.
- Avoid unnecessary NAT Gateways and load balancers in small demonstrations.
- Review and delete obsolete EBS snapshots.
- Monitor data transfer costs.
- Review AWS billing regularly.
- Avoid leaving development and testing environments running when not needed.

## 5. Cost Review Procedure

The following procedure should be used to review expenditure:

1. Open AWS Billing and Cost Management.
2. Review current charges and month-to-date spending.
3. Identify the services contributing most to the bill.
4. Investigate unexpected or increasing charges.
5. Check for unused EC2 instances, EBS volumes, snapshots and public IP addresses.
6. Take appropriate action to reduce unnecessary expenditure.

## 6. Cost Management Conclusion

The Week 6 deployment uses a small EC2 instance, an encrypted 8 GB EBS volume and three CloudWatch alarms.

The design avoids additional infrastructure such as NAT Gateways, load balancers and managed databases because they are not required for this static demonstration application.

Resource cleanup, right-sizing, tagging and budget monitoring are recommended practices for maintaining cost-efficient cloud infrastructure.

Actual expenditure should always be verified through AWS Billing and Cost Management rather than relying only on estimates.
