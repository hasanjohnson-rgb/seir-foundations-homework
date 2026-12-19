# Week 10 — Sunday Terraform Classwork

## Source recordings

- December 6: https://youtu.be/1kVmHRKg9n0
- December 12: https://youtu.be/9lHnL67uQQU

## Coding coverage

- AWS provider configuration and initialization
- VPC and six subnets
- Internet gateway and route tables
- Route table associations
- Elastic IP and NAT gateway
- Explicit resource dependencies
- Security groups and collections
- Terraform output expressions
- Availability zone data sources
- Map and list references

S3 remote state, migration, encryption, and state locking were
covered in previous coursework. This isolated deployment used local
state to avoid interfering with the earlier backend.

## Execution evidence

| Check | Result |
|---|---|
| Terraform version | 1.17.3 |
| AWS provider version | 6.75.0 |
| Region | eu-west-1 |
| Validation | Successful |
| Plan | 19 to add, 0 to change, 0 to destroy |
| Apply | 19 resources added |
| Arithmetic output | 120 |
| Subnet CIDR output | 10.32.1.0/24 |
| First availability zone | eu-west-1a |
| Second availability zone | eu-west-1b |
| Security group name | Week10-Web |
| Destroy | 19 resources destroyed |
| NAT gateway | Deleted |
| Elastic IP | Released |
| Final Terraform state | Empty |

## Deployment date

December 18, 2026

## Infrastructure safety

No EC2 instances were deployed.
The NAT gateway and Elastic IP were removed after verification.
Terraform state and binary plan files are not submission artifacts.

The security group uses reserved example CIDRs for learning purposes.
