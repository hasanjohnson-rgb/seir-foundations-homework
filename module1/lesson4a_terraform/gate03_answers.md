# SEIR Foundations — Module 1
## Special Lab 4A — Gate 03: Terraform Installation and AWS Authentication

**Student:** T. Hasan Johnson  
**Date:** December 5, 2026

---

## Section 1: Student Assessment Questions

### 1. Explain why installing AWS CLI does not install the AWS Terraform provider.

Installing the AWS CLI does not automatically install the AWS Terraform provider because they are two separate programs. Although both communicate with AWS, they have different responsibilities. The AWS Terraform provider is installed separately through the `terraform init` command.

### 2. Explain why valid credentials do not guarantee permission to create a VPC.

Having valid credentials does not determine one's level of authority. Authentication establishes identity, while authorization determines which actions that identity is permitted to perform. Different users have different permissions established through IAM policies. Therefore, having valid AWS credentials does not necessarily grant permission to create a VPC.

### 3. Identify your operating system and CPU architecture.

- Operating system: Windows 11
- CPU architecture: AMD64 (x86_64)
- Terminal environment: UCRT64 Bash

### 4. Explain PATH and how to detect two Terraform installations.

PATH is like an ordered list of drawers where your computer searches for tools. When you type `terraform`, Bash searches the directories in PATH to locate the executable program.

If you have two versions of Terraform installed in different directories, the order of those directories can determine which version runs. The command `type -a terraform` can identify multiple Terraform installations available through Bash.

### 5. Explain why the SSO region may differ from the deployment region.

AWS IAM Identity Center's authentication service may be configured in one AWS region while infrastructure is deployed in another.

### 6. Identify the difference between the account ID and caller ARN.

The account ID identifies the overall AWS account, while the caller ARN identifies the particular principal making an AWS request.

### 7. Explain why an independently verified account guard matters.

Without appropriate safeguards, Terraform could attempt to modify infrastructure belonging to the wrong organization. An account guard helps prevent this mistake.

Independently verifying the expected account ID ensures that the guard protects the authorized account rather than blindly accepting whichever account is currently authenticated.

### 8. Explain the difference between init, validate and plan.

Init, validate and plan represent three distinct stages of preparing and examining Terraform infrastructure.

- Init prepares Terraform by installing required providers and initializing the backend unless instructed otherwise.
- Validate checks the configuration for syntax errors and internal consistency.
- Plan previews proposed infrastructure changes and can retrieve information through provider APIs before infrastructure changes are executed.

### 9. Explain why the smoke test has no managed AWS resources.

This configuration asks AWS to provide information about my identity. It does not instruct AWS to create infrastructure. The configuration uses a data source rather than a managed resource block.

### 10. Explain the purpose of .terraform.lock.hcl and why it belongs in Git.

This file records selected provider versions and contains checksums used to verify provider packages. Preserving the dependency lockfile in Git helps engineers consistently use the selected provider version and reproduce the project environment.

### 11. Describe the correct response to an expired SSO session.

An engineer should renew the approved SSO session and then verify the authenticated identity again. Never respond to expired credentials by disabling security controls or granting unnecessary permissions.

### 12. Explain why credentials must not be embedded in HCL or an AMI.

Credentials should never be embedded in Terraform configuration or machine images because they could subsequently be exposed to unauthorized individuals through Git repositories, machine image copies, logs, execution plans or state files. Approved credential mechanisms should be used instead.

---

## Section 2: Sanitized Practical Evidence

### 2.1 Software and Workstation Verification

| Component | Verified result |
|---|---|
| Operating system | Windows 11 |
| CPU architecture | x86_64 / AMD64 |
| Terminal | UCRT64 Bash |
| Terraform | 1.17.3 |
| AWS CLI | 2.42.4 |
| Git | 2.56.0.windows.4 |
| Terraform executable locations detected | One |
| AWS CLI executable locations detected | One |

