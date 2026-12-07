
# SEIR Foundations — Module 1 | Special Lab 4A
# Gate 10 — VPC and Dynamic Subnet Creation

## Student Information

- Student: Dr. T. Hasan Johnson
- Instructor: Theo
- Module: Module 1
- Lab: Special Lab 4A — Terraform
- Gate: 10
- Topic: VPC and Dynamic Subnet Creation
- Date: December 7, 2026
- Region: us-east-1
- Terraform workspace: default
- Project: Balerica Bank
- Environment: lab
- Written assessment: 11.5/12
- Percentage: 95.83%
- Instructional grade: A
- Assessment status: PASSED
- Configuration status: Validated
- Preliminary plan status: PASSED
- Mock deployment status: PASSED
- Live deployment status: Pending
- GitHub submission status: Prepared for submission

The assessment grade represents instructional evaluation through AI-assisted tutoring and is not an official instructor-issued grade.

---

# 1. Official Instructional Source

SEIR Foundations — Module 1 | Special Lab 4A

Gate 10 — VPC and Dynamic Subnet Creation

https://github.com/hasanjohnson-rgb/SEIR-Foundations/blob/main/module1/lesson4a_terraform/gate10.md

This document follows the learning objectives, network design, configuration requirements, instructional questions, and expected answers established in the official Gate 10 instructions.

Supplemental preliminary planning and mocked deployment exercises are identified separately from the required live deployment.

---

# 2. Executive Summary

Gate 10 introduces the declarative creation of a Virtual Private Cloud (VPC) and nine dynamically generated subnets using Terraform.

The objective is to translate the Balerica Bank network previously constructed through Bash and AWS CLI commands into reusable Terraform infrastructure configuration.

The network contains:

- One custom, nondefault VPC.
- Three public-designated subnets.
- Three Private 1 subnets.
- Three Private 2 subnets.
- Three Availability Zones.
- Five Terraform output declarations.
- Ten intended Terraform-managed resource instances.

The existing Gate 06 input variables, validation rules, calculated local values, and common tags were preserved.

The Terraform configuration successfully passed syntax checks, formatting checks, Terraform validation, isolated preliminary planning, and simulated deployment assertions.

The preliminary plan reported:

```text
Plan: 10 to add, 0 to change, 0 to destroy.
```

The mocked deployment reported:

```text
Success! 1 passed, 0 failed.
```

All six assertions within the mocked deployment passed.

The application S3 backend subsequently showed zero application state versions, zero application state delete markers, zero application lock versions, and zero application lock delete markers.

No live Gate 10 VPC or subnet deployment was performed.

The approved deployment identity, official application-backend plan, live deployment, independent AWS resource verification, resource-map screenshot, remote state metadata, and live convergence verification remain outstanding.

---

# 3. Learning Objectives

Upon completing the instructional exercises associated with Gate 10, the student should understand how to:

1. Translate a Bash-created network into declarative Terraform HCL.
2. Create a custom AWS VPC using Terraform.
3. Calculate subnet CIDRs using existing local values.
4. Use maps to organize subnet information.
5. Use for_each to generate multiple resource instances.
6. Distinguish resource blocks from resource instances.
7. Understand each.key and each.value.
8. Establish implicit resource dependencies.
9. Configure automatic public IPv4 assignment.
10. Distinguish default hardware tenancy from the AWS default VPC.
11. Create Terraform output maps.
12. Format and validate Terraform configurations.
13. Generate and inspect saved Terraform plans.
14. Understand the difference between preliminary, mocked, and live deployments.
15. Independently verify deployed AWS infrastructure.
16. Understand remote state and state locking.
17. Interpret Terraform detailed exit codes.
18. Recognize infrastructure convergence and drift.
19. Respond appropriately to partial deployment failures.
20. Preserve infrastructure records and avoid unauthorized state manipulation.

---

# 4. Gate 10 Deployment Scope

## Included Resources

| Resource | Quantity |
|---|---:|
| Custom VPC | 1 |
| Public-designated subnets | 3 |
| Private 1 subnets | 3 |
| Private 2 subnets | 3 |
| Total Terraform-managed resource instances | 10 |

## Excluded Resources

The following resources are outside the deliberate provisioning scope of Gate 10:

- Internet Gateway
- NAT Gateway
- NAT instance
- Custom route tables
- EC2 instances
- Aurora databases
- Custom security group rules
- Additional application infrastructure

AWS automatically creates supporting components when a VPC is created, including:

- Main route table
- Default security group
- Default network ACL

These automatically created components are not separately declared Terraform resource instances in Gate 10.

Public subnet designation does not establish Internet connectivity.

The private tiers are not automatically isolated from one another because the VPC main route table provides local routing.

---

# 5. Target Network Architecture

## VPC Configuration

| Attribute | Intended Value |
|---|---|
| VPC name | balerica-vpc |
| Terraform resource address | aws_vpc.balerica |
| IPv4 CIDR | 10.20.0.0/16 |
| AWS region | us-east-1 |
| DNS support | true |
| DNS hostnames | true |
| Instance tenancy | default |
| Default AWS VPC | No |
| Total IPv4 addresses in VPC CIDR | 65,536 |

## Subnet Inventory

| Subnet Name | Availability Zone | CIDR | Automatic Public IPv4 |
|---|---|---|---|
| balerica-public-a | us-east-1a | 10.20.1.0/24 | true |
| balerica-public-b | us-east-1b | 10.20.2.0/24 | true |
| balerica-public-c | us-east-1c | 10.20.3.0/24 | true |
| balerica-private1-a | us-east-1a | 10.20.11.0/24 | false |
| balerica-private1-b | us-east-1b | 10.20.12.0/24 | false |
| balerica-private1-c | us-east-1c | 10.20.13.0/24 | false |
| balerica-private2-a | us-east-1a | 10.20.21.0/24 | false |
| balerica-private2-b | us-east-1b | 10.20.22.0/24 | false |
| balerica-private2-c | us-east-1c | 10.20.23.0/24 | false |

This inventory represents the reviewed configuration and preliminary plan, not independently verified live AWS resources.

## Network Architecture Diagram

```mermaid
flowchart TD
    V["Balerica VPC — 10.20.0.0/16"]

    V --> A["us-east-1a"]
    V --> B["us-east-1b"]
    V --> C["us-east-1c"]

    A --> PA["Public A — 10.20.1.0/24"]
    A --> P1A["Private 1 A — 10.20.11.0/24"]
    A --> P2A["Private 2 A — 10.20.21.0/24"]

    B --> PB["Public B — 10.20.2.0/24"]
    B --> P1B["Private 1 B — 10.20.12.0/24"]
    B --> P2B["Private 2 B — 10.20.22.0/24"]

    C --> PC["Public C — 10.20.3.0/24"]
    C --> P1C["Private 1 C — 10.20.13.0/24"]
    C --> P2C["Private 2 C — 10.20.23.0/24"]
```

The diagram represents the intended architecture. It is not a screenshot of deployed AWS infrastructure.

## IP Address Capacity

Each /24 subnet contains:

```text
32 IPv4 bits - 24 network bits = 8 host bits

2^8 = 256 total IPv4 addresses

256 - 5 AWS-reserved addresses = 251 assignable addresses
```

Across nine subnets:

```text
9 × 256 = 2,304 total subnet addresses

9 × 5 = 45 AWS-reserved addresses

9 × 251 = 2,259 assignable addresses
```

| Capacity | Per Subnet | All Nine Subnets |
|---|---:|---:|
| Total IPv4 addresses | 256 | 2,304 |
| Reserved IPv4 addresses | 5 | 45 |
| Assignable IPv4 addresses | 251 | 2,259 |

## Availability Zone Considerations

Availability Zone letters are account-specific mappings.

The designation us-east-1a does not necessarily represent the same physical Availability Zone across different AWS accounts.

The configured Availability Zones were confirmed available within the student's account.

---

# 6. Practical Task 1 — Preflight Verification

## Objective

Confirm that Terraform is operating in the correct project directory, AWS account, region, workspace, and application backend.

## Working Directory

```bash
cd ~/TheoWAF/"Cloud Fundamentals"/seir-foundations-homework/module1/lesson4a_terraform
```

## Development Environment

| Component | Observed Version or Value |
|---|---|
| Operating environment | Windows UCRT64 |
| Shell | Bash |
| Terraform | 1.17.3 |
| AWS provider | 6.75.0 |
| AWS CLI | 2.42.4 |
| Python | 3.14.10 |
| Python HCL parser | python-hcl2 |
| Git branch | main |
| Terraform workspace | default |
| AWS region | us-east-1 |
| Python environment | .bootstrap-venv |

## Representative Preflight Commands

```bash
pwd
whoami
terraform version
aws --version
python --version
terraform workspace show
git status --short -- .
```

AWS identity information was inspected without publishing the full account identifier or identity ARN.

## Backend Verification

| Check | Result |
|---|---|
| Active account matches expected account | PASS |
| Configured AWS region | PASS |
| Backend bucket configuration | PASS |
| Backend region | PASS |
| Application state key | PASS |
| Encryption enabled | PASS |
| State locking enabled | PASS |
| Expected-account guard | PASS |
| Initialized backend type is S3 | PASS |
| Initialized configuration matches backend configuration | PASS |

Result: 10/10 technical preflight checks passed.

## Backend State Key

```text
module1/lab4a/terraform.tfstate
```

The application state key is separate from Gate 09 demonstration state.

## Deployment Identity Limitation

A later identity inspection established that the active AWS identity was an IAM user.

The required approved deployment role was not established.

Technical account matching does not constitute instructor authorization.

No new IAM permissions were granted as part of this gate.

The official live deployment identity prerequisite remains outstanding.

---

# 7. Practical Task 2 — Existing State and Availability Zones

## Objective

Verify that the application backend is consistent with an undeployed application and that all configured Availability Zones are available.

## Terraform State Inspection

```bash
terraform state list
```

Observed result:

```text
No state file was found!
```

The command returned exit code 1.

In combination with the application-key history inspection, this result was consistent with a fresh application backend.

It does not establish that arbitrary missing Terraform state should be treated as normal.

