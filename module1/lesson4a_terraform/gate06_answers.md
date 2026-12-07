# SEIR Foundations — Module 1
## Special Lab 4A — Gate 06: Variables, Types, Validation and Locals

**Student:** T. Hasan Johnson

## Section 1: Student Assessment Questions

### 1. Explain declaration versus assignment.

Declaration establishes an input and its requirements. Assignment supplies a value.

In Terraform, variables.tf declares the inputs and their requirements, while terraform.tfvars supplies the actual values.

### 2. Why is an account ID a string?

An account ID is an identifier rather than a number intended for mathematical calculations.

Storing an identifier as a string identifies an account and also preserves any leading zeros.

### 3. Why does number type alone not guarantee an integer?

All integers are numbers, but not all numbers are integers. Terraform's number type accepts fractional values as well as whole numbers.

Additional validation is necessary to ensure that subnet numbers are integers. The expression n == floor(n) verifies that a number has no fractional component.

### 4. Explain nullable = false.

The nullable = false setting prevents a Terraform input variable from having a top-level null value.

Additional validation may still be necessary to reject empty strings or invalid elements within collections.

### 5. Why check subnet uniqueness across tiers?

Two subnets within the same VPC cannot occupy overlapping address ranges because both would claim the same network addresses.

Subnet uniqueness must therefore be checked across all three tiers, rather than only within each individual tier.

All nine subnet numbers must be distinct.

### 6. Calculate cidrsubnet("10.30.0.0/16", 8, 12).

The original network is 10.30.0.0/16.

Eight additional network bits are borrowed from the host portion.

Calculation:

- Original CIDR prefix: /16
- Additional network bits: 8
- New CIDR prefix: 16 + 8 = /24
- Possible subnets: 2^8 = 256
- Subnet numbers: 0 through 255
- Total IP addresses per subnet: 2^(32 - 24) = 256
- Selected subnet number: 12
- AWS-assignable IP addresses per subnet: 251

Because the original network is a /16 and eight additional bits are borrowed, the third octet becomes the subnet identifier.

**Final answer: 10.30.12.0/24**

#### Supplemental CIDR Reassessment

Expression:

    cidrsubnet("10.50.0.0/16", 8, 21)

Results:

- New CIDR prefix: /24
- Possible subnets: 256
- Total IP addresses per subnet: 256
- Final network address: 10.50.21.0/24

The supplemental reassessment demonstrated successful independent calculation of the subnet address.

### 7. Explain the AZ map key and object value.

In Terraform, the Availability Zone, such as us-east-1a, is the label or key, while its associated network information is the object value.

For example:

    "us-east-1a" = {
      az   = "us-east-1a"
      cidr = "10.20.1.0/24"
    }

The key identifies the Availability Zone, while the object contains the associated AZ and CIDR attributes.

### 8. Why does a valid AMI ID not prove ownership?

Terraform can check whether an AMI ID follows the expected pattern, but AWS must be consulted to verify the actual image.

A correctly formatted AMI ID does not establish that the image exists, belongs to the expected account, is available in the selected region or has the required processor architecture.

### 9. Why restrict client access to /32?

A /32 IPv4 CIDR identifies exactly one IP address.

Instead of allowing everyone on the internet to connect to the application port, the lab restricts incoming connections to the specified public IPv4 address.

This provides a network access restriction but does not replace user authentication.

### 10. What happens if the VPC prefix changes after deployment?

After deployment, such a change could require replacing infrastructure.

Changing the VPC prefix also changes the calculated subnet addresses, potentially affecting dependent resources.

The execution plan must be reviewed before any such change is approved or applied.

### 11. Why cannot the backend use var.state_key directly?

Terraform needs to establish where its state is stored before it can proceed with ordinary configuration evaluation.

The backend does not support references to ordinary input variables. Backend configuration must be supplied separately.

### 12. What should you do when validation fails?

If there is a validation failure, stop and inspect the error.

Preserve the original configuration, diagnose the underlying problem, test a safe proposed correction, and document and obtain approval.

Do not bypass validation rules, delete authoritative state, remove dependency locks or perform unauthorized infrastructure changes merely to eliminate an error.

---

## Section 2: Practical Implementation

### 2.1 Project Preparation

The existing Gate 05 Terraform project was preserved and used as the foundation for Gate 06.

