# Week 6 Security and IAM Implementation

## 1. Security Overview

Security is an important part of the Week 6 production cloud deployment.

The application is deployed on Amazon EC2 in the AWS eu-north-1 region.

Security controls are implemented at the identity, network, compute and storage levels.

## 2. Identity and Access Management (IAM)

An IAM role named week6-ec2-ssm-role is attached to the EC2 instance through an instance profile.

The role has the AmazonSSMManagedInstanceCore managed policy attached.

This allows the EC2 instance to communicate with AWS Systems Manager and supports secure administrative access.

The application itself does not require additional AWS service permissions.

### Least-Privilege Considerations

IAM permissions should be limited to the services and operations required by each user or application.

The current managed Systems Manager policy provides the required core functionality but is broader than a custom least-privilege policy.

A future improvement would be to review the required permissions and introduce a more narrowly scoped policy where practical.

## 3. Secure Administrative Access

AWS Systems Manager Session Manager provides administrative access to the EC2 instance.

The security group does not allow inbound SSH traffic on port 22.

This reduces exposure to direct public administrative access.

Administrators should use authorised IAM identities with appropriate Systems Manager permissions.

## 4. Network Security

The EC2 security group permits inbound TCP traffic on port 80 from the internet.

This allows users to access the demonstration website.

Other inbound traffic is not permitted by the configured security group.

Outbound traffic is allowed so the instance can communicate with required external services, including AWS Systems Manager endpoints.

### Network Security Improvements

For a production application, HTTPS should be enabled using TLS certificates.

Administrative access should remain restricted to Systems Manager or another approved secure access method.

## 5. Storage Security

The EC2 root EBS volume is encrypted.

Its configuration is:

- Volume type: gp3.
- Capacity: 8 GB.
- Encryption: enabled.

Encryption protects data stored on the EBS volume.

## 6. EC2 Instance Metadata Security

Instance Metadata Service Version 2 (IMDSv2) is required.

Token-based metadata access provides additional protection against certain metadata access attacks.

## 7. Secrets Management

The demonstration application does not contain database passwords, API keys or other application secrets.

Sensitive credentials should not be stored directly in source code, Docker images or user data scripts.

For a production application, AWS Secrets Manager or Systems Manager Parameter Store SecureString can be used to store sensitive configuration.

Access should be restricted using IAM permissions, and encryption should be enabled.

## 8. Security Limitations and Future Improvements

The current demonstration has the following limitations:

- The public website uses HTTP rather than HTTPS.
- The security group permits public HTTP access.
- The attached managed IAM policy should be reviewed for least-privilege refinement.
- No Web Application Firewall has been configured.
- No centralised application security logging has been configured.

Recommended improvements include:

1. Enable HTTPS using TLS certificates.
2. Review and refine IAM permissions.
3. Configure application and security logging.
4. Consider AWS WAF where appropriate.
5. Review security group rules regularly.

## 9. Security Conclusion

The Week 6 deployment uses IAM roles, Systems Manager, security groups, encrypted EBS storage and IMDSv2 to provide a foundation for secure cloud operations.

Additional security improvements would be required before exposing a business-critical production application.