Instructor confirmation of the application key's historical status remains outstanding.

## Availability Zone Inspection

```bash
aws ec2 describe-availability-zones \
  --region us-east-1 \
  --filters Name=state,Values=available \
  --query 'AvailabilityZones[].[ZoneName,ZoneId]' \
  --output table
```

The three configured zones were available:

- us-east-1a
- us-east-1b
- us-east-1c

## Application Backend History

| State or Lock History | Observed Count |
|---|---:|
| Application state versions | 0 |
| Application state delete markers | 0 |
| Application lock versions | 0 |
| Application lock delete markers | 0 |

Result: Backend history inspection passed.

No existing Bash-created network was imported or reused.

No unrelated AWS network was deleted.

---

# 8. Practical Task 3 — Input Variable Verification

## Objective

Preserve the existing 17 Gate 06 variables and their validation rules while confirming the network inputs.

## Network Inputs

The following nonsecret network values were verified:

```hcl
network_prefix          = "10.20"
availability_zones      = ["us-east-1a", "us-east-1b", "us-east-1c"]
public_subnet_numbers    = [1, 2, 3]
private1_subnet_numbers  = [11, 12, 13]
private2_subnet_numbers  = [21, 22, 23]
```

These values are documented for instructional purposes.

The private terraform.tfvars file was not submitted.

## Variable Verification Results

| Verification | Result |
|---|---|
| Seventeen variable declarations | PASS |
| Seventeen validation blocks | PASS |
| Network prefix | PASS |
| Availability Zone configuration | PASS |
| Public subnet numbers | PASS |
| Private 1 subnet numbers | PASS |
| Private 2 subnet numbers | PASS |
| List length alignment | PASS |
| Nine unique subnet numbers | PASS |
| Personal AMI variable configuration | PASS |

Result: 10/10 input verification checks passed.

## AMI Variable Correction

An initial supplemental verification script incorrectly searched for a variable named ami_id.

The actual declared variable was:

```text
balerica_ami_id
```

The verification script was corrected to identify the declared AMI variable dynamically.

Observed result:

```text
Declared variable: balerica_ami_id
PASS - AMI identifier configured
```

The identifier passed the expected format check.

The AMI identifier itself is not reproduced here.

This check did not independently establish current AMI availability.

The personal AMI will be consumed during Gate 12 rather than Gate 10.

## Instructional Example

The subnet number lists correspond positionally to the Availability Zone list.

For example:

```text
Index 0:
us-east-1a → public 1, private1 11, private2 21

Index 1:
us-east-1b → public 2, private1 12, private2 22

Index 2:
us-east-1c → public 3, private1 13, private2 23
```

Changing the order of Availability Zones independently of the subnet numbers can change subnet CIDRs and cause resource replacements.

---

# 9. Practical Task 4 — Review Existing Locals

## Objective

Review and preserve the calculated local values established during Gate 06.

## Existing Local Configuration

```hcl
locals {
  vpc_cidr = "${var.network_prefix}.0.0/16"

  public_subnets = {
    for index, az in var.availability_zones : az => {
      cidr = cidrsubnet(local.vpc_cidr, 8, var.public_subnet_numbers[index])
      az   = az
    }
  }

  private1_subnets = {
    for index, az in var.availability_zones : az => {
      cidr = cidrsubnet(local.vpc_cidr, 8, var.private1_subnet_numbers[index])
      az   = az
    }
  }

  private2_subnets = {
    for index, az in var.availability_zones : az => {
      cidr = cidrsubnet(local.vpc_cidr, 8, var.private2_subnet_numbers[index])
      az   = az
    }
  }

  common_tags = {
    Project     = var.project_name
    Student     = var.student_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}
```

## Inspection Commands

```bash
cat locals.tf

git diff --quiet 3a31074 -- locals.tf
```

The existing file was also parsed using Python and python-hcl2.

## Results

```text
PASS - Gate 06 locals remain unchanged

PASS - vpc_cidr
PASS - public_subnets
PASS - private1_subnets
PASS - private2_subnets
PASS - common_tags

Expected local values: 5
Actual local values: 5
PASS - All five local values verified
```

Result: 5/5 local value checks passed.

## Middle-School Explanation

Input variables are like ingredients.

Local values are like a recipe that takes the ingredients and calculates the information needed to produce the finished product.

Terraform resource blocks use that calculated information to declare infrastructure.

## Understanding cidrsubnet()

```hcl
cidrsubnet("10.20.0.0/16", 8, 1)
```

Result:

```text
10.20.1.0/24
```

Explanation:

- 10.20.0.0/16 is the original VPC network.
- Eight additional network bits produce a /24 subnet.
- The final argument selects subnet number one.

The existing locals calculate all nine subnet CIDRs without requiring nine manually written CIDR declarations.

## Understanding Maps

An example generated map entry is:

```hcl
"us-east-1a" = {
  cidr = "10.20.1.0/24"
  az   = "us-east-1a"
}
```

The key is the Availability Zone.

The value is an object containing the subnet CIDR and Availability Zone.

A for expression constructs the map.

The for_each meta-argument uses the map to declare resource instances.

Neither operation is a Bash imperative loop.

---

# 10. Practical Task 5 — Create vpc.tf

## Objective

Declare one new custom Balerica VPC using Terraform.

## File Creation Commands

```bash
touch vpc.tf
code vpc.tf
```

## Final Configuration

```hcl
resource "aws_vpc" "balerica" {
  cidr_block           = local.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true
  instance_tenancy     = "default"

  tags = merge(local.common_tags, {
    Name = "${var.project_name}-vpc"
  })
}
```

## Configuration Explanation

| Instruction | Purpose |
|---|---|
| resource | Declares managed infrastructure |
| aws_vpc | Specifies the AWS VPC resource type |
| balerica | Supplies the internal Terraform resource name |
| cidr_block | Establishes the network address range |
| local.vpc_cidr | Retrieves the calculated VPC CIDR |
| enable_dns_support | Enables AWS-provided DNS resolution |
| enable_dns_hostnames | Enables applicable AWS DNS hostname assignment |
| instance_tenancy | Specifies the default hardware tenancy |
| merge | Combines common and resource-specific tags |
| Name | Supplies the descriptive AWS resource name |

## Resource Address

```text
aws_vpc.balerica
```

Future references retrieve the AWS-assigned VPC identifier through:

```hcl
aws_vpc.balerica.id
```

## Common Tags

| Tag | Intended Value |
|---|---|
| Project | balerica |
| Student | Configured student name |
| Environment | lab |
| ManagedBy | Terraform |
| Name | balerica-vpc |

Terraform does not automatically adopt an existing VPC simply because its Name tag matches.

## Default Tenancy

```hcl
instance_tenancy = "default"
```

This setting refers to hardware tenancy.

It does not mean Terraform will create or use the AWS default VPC.

The intended Balerica VPC is a custom, nondefault VPC.

## Verification Commands

```bash
ls -lh vpc.tf
cat vpc.tf
git status --short -- .
```

Supplemental Python verification parsed the HCL and checked the resource type, resource name, and number of resource blocks.

## Observed Results

```text
PASS - HCL syntax parsed
PASS - One resource block
PASS - AWS VPC resource type
PASS - Resource name is balerica

Resource address: aws_vpc.balerica
```

Result: PASSED.

The file was created and validated without deploying AWS infrastructure.

---

# 11. Practical Task 6 — Create subnets.tf

## Objective

Generate nine subnet instances from three reusable Terraform resource blocks.

## File Creation Commands

```bash
touch subnets.tf
code subnets.tf
```

## Final Configuration

```hcl
resource "aws_subnet" "public" {
  for_each = local.public_subnets

  vpc_id                  = aws_vpc.balerica.id
  cidr_block              = each.value.cidr
  availability_zone       = each.value.az
  map_public_ip_on_launch = true

  tags = merge(local.common_tags, {
    Name = "${var.project_name}-public-${substr(each.key, -1, 1)}"
    Tier = "public"
  })
}

resource "aws_subnet" "private1" {
  for_each = local.private1_subnets

  vpc_id                  = aws_vpc.balerica.id
  cidr_block              = each.value.cidr
  availability_zone       = each.value.az
  map_public_ip_on_launch = false

  tags = merge(local.common_tags, {
    Name = "${var.project_name}-private1-${substr(each.key, -1, 1)}"
    Tier = "private1"
  })
}

resource "aws_subnet" "private2" {
  for_each = local.private2_subnets

  vpc_id                  = aws_vpc.balerica.id
  cidr_block              = each.value.cidr
  availability_zone       = each.value.az
  map_public_ip_on_launch = false

  tags = merge(local.common_tags, {
    Name = "${var.project_name}-private2-${substr(each.key, -1, 1)}"
    Tier = "private2"
  })
}
```

## Understanding for_each

A reusable resource block functions like a manufacturing template.

The map supplies information about the individual resources that should be produced.

Terraform declares one resource instance per map entry.

Each subnet tier contains three map entries.

Therefore:

```text
3 subnet resource blocks × 3 map entries = 9 subnet instances
```

Including the VPC:

```text
1 VPC instance + 9 subnet instances = 10 managed resources
```

## Example: Public Subnet A

| Expression | Evaluated Meaning |
|---|---|
| for_each | local.public_subnets |
| each.key | us-east-1a |
| each.value.cidr | 10.20.1.0/24 |
| each.value.az | us-east-1a |
| substr(each.key, -1, 1) | a |
| Name tag | balerica-public-a |
| Public IP assignment | true |

The resulting Terraform address is:

```hcl
aws_subnet.public["us-east-1a"]
```

## Implicit Dependencies

Each subnet contains:

```hcl
vpc_id = aws_vpc.balerica.id
```

This reference ensures that Terraform identifies the correct managed VPC and recognizes the dependency between the VPC and subnet resources.

Terraform must create the VPC before creating the dependent subnets.

The nine subnets may be created concurrently after the VPC becomes available.

No explicit depends_on instruction or Bash sleep command is necessary for this relationship.

## Public and Private Settings