| Requirement | Result |
|---|---|
| Terraform version | 1.17.3 |
| Operating platform | windows_amd64 |
| AWS provider | hashicorp/aws |
| AWS provider version | 6.75.0 |
| Personal configuration | Preserved and backed up |
| Backup integrity | Verified |
| Git protection | Verified |
| Provider dependency lock | Preserved |
| Previous assignments | Preserved |

The personal terraform.tfvars file remains excluded from version control.

### 2.2 Variable Declarations and Validation

The variables.tf file was updated using the instructor-provided Gate 06 configuration.

| Verification | Result |
|---|---|
| Variable declarations | 17 |
| Validation blocks | 17 |
| Null protection settings | 17 |
| Required inputs retained | Yes |
| Personal inputs modified | No |

The configuration establishes input types, validation conditions, error messages and null protection.

### 2.3 Local Expressions

The locals.tf file was created to calculate the following values:

- VPC CIDR
- Public subnet map
- Private 1 subnet map
- Private 2 subnet map
- Common resource tags

The cidrsubnet function calculates individual subnet addresses using the network prefix and subnet numbers.

### 2.4 Baseline Network Configuration

VPC CIDR: 10.20.0.0/16

| Availability Zone | Public | Private 1 | Private 2 |
|---|---|---|---|
| us-east-1a | 10.20.1.0/24 | 10.20.11.0/24 | 10.20.21.0/24 |
| us-east-1b | 10.20.2.0/24 | 10.20.12.0/24 | 10.20.22.0/24 |
| us-east-1c | 10.20.3.0/24 | 10.20.13.0/24 | 10.20.23.0/24 |

All nine CIDRs were successfully calculated in the isolated testing project and matched the expected baseline design.

### 2.5 Personal Input Review

| Setting | Result |
|---|---|
| AWS region | us-east-1 |
| Network prefix | 10.20 |
| Availability Zones | Three distinct zones |
| Public subnet numbers | 1, 2, 3 |
| Private 1 subnet numbers | 11, 12, 13 |
| Private 2 subnet numbers | 21, 22, 23 |
| Instance type | t3.micro |
| Application port | 8000 |
| Total personal inputs | 17 |
| Personal AMI | Retained from Gate 04 |
| AWS account and key pair | Retained from Gate 05 |
| Personal configuration protection | Verified |

AWS account, personal AMI and key pair verification was previously performed during Gates 04 and 05. Those settings were retained.

Independent instructor confirmation of the authorized AWS account and authentication context remains outstanding.

Personal identifiers and client IP addresses are excluded from this submission.

---

## Section 3: Incident Diagnosis and Proposed Correction

### 3.1 Initial Main Project Validation

The following commands were performed in the main Terraform project:

    terraform fmt
    terraform init -backend=false
    terraform validate

Formatting and provider initialization succeeded.

However, Terraform validation identified a circular dependency.

Sanitized terminal evidence:

    Error: Cycle:
      var.public_subnet_numbers (validation)
      var.private1_subnet_numbers (validation)
      var.private2_subnet_numbers (validation)

### 3.2 Root Cause Analysis

The instructor-provided variables.tf configuration included the same collective subnet uniqueness condition in all three subnet variable validation blocks.

Each variable referenced the other two variables during validation.

This resulted in a circular dependency that prevented Terraform from establishing a valid evaluation order.

The actual subnet numbers were not the source of the error.

### 3.3 Preservation of Original Configuration

The original instructor configuration was backed up outside the Git repository.

Backup integrity was verified by comparing the original file with the backup.

No authoritative state, backend configuration or provider dependency lock files were deleted or modified to bypass the error.

### 3.4 Isolated Testing Environment

A separate sibling directory named gate06-variable-check was created.

The following files were used:

- .gitignore
- variables.tf
- locals.tf
- terraform.tfvars
- outputs.tf

The personal terraform.tfvars file was protected using Git ignore rules.

No AWS provider, remote backend or managed infrastructure resource declarations were copied into the isolated project.

### 3.5 Proposed Correction

The collective uniqueness condition was retained in the private2_subnet_numbers validation block.

The duplicate collective conditions were removed from the public_subnet_numbers and private1_subnet_numbers validation blocks in the isolated testing copy only.

All three variable declarations retained their individual checks requiring:

- Exactly three subnet numbers per tier.
- Integer-valued subnet numbers.
- Subnet numbers between 0 and 255.

The remaining collective condition checks that all nine subnet numbers across the three tiers are unique.

### 3.6 Verification of Proposed Correction

