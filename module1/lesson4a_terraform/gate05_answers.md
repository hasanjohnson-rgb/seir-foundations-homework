cat > gate05_answers.md <<'EOF'
# SEIR Foundations — Module 1
## Special Lab 4A — Gate 05: Terraform Project Structure and HCL

**Student:** T. Hasan Johnson

## Section 1: Student Assessment Questions

### 1. Why does Terraform not require ec2.tf to be alphabetically after vpc.tf?

Terraform does not read configuration files like a book,
starting with the first filename and ending with the last.

Instead, it examines all the Terraform configuration files
in the root module and figures out which resources depend
on others. Terraform constructs a dependency graph to
determine the appropriate order of operations.

### 2. Identify the block type, labels and arguments in the VPC example.

Block type: resource

Labels: aws_vpc and balerica

Arguments:
- cidr_block = "10.20.0.0/16"
- enable_dns_support = true
- enable_dns_hostnames = true
- tags = { Name = "balerica-vpc" }

The tags argument contains a map. Name is a key within
that map, and balerica-vpc is its associated value.

### 3. What is the difference between variables.tf and terraform.tfvars?

variables.tf specifies the information required.
terraform.tfvars supplies that information.

### 4. Which file should contain your personal AMI ID?

terraform.tfvars should contain my personal AMI ID.

### 5. Why does the AMI not determine the instance's VPC?

AMIs are blueprints that can be used within different
virtual networks called VPCs.

They supply the operating system and application software,
but the subnet selected when launching the EC2 instance
determines the VPC in which it resides.

### 6. What is the difference between a resource address and an AWS resource ID?

Terraform and AWS each have their own way of identifying
resources.

A resource address identifies an object in Terraform
configuration and state, such as aws_vpc.balerica.

An AWS resource ID is an identifier assigned by AWS
to the actual cloud resource.

### 7. Why can't backend configuration reference var.aws_region?

Terraform must prepare its backend before evaluating
ordinary input variables.

Backend configuration must therefore be supplied separately
from normal Terraform input variables.

### 8. What is the difference between .terraform.lock.hcl and the S3 .tflock object?

The .terraform.lock.hcl file helps ensure consistent
software versions by recording selected provider versions
and checksums.

The S3 .tflock object coordinates access to infrastructure
state and helps prevent conflicting state operations.

### 9. What does terraform init -backend=false do and not do?

It prepares Terraform's provider dependencies without
initializing the configured remote backend.

It supports configuration validation without connecting
to the S3 backend or deploying AWS infrastructure.

### 10. What might happen if an EC2 resource block is removed while its state is retained?

If Terraform knows an EC2 instance exists but the
instructions declaring that instance are removed, Terraform
may interpret the change as a request to remove it.

A subsequent valid execution plan may propose destroying
the instance. Removing the resource block does not itself
immediately terminate the instance.

### 11. Why doesn't successful terraform validate guarantee deployment success?

Terraform validation checks configuration syntax and
internal consistency, but deployment depends on actual
AWS conditions.

These include permissions, resource availability,
service quotas, account identity and AMI compatibility.

### 12. Why must expected_account_id not be removed to resolve an account mismatch?

Removing expected_account_id does not resolve the account
mismatch. It only removes the security protecting against it.

The proper response is to investigate the AWS credential
context and verify the intended account rather than
bypassing the safety guard.

---

## Section 2: Practical Implementation

### 2.1 Project Structure

The Terraform root module was established in
module1/lesson4a_terraform.

The Gate 03 provider-check project and the earlier
Bash-based VPC lab were kept separate.

| File | Status |
|---|---|
| versions.tf | Created |
| variables.tf | Created with 17 input declarations |
| terraform.tfvars.example | Created |
| terraform.tfvars | Created and Git-ignored |
| provider.tf | Created with AWS account guard |
| backend.tf | Partial S3 configuration created |
| .gitignore | Created and verified |
| .terraform.lock.hcl | Generated and verified |

### 2.2 Personal Configuration

The personal configuration was created using the
student's existing AWS account, personal Balerica Bank AMI,
regional SSH key pair and current public IPv4 CIDR.

| Configuration | Result |
|---|---|
| AWS Region | us-east-1 |
| Availability Zones | us-east-1a, us-east-1b, us-east-1c |
| Network Prefix | 10.20 |
| Public Subnet Numbers | 1, 2, 3 |
| Private 1 Subnet Numbers | 11, 12, 13 |
| Private 2 Subnet Numbers | 21, 22, 23 |
| Instance Type | t3.micro |
| Application Port | 8000 |
| Personal AMI | Available, private, x86_64 |
| Account Identity | Matches previous lab account |
| Instructor Authorization | Pending independent confirmation |

Personal account identifiers, AMI identifiers and client
IP addresses are excluded from this submission.

### 2.3 Provider Initialization and Validation

| Verification | Result |
|---|---|
| Terraform Version | 1.17.3 |
| Platform | windows_amd64 |
| AWS Provider | hashicorp/aws |
| Provider Version | 6.75.0 |
| Provider Constraint | ~> 6.0 |
| Formatting | Passed |
| Formatting Check | Passed |
| Provider Initialization | Passed |
| Configuration Validation | Passed |
| S3 Backend Initialization | Intentionally skipped |
| Infrastructure Deployment | None |

### 2.4 Sanitized Validation Evidence

    Terraform v1.17.3
    on windows_amd64

    Installing hashicorp/aws v6.75.0...
    Installed hashicorp/aws v6.75.0 (signed by HashiCorp)

    Terraform has been successfully initialized!

    Success! The configuration is valid.

Provider lock file verification:

    provider "registry.terraform.io/hashicorp/aws" {
      version     = "6.75.0"
      constraints = "~> 6.0"

The terraform providers command returned:

    Error: Backend initialization required

This occurred because the S3 backend was intentionally
not initialized during Gate 05.

No attempt was made to bypass the backend configuration,
migrate state or initialize the real backend prematurely.

### 2.5 Git Protection

Git ignore rules were verified for personal tfvars,
state files, saved plans, backend configuration,
environment files, private keys and the .terraform directory.

The provider dependency lock file is retained for
version control.

No personal tfvars, credentials, state files or saved
plans are intended for submission.

---

## Section 3: Gate Completion Checklist

- [x] Correct Terraform root directory established.
- [x] Gate 03 practice project kept separate.
- [x] Terraform version requirements established.
- [x] All 17 input variables declared.
- [x] Example configuration created.
- [x] Personal configuration created and protected.
- [x] AWS account safety guard configured.
- [x] Partial S3 backend declared.
- [x] Git ignore rules verified.
- [x] Provider initialized without backend.
- [x] Formatting and configuration validation passed.
- [x] Provider dependency lock file generated.
- [x] Backend initialization discrepancy documented.
- [x] No infrastructure deployed.
- [x] No real S3 backend initialized.
- [x] All 12 written assessment questions completed.
- [x] Sanitized practical evidence prepared.
- [ ] Instructor authorization independently confirmed.
- [ ] GitHub submission completed and verified.

**Status:** Written assessment and practical configuration
completed. GitHub submission and instructor authorization
confirmation remain outstanding.