| Tier | Automatic Public IPv4 Assignment |
|---|---|
| Public | true |
| Private 1 | false |
| Private 2 | false |

Automatic public IPv4 assignment does not establish Internet connectivity.

Gate 11 introduces the Internet Gateway and appropriate public routing.

The private tiers are not automatically isolated from each other.

## Verification Commands

```bash
ls -lh subnets.tf
cat subnets.tf
git status --short -- .
```

Python HCL verification checked the three resource blocks, three tier names, and public-IP assignment settings.

## Observed Results

```text
PASS - HCL syntax parsed
PASS - Three subnet resource blocks
PASS - All three subnet tiers present
PASS - public public IP setting correct
PASS - private1 public IP setting correct
PASS - private2 public IP setting correct

VPC resource blocks: 1
Subnet resource blocks: 3
Expected subnet instances: 9
Expected total managed resources: 10
```

Result: PASSED.

---

# 12. Practical Task 7 — Create outputs.tf

## Objective

Expose selected infrastructure information without manually searching for resource identifiers.

## File Creation Commands

```bash
touch outputs.tf
code outputs.tf
```

## Final Configuration

```hcl
output "vpc_id" {
  description = "Terraform-managed Balerica VPC ID"
  value       = aws_vpc.balerica.id
}

output "vpc_cidr" {
  description = "Balerica VPC IPv4 CIDR"
  value       = aws_vpc.balerica.cidr_block
}

output "public_subnet_ids" {
  value = { for az, subnet in aws_subnet.public : az => subnet.id }
}

output "private1_subnet_ids" {
  value = { for az, subnet in aws_subnet.private1 : az => subnet.id }
}

output "private2_subnet_ids" {
  value = { for az, subnet in aws_subnet.private2 : az => subnet.id }
}
```

## Output Purposes

| Output | Purpose |
|---|---|
| vpc_id | Exposes the VPC identifier |
| vpc_cidr | Exposes the VPC network CIDR |
| public_subnet_ids | Maps public Availability Zones to subnet IDs |
| private1_subnet_ids | Maps Private 1 Availability Zones to subnet IDs |
| private2_subnet_ids | Maps Private 2 Availability Zones to subnet IDs |

## Middle-School Explanation

Outputs are like a directory of buildings and their addresses.

They help us locate infrastructure after it has been created.

Maps preserve the connection between a particular Availability Zone and the corresponding subnet identifier.

## Example Output Structure

The following is illustrative only:

```text
public_subnet_ids = {
  "us-east-1a" = "<Public A subnet ID>"
  "us-east-1b" = "<Public B subnet ID>"
  "us-east-1c" = "<Public C subnet ID>"
}
```

Actual AWS subnet IDs are not available until live deployment.

## Verification Commands

```bash
ls -lh outputs.tf
cat outputs.tf
git status --short -- .
```

Supplemental Python verification checked all five output declarations.

## Observed Results

```text
PASS - HCL syntax parsed
PASS - vpc_id
PASS - vpc_cidr
PASS - public_subnet_ids
PASS - private1_subnet_ids
PASS - private2_subnet_ids

Output declarations: 5
Expected VPC instances: 1
Expected subnet instances: 9
Expected managed resources: 10
Additional resources created by outputs: 0
```

Result: PASSED.

Outputs do not create additional AWS infrastructure.

These outputs should be preserved and supplemented by later gates.

---

# 13. Practical Task 8 — Terraform Formatting and Validation

## Objective

Verify that the complete Terraform configuration is correctly formatted and internally consistent.

## Executed Commands

```bash
terraform fmt

terraform fmt -check
echo "Formatting exit code: $?"

terraform validate
echo "Validation exit code: $?"

git diff --quiet 3a31074 -- locals.tf variables.tf

git check-ignore -v gate10.tfplan

git status --short -- .
```

## Observed Results

```text
Formatting exit code: 0

Success! The configuration is valid.

Validation exit code: 0

PASS - Gate 06 locals and variables remain unchanged
```

The saved plan protection check identified the existing Git ignore rule:

```text
*.tfplan
```

The project Git status showed:

```text
?? outputs.tf
?? subnets.tf
?? vpc.tf
```

## Results

| Verification | Result |
|---|---|
| Terraform formatting | PASS |
| Formatting exit code | 0 |
| Terraform validation | PASS |
| Validation exit code | 0 |
| Gate 06 locals unchanged | PASS |
| Gate 06 variables unchanged | PASS |
| Saved plan Git protection | PASS |

## Instructional Distinction

Formatting concerns the appearance and consistency of code.

Validation concerns the syntax, references, and internal consistency of the configuration.

Successful validation does not guarantee that AWS permissions are sufficient or that live resource creation will succeed.

---

# 14. Practical Task 9 — Preliminary Terraform Plan

## Objective

Review the proposed resource creation before executing any live deployment.

## Preliminary Planning Limitation

Theo's official instructions require a saved plan using the protected application S3 backend and approved deployment identity.

Because the approved deployment role was not established, a supplemental preliminary plan was generated using a separate local-backend configuration.

This preliminary plan does not replace the required application-backend plan.

It used the actual AWS provider for planning rather than a mocked provider.

No application infrastructure was deployed.

## Executed Preliminary Planning Commands

```bash
(
    set -e
    umask 077

    PREVIEW=".bootstrap-venv/gate10-preview"

    mkdir "$PREVIEW"

    cp versions.tf provider.tf variables.tf locals.tf \
       vpc.tf subnets.tf outputs.tf terraform.tfvars \
       .terraform.lock.hcl "$PREVIEW/"

    terraform -chdir="$PREVIEW" init \
      -backend=false \
      -input=false \
      -lockfile=readonly

    terraform -chdir="$PREVIEW" plan \
      -refresh=false \
      -input=false \
      -no-color \
      -out=gate10-local-preview.tfplan
)
```

The existing application backend files were deliberately excluded from the preview directory.

The preview configuration and saved plan remained inside an ignored private working directory.

The private variable file was not committed.

## Observed Initialization Result

```text
Reusing version 6.75.0 of hashicorp/aws
Installing hashicorp/aws v6.75.0
Installed hashicorp/aws v6.75.0 (signed by HashiCorp)

Terraform has been successfully initialized!
```

## Actual Preliminary Plan Summary

```text
Plan: 10 to add, 0 to change, 0 to destroy.
```

## Planned Resource Addresses

```text
aws_vpc.balerica

aws_subnet.public["us-east-1a"]
aws_subnet.public["us-east-1b"]
aws_subnet.public["us-east-1c"]

aws_subnet.private1["us-east-1a"]
aws_subnet.private1["us-east-1b"]
aws_subnet.private1["us-east-1c"]

aws_subnet.private2["us-east-1a"]
aws_subnet.private2["us-east-1b"]
aws_subnet.private2["us-east-1c"]
```

## Preliminary Plan Review

| Verification | Result |
|---|---|
| VPC resource count | 1 |
| Subnet resource count | 9 |
| Total resources to add | 10 |
| Resources to change | 0 |
| Resources to destroy | 0 |
| VPC CIDR | PASS |
| All nine subnet CIDRs | PASS |
| Availability Zone assignments | PASS |
| Public IPv4 settings | PASS |
| DNS support | PASS |
| DNS hostnames | PASS |
| Common and resource-specific tags | PASS |
| Five output declarations | PASS |
| Unexpected resource types | None |

The preliminary plan matched the intended Gate 10 deployment scope.

## Computed Values

AWS-assigned identifiers appeared as:

```text
(known after apply)
```

This is expected because the VPC and subnet identifiers are assigned during resource creation.

## Saved Preview Plan

```text
.bootstrap-venv/gate10-preview/gate10-local-preview.tfplan
```

This isolated saved plan must not be applied.

Applying it would use the wrong backend for the official application deployment.

## Official Remote Plan Procedure — Pending

The following commands are required for the official application plan after the approved deployment identity and prerequisites have been established:

```bash
terraform plan -lock-timeout=30s -out=gate10.tfplan

terraform show gate10.tfplan
```

The required review includes:

1. Confirming the correct AWS account and approved deployment identity.
2. Confirming the application S3 backend.
3. Confirming the default Terraform workspace.
4. Reviewing the exact resource addresses.
5. Reviewing all CIDRs.
6. Reviewing Availability Zone assignments.
7. Reviewing resource tags.
8. Reviewing automatic public IPv4 assignment.
9. Confirming that only the intended ten resources will be added.
10. Investigating any unexpected modifications or deletions.

Official application-backend plan status: PENDING.

---

# 15. Practical Task 10 — Simulated Infrastructure Deployment

## Objective

Use Terraform's mocked provider testing capability to verify configuration behavior without creating real AWS infrastructure.

## Deployment Identity Inspection

AWS identity inspection reported:

```text
Identity type: IAM user
```

The Terraform workspace was:

```text
default
```

The saved plan remained protected by:

```text
*.tfplan
```

The dedicated approved deployment role was not established.

The following mocked deployment was therefore conducted as a supplemental learning exercise.

## Understanding Provider Mocking

A mocked provider functions like a flight simulator.

It allows the student to test how infrastructure configuration behaves without creating real cloud resources.

Mocking does not establish:

- Actual AWS deployment permissions.
- Successful creation of live VPC resources.
- Actual AWS-assigned resource identifiers.
- Live S3 state writes.
- Live state locking.
- Actual AWS networking behavior.
- Live infrastructure convergence.

## Supplemental Terraform Test Configuration

The following test was created inside the isolated preview directory:

