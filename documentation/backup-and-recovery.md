# Week 6 Backup and Disaster Recovery Plan

## 1. Overview

This document describes the proposed backup and recovery strategy for the Week 6 AWS deployment.

The application runs on an Amazon EC2 instance in the eu-north-1 region.

Its operating system and application-related files are stored on an encrypted Amazon EBS volume.

## 2. Current Storage Configuration

The EC2 instance uses the following EBS configuration:

| Property | Configuration |
|---|---|
| Volume ID | vol-013eb0c380c5f142c |
| Volume type | gp3 |
| Capacity | 8 GB |
| Encryption | Enabled |
| State | in-use |

EBS encryption protects stored data at rest.

However, encryption does not replace backups.

## 3. Backup Strategy

The following backup strategy is proposed:

### EBS Volume Snapshots

Create scheduled EBS snapshots to preserve the EC2 volume.

Snapshots provide recovery points that can be used to create replacement EBS volumes after storage failure or accidental deletion.

A daily backup schedule is proposed, with a retention period of seven days.

### Application Source Code

Maintain application source code, Docker configuration and Terraform infrastructure configuration in GitHub.

Version control provides a way to recover previous application and infrastructure configurations.

### Backup Protection

Backups should be encrypted and access should be restricted through IAM permissions.

Production backups should be protected against accidental deletion using appropriate retention and access controls.

Note: Automated EBS snapshots and AWS Backup have not been configured in this demonstration. They are proposed production improvements.

## 4. Recovery Objectives

Two recovery objectives are proposed.

| Objective | Target | Explanation |
|---|---|---|
| RPO | 24 hours | Maximum targeted data loss measured in time. |
| RTO | 4 hours | Target time to restore service after an outage. |

### Recovery Point Objective (RPO)

RPO defines how much data an organisation can afford to lose following a failure.

An RPO of 24 hours means the recovery process should use a backup that is no more than 24 hours old.

### Recovery Time Objective (RTO)

RTO defines how long an organisation can tolerate service unavailability.

An RTO of four hours means the service should be restored within four hours of an incident.

These are proposed targets and have not been validated through a live disaster recovery exercise.

## 5. Disaster Recovery Procedure

If the EC2 instance or its storage becomes unavailable, the following recovery procedure should be followed.

### Step 1: Investigate the failure

Check EC2 instance status, CloudWatch alarms and application availability.

### Step 2: Identify the latest backup

Locate the most recent successful encrypted EBS snapshot.

### Step 3: Restore the EBS volume

Create a new EBS volume from the selected snapshot in the appropriate Availability Zone.

### Step 4: Recover the application

Launch a replacement EC2 instance using the documented Terraform configuration.

Attach or restore the recovered storage as appropriate.

### Step 5: Start the application

Ensure Docker is installed and the Nginx application container is running.

### Step 6: Verify recovery

Test the application using its HTTP endpoint.

Confirm that the application returns HTTP 200 and that the expected content is available.

### Step 7: Return to service

Confirm that monitoring is operational and document the incident and recovery results.

## 6. Recovery Testing

A recovery test should be performed periodically to verify that backups are usable.

The test should include:

1. Identify an available EBS snapshot.
2. Create a test volume from the snapshot.
3. Attach the volume to a suitable test EC2 instance.
4. Verify that the expected files can be accessed.
5. Start the application.
6. Test HTTP availability.
7. Record the recovery time and any problems encountered.

No live snapshot restoration test has been performed for this demonstration.

## 7. Future Improvements

- Configure automated daily EBS snapshots using AWS Backup.
- Apply a seven-day retention policy.
- Test restoration periodically.
- Consider cross-region backup copies for regional disaster recovery.
- Review RPO and RTO requirements as application usage grows.
