# Special Lab 4A — Terraform Foundations
## Gate 02 — Terraform Architecture and Core Concepts

**Student:** T. Hasan Johnson
**Date:** December 4, 2026
**Module:** 1
**Status:** Completed

---

## Exercise 1 — Terraform Core and Providers

Terraform Core delegates operations to particular providers because
they are designed to interact with different platforms, from AWS to
Google Cloud and beyond. The providers handle platform-specific API
operations while Terraform Core coordinates the overall process.

## Exercise 2 — Provider Requirements

- Provider source: `hashicorp/aws`
  - Identifies where the provider comes from.
- Local provider name: `aws`
  - The name Terraform uses to identify the provider.
- Version constraint: `~> 6.0`
  - Permits AWS provider versions beginning with 6.0, including
    subsequent 6.x versions, but excludes versions below 6.0
    and versions 7.0 or higher.

## Exercise 3 — Provider Requirements versus Configuration

The `required_providers` block tells Terraform which provider
software to use, including its source and acceptable versions.

The `provider "aws"` block tells the AWS provider how to operate,
including configuration settings such as the AWS region.

## Exercise 4 — Authentication and Authorization

Valid AWS credentials establish who I am in the system and
authenticate my access. However, authentication does not
automatically authorize me to create a VPC.

IAM policies and other applicable security policies determine
what type of access I have and what actions I am permitted
to perform once I have accessed the system.

## Exercise 5 — Resource Addresses and References

- Resource type: `aws_vpc`
- Local name: `balerica`
- Resource address: `aws_vpc.balerica`
- AWS ID reference: `aws_vpc.balerica.id`

## Exercise 6 — Resources versus Data Sources

Terraform retrieves the AMI information because the personal
AMI already exists in AWS, simplifying the deployment process
without needing to recreate it.

When Terraform destroys the EC2 instance, the original AMI
in AWS remains preserved because Terraform does not manage
its lifecycle in this lab.

## Exercise 7 — Dependency Relationships

```text
           Custom VPC
            /      \
           v        v
    Public Subnet  Security Group    Personal AMI
           |        |                (Data Source)
           |        |                      |
           +--------+----------------------+
                    |
                    v
              EC2 Instance
```

The custom VPC must exist before the public subnet and security
group can be created.

The public subnet, security group, and personal AMI must be
available before Terraform launches the EC2 instance.

Terraform retrieves information about the existing personal AMI
rather than creating a new one.

Appropriate routing, including an Internet Gateway and the
necessary route table configuration, is also required for
public application connectivity.

## Exercise 8 — Unknown Values

Terraform does not know the new VPC ID during the planning stage
because AWS has not created the VPC yet.

AWS assigns the actual VPC ID during `terraform apply`, after
which Terraform can use that information for dependent resources.

Therefore, `(known after apply)` is a normal result when planning
the creation of a new VPC.

## Exercise 9 — AWS Provider versus S3 Backend

The AWS provider is responsible for managing AWS infrastructure.

The S3 backend is responsible for managing Terraform state
storage and supporting state locking.

Each component has its own separate configuration. The AWS
provider can use normal Terraform input variables, whereas
the S3 backend configuration cannot reference them.

## Exercise 10 — Provider Dependency Locking versus State Locking

The `.terraform.lock.hcl` file records selected provider versions
and checksums so engineers can use consistent provider software.

The `terraform.tfstate.tflock` file prevents competing Terraform
operations from modifying the same state simultaneously when
S3 native state locking is enabled.

The provider dependency lockfile should be committed to Git.
The S3 state lockfile is a temporary coordination mechanism
and should not be committed to Git.

Neither lockfile replaces IAM permissions or approved
change-control procedures.

## Exercise 11 — Partial Deployment Failures

If Terraform successfully creates six subnets before encountering
a failure, those subnets remain in AWS and are normally recorded
in Terraform state.

The correct response is to:

1. Stop further infrastructure changes.
2. Preserve Terraform state.
3. Investigate the error and inspect existing AWS resources.
4. Verify AWS identity and permissions.
5. Escalate to a supervisor or infrastructure owner as required.
6. Review a fresh plan and obtain approval before proceeding.

Terraform apply is not an atomic transaction. A failure does not
automatically reverse all previously successful operations.

Never delete Terraform state or bypass state locking to start over.

## Exercise 12 — Unauthorized Configuration Deletion

Deleting the VPC resource block could cause validation errors
because other resources still reference the missing VPC.

Alternatively, Terraform may propose destroying the existing
VPC because it remains tracked in state but is no longer declared
in the configuration.

The student should not immediately execute `terraform apply`.

Git maintains the previously developed code so that approved
configuration can be recovered if accidentally deleted.

The correct response is to investigate the deletion, review or
restore the approved configuration using Git, preserve Terraform
state, review a fresh plan, and follow approved change-control
procedures before applying any changes.

---

## Supplemental Knowledge Review

1. `terraform init` prepares Terraform's working environment.
2. `terraform validate` checks configuration for errors and
   inconsistencies.
3. `terraform plan` previews proposed infrastructure changes.
4. `terraform apply` executes infrastructure changes.
5. A successful `terraform apply` does not automatically mean
   the application is functioning correctly. Separate verification
   is required.

---

## Infrastructure and Safety Confirmation

- All 12 Gate 02 exercises completed.
- Supplemental knowledge review completed.
- No AWS infrastructure deployed during this gate.
- No AWS infrastructure destroyed during this gate.
- No Terraform state deleted or modified during this gate.
- No state locks bypassed.

**Gate 02 — Theoretical Requirements Completed**