```hcl
mock_provider "aws" {
  mock_resource "aws_vpc" {
    defaults = {
      id = "vpc-00000000000000000"
    }
  }
}

run "verify_balerica_network" {
  command = apply

  providers = {
    aws = aws
  }

  assert {
    condition = aws_vpc.balerica.cidr_block == "10.20.0.0/16"
    error_message = "Incorrect VPC CIDR."
  }

  assert {
    condition = (
      aws_vpc.balerica.enable_dns_support &&
      aws_vpc.balerica.enable_dns_hostnames
    )
    error_message = "DNS settings are incorrect."
  }

  assert {
    condition = (
      length(aws_subnet.public) == 3 &&
      length(aws_subnet.private1) == 3 &&
      length(aws_subnet.private2) == 3
    )
    error_message = "Incorrect subnet count."
  }

  assert {
    condition = alltrue([
      for subnet in aws_subnet.public :
      subnet.map_public_ip_on_launch
    ])
    error_message = "Incorrect public subnet settings."
  }

  assert {
    condition = alltrue(concat(
      [for subnet in aws_subnet.private1 :
        !subnet.map_public_ip_on_launch],
      [for subnet in aws_subnet.private2 :
        !subnet.map_public_ip_on_launch]
    ))
    error_message = "Incorrect private subnet settings."
  }

  assert {
    condition = (
      length(output.public_subnet_ids) == 3 &&
      length(output.private1_subnet_ids) == 3 &&
      length(output.private2_subnet_ids) == 3
    )
    error_message = "Incorrect subnet output maps."
  }
}
```

The VPC ID in the test is fictional.

## Executed Test Command

```bash
terraform -chdir=".bootstrap-venv/gate10-preview" test \
  -filter=gate10_mock.tftest.hcl \
  -no-color
```

## Actual Terminal Result

```text
=== ISOLATED MOCK DEPLOYMENT ===

gate10_mock.tftest.hcl... in progress
  run "verify_balerica_network"... pass
gate10_mock.tftest.hcl... tearing down
gate10_mock.tftest.hcl... pass

Success! 1 passed, 0 failed.
```

## Assertion Results

| Assertion | Expected Condition | Result |
|---|---|---|
| VPC CIDR | 10.20.0.0/16 | PASS |
| DNS settings | Both enabled | PASS |
| Subnet counts | Three per tier | PASS |
| Public IP settings | All three true | PASS |
| Private IP settings | All six false | PASS |
| Output maps | Three entries per tier | PASS |

Total test runs: 1

Successful test runs: 1

Failed test runs: 0

Successful assertions: 6/6

Mock deployment assertion success: 100%

Actual Gate 10 AWS resources deployed: 0

The supplemental test file remains in the ignored preview directory. Its configuration is reproduced in this document for reference.

## Official Live Apply Procedure — Pending

Theo's official deployment procedure is:

```bash
terraform apply -lock-timeout=30s gate10.tfplan
```

This command applies the approved saved plan.

A saved-plan apply does not provide an additional interactive approval prompt.

The command must only be executed after the required deployment prerequisites and instructor approval have been established.

Do not use:

```text
-auto-approve
-lock=false
```

If the configuration, backend, credentials, or deployment scope changes, generate and review a new plan.

Official live deployment status: PENDING.

---

# 16. Practical Task 11 — Independent Infrastructure Verification

## Objective

Learn to compare Terraform's infrastructure records against AWS's independently reported infrastructure.

## Middle-School Explanation

A construction company's report is not sufficient by itself to prove that a neighborhood has been completed.

An independent inspection should confirm that the buildings actually exist and match the original instructions.

Terraform and AWS verification operate similarly.

## Executed Post-Test Backend Verification

The application backend was inspected using a sanitized Python script.

```python
import hcl2
import json
import subprocess

with open("backend.hcl") as f:
    backend = hcl2.load(f)

key = backend["key"]

result = json.loads(
    subprocess.check_output([
        "aws", "s3api", "list-object-versions",
        "--bucket", backend["bucket"],
        "--prefix", key,
        "--region", backend["region"],
        "--expected-bucket-owner",
        backend["allowed_account_ids"][0],
        "--output", "json",
        "--no-cli-pager"
    ], text=True)
)

versions = result.get("Versions", [])
markers = result.get("DeleteMarkers", [])

checks = {
    "Application state versions":
        sum(v["Key"] == key for v in versions),

    "Application state delete markers":
        sum(v["Key"] == key for v in markers),

    "Application lock versions":
        sum(v["Key"] == key + ".tflock" for v in versions),

    "Application lock delete markers":
        sum(v["Key"] == key + ".tflock" for v in markers)
}

for name, count in checks.items():
    print(f"{name}: {count}")

if any(checks.values()):
    raise SystemExit("STOP - Unexpected backend history")

print("PASS - Application backend remains untouched")
```

## Actual Post-Test Results

```text
=== POST-TEST BACKEND VERIFICATION ===

Application state versions: 0
Application state delete markers: 0
Application lock versions: 0
Application lock delete markers: 0

PASS - Application backend remains untouched
```

## Backend Preservation Results

| Check | Observed Count | Result |
|---|---:|---|
| State versions | 0 | PASS |
| State delete markers | 0 | PASS |
| Lock versions | 0 | PASS |
| Lock delete markers | 0 | PASS |

Result: 4/4 backend preservation checks passed.

The isolated testing left no visible application state or lock object history.

## Required Live Terraform Verification — Pending

After live deployment:

```bash
terraform state list

terraform output

terraform output -raw vpc_id
```

Expected managed resource count: 10.

Resource identifiers should be inspected locally rather than published unnecessarily.

## Required Live AWS Verification — Pending

Use the Terraform-managed VPC identifier rather than a Name tag.

```bash
VPC_ID=$(terraform output -raw vpc_id | tr -d '\r')

[[ "$VPC_ID" =~ ^vpc-[0-9a-f]+$ ]] || exit 1
```

Inspect the VPC:

```bash
aws ec2 describe-vpcs \
  --region us-east-1 \
  --vpc-ids "$VPC_ID" \
  --query 'Vpcs[].[VpcId,CidrBlock,IsDefault,State]' \
  --output table
```

Inspect the subnets:

```bash
aws ec2 describe-subnets \
  --region us-east-1 \
  --filters "Name=vpc-id,Values=$VPC_ID" \
  --query 'Subnets[].[SubnetId,CidrBlock,AvailabilityZone,MapPublicIpOnLaunch,State]' \
  --output table
```

Inspect DNS support:

```bash
aws ec2 describe-vpc-attribute \
  --region us-east-1 \
  --vpc-id "$VPC_ID" \
  --attribute enableDnsSupport
```

Inspect DNS hostnames:

```bash
aws ec2 describe-vpc-attribute \
  --region us-east-1 \
  --vpc-id "$VPC_ID" \
  --attribute enableDnsHostnames
```

Inspect route tables:

```bash
aws ec2 describe-route-tables \
  --region us-east-1 \
  --filters "Name=vpc-id,Values=$VPC_ID" \
  --query 'RouteTables[].Routes' \
  --output json
```

Inspect Internet Gateway attachments:

```bash
aws ec2 describe-internet-gateways \
  --region us-east-1 \
  --filters "Name=attachment.vpc-id,Values=$VPC_ID" \
  --query 'length(InternetGateways)' \
  --output json
```

Inspect EC2 instances:

```bash
aws ec2 describe-instances \
  --region us-east-1 \
  --filters "Name=vpc-id,Values=$VPC_ID" \
  --query 'Reservations[].Instances[].State.Name' \
  --output json
```

These live AWS verification commands are documented procedures, not executed Gate 10 evidence.

## Expected Independent Verification Results

| Verification | Expected Result | Current Status |
|---|---|---|
| Terraform state addresses | 10 | Pending |
| Custom VPC | 1 | Pending |
| VPC IsDefault | false | Pending |
| VPC state | available | Pending |
| Subnets | 9 | Pending |
| Subnet state | available | Pending |
| Correct CIDRs | 9 | Pending |
| Subnets per configured AZ | 3 | Pending |
| Automatic public IPv4 enabled | 3 | Pending |
| Automatic public IPv4 disabled | 6 | Pending |
| DNS support | true | Pending |
| DNS hostnames | true | Pending |
| Main route table | Local routing only | Pending |
| Attached Internet Gateway | None | Pending |
| EC2 instances | None | Pending |

## AWS Console Verification Procedure

After live deployment:

1. Open the AWS Management Console.
2. Select the us-east-1 region.
3. Open the VPC service.
4. Select Your VPCs.
5. Locate the Terraform-managed VPC by its verified identifier.
6. Select the VPC.
7. Open the Resource map.
8. Verify the nine subnets.
9. Inspect the subnet inventory.
10. Inspect the route tables.
11. Capture the required sanitized resource-map screenshot.

Resource-map screenshot status: PENDING.

No simulated or illustrative diagram is presented as an authentic AWS Console screenshot.

---

# 17. Practical Task 12 — Remote State and Convergence

## Objective

Understand how to verify remote Terraform state and determine whether infrastructure has converged with its intended configuration.

## Convergence

Convergence describes the condition in which Terraform proposes no additional infrastructure changes because the managed infrastructure is consistent with the desired configuration at the time of inspection.

## Middle-School Explanation

A construction company builds nine houses according to a set of instructions.

When the company reviews those instructions again, it recognizes that the houses already exist and that no additional construction is necessary.

Terraform should similarly recognize completed infrastructure rather than unnecessarily recreating it.

## Initial Plan Versus Convergence Plan

| Plan | Add | Change | Destroy |
|---|---:|---:|---:|
| Actual preliminary plan | 10 | 0 | 0 |
| Expected live convergence plan | 0 | 0 | 0 |

The second row represents an expected result, not an observed live convergence result.

## Remote State Metadata Procedure — Pending

After live deployment, set the shell variable to the verified application backend bucket name.

```bash
read -r -p 'Verified backend bucket: ' STATE_BUCKET
```

Then inspect the object metadata:

```bash
aws s3api head-object \
  --bucket "$STATE_BUCKET" \
  --key module1/lab4a/terraform.tfstate \
  --region us-east-1 \
  --query '{Version:VersionId,Encryption:ServerSideEncryption,Modified:LastModified}'
```

The expected metadata includes:

- Object version identifier.
- Server-side encryption method.
- Last modification time.

This procedure inspects metadata rather than downloading raw Terraform state.

## Supplemental Command Error

The instructional head-object example was attempted before live deployment and before the STATE_BUCKET shell variable had been assigned.

Observed error:

```text
Invalid bucket name ""
```

The AWS CLI rejected the empty bucket name during parameter validation.

Cause:

The shell variable was unassigned.

Resolution:

No backend modification was necessary.

