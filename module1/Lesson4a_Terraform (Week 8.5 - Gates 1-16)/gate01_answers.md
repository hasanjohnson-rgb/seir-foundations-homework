# SEIR Foundations — Module 1
## Special Lab 4A: Terraform Foundations
### Gate 01 — Declarative versus Imperative Programming

**Student:** Dr. T. Hasan Johnson
**Date:** December 3, 2026

## Exercise 1 — Imperative versus Declarative Programming

Imperative programming is when you explain how something should be accomplished, whereas declarative programming describes what the finished result should look like. Terraform figures out how to make it happen.

## Exercise 2 — Bash Operations

The Bash script performs the following operations:

- Builds the virtual network.
- Captures its unique VPC ID.
- Waits until AWS finishes creating the network.
- Enables DNS resolution within the network.
- Enables DNS hostnames for eligible resources.

## Exercise 3 — HCL Resource Declaration

- Resource type: `aws_vpc`
- Local name: `balerica`
- Resource address: `aws_vpc.balerica`

## Exercise 4 — Resource References and Dependencies

The VPC ID tells Terraform where to build the subnet. Resource references tell Terraform what information it needs. The reference `aws_vpc.balerica.id` automatically obtains the VPC ID and tells Terraform that the VPC must exist before the subnet can be created.

## Exercise 5 — Subnet CIDR Calculations

New network prefix: `10.30`

New VPC CIDR: `10.30.0.0/16`

| Subnet Tier | AZ A | AZ B | AZ C |
|---|---|---|---|
| Public | 10.30.1.0/24 | 10.30.2.0/24 | 10.30.3.0/24 |
| Private 1 | 10.30.11.0/24 | 10.30.12.0/24 | 10.30.13.0/24 |
| Private 2 | 10.30.21.0/24 | 10.30.22.0/24 | 10.30.23.0/24 |

## Exercise 6 — Repeated Execution and State Management

Terraform's state management allows it to keep track of the resources it has already created. When Terraform runs a second plan, it compares its configuration, state and existing infrastructure to determine whether changes are necessary.

The Bash script simply repeats its instructions and may create duplicate resources unless programmed to prevent them.

## Exercise 7 — AMIs and VPC Membership

The AMI provides the contents, while the subnet provides the location. Both can be specified in a Terraform deployment, but the AMI does not determine VPC membership. The subnet selected during deployment determines which VPC the EC2 instance belongs to.

## Exercise 8 — State Deletion and Recovery

### Risks

- Terraform may attempt to create duplicate resources.
- AWS may continue charging for those resources.
- Future deployments may encounter conflicts.
- Recovering the infrastructure may require restoring state or importing resources.

### Immediate Actions

1. Stop all further infrastructure changes.
2. Verify the AWS account, backend and workspace.
3. Escalate to the appropriate authorities for help and obtain authorization before attempting recovery.

## Exercise 9 — Configuration Deletion

Terraform may interpret the removal of the EC2 resource block as an instruction to destroy the existing instance.

I must stop because applying the plan could result in unauthorized destruction. I should investigate the missing configuration and restore the approved code before proceeding.

## Exercise 10 — Unexpected Destruction Plan

I would not apply the plan.

I would use `terraform show` to inspect the saved plan and investigate the configuration, state and AWS environment to determine why Terraform is proposing unexpected destruction.

I would notify my supervisor and obtain authorization before proceeding.

## Completion Review

### Configuration, State and Infrastructure

- Configuration: Describes the desired infrastructure.
- State: Tracks and identifies resources managed by Terraform.
- Infrastructure: The actual resources deployed in AWS.

### Remote State and State Locking

- Remote state: In this lab, remote state uses an S3 bucket to store state records in a centralized place.
- State locking: Prevents multiple Terraform operations from modifying the same state simultaneously. Access permissions, rather than locking, protect against unauthorized tampering or deletion.

### Terraform Plan Symbols

| Symbol | Meaning |
|---|---|
| `+` | Create a resource |
| `~` | Update an existing resource |
| `-` | Destroy a resource |
| `-/+` | Destroy and then recreate a resource |
| `+/-` | Create a replacement before destroying the original |

## Gate 01 Exit Statement

I understand that Terraform configuration describes desired infrastructure, state tracks managed resources, and AWS hosts actual infrastructure. I will not delete or manipulate authoritative state or configuration without authorization. I will review plans before applying changes.

**Chewbacca is watching. Ignorance is not a change management procedure.**
