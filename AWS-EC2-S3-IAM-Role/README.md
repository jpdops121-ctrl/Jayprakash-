# AWS EC2 Reads from S3 Using an IAM Role

## Project Overview

This project demonstrates how an Amazon EC2 instance can securely
access a private Amazon S3 bucket using an IAM role, without storing
AWS access keys on the EC2 instance.

## AWS Configuration

| Component | Configuration |
|---|---|
| AWS Region | ap-southeast-2 (Sydney) |
| EC2 Instance | web-01-jay |
| Instance Type | t3.micro |
| Operating System | Amazon Linux 2023 |
| S3 Bucket | clouderway-demo-jay |
| S3 Object | hello.txt |
| IAM Role | ec2-s3-read-role-jay |
| IAM Policy | AmazonS3ReadOnlyAccess |

## Architecture

EC2 Instance → IAM Role → Private S3 Bucket

1. Created an IAM role trusted by the EC2 service.
2. Attached AmazonS3ReadOnlyAccess to the role.
3. Created a private S3 bucket with Block Public Access enabled.
4. Uploaded hello.txt to the S3 bucket.
5. Attached the IAM role to the EC2 instance.
6. Connected to EC2 using EC2 Instance Connect.
7. Verified that EC2 could list and read the S3 object.

## Commands Used

### Verify IAM identity

```bash
aws sts get-caller-identity