The existing application-key history inspection had already established that no application state object or lock history was visible.

The command did not modify AWS infrastructure.

The correct future procedure is to initialize STATE_BUCKET with the verified bucket name after deployment prerequisites are satisfied.

Remote state metadata verification remains pending.

## Live Convergence Procedure — Pending

```bash
terraform plan -lock-timeout=30s -detailed-exitcode
```

Immediately record the exit code:

```bash
echo "Convergence plan exit code: $?"
```

## Detailed Exit Codes

| Exit Code | Meaning | Response |
|---|---|---|
| 0 | Successful plan with no changes | Document convergence |
| 1 | Planning error | Investigate the error |
| 2 | Successful plan proposing changes | Review proposed changes |

Exit code 2 is not necessarily a failure.

It indicates that Terraform successfully generated a plan containing changes.

An unexpected change must be reviewed rather than automatically applied.

## Expected Convergence Message

```text
No changes. Your infrastructure matches the configuration.
```

This message has not yet been observed against the live application infrastructure.

## Infrastructure Drift

Drift occurs when managed infrastructure differs from its intended configuration.

For example, an employee might manually disable automatic public IPv4 assignment on Public Subnet A.

Terraform's configuration still expects:

```hcl
map_public_ip_on_launch = true
```

A subsequent plan may detect the discrepancy and propose a correction.

A zero-change plan does not establish that infrastructure will remain unchanged forever.

## Remote Lock Behavior

The current lock object is normally absent after an operation completes.

Historical lock versions and delete markers may remain in a versioned S3 bucket.

These historical records must not be deleted to conceal operational activity.

## Task Status

- Convergence instructional material: Completed.
- Remote state metadata inspection: Pending.
- Live zero-change plan: Pending.
- Actual convergence exit code: Not observed.

---

# 18. Written Assessment — Official Gate 10 Questions

The following twelve questions correspond to Section 16 of Theo's official Gate 10 instructions.

Each entry includes the student's original response, the corrected or reinforced answer, an instructional explanation, an example, operational considerations, and relevant vocabulary.

---

## Question 1

### Why do we have four resource blocks but ten resource instances?

### Original Student Answer

Four resource blocks produce ten resources because one block creates the VPC while three subnet blocks each use a map with three entries to create nine subnets. You don't need as many resource blocks because they manufacture resource instances.

### Correct Answer

One VPC resource block produces one VPC instance.

Three subnet resource blocks each use a map containing three entries.

Each subnet block therefore produces three subnet instances.

The total is one VPC and nine subnets, producing ten managed resource instances.

### Middle-School Explanation

Four manufacturing templates can produce ten objects.

One template produces a large container, while three other templates each produce three smaller containers.

Resource blocks describe how infrastructure should be created.

Resource instances represent the individual infrastructure components generated from those declarations.

### Example

```text
VPC block:       1 instance
Public block:    3 instances
Private 1 block: 3 instances
Private 2 block: 3 instances

Total:          10 instances
```

### Operational Procedure

1. Declare one VPC resource block.
2. Declare three subnet resource blocks.
3. Supply each subnet block with its corresponding three-entry map.
4. Use for_each to generate one instance per entry.
5. Review the Terraform plan.
6. Verify that exactly ten managed resources are proposed.

### Vocabulary

- Resource block: A declaration describing infrastructure.
- Resource instance: An individual managed infrastructure component.
- Map: A collection of associated keys and values.
- for_each: Declares one resource instance per collection entry.

### Assessment

Score: 1/1

Result: CORRECT

---

## Question 2

### What is each.key?

### Original Student Answer

The current map entry's key.

### Correct Answer

each.key is the key of the current map entry.

In the Balerica subnet configuration, it is the Availability Zone name, such as us-east-1a.

### Middle-School Explanation

A dictionary contains words and their definitions.

The word is the identifying key.

The definition is the information associated with that key.

Terraform subnet maps use Availability Zones as their identifying keys.

### Example

```hcl
"us-east-1a" = {
  cidr = "10.20.1.0/24"
  az   = "us-east-1a"
}
```

In this example:

```text
each.key = "us-east-1a"
```

### Operational Procedure

Use each.key within a resource block that uses for_each.

The Balerica configuration also uses:

```hcl
substr(each.key, -1, 1)
```

This retrieves the final character of the Availability Zone name.

For us-east-1a, the result is a.

### Vocabulary

- Key: An identifying label associated with information.
- Value: Information associated with a key.
- each.key: The current map entry's key.
- substr: A function that extracts part of a text string.

### Assessment

Score: 1/1

Result: CORRECT

Instructional refinement: Identify the Availability Zone explicitly when explaining this particular project.

---

## Question 3

### What is each.value.cidr?

### Original Student Answer

It's the calculated subnet CIDR associated with the current Availability Zone map entry.

### Correct Answer

each.value.cidr retrieves the calculated subnet CIDR stored in the value object of the current Availability Zone map entry.

### Middle-School Explanation

A map key identifies an entry.

The value contains information about that entry.

Terraform retrieves the CIDR field when it needs the subnet's network address.

### Example

```hcl
cidr_block = each.value.cidr
```

For Private 2 Subnet B:

```text
each.key        = us-east-1b
each.value.cidr = 10.20.22.0/24
each.value.az   = us-east-1b
```

### Operational Procedure

1. Calculate subnet CIDRs in locals.tf.
2. Construct maps containing the CIDR and Availability Zone.
3. Use for_each to process each map.
4. Assign each.value.cidr to the subnet cidr_block attribute.
5. Review the calculated CIDRs in the Terraform plan.

### Vocabulary

- CIDR: A notation identifying network address boundaries.
- Attribute: A particular piece of information about an object.
- each.value: Information associated with the current map entry.
- cidrsubnet: A Terraform function for calculating smaller networks.

### Assessment

Score: 1/1

Result: CORRECT

---

## Question 4

### Why do we reference the VPC instead of hardcoding its ID?

### Original Student Answer

This accomplishes two things:

- Identifies the correct Terraform-managed VPC.
- Establishes a dependency requiring that VPC to be created before the subnets.

### Correct Answer

Referencing the VPC identifier ensures that the subnets belong to the correct Terraform-managed VPC.

It also establishes an implicit dependency so Terraform creates the VPC before creating its dependent subnets.

### Middle-School Explanation

A construction crew cannot know the official identification number of a new neighborhood before it has been created.

Rather than guessing the number, the crew obtains it after the neighborhood exists.

Terraform uses a resource reference to accomplish the same objective.

### Example

```hcl
vpc_id = aws_vpc.balerica.id
```

The reference retrieves the identifier of the Terraform-managed VPC.

An unrelated VPC with a matching Name tag is not automatically adopted.

### Operational Procedure

1. Declare the VPC.
2. Reference the VPC's id attribute in every subnet block.
3. Allow Terraform to recognize the dependency.
4. Do not hardcode an unrelated or previously created VPC identifier.
5. Review the plan before deployment.

### Vocabulary

- Hardcoding: Manually entering a fixed value into code.
- Reference: An expression retrieving information from another component.
- Dependency: A component that another component relies upon.
- Implicit dependency: A dependency automatically recognized by Terraform.

### Assessment

Score: 1/1

Result: CORRECT

---

## Question 5

### Does default tenancy mean we are using the AWS default VPC?

### Original Student Answer

No. Default tenancy refers to hardware tenancy and does not mean that Terraform is creating or using the AWS default VPC.

### Correct Answer

No.

Default tenancy specifies the default hardware tenancy arrangement for instances.

It does not mean the VPC is the AWS default VPC.

### Middle-School Explanation

Sharing computing hardware is different from sharing a network.

AWS uses separate settings to determine how hardware is allocated and which virtual network contains resources.

### Example

```hcl
instance_tenancy = "default"
```

This setting concerns hardware tenancy.

The resource declaration:

```hcl
resource "aws_vpc" "balerica"
```

describes a custom VPC.

### Operational Procedure

1. Declare the custom aws_vpc resource.
2. Configure instance_tenancy as default.
3. Deploy only the authorized plan.
4. Independently inspect the resulting VPC.
5. Verify that IsDefault is false.

### Vocabulary

- Tenancy: The arrangement through which computing hardware is shared or dedicated.
- Default VPC: A standard network AWS provides for an account and region.
- Nondefault VPC: A separately created custom VPC.
- Shared hardware: Physical computing resources shared under AWS isolation controls.

### Assessment

Score: 1/1

Result: CORRECT

---

## Question 6

### Is Public Subnet A Internet-ready after Gate 10?

### Original Student Answer

Automatic public IPv4 assignment does not automatically provide internet connectivity.

### Corrected Complete Answer

No.

Public Subnet A is not Internet-ready after Gate 10 because automatic public IPv4 assignment alone does not establish Internet connectivity.

An Internet Gateway and appropriate public route-table routing must be configured.

These networking components are introduced during Gate 11.

### Middle-School Explanation

A house may have a street address without having a road connecting it to the rest of the city.

An address identifies the house, but a road is required to reach it.

A public IPv4 address identifies an instance on the public Internet, while an Internet Gateway and appropriate routing provide a network path.

Applicable security settings also affect whether communication is permitted.

### Example

```hcl
map_public_ip_on_launch = true
```

This setting enables automatic public IPv4 assignment for applicable instances launched into the subnet.

It does not create an Internet Gateway.

It does not establish an Internet route.

### Operational Procedure

During Gate 10:

1. Configure the intended public subnet setting.
2. Preserve the prescribed deployment scope.
3. Do not create the Internet Gateway prematurely.

During Gate 11:

1. Declare the Internet Gateway.
2. Attach it to the correct managed VPC.
3. Configure the required public routing.
4. Associate the appropriate route table with the intended public subnets.
5. Review and verify the authorized configuration.

### Vocabulary

- Internet Gateway: An AWS component connecting a VPC to the Internet.
- Route table: Rules determining where network traffic should go.
- Public subnet: A subnet whose route table provides a direct route to an Internet Gateway.
- Public IPv4 address: An IPv4 address that can be routed on the public Internet.
- Local route: A route supporting communication within a VPC.