| Verification | Result |
|---|---|
| Variable declarations retained | 17 |
| Validation blocks retained | 17 |
| Collective uniqueness conditions | 1 |
| Isolated configuration initialization | Passed |
| Isolated configuration validation | Passed |
| Circular dependency | Eliminated in isolated project |
| Original instructor configuration | Preserved |

Sanitized evidence:

    Terraform has been successfully initialized!

    Success! The configuration is valid.

The proposed correction was subsequently evaluated using positive and negative input tests.

### 3.7 Approval Status

The correction was developed and tested with AI-assisted troubleshooting.

It has not yet been approved by the instructor or incorporated into the main Terraform project.

The original main project retains all three instructor-provided collective validation conditions and has not yet passed static validation.

The issue and proposed correction are documented for instructor review.

---

## Section 4: Positive Validation Tests

### 4.1 Baseline Network Preview

Command executed in the isolated testing directory:

    terraform plan -input=false

Result: PASS.

All nine subnet addresses were calculated correctly using the original 10.20 network prefix.

No AWS infrastructure was created.

### 4.2 Terraform Console Exercises

| Expression | Observed Result |
|---|---|
| local.vpc_cidr | 10.20.0.0/16 |
| local.public_subnets | Three correct public subnet mappings |
| cidrsubnet("10.20.0.0/16", 8, 23) | 10.20.23.0/24 |
| length(distinct(concat(var.public_subnet_numbers, var.private1_subnet_numbers, var.private2_subnet_numbers))) | 9 |

All four console exercises passed.

### 4.3 Alternative Network Prefix Test

Command:

    terraform plan -input=false -no-color -var='network_prefix=10.30'

Result: PASS.

The temporary override successfully recalculated the entire network.

VPC CIDR: 10.30.0.0/16

| Availability Zone | Public | Private 1 | Private 2 |
|---|---|---|---|
| us-east-1a | 10.30.1.0/24 | 10.30.11.0/24 | 10.30.21.0/24 |
| us-east-1b | 10.30.2.0/24 | 10.30.12.0/24 | 10.30.22.0/24 |
| us-east-1c | 10.30.3.0/24 | 10.30.13.0/24 | 10.30.23.0/24 |

All nine calculated addresses matched the expected results.

The original terraform.tfvars network prefix was subsequently verified as 10.20.

The temporary override did not permanently modify the personal configuration.

---

## Section 5: Negative Validation Tests

Seven deliberately invalid inputs were tested in the isolated Terraform project.

### Test 1: Invalid AMI ID

Command:

    terraform plan -input=false -no-color -var='balerica_ami_id=i-12345678901234567'

Observed validation error:

    Enter your personal AMI ID, not an instance or snapshot ID.

Result: PASS — invalid input rejected.

### Test 2: Overlapping Subnet Numbers

Command:

    terraform plan -input=false -no-color -var='public_subnet_numbers=[1,2,11]'

Observed validation error:

    Supply three integer octets from 0-255 per tier; all nine must be unique.

Result: PASS — cross-tier overlap rejected.

### Test 3: Invalid Subnet Number

Command:

    terraform plan -input=false -no-color -var='public_subnet_numbers=[1,2,256]'

Observed validation error:

    Supply three integer octets from 0-255 per tier; all nine must be unique.

Result: PASS — out-of-range value rejected.

### Test 4: Fractional Subnet Number

Command:

    terraform plan -input=false -no-color -var='private2_subnet_numbers=[21,22,23.5]'

Observed validation error:

    Supply three integer octets from 0-255 per tier; all nine must be unique.

Result: PASS — fractional value rejected.

### Test 5: Unrestricted Client Access

Command:

    terraform plan -input=false -no-color -var='allowed_client_cidr=0.0.0.0/0'

Observed validation error:

    Enter your actual IPv4 /32, not a documentation address or open CIDR.

Result: PASS — unrestricted client CIDR rejected.

### Test 6: Incorrect AWS Region

Command:

    terraform plan -input=false -no-color -var='aws_region=us-west-2'

Observed validation error:

    Use us-east-1 for this lab.

Result: PASS — incorrect region rejected.

### Test 7: Duplicate Availability Zones

Command:

    terraform plan -input=false -no-color -var='availability_zones=["us-east-1a","us-east-1a","us-east-1c"]'

Observed validation error:

    Supply three distinct us-east-1 AZ names.

Result: PASS — duplicate Availability Zones rejected.

### Negative Test Summary