Terraform and AWS CLI were already installed and accessible through PATH. No additional installation was necessary.

### 2.2 AWS Authentication Verification

| Component | Result |
|---|---|
| AWS STS caller identity | Successful |
| AWS account ID | REDACTED |
| Principal type | IAM user |
| Caller ARN | REDACTED |
| AWS CLI profile | default |
| Credential source | Shared credentials file |
| Account guard comparison | Passed |
| Independent instructor authorization | Pending confirmation |

No AWS access keys, secret keys or authentication tokens are included in this report.

### 2.3 Region and Availability Zone Verification

The AWS region and default region environment variables were temporarily configured as us-east-1 for the lab session.

The AWS CLI successfully retrieved the following Availability Zones:

| Availability Zone | Status |
|---|---|
| us-east-1a | Available |
| us-east-1b | Available |
| us-east-1c | Available |
| us-east-1d | Available |
| us-east-1e | Available |
| us-east-1f | Available |

### 2.4 Terraform Provider Initialization

Command executed: `terraform init -backend=false`

| Component | Result |
|---|---|
| Provider source | hashicorp/aws |
| Provider version constraint | ~> 6.0 |
| Installed provider version | 6.75.0 |
| Initialization | Successful |
| Provider dependency lockfile | Generated and preserved |

### 2.5 Formatting and Validation

The following commands were executed:

- `terraform fmt`
- `terraform fmt -check`
- `terraform validate`
- `terraform providers`

Formatting and validation completed successfully.

Validation result:

Success! The configuration is valid.

### 2.6 Read-Only Terraform Smoke Test

Command executed: `terraform plan`

The initial plan correctly rejected an invalid placeholder account ID through variable validation. After the local configuration was updated, the plan completed successfully.

Sanitized plan evidence:

    data.aws_caller_identity.current: Reading...
    data.aws_caller_identity.current: Read complete after 0s [id=REDACTED]

    Changes to Outputs:
      + verified_account_id = "REDACTED"

    You can apply this plan to save these new output values to the Terraform state, without changing any real infrastructure.

| Infrastructure operation | Count |
|---|---:|
| Resources proposed for creation | 0 |
| Resources proposed for modification | 0 |
| Resources proposed for destruction | 0 |

The smoke test successfully retrieved the AWS account identity and passed the configured provider account guard.

No terraform apply or terraform destroy command was executed.

### 2.7 Git Hygiene Verification

The following source files were prepared for submission:

- `.gitignore`
- `versions.tf`
- `provider.tf`
- `.terraform.lock.hcl`
- `terraform.tfvars.example`

Git exclusion rules were verified for the actual terraform.tfvars file and the .terraform directory.

No Terraform state files or saved execution plans were present in the smoke-test directory during inspection.

The example configuration contains placeholder account information rather than the actual AWS account ID.

---

## Section 3: Gate Completion Checklist

- [x] Terraform version verified.
- [x] AWS CLI version verified.
- [x] Operating system and architecture verified.
- [x] AWS authentication tested successfully.
- [ ] Independent authorization of training account and credential method confirmed.
- [x] Region and Availability Zones verified.
- [x] Terraform provider initialized.
- [x] Formatting and validation successful.
- [x] Read-only Terraform plan successful.
- [x] Configured account guard passed.
- [x] Provider dependency lockfile preserved.
- [x] Git exclusion rules verified.
- [x] Placeholder configuration file created.
- [x] All 12 assessment questions completed.
- [ ] Approved files committed and pushed to GitHub.
- [ ] GitHub submission independently verified.

## Section 4: Completion Statement

The Terraform installation, authentication and provider smoke-test exercises have been completed successfully. The configuration demonstrated successful communication between Terraform and AWS without creating, modifying or destroying managed AWS infrastructure.

Sensitive configuration files and downloaded provider packages have been excluded from the intended Git submission. No infrastructure was deployed during Gate 03.