### Assessment

Score: 0.5/1

Result: PARTIALLY CORRECT

The original statement was technically accurate but did not explicitly answer no or identify the missing Internet Gateway and routing.

The complete corrected answer is recorded above.

---

## Question 7

### How many assignable IP addresses are available in an AWS /24 subnet?

### Original Student Answer

256. AWS reserves five, leaving 251 assignable addresses.

### Correct Answer

251 assignable IPv4 addresses.

A /24 subnet contains 256 total IPv4 addresses.

AWS reserves five addresses, leaving 251 assignable addresses.

### Middle-School Explanation

Imagine an apartment building containing 256 apartments.

Five apartments are reserved for building operations.

Only 251 apartments are available for residents.

### Calculation

```text
32 - 24 = 8 host bits

2^8 = 256 total addresses

256 - 5 = 251 assignable addresses
```

### Example

Public Subnet A:

```text
10.20.1.0/24
```

| Address | Purpose |
|---|---|
| 10.20.1.0 | Network address |
| 10.20.1.1 | VPC router |
| 10.20.1.2 | AWS-reserved DNS address |
| 10.20.1.3 | Reserved for future use |
| 10.20.1.4–10.20.1.254 | Assignable range |
| 10.20.1.255 | Reserved final address |

### Operational Procedure

1. Subtract the CIDR prefix length from 32.
2. Raise two to the resulting number of host bits.
3. Subtract the five AWS-reserved addresses.
4. Distinguish total address capacity from assignable capacity.

### Vocabulary

- IPv4: A network addressing system using 32 bits.
- Host bits: Bits available to identify addresses within a network.
- Prefix length: The number of network-identifying bits.
- Reserved address: An address unavailable for ordinary resource assignment.
- Assignable address: An address available for assignment to an appropriate resource.

### Assessment

Score: 1/1

Result: CORRECT

Instructional refinement: State 251 first when asked specifically for assignable addresses.

---

## Question 8

### Why use maps and for_each instead of nine separate subnet resource blocks?

### Original Student Answer

Maps and for_each reduce unnecessary code duplication while preserving meaningful, keyed resource identities.

### Correct Answer

Maps and for_each reduce code duplication, improve maintainability, and preserve meaningful keyed resource identities.

### Middle-School Explanation

Writing nine nearly identical letters by hand is inefficient.

A reusable letter template can produce multiple letters using different names and addresses.

Terraform uses resource templates and maps similarly.

### Example

```hcl
resource "aws_subnet" "public" {
  for_each = local.public_subnets

  vpc_id            = aws_vpc.balerica.id
  cidr_block        = each.value.cidr
  availability_zone = each.value.az
}
```

This abbreviated instructional example illustrates how one resource block generates three subnet instances.

The complete application resource block also includes the prescribed public-IP setting and tags.

### Operational Procedure

1. Create a map for each subnet tier.
2. Assign meaningful Availability Zone keys.
3. Use for_each in each subnet resource block.
4. Retrieve the appropriate map values.
5. Review the expanded resource addresses and CIDRs.
6. Preserve meaningful resource identity.

### Vocabulary

- Code duplication: Repeating substantially identical instructions.
- Maintainability: How easily code can be understood and modified.
- Reusability: Using the same instructions for multiple purposes.
- Keyed identity: Identifying a resource through a meaningful key.
- Dynamic creation: Generating resource instances from supplied information.

### Assessment

Score: 1/1

Result: CORRECT

---

## Question 9

### What can happen when an Availability Zone key changes after deployment?

### Original Student Answer

Changing the key can make Terraform interpret the original instance as removed and the new instance as a different resource that must be created.

### Correct Answer

Changing an Availability Zone key changes the Terraform resource address and can cause Terraform to propose deleting the original instance and creating a new instance.

### Middle-School Explanation

Imagine that a school identifies a student's locker by its unique label.

Changing the label without maintaining the association may cause the school to treat it as a different locker.

Terraform similarly identifies for_each instances through their map keys.

### Example

Original address:

```hcl
aws_subnet.public["us-east-1a"]
```

Changed address:

```hcl
aws_subnet.public["us-east-1d"]
```

Terraform may propose removing the original instance and creating the new instance.

Changing a subnet's actual Availability Zone or CIDR can also require replacement.

### Operational Procedure

1. Preserve the existing Availability Zone keys.
2. Preserve their positional alignment with subnet numbers.
3. If a key must change, generate a new plan.
4. Inspect the proposed resource actions.
5. Stop if unexpected deletion or replacement appears.
6. Obtain an approved migration or corrective plan.

Never casually change keys or delete state to conceal the resulting resource changes.

### Vocabulary

- Resource identity: Terraform's identification of a particular resource.
- Resource address: A reference identifying a managed resource instance.
- Replacement: Removing an existing resource and creating another.
- Positional alignment: Keeping related values matched by list position.
- Migration: A controlled transition from one configuration or system to another.

### Assessment

Score: 1/1

Result: CORRECT

---

## Question 10

### Why do we use output maps for our subnet IDs?

### Original Student Answer

Terraform output maps preserve the relationship between Availability Zones and subnet IDs.

### Correct Answer

Output maps preserve the association between each Availability Zone and its corresponding AWS subnet identifier.

### Middle-School Explanation

A list of house identification numbers is less useful when the neighborhoods containing those houses are unknown.

A map preserves which house belongs to which neighborhood.

Terraform output maps preserve the same type of association.

### Example

```hcl
output "public_subnet_ids" {
  value = {
    for az, subnet in aws_subnet.public : az => subnet.id
  }
}
```

The Availability Zone becomes the key.

The subnet identifier becomes the value.

### Operational Procedure

1. Create an output block.
2. Use a for expression to examine the subnet collection.
3. Assign the Availability Zone as the map key.
4. Assign the subnet id as the map value.
5. Retrieve the output after live deployment.
6. Preserve the output definitions for later gates.

These outputs support later routing configuration and EC2 placement.

### Vocabulary

- Output: Information exposed by Terraform.
- Output map: A collection associating keys with output values.
- Subnet ID: An AWS-assigned identifier for a subnet.
- Association: A relationship between two pieces of information.
- For expression: An expression that transforms a collection.

### Assessment

Score: 1/1

Result: CORRECT

---

## Question 11

### What does a zero-change Terraform plan demonstrate?

### Original Student Answer

A zero-change plan demonstrates that Terraform proposes no changes at the time of that particular observation. It does not guarantee that future infrastructure drift will never occur.

### Correct Answer

A zero-change plan demonstrates that Terraform proposes no changes at the time of inspection.

It does not establish the permanent absence of infrastructure drift.

### Middle-School Explanation

After a construction company finishes a neighborhood, reviewing the instructions may reveal that no additional construction is required.

However, someone could modify one of the buildings later.

Terraform similarly evaluates the infrastructure at the time a plan is generated.

### Example

Initial preliminary plan:

```text
Plan: 10 to add, 0 to change, 0 to destroy.
```

Expected post-deployment convergence result:

```text
No changes. Your infrastructure matches the configuration.
```

The live convergence result remains pending.

### Operational Procedure

After the authorized infrastructure deployment:

```bash
terraform plan -lock-timeout=30s -detailed-exitcode
echo "Plan exit code: $?"
```

Interpret the exit code:

- 0: Successful plan with no proposed changes.
- 1: Planning error.
- 2: Successful plan proposing changes.

Investigate unexpected changes instead of automatically applying them.

### Vocabulary

- Convergence: Infrastructure reaching its intended configuration.
- Drift: A difference between actual infrastructure and its desired configuration.
- Idempotency: Repeating an operation without unnecessarily duplicating its effects.
- Exit code: A number describing an operation's result.
- Zero-change plan: A successful plan proposing no infrastructure changes.

### Assessment

Score: 1/1

Result: CORRECT

---

## Question 12

### What should you do if a Terraform apply partially fails?

### Original Student Answer

Required operational procedure:

1. Stop further deployment operations.
2. Preserve the existing Terraform state.
3. Review the error message.
4. Inspect the resources recorded in Terraform state.
5. Independently inspect the actual AWS infrastructure.
6. Identify the cause of the partial failure.
7. Prepare and review an approved corrective plan.
8. Verify the corrected infrastructure before resuming normal operations.

### Correct Answer

Stop the deployment, preserve Terraform state, inspect the partial deployment, independently verify actual AWS infrastructure, identify the cause of failure, and obtain an approved corrective plan before continuing.

### Middle-School Explanation

A construction company may finish five houses before encountering equipment problems that prevent completion of the remaining houses.

The five completed houses do not automatically disappear.

Terraform can similarly create some resources before encountering an error.

A failed apply is not necessarily an all-or-nothing transaction.

### Example

Suppose Terraform creates:

```text
1 VPC
5 subnets
```

It then encounters an error before creating the final four subnets.

Six resources may already exist.

Deleting state does not automatically delete those six resources.

It can instead cause Terraform to lose track of existing infrastructure.

### Required Operational Procedure

1. Stop further deployment operations.
2. Preserve the existing authoritative state.
3. Record and inspect the error.
4. Review the resource addresses recorded in state.
5. Independently inspect the corresponding AWS resources.
6. Determine whether state and AWS disagree.
7. Identify the cause of the failure.
8. Prepare and review an approved corrective plan.
9. Execute only the authorized corrective operation.
10. Verify the corrected infrastructure.
11. Confirm appropriate remote state and convergence.
12. Document the incident and resolution.

### Prohibited Responses

- Deleting Terraform state to start over.
- Deleting historical state versions to conceal activity.
- Disabling state locking.
- Granting unnecessary administrative permissions.
- Manually creating resources merely to conceal a deployment failure.
- Blindly rerunning a failed deployment.
- Deleting unrelated infrastructure.

### Vocabulary

- Partial failure: An operation in which some tasks succeed and others fail.
- State preservation: Protecting Terraform's existing infrastructure records.
- Corrective plan: Proposed changes intended to resolve an identified problem.
- Reconciliation: Comparing actual infrastructure with its recorded and intended condition.
- Transaction: Operations treated as a single all-or-nothing action.
- Rollback: Reversing previously completed changes.