| Test | Result |
|---|---|
| Invalid AMI ID | PASS |
| Overlapping subnet numbers | PASS |
| Out-of-range subnet number | PASS |
| Fractional subnet number | PASS |
| Unrestricted client access | PASS |
| Incorrect AWS region | PASS |
| Duplicate Availability Zones | PASS |

All seven negative tests successfully rejected the deliberately invalid inputs.

Some failed plans displayed calculated network outputs before reporting validation errors. These outputs did not indicate a successful plan or infrastructure deployment.

The proposed correction preserved the intended protections covered by all seven tests.

---

## Section 6: Professional Infrastructure Conduct

The troubleshooting process followed the principles of preserving configuration, identifying the underlying error, isolating proposed changes, testing corrections and documenting results.

The following precautions were observed:

- Original instructor configuration preserved.
- Personal configuration backed up.
- Private inputs protected from GitHub submission.
- Provider dependency lock preserved.
- No authoritative state deleted or manually edited.
- No AWS infrastructure deployed.
- No Terraform apply command executed.
- No Terraform destroy command executed.
- No real S3 backend initialized.
- No plan executed in the main Terraform project.
- Proposed correction restricted to the isolated testing environment.
- Instructor approval remains pending.

After testing, the working directory was returned to module1/lesson4a_terraform.

The original network prefix and all three original collective validation conditions were verified as preserved.

---

## Section 7: Assessment and Gate Completion Checklist

### Instructional Assessment Results

| Assessment | Result |
|---|---|
| Written assessment after reassessment | 12/12 |
| Final supplemental CIDR exercise | 4/4 |
| Terraform console exercises | 4/4 |
| Positive validation tests | 2/2 |
| Negative validation tests | 7/7 |
| Baseline subnet calculations | 9/9 |
| Alternative subnet calculations | 9/9 |

The assessment results represent AI-assisted instructional evaluation, not an official instructor grade.

### Gate Completion Checklist

- [x] All 17 variable declarations retained.
- [x] All 17 validation blocks implemented.
- [x] All 17 null protection settings implemented.
- [x] locals.tf created.
- [x] Personal configuration preserved and protected.
- [x] Main project formatting completed.
- [x] Provider initialization completed without remote backend.
- [x] Main project validation error identified and documented.
- [x] Original instructor configuration backed up.
- [x] Isolated testing project created.
- [x] Proposed circular dependency correction tested.
- [x] Isolated configuration validation passed.
- [x] All nine baseline CIDRs verified.
- [x] All four console exercises completed.
- [x] All seven negative validation tests passed.
- [x] Both positive validation tests passed.
- [x] Original personal network prefix preserved.
- [x] All 12 written assessment questions completed.
- [x] Sanitized practical evidence prepared.
- [x] No AWS infrastructure deployed.
- [x] No real S3 backend initialized.
- [ ] Instructor authorization independently confirmed.
- [ ] Proposed main project correction approved.
- [ ] Main project static validation successfully completed.
- [ ] Approved HCL and documentation committed and submitted.

**Status:** All isolated practical testing and written assessment requirements have been completed. Main project validation remains blocked by the circular dependency in the original instructor configuration. The proposed correction passed isolated validation and all required positive and negative tests. Instructor approval and final GitHub submission remain outstanding.

---

## Section 8: Final Circular Dependency Resolution

**Date:** December 6, 2026

The successfully tested variables.tf correction was
transferred from the isolated testing project into
the main Terraform project.

Final verification results:

- Variable declarations: 17
- Validation blocks: 17
- Collective uniqueness conditions: 1
- Provider initialization: PASS
- Main project validation: PASS
- Formatting check: PASS

Terminal evidence:

    Terraform has been successfully initialized!

    Success! The configuration is valid.

All intended subnet validation protections remain in place.

The original instructor configuration remains backed up.
The correction was independently tested and implemented
without formal instructor approval.

No AWS infrastructure was deployed, no authoritative
state was modified, and the S3 backend was not initialized.

### Updated Technical Completion Checklist

- [x] Tested correction transferred to main project.
- [x] Circular dependency eliminated.
- [x] All 17 variable declarations retained.
- [x] All 17 validation blocks retained.
- [x] Main project static validation passed.
- [x] Formatting check passed.
- [x] Original configuration preserved.
- [x] All instructional and practical tests completed.
- [ ] Formal instructor approval obtained.
- [ ] Final corrected HCL submitted to GitHub.

**Updated status:** Gate 06 technical requirements completed.
Final corrected configuration submission remains outstanding.