### Assessment

Score: 1/1

Result: CORRECT

The original answer correctly identified all eight operational steps taught during the instructional exercise.

---

# 19. Written Assessment Results

| Question | Subject | Score |
|---|---|---:|
| 1 | Resource blocks versus instances | 1/1 |
| 2 | each.key | 1/1 |
| 3 | each.value.cidr | 1/1 |
| 4 | VPC references and dependencies | 1/1 |
| 5 | Default tenancy | 1/1 |
| 6 | Public subnet Internet readiness | 0.5/1 |
| 7 | Assignable IPv4 addresses | 1/1 |
| 8 | Maps and for_each | 1/1 |
| 9 | Changing Availability Zone keys | 1/1 |
| 10 | Output maps | 1/1 |
| 11 | Zero-change plans | 1/1 |
| 12 | Partial deployment failures | 1/1 |
| Total | | 11.5/12 |

## Final Instructional Grade

```text
11.5 ÷ 12 × 100 = 95.83%
```

- Fully correct answers: 11
- Partially correct answers: 1
- Incorrect answers: 0
- Final score: 11.5/12
- Percentage: 95.83%
- Instructional letter grade: A
- Assessment result: PASSED

## Assessment Correction

Question 6 received a deduction of 0.5 points.

The student's response correctly stated that automatic public IPv4 assignment does not establish Internet connectivity.

The complete answer must explicitly state that Public Subnet A is not Internet-ready and that Gate 11 must introduce the Internet Gateway and appropriate routing.

Question 7 received full credit because the student correctly calculated 251 assignable addresses, despite initially stating the total capacity of 256.

The corrected answers are included in this document for future study.

---

# 20. Troubleshooting Reference

| Symptom | Required Response |
|---|---|
| Invalid index | Check subnet list lengths and positional alignment |
| Invalid for_each | Confirm map keys are known before apply |
| InvalidSubnet.Conflict | Inspect CIDR overlap in the exact VPC and examine partial deployment |
| InvalidParameterValue for AZ | Confirm account-specific Availability Zone availability |
| VPC quota exceeded | Request an approved quota or cleanup review |
| AccessDenied | Identify the denied action, identity, and applicable policy |
| State lock error | Wait or follow the Gate 09 incident procedure |
| Unexpected resource replacement | Stop and inspect CIDR, AZ, and resource address changes |
| Unexpected state empty | Stop, verify the backend, and escalate |
| Invalid bucket name | Confirm the bucket shell variable was assigned correctly |
| Unexpected plan scope | Stop and investigate before applying |
| Partial deployment failure | Preserve state and reconcile Terraform with AWS |
| Terraform exit code 1 | Investigate the planning error |
| Terraform exit code 2 | Review the proposed infrastructure changes |
| Mock test failure | Inspect the assertion and isolated configuration |

Never resolve these problems by deleting authoritative state, disabling state locking, or granting unnecessary broad IAM permissions.

---

# 21. Comprehensive Vocabulary Glossary

| Term | Definition |
|---|---|
| AWS | Amazon Web Services, a cloud infrastructure platform |
| Availability Zone | A distinct infrastructure location within an AWS region |
| Region | A geographic area containing AWS Availability Zones |
| VPC | A logically isolated virtual network in AWS |
| Nondefault VPC | A separately created custom VPC |
| Default VPC | A standard VPC AWS provides for an account and region |
| Subnet | A smaller network contained within a VPC |
| Public subnet | A subnet with a direct route to an Internet Gateway |
| Private subnet | A subnet without a direct route to an Internet Gateway |
| Public IPv4 address | An IPv4 address routable on the public Internet |
| CIDR | Classless Inter-Domain Routing notation |
| IPv4 | Internet Protocol addressing using 32 bits |
| Prefix length | The number of bits identifying the network portion |
| Host bits | Bits remaining for addresses within a network |
| Reserved address | An address unavailable for ordinary resource assignment |
| Assignable address | An address available for assignment to an appropriate resource |
| Internet Gateway | An AWS component connecting a VPC to the Internet |
| Route table | A collection of rules determining network traffic destinations |
| Local route | A route supporting communication within a VPC |
| NAT Gateway | A managed network address translation service |
| Security group | An AWS resource-level network traffic filtering mechanism |
| Network ACL | A subnet-level network traffic filtering mechanism |
| DNS | Domain Name System |
| DNS resolution | Translating domain names into network addresses |
| DNS hostname | A name associated with a networked resource |
| Tenancy | An arrangement governing shared or dedicated computing hardware |
| Terraform | A tool for declaring and managing infrastructure |
| Infrastructure as Code | Managing infrastructure through version-controlled configuration |
| HCL | HashiCorp Configuration Language |
| Declarative configuration | Code describing the desired infrastructure |
| Imperative instruction | A command describing a specific action to execute |
| Variable | A configurable input |
| Input contract | The collection of expected inputs and their requirements |
| Validation rule | A condition used to reject unacceptable input |
| Local value | Calculated information reusable within a Terraform module |
| Function | A reusable operation that calculates or transforms information |
| cidrsubnet | A function calculating subnet networks from a larger network |
| Collection | A group of related values |
| List | An ordered collection of values |
| Map | A collection associating keys with values |
| Object | Structured information containing named attributes |
| Key | An identifying label associated with a value |
| Value | Information associated with a key |
| Attribute | A named piece of information associated with an object |
| Index | A numerical position within an ordered collection |
| Positional alignment | Keeping related list values matched by their positions |
| for expression | An expression that transforms a collection |
| for_each | A meta-argument declaring one resource instance per collection entry |
| each.key | The key of the current collection entry |
| each.value | The value of the current collection entry |
| count | A meta-argument creating resource instances using numerical indexes |
| Resource | An infrastructure component managed by Terraform |
| Resource block | A declaration describing a managed resource |
| Resource type | The kind of infrastructure being managed |
| Resource instance | An individual infrastructure component generated from a declaration |
| Resource address | Terraform's reference identifying a resource or instance |
| Keyed identity | Identifying an instance using a meaningful key |
| Hardcoding | Manually inserting a fixed value into code |
| Reference | An expression retrieving information from another component |
| Dependency | A relationship in which one component relies upon another |
| Implicit dependency | A dependency Terraform recognizes automatically |
| Concurrency | Multiple operations occurring during the same period |
| Tag | A descriptive label attached to an AWS resource |
| merge | A function combining maps or objects |
| substr | A function extracting a portion of a text string |
| Output | Information Terraform makes available |
| Output map | A collection associating output keys with corresponding values |
| Modularity | Organizing configuration into understandable components |
| Maintainability | How easily code can be understood and modified |
| Reusability | Using the same instructions for multiple purposes |
| Code duplication | Repeating substantially identical instructions |
| Provider | A Terraform plugin that interacts with an external service |
| Provider version | A particular release of a provider plugin |
| Provider mocking | Simulating provider behavior for testing |
| Mock resource | A fictional resource used in a test |
| Assertion | A test checking whether a condition is true |
| Unit test | A test examining specific behavior of a program |
| Integration test | A test examining how actual components work together |
| Test isolation | Separating test operations from real infrastructure |
| Backend | The mechanism Terraform uses to store state |
| Local backend | A backend that stores state in local files |
| Remote backend | A backend that stores state in a remote system |
| S3 | Amazon Simple Storage Service |
| Bucket | A container for objects stored in S3 |
| Object key | An identifier locating an S3 object |
| Terraform state | Records associating managed resources with infrastructure |
| State locking | Preventing conflicting simultaneous state operations |
| Versioning | Retaining multiple versions of stored objects |
| Delete marker | An S3 versioning record indicating logical deletion |
| Encryption | Protecting information by encoding it |
| Metadata | Information describing stored objects or resources |
| IAM | AWS Identity and Access Management |
| IAM user | An AWS identity representing a user or workload |
| IAM role | An AWS identity that can be assumed to obtain permissions |
| Deployment identity | The authorized identity used to deploy infrastructure |
| Least privilege | Granting only the permissions necessary for a task |
| Workspace | A Terraform environment with a separate state context |
| Formatting | Organizing code according to consistent conventions |
| Syntax | The grammatical rules of a programming language |
| Validation | Checking configuration correctness and internal consistency |
| Terraform plan | A preview of proposed infrastructure changes |
| Saved plan | A file containing a specific proposed deployment |
| Computed value | Information determined during planning or deployment |
| Plan review | Inspecting proposed infrastructure actions |
| Apply | Executing Terraform's proposed infrastructure changes |
| Deployment scope | The resources an operation is intended to affect |
| Replacement | Removing an existing resource and creating another |
| Independent verification | Confirming results through a separate source |
| Resource inventory | A list of infrastructure components |
| Resource map | A visual representation of resources and their relationships |
| Convergence | Infrastructure reaching its intended configuration |
| Drift | A difference between actual and desired infrastructure |
| Idempotency | Repeating operations without unnecessary additional effects |
| Exit code | A number describing a command's outcome |
| Zero-change plan | A successful plan proposing no infrastructure changes |
| Partial failure | An operation in which some tasks succeed and others fail |
| State preservation | Protecting existing infrastructure records |
| Reconciliation | Comparing actual infrastructure with recorded infrastructure |
| Corrective plan | Proposed actions addressing an identified problem |
| Migration | A controlled transition between configurations or systems |
| Transaction | Operations treated as one all-or-nothing action |
| Rollback | Reversing previously completed changes |
| Git | A version-control system |
| GitHub | A platform for hosting and collaborating on Git repositories |
| Commit | A recorded version of selected repository changes |
| Push | Transferring local Git commits to a remote repository |
| Untracked file | A file Git has not started tracking |
| Git ignore rule | A rule identifying files that should ordinarily remain untracked |

---

# 22. Security and Operational Responsibility

The infrastructure configuration and associated records must be handled responsibly.

The following files and information must remain private:

- terraform.tfvars
- backend.hcl
- Raw Terraform state
- Terraform state backups
- Saved Terraform plans
- Terraform working directories
- AWS credentials
- Access tokens
- Private keys
- Account-specific identifiers not required for submission
- Private deployment configuration
- Backend runtime policy artifacts not intended for submission

The existing Git ignore protections were verified.

The isolated preview directory is located within the ignored .bootstrap-venv directory.

No raw Terraform state or saved plan is included in this answer sheet.

The documented test VPC identifier is fictional.

The network diagram represents the proposed architecture rather than live deployment evidence.

## Infrastructure Responsibility

Terraform state, historical versions, configuration files, and lock records must not be erased merely to resolve operational problems.

Unexpected resource changes require investigation.

Infrastructure must not be manually modified simply to make Terraform appear successful.

The previously established Bash network must not be imported, reused, or deleted without an appropriate approved procedure.

No broad IAM permissions were added during this gate.

The student must distinguish technical capability from authorized deployment activity.

---

# 23. Practical Exercise Results

| Exercise | Result |
|---|---|
| Technical backend preflight | 10/10 PASS |
| Existing state inspection | Consistent with fresh backend |
| Availability Zone verification | PASS |
| Input variable verification | 10/10 PASS |
| Local value verification | 5/5 PASS |
| Gate 06 local integrity | PASS |
| Gate 06 variable integrity | PASS |
| VPC HCL verification | PASS |
| Subnet HCL verification | PASS |
| Output HCL verification | PASS |
| Terraform formatting | PASS |
| Terraform validation | PASS |
| Preliminary plan initialization | PASS |
| Preliminary resource count | 10 adds, 0 changes, 0 destroys |
| Preliminary subnet inventory | 9/9 PASS |
| Preliminary output review | 5/5 verified |
| Mock deployment test | 1 passed, 0 failed |
| Mock deployment assertions | 6/6 PASS |
| Post-test backend preservation | 4/4 PASS |
| Convergence instruction | Completed |
| Written assessment | 11.5/12 |
| Instructional percentage | 95.83% |
| Instructional grade | A |
| Approved deployment identity | Pending |
| Official application-backend saved plan | Pending |
| Instructor-approved live apply | Pending |
| Ten live Terraform state addresses | Pending |
| Independent live AWS resource verification | Pending |
| AWS resource-map screenshot | Pending |
| Remote state metadata verification | Pending |
| Live no-change convergence plan | Pending |

---

# 24. Instructional Roadmap Status

| Task | Description | Status |
|---|---|---|
| 1 | Preflight verification | Technical checks passed; authorization outstanding |
| 2 | State and Availability Zones | Technical checks passed; historical-status confirmation outstanding |
| 3 | Input contract | Completed |
| 4 | Review locals.tf | Completed |
| 5 | Create vpc.tf | Completed |
| 6 | Create subnets.tf | Completed |
| 7 | Create outputs.tf | Completed |
| 8 | Format and validate | Completed |
| 9 | Generate and inspect saved plan | Preliminary plan passed; official remote plan pending |
| 10 | Apply approved plan | Mock deployment passed; live apply pending |
| 11 | Independent verification | Backend preservation passed; live AWS verification pending |
| 12 | Remote state and convergence | Instruction completed; live verification pending |
| 13 | Written assessment | Completed — A |
| 14 | Documentation and submission | Prepared for GitHub submission |

All fourteen instructional roadmap topics have been addressed.

Addressing an instructional topic does not establish that every official live requirement has been completed.

---

# 25. Official Gate 10 Completion Checklist

This checklist follows Section 17 of the official Gate 10 instructions.

- [x] Technically verified expected account, region, default workspace, and application backend.
- [x] Created vpc.tf using existing Gate 06 local values.
- [x] Created subnets.tf using existing Gate 06 local values.
- [x] Created outputs.tf.
- [x] Preserved Gate 06 locals and variables.
- [x] Successfully formatted and validated the configuration.
- [x] Generated and reviewed a supplemental preliminary plan.
- [x] Verified the preliminary plan contains ten additions, zero changes, and zero deletions.
- [x] Successfully completed supplemental mocked deployment testing.
- [x] Verified no visible application state or lock history after isolated testing.
- [x] Completed the twelve-question written assessment.
- [x] Prepared the Gate 10 answer sheet.
- [ ] Established the approved deployment identity.
- [ ] Confirmed application state-key history with the instructor.
- [ ] Verified approved live VPC, subnet, tagging, attribute, and backend permissions.
- [ ] Generated and reviewed the official application-backend saved plan.
- [ ] Obtained instructor approval for live deployment.
- [ ] Applied the approved application plan.
- [ ] Verified ten live Terraform-managed resource addresses.
- [ ] Independently verified the custom VPC and nine live subnets.
- [ ] Independently verified live DNS settings and routing scope.
- [ ] Captured the required AWS resource-map screenshot.
- [ ] Verified the live remote state metadata.
- [ ] Demonstrated live zero-change convergence.
- [ ] Submitted the complete required evidence through the approved class channel.

The supplemental preliminary plan and mock deployment are not represented as substitutes accepted by the instructor.

---

# 26. Outstanding Deployment Requirements

To satisfy the remaining official Gate 10 requirements:

1. Establish the approved deployment identity.
2. Confirm the application backend and its historical status.
3. Verify the approved backend and EC2 networking permissions.
4. Generate the official saved application-backend plan.
5. Review the complete proposed deployment.
6. Obtain the required approval.
7. Apply the approved saved plan.
8. Verify all ten live Terraform resource addresses.
9. Independently inspect the AWS VPC and subnet inventory.
10. Capture the required AWS resource-map screenshot.
11. Verify remote state metadata.
12. Demonstrate convergence using detailed Terraform exit codes.
13. Submit the outstanding live evidence through the approved class channel.
14. Preserve the deployed infrastructure for Gate 11.

These requirements remain documented as pending.

No live deployment evidence has been fabricated.

---

# 27. Cost Considerations and Infrastructure Preservation

The isolated preliminary plan did not create the Gate 10 application infrastructure.

The mocked deployment created no real AWS resources.

VPC and subnet objects alone normally do not incur direct hourly charges.

The existing S3 backend can incur storage and request charges.

Future resources such as EC2 instances, NAT Gateways, public IPv4 addresses, and databases may incur charges.

This document does not claim that the AWS account has incurred zero charges.

After authorized live deployment, preserve the infrastructure for the following gates.

Do not tear down the managed application infrastructure before Gate 16 unless an exception is approved by the instructor.

---

# 28. GitHub Submission Files

The following four files are intended for this Gate 10 submission:

```text
module1/lesson4a_terraform/vpc.tf
module1/lesson4a_terraform/subnets.tf
module1/lesson4a_terraform/outputs.tf
module1/lesson4a_terraform/gate10_answers.md
```

The existing Gate 06 configuration files remain unchanged.

Private input files, backend configuration, saved plans, state files, and isolated preview artifacts are excluded.

The mocked test configuration is reproduced in this answer sheet rather than submitting the entire private testing directory.

## Repository

https://github.com/hasanjohnson-rgb/seir-foundations-homework

## Intended Commit Message

```text
Gate 10: Add VPC, dynamic subnets, outputs, and assessment
```

## Submission Status

Prepared for GitHub submission.

Commit and remote repository verification will occur after the document has been saved and reviewed.

GitHub submission of the current work does not establish official instructor acceptance of the outstanding live deployment requirements.

---

# 29. Reference Material

## Official Course Instructions

SEIR Foundations — Gate 10:

https://github.com/hasanjohnson-rgb/SEIR-Foundations/blob/main/module1/lesson4a_terraform/gate10.md

## Terraform Documentation

Terraform for_each:

https://developer.hashicorp.com/terraform/language/meta-arguments/for_each

Terraform cidrsubnet:

https://developer.hashicorp.com/terraform/language/functions/cidrsubnet

Terraform plan:

https://developer.hashicorp.com/terraform/cli/commands/plan

Terraform apply:

https://developer.hashicorp.com/terraform/cli/commands/apply

Terraform validate:

https://developer.hashicorp.com/terraform/cli/commands/validate

Terraform provider mocking:

https://developer.hashicorp.com/terraform/language/tests/mocking

## AWS Provider Documentation

AWS VPC resource:

https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/vpc

AWS subnet resource:

https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/subnet

## AWS Documentation

Subnet sizing:

https://docs.aws.amazon.com/vpc/latest/userguide/subnet-sizing.html

These references provide additional instructional material and complement the official course instructions.

---

# 30. Conclusion

Gate 10 establishes the foundation for declarative AWS networking through Terraform.

The student successfully translated the intended Balerica Bank network into three new Terraform configuration files using the existing Gate 06 variables and calculated local values.

The intended infrastructure consists of one custom VPC and nine subnets distributed across three Availability Zones.

The use of maps and for_each reduced nine subnet declarations to three reusable resource blocks while preserving meaningful Availability Zone resource identities.

The configuration successfully passed formatting, validation, preliminary planning, and mocked deployment testing.

The preliminary Terraform plan produced exactly ten additions, zero changes, and zero deletions.

All six mocked deployment assertions passed.

Post-test inspection showed no visible application state or lock history in the protected S3 backend.

The written assessment produced a score of 11.5/12, equivalent to 95.83 percent and an instructional grade of A.

The student demonstrated an understanding of:

- Declarative infrastructure configuration.
- Dynamic resource creation.
- Resource references and dependencies.
- CIDR calculations.
- Terraform output maps.
- Infrastructure verification.
- State preservation.
- Convergence.
- Infrastructure drift.
- Partial deployment failure management.

The approved live deployment identity and official application-backend deployment requirements remain outstanding.

The completed configuration, preliminary plan, mock tests, assessment, and documentation provide a technical and instructional foundation for the remaining live requirements.

---

# Next Instructional Gate

Gate 11 — Internet Gateway and Route Tables

The next instructional topic introduces:

- Internet Gateway creation.
- Internet Gateway attachment.
- Public route tables.
- Default Internet routing.
- Subnet route-table associations.
- Public and private routing distinctions.
- Terraform network dependencies.
- Independent routing verification.

Live Gate 11 deployment depends on satisfying the applicable Gate 10 deployment prerequisites.

---

END OF GATE 10 DOCUMENTATION
