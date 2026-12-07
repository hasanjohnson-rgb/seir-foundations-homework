# SEIR Foundations — Module 1 | Special Lab 4A
# Gate 11 — Internet Gateway and Route Tables

## Student Information

- Student: T. Hasan Johnson
- Instructor: Theo
- Module: Module 1
- Assignment: Special Lab 4A
- Gate: 11
- Date: December 7, 2026
- AWS Region: us-east-1
- Project: Balerica Bank
- Environment: lab
- Terraform Version: 1.17.3
- AWS Provider Version: 6.75.0
- AWS CLI Version: 2.42.4
- Python Version: 3.14.10
- Bash Version: 5.3.15
- Operating Environment: Windows UCRT64
- Terraform Workspace: default

## Official Assignment Reference

https://github.com/hasanjohnson-rgb/SEIR-Foundations/blob/main/module1/lesson4a_terraform/gate11.md

---

# Table of Contents

1. Executive Summary
2. Learning Objectives
3. Gate 10 Preflight Verification
4. Target Network Architecture
5. Routing Fundamentals
6. Longest-Prefix Matching
7. Main and Custom Route Tables
8. Internet Gateway Configuration
9. Custom Route Table Configuration
10. Public Default Route
11. Subnet Associations
12. Complete routing.tf Configuration
13. Complete outputs.tf Configuration
14. Terraform Dependency Graph
15. Formatting and Validation
16. Preliminary Saved Plan
17. Automated Saved-Plan Verification
18. Terraform Apply Procedures
19. Mock Deployment Test
20. Independent AWS Verification
21. Automated Routing Checker
22. Simulated Routing Checker Tests
23. Backend and State Preservation
24. Application-Directory Plan and Final Lock Verification
25. Convergence and Exit Codes
26. Troubleshooting Procedures
27. Sith Infrastructure Policy
28. Operational Command Reference
29. Written Assessment
30. Assessment Results
31. Master Vocabulary Glossary
32. Security and Infrastructure Preservation
33. Practical Verification Summary
34. Official Completion Checklist
35. Outstanding Requirements
36. Submission Inventory
37. Conclusion
38. References

---

# 1. Executive Summary

Gate 11 extends the Balerica Bank network established
in the Gate 10 Terraform configuration by introducing
an Internet Gateway, three custom route tables,
one public IPv4 default route and nine explicit
subnet associations.

The intended network architecture consists of one
nondefault VPC and nine subnets distributed across
three Availability Zones in us-east-1.

The Gate 11 configuration adds fourteen managed
resource instances to the ten resource instances
declared during Gate 10.

The cumulative intended Terraform-managed
infrastructure consists of twenty-four resources.

The following instructional and technical activities
were completed:

- Review of routing fundamentals.
- Longest-prefix matching simulation.
- Main and custom route table association simulation.
- Internet Gateway declaration.
- Three custom route table declarations.
- Public default route declaration.
- Nine explicit subnet association declarations.
- Four additional Terraform output declarations.
- Terraform formatting and validation.
- Isolated preliminary saved-plan generation.
- Automated saved-plan verification.
- Mock Terraform deployment.
- Simulated independent routing verification.
- Positive and negative routing checker tests.
- Read-only AWS backend verification.
- Final S3 state and lock history inspection.
- Convergence exit-code simulation.
- Twelve-question written assessment.

## Instructional Results

| Measurement | Result |
|---|---:|
| Supplemental practical verification checks | 132/132 |
| Written assessment | 12/12 |
| Combined instructional checks and answers | 144/144 |
| Written assessment percentage | 100% |
| Instructional letter grade | A+ |
| New intended Gate 11 resource instances | 14 |
| Cumulative intended managed resources | 24 |
| Total Terraform outputs | 9 |
| Live Gate 11 resources deployed | 0 |
| Active application state lock at final inspection | None |

These results represent instructional evaluation and
supplemental technical verification.

They do not constitute an official instructor-issued
grade or confirmation that all live deployment
requirements have been satisfied.

The official incremental deployment remains
outstanding because the live Gate 10 infrastructure
baseline has not been established.

No live Terraform apply was performed during Gate 11.

---

# 2. Learning Objectives

Gate 11 addresses the following learning objectives:

1. Explain the difference between public and private
   subnet routing.

2. Explain longest-prefix matching.

3. Understand implicit and explicit route table
   associations.

4. Declare an Internet Gateway for a nondefault
   Terraform-managed VPC.

5. Declare three custom route tables.

6. Declare one IPv4 default route.

7. Use for_each to establish nine explicit subnet
   associations.

8. Understand Terraform resource dependencies.

9. Generate and inspect Terraform execution plans.

10. Understand approved saved-plan deployment.

11. Independently verify infrastructure against AWS.

12. Understand remote state protection and locking.

13. Distinguish routing, addressing and security.

14. Understand convergence and troubleshooting.

## Scope Restrictions

The following resources are not introduced during
Gate 11:

- NAT Gateway
- EC2 instances
- Application Load Balancer
- Aurora database
- Additional security group rules

The automatically created main route table must
remain unmodified.

---

# 3. Gate 10 Preflight Verification

## 3.1 Working Directory

The Terraform application root is:

```text
module1/lesson4a_terraform
```

The existing Gate 10 configuration was preserved.

The Gate 10 submission commit used for configuration
integrity comparisons was:

```text
2a36fe50d2e0a0352253a78f855c9a34f6b2cbf6
```

## 3.2 Official Preflight Commands

The official preflight procedure includes:

```bash
pwd
terraform version
aws sts get-caller-identity
terraform workspace show
terraform state list
terraform output -raw vpc_id
terraform plan -lock-timeout=30s -detailed-exitcode
```

These commands establish the working environment,
AWS identity, workspace, managed infrastructure
and convergence baseline.

The live preflight must use an approved deployment
identity.

## 3.3 Preflight Results

| Requirement | Result |
|---|---|
| Correct application root | Verified |
| Terraform installation | Verified |
| AWS provider installation | Verified |
| AWS CLI installation | Verified |
| Python installation | Verified |
| Correct AWS account | Verified through read-only inspection |
| Correct region | Verified |
| Default workspace | Verified |
| Initialized S3 backend | Verified |
| Correct application state key | Verified |
| Backend encryption setting | Enabled |
| Backend locking setting | Enabled |
| Existing Gate 10 HCL | Preserved |
| Approved deployment identity | Not established |
| Ten live Gate 10 managed resources | Outstanding |
| Gate 10 zero-change baseline plan | Outstanding |
| Live Gate 10 VPC verification | Outstanding |
| Full unintended-override and deployment-permission review | Outstanding |

## 3.4 Application State Inspection

The initial application state inspection returned:

```text
No state file was found!
```

This result is consistent with the absence of a
previous live application deployment.

Consequently, the ten-resource Gate 10 live baseline
could not be verified.

## 3.5 Preflight Status

Task 1 is partially completed.

The configuration and backend environment were
examined, but the official live deployment
prerequisites remain outstanding.

The subsequent local and simulated exercises were
supplemental instructional activities.

They are not substitutes for the required live
preflight.

No unrelated VPC was imported, modified or deleted
to satisfy the Gate 10 baseline requirement.

---

# 4. Target Network Architecture

## 4.1 VPC Configuration

| Setting | Value |
|---|---|
| Project | Balerica |
| VPC Name | balerica-vpc |
| VPC CIDR | 10.20.0.0/16 |
| Region | us-east-1 |
| DNS Support | Enabled |
| DNS Hostnames | Enabled |
| Instance Tenancy | default |
| VPC Type | Intended nondefault VPC |

## 4.2 Subnet Configuration

| Tier | Availability Zone | CIDR | Public IP Assignment |
|---|---|---|---|
| Public | us-east-1a | 10.20.1.0/24 | Enabled |
| Public | us-east-1b | 10.20.2.0/24 | Enabled |
| Public | us-east-1c | 10.20.3.0/24 | Enabled |
| Private 1 | us-east-1a | 10.20.11.0/24 | Disabled |
| Private 1 | us-east-1b | 10.20.12.0/24 | Disabled |
| Private 1 | us-east-1c | 10.20.13.0/24 | Disabled |
| Private 2 | us-east-1a | 10.20.21.0/24 | Disabled |
| Private 2 | us-east-1b | 10.20.22.0/24 | Disabled |
| Private 2 | us-east-1c | 10.20.23.0/24 | Disabled |

## 4.3 Route Table Assignment

| Tier | Route Table Name |
|---|---|
| Public | balerica-public-rt |
| Private 1 | balerica-private1-rt |
| Private 2 | balerica-private2-rt |

## 4.4 Intended Architecture Diagram

```mermaid
flowchart TD
    INTERNET((Internet))
    INTERNET <--> IGW[Internet Gateway]

    subgraph VPC[Balerica VPC - 10.20.0.0/16]

        IGW <--> PUBRT[Public Route Table]
        PUBRT --- PA[Public A]
        PUBRT --- PB[Public B]
        PUBRT --- PC[Public C]

        P1RT[Private 1 Route Table]
        P1RT --- P1A[Private 1 A]
        P1RT --- P1B[Private 1 B]
        P1RT --- P1C[Private 1 C]

        P2RT[Private 2 Route Table]
        P2RT --- P2A[Private 2 A]
        P2RT --- P2B[Private 2 B]
        P2RT --- P2C[Private 2 C]

        MAIN[Main Route Table - Preserved]
    end
```

The connections between route tables and subnets
represent associations rather than physical
network links.

This diagram represents the intended architecture,
not a screenshot of deployed AWS infrastructure.

## 4.5 Expected Routing Configuration

| Route Table | Destination | Target |
|---|---|---|
| Main | 10.20.0.0/16 | local |
| Public | 10.20.0.0/16 | local |
| Public | 0.0.0.0/0 | Internet Gateway |
| Private 1 | 10.20.0.0/16 | local |
| Private 2 | 10.20.0.0/16 | local |

AWS automatically supplies the local VPC route.

Terraform does not create an additional local route
for this configuration.

---

# 5. Routing Fundamentals

## 5.1 Definition of a Route

A route is an instruction directing network traffic
toward a particular destination.

A route includes a destination and a target.

The destination identifies the addresses to which
the instruction applies.

The target identifies where matching traffic should
be directed.

## 5.2 Definition of a Route Table

A route table contains routing instructions used
to determine where network traffic should go.

A route table is not a firewall.

Routing identifies a path, while security controls
determine whether traffic is permitted.

## 5.3 Public Subnets

A subnet is public when its effective route table
contains a route to an Internet Gateway.

Actual IPv4 Internet connectivity also requires:

- Appropriate public IPv4 addressing.
- Security controls permitting the traffic.
- A functioning Internet Gateway and route.
- A functioning application or host when relevant.

Automatic public IP assignment alone does not make
an Internet route.

## 5.4 Private Subnets

A private subnet does not have a direct route to
an Internet Gateway.

Private subnets can still communicate with other
subnets inside the VPC through local routing,
subject to security controls.

A private subnet is not automatically isolated
from every other private subnet.

## 5.5 Internet Gateway

An Internet Gateway enables appropriately
configured VPC resources to communicate with
the Internet.

For IPv4 communication, the Internet Gateway
performs the public/private IPv4 address mapping.

The EC2 instance normally sees its private
IPv4 address.

## 5.6 Routing Versus Addressing Versus Security

| Component | Responsibility |
|---|---|
| Route table | Determines the traffic path |
| Public IP address | Provides public addressing |
| Internet Gateway | Provides an Internet connectivity target |
| Security group | Controls permitted resource traffic |
| Network ACL | Controls permitted subnet traffic |
| Host firewall | Controls operating-system traffic |
| Application listener | Determines whether the application accepts connections |

These components perform different functions.

A route alone does not grant permission to connect.

---

# 6. Longest-Prefix Matching

## 6.1 Definition

Longest-prefix matching is the process of selecting
the most specific matching destination prefix.

When a destination matches multiple routes,
AWS uses the longest matching prefix for this
simple IPv4 routing configuration.

Additional priority rules can apply when prefixes
are equally specific.

## 6.2 Example

Destination:

```text
10.20.21.10
```

Available public route table entries:

```text
10.20.0.0/16 -> local
0.0.0.0/0    -> Internet Gateway
```

Both prefixes match the destination.

The local /16 route wins because sixteen network
bits are more specific than zero network bits.

Therefore, the traffic remains within the VPC.

## 6.3 Default IPv4 Route

The prefix:

```text
0.0.0.0/0
```

matches every possible IPv4 address.

It represents the default IPv4 destination prefix.

It is selected when no more specific matching
route takes precedence.

Its target determines where the traffic is sent.

## 6.4 Routing Simulation

A supplemental Python exercise used the ipaddress
module to simulate longest-prefix matching.

The program selected the route with the longest
matching prefix length.

### Results

| Source Tier | Destination | Selected Target | Result |
|---|---|---|---|
| Public | 10.20.21.10 | local | PASS |
| Public | 8.8.8.8 | Internet Gateway | PASS |
| Private 1 | 10.20.21.10 | local | PASS |
| Private 1 | 8.8.8.8 | No matching route | PASS |
| Private 2 | 10.20.11.20 | local | PASS |
| Private 2 | 1.1.1.1 | No matching route | PASS |

```text
Longest-prefix matching tests: 6/6 PASS
```

No live AWS resources were created during this
simulation.

---

# 7. Main and Custom Route Tables

## 7.1 Main Route Table

Every VPC has a main route table.

A subnet without an explicit route table
association uses the main route table implicitly.

The main route table is automatically created
by AWS.

## 7.2 Custom Route Tables

A custom route table is a separately created
route table used to control routing for
designated subnets.

Gate 11 declares three custom route tables:

- Public
- Private 1
- Private 2

The main route table is preserved.

## 7.3 Implicit Association

An implicit association occurs when a subnet
automatically uses the main route table.

The intended Gate 10 subnets initially use
the main route table because no custom
associations have yet been established.

## 7.4 Explicit Association

An explicit association directly connects a
specific subnet to a designated route table.

Gate 11 establishes nine explicit associations.

Each custom route table serves three subnets.

## 7.5 Association Rules

A route table can serve multiple subnets.

A subnet can have only one effective subnet
route table at a time.

A custom route table is not automatically used
merely because it exists.

## 7.6 Main Route Table Preservation

The main route table is not modified because
changes could affect other implicitly associated
subnets.

The configuration does not use:

```text
aws_default_route_table
```

It also does not replace the main association.

## 7.7 Supplemental Association Simulation

A Python simulation modeled the transition from
nine implicit main route table associations to
nine explicit custom route table associations.

### Verification Results

| Verification | Result |
|---|---|
| Initial nine implicit associations | PASS |
| Four intended route tables | PASS |
| Nine explicit associations | PASS |
| Three public associations | PASS |
| Three Private 1 associations | PASS |
| Three Private 2 associations | PASS |
| One effective table per subnet | PASS |
| Main route table preserved without lab subnet associations | PASS |

```text
Main and custom route table tests: 8/8 PASS
```

The exercise used fictional association data.

It did not modify AWS infrastructure.

---

# 8. Internet Gateway Configuration

The Internet Gateway is declared using the
aws_internet_gateway resource.

```hcl
resource "aws_internet_gateway" "balerica" {
  vpc_id = aws_vpc.balerica.id

  tags = merge(local.common_tags, {
    Name = "${var.project_name}-igw"
  })
}
```

## Explanation

The resource references the Terraform-managed
Balerica VPC rather than a manually entered
VPC identifier.

The reference establishes an implicit
Terraform dependency.

Terraform must establish the VPC before
attaching the Internet Gateway.

The Name tag is derived from the existing
project_name variable.

Existing common tags are preserved.

## Verification

The Internet Gateway declaration passed
supplemental HCL parsing, resource inventory,
reference and configuration integrity checks.

```text
Internet Gateway verification: 6/6 PASS
```

---

# 9. Custom Route Table Configuration

Gate 11 declares three custom route tables.

Each route table references the same
Terraform-managed VPC.

The route tables are distinguished by their
Name and Tier tags.

## Public Route Table

```hcl
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.balerica.id

  tags = merge(local.common_tags, {
    Name = "${var.project_name}-public-rt"
    Tier = "public"
  })
}
```

## Private 1 Route Table

```hcl
resource "aws_route_table" "private1" {
  vpc_id = aws_vpc.balerica.id

  tags = merge(local.common_tags, {
    Name = "${var.project_name}-private1-rt"
    Tier = "private1"
  })
}
```

## Private 2 Route Table

```hcl
resource "aws_route_table" "private2" {
  vpc_id = aws_vpc.balerica.id

  tags = merge(local.common_tags, {
    Name = "${var.project_name}-private2-rt"
    Tier = "private2"
  })
}
```

AWS supplies the local route for the VPC CIDR
in each route table.

No inline route blocks are declared.

The main route table is not modified.

```text
Custom route table verification: 8/8 PASS
```

---

# 10. Public Default Route

The public default route is declared as a
standalone aws_route resource.

```hcl
resource "aws_route" "public_internet" {
  route_table_id         = aws_route_table.public.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.balerica.id
}
```

## Configuration Breakdown

| Argument | Purpose |
|---|---|
| route_table_id | Identifies the public route table |
| destination_cidr_block | Defines the default IPv4 destination |
| gateway_id | Identifies the Internet Gateway |

The route references the correct public
route table and Internet Gateway.

Terraform creates this route after its
required dependencies are available.

The private route tables do not receive
Internet default routes.

## Standalone Versus Inline Routes

This configuration uses a standalone
aws_route resource.

Inline routes and standalone route resources
must not compete for management of routes
in the same route table.

Competing ownership can cause overwritten
routes or persistent configuration differences.

```text
Public default route verification: 8/8 PASS
```

---

# 11. Subnet Associations

Terraform uses for_each to establish explicit
route table associations for each subnet.

## 11.1 Public Associations

```hcl
resource "aws_route_table_association" "public" {
  for_each = aws_subnet.public

  subnet_id      = each.value.id
  route_table_id = aws_route_table.public.id
}
```

## 11.2 Private 1 Associations

```hcl
resource "aws_route_table_association" "private1" {
  for_each = aws_subnet.private1

  subnet_id      = each.value.id
  route_table_id = aws_route_table.private1.id
}
```

## 11.3 Private 2 Associations

```hcl
resource "aws_route_table_association" "private2" {
  for_each = aws_subnet.private2

  subnet_id      = each.value.id
  route_table_id = aws_route_table.private2.id
}
```

## 11.4 Understanding for_each

| Expression | Meaning |
|---|---|
| for_each | Repeats the resource for collection members |
| aws_subnet.public | Existing public subnet resource map |
| each.key | Current Availability Zone key |
| each.value | Current subnet resource object |
| each.value.id | Current subnet identifier |

The Availability Zone keys are known
from the Gate 10 input maps.

The actual subnet identifiers become
available when the resources are created.

## 11.5 Expected Associations

| Resource Address | Expected Tier |
|---|---|
| aws_route_table_association.public["us-east-1a"] | Public |
| aws_route_table_association.public["us-east-1b"] | Public |
| aws_route_table_association.public["us-east-1c"] | Public |
| aws_route_table_association.private1["us-east-1a"] | Private 1 |
| aws_route_table_association.private1["us-east-1b"] | Private 1 |
| aws_route_table_association.private1["us-east-1c"] | Private 1 |
| aws_route_table_association.private2["us-east-1a"] | Private 2 |
| aws_route_table_association.private2["us-east-1b"] | Private 2 |
| aws_route_table_association.private2["us-east-1c"] | Private 2 |

## 11.6 Verification Results

```text
PASS - HCL syntax parsed
PASS - Eight resource blocks present
PASS - Exact resource inventory verified
PASS - Internet Gateway configuration preserved
PASS - Public default route preserved
PASS - public association configuration
PASS - private1 association configuration
PASS - private2 association configuration
PASS - No main route table modifications
PASS - No inline or private default routes
```

```text
Complete routing verification: 10/10 PASS
```

---

# 12. Complete routing.tf Configuration

The following is the complete Gate 11
routing configuration.

```hcl
resource "aws_internet_gateway" "balerica" {
  vpc_id = aws_vpc.balerica.id

  tags = merge(local.common_tags, {
    Name = "${var.project_name}-igw"
  })
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.balerica.id

  tags = merge(local.common_tags, {
    Name = "${var.project_name}-public-rt"
    Tier = "public"
  })
}

resource "aws_route_table" "private1" {
  vpc_id = aws_vpc.balerica.id

  tags = merge(local.common_tags, {
    Name = "${var.project_name}-private1-rt"
    Tier = "private1"
  })
}

resource "aws_route_table" "private2" {
  vpc_id = aws_vpc.balerica.id

  tags = merge(local.common_tags, {
    Name = "${var.project_name}-private2-rt"
    Tier = "private2"
  })
}

resource "aws_route" "public_internet" {
  route_table_id         = aws_route_table.public.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.balerica.id
}

resource "aws_route_table_association" "public" {
  for_each = aws_subnet.public

  subnet_id      = each.value.id
  route_table_id = aws_route_table.public.id
}

resource "aws_route_table_association" "private1" {
  for_each = aws_subnet.private1

  subnet_id      = each.value.id
  route_table_id = aws_route_table.private1.id
}

resource "aws_route_table_association" "private2" {
  for_each = aws_subnet.private2

  subnet_id      = each.value.id
  route_table_id = aws_route_table.private2.id
}
```

## Resource Declaration Inventory

| Resource Type | HCL Blocks | Intended Instances |
|---|---:|---:|
| Internet Gateway | 1 | 1 |
| Route tables | 3 | 3 |
| Public default route | 1 | 1 |
| Route table associations | 3 | 9 |
| Total | 8 | 14 |

The eight resource declarations expand into
fourteen intended managed instances.

No additional student-specific variables
were required.

---

# 13. Complete outputs.tf Configuration

All five Gate 10 outputs were preserved.

Four additional routing outputs were appended.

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

output "internet_gateway_id" {
  description = "Balerica VPC Internet Gateway ID"
  value       = aws_internet_gateway.balerica.id
}

output "public_route_table_id" {
  value = aws_route_table.public.id
}

output "private1_route_table_id" {
  value = aws_route_table.private1.id
}

output "private2_route_table_id" {
  value = aws_route_table.private2.id
}
```

## 13.1 Output Inventory

| Output | Origin |
|---|---|
| vpc_id | Gate 10 |
| vpc_cidr | Gate 10 |
| public_subnet_ids | Gate 10 |
| private1_subnet_ids | Gate 10 |
| private2_subnet_ids | Gate 10 |
| internet_gateway_id | Gate 11 |
| public_route_table_id | Gate 11 |
| private1_route_table_id | Gate 11 |
| private2_route_table_id | Gate 11 |

## 13.2 Verification Results

```text
PASS - HCL syntax parsed
PASS - Nine output declarations present
PASS - All five Gate 10 outputs preserved
PASS - internet_gateway_id
PASS - public_route_table_id
PASS - private1_route_table_id
PASS - private2_route_table_id
```

```text
Output verification: 7/7 PASS
```

The original outputs were compared directly
against the committed Gate 10 configuration.

All five original outputs were preserved.

Terraform outputs expose information about
infrastructure.

They do not create additional AWS resources.

---

# 14. Terraform Dependency Graph

## 14.1 Public Routing Dependencies

```mermaid
flowchart TD
    VPC[aws_vpc.balerica]

    VPC --> IGW[aws_internet_gateway.balerica]
    VPC --> RT[aws_route_table.public]
    VPC --> SN[aws_subnet.public]

    IGW --> ROUTE[aws_route.public_internet]
    RT --> ROUTE

    RT --> ASSOC[aws_route_table_association.public]
    SN --> ASSOC
```

## 14.2 Explanation

Terraform uses resource references to establish
implicit dependencies.

The Internet Gateway depends on the VPC.

The custom route tables depend on the VPC.

The subnets depend on the VPC.

The public default route depends on the Internet
Gateway and public route table.

Each subnet association depends on its subnet
and designated route table.

The public route and public associations can be
created independently after their respective
dependencies exist.

## 14.3 Gate 12 Consideration

Gate 12 introduces EC2 infrastructure.

When network routing must be ready before
EC2 startup, the instance should explicitly
depend on both the public default route and
the required public subnet associations.

This avoids assuming that the existence
of the subnet alone guarantees complete
Internet routing.

---

# 15. Formatting and Validation

The application configuration was formatted
and validated using:

```bash
terraform fmt
terraform fmt -check
terraform validate -no-color
```

## 15.1 Results

```text
PASS - Terraform formatting completed

PASS - Terraform formatting check
Formatting check exit code: 0

Success! The configuration is valid.

PASS - Terraform validation
Validation exit code: 0
```

## 15.2 Gate 10 Configuration Integrity

The following files were compared against the
committed Gate 10 baseline:

```bash
git diff --quiet 2a36fe5 -- \
    vpc.tf \
    subnets.tf \
    locals.tf \
    variables.tf \
    backend.tf \
    provider.tf \
    versions.tf
```

Result:

```text
PASS - Existing infrastructure configuration unchanged
```

The only intended configuration changes were:

```text
 M outputs.tf
?? routing.tf
```

The outputs.tf modification added the four
required routing outputs.

The routing.tf file contained the complete
Gate 11 routing configuration.

## 15.3 Private File Protection

Git ignore rules were verified for:

```text
*.tfplan
*.tfvars
backend.hcl
*.tfstate
*.tfstate.*
.bootstrap-venv/
```

Private state, saved plans, actual input
variables and backend settings remain
excluded from Git submission.

## 15.4 Formatting Note

Git reported that outputs.tf lacked a final
newline.

Terraform formatting verification and
validation nevertheless passed.

No functional configuration error was
identified.

---

# 16. Preliminary Saved Plan

## 16.1 Official Expected Incremental Plan

The official Gate 11 plan assumes the ten
Gate 10 resources already exist in AWS
and are recorded in Terraform state.

| Action | Expected |
|---|---:|
| Add | 14 |
| Change | 0 |
| Destroy | 0 |

The official commands are:

```bash
terraform plan -lock-timeout=30s -out=gate11.tfplan

terraform show gate11.tfplan
```

The official incremental plan remains
outstanding.

## 16.2 Supplemental Cumulative Plan

Because the live Gate 10 baseline was
not established, a supplemental isolated
planning exercise was performed.

The ignored preview directory was:

```text
.bootstrap-venv/gate11-preview/
```

The following application files were copied
into the isolated directory:

```text
versions.tf
provider.tf
variables.tf
locals.tf
vpc.tf
subnets.tf
routing.tf
outputs.tf
terraform.tfvars
.terraform.lock.hcl
```

The application backend files were excluded:

```text
backend.tf
backend.hcl
```

This maintained separation from the
authoritative application S3 backend.

## 16.3 Initialization

```bash
terraform -chdir=".bootstrap-venv/gate11-preview" init \
    -backend=false \
    -input=false \
    -lockfile=readonly
```

Terraform reused the existing provider
dependency selection.

```text
AWS provider: 6.75.0
Provider signature: Verified by Terraform
Initialization: Successful
```

## 16.4 Isolated Configuration Validation

```bash
terraform -chdir=".bootstrap-venv/gate11-preview" \
    validate -no-color
```

Result:

```text
Success! The configuration is valid.
```

## 16.5 Saved-Plan Generation

```bash
terraform -chdir=".bootstrap-venv/gate11-preview" plan \
    -refresh=false \
    -input=false \
    -no-color \
    -out=gate11-local-preview.tfplan
```

The detailed plan report was retained
privately in the ignored preview directory.

## 16.6 Plan Result

```text
Plan: 24 to add, 0 to change, 0 to destroy.
```

| Resource Type | Gate 10 | Gate 11 | Cumulative |
|---|---:|---:|---:|
| VPC | 1 | 0 | 1 |
| Subnets | 9 | 0 | 9 |
| Internet Gateway | 0 | 1 | 1 |
| Custom route tables | 0 | 3 | 3 |
| Public default route | 0 | 1 | 1 |
| Subnet associations | 0 | 9 | 9 |
| Total | 10 | 14 | 24 |

The cumulative preliminary plan is correct
for its empty starting state.

It does not replace the required official
fourteen-resource incremental plan.

The real AWS provider may perform read-only
API calls during planning.

The isolated preview plan was not applied.

It must not be used for the authoritative
application deployment.

---

# 17. Automated Saved-Plan Verification

The preliminary saved plan was inspected
using Terraform's JSON representation.

The inspection command was:

```bash
terraform -chdir=".bootstrap-venv/gate11-preview" show \
    -json gate11-local-preview.tfplan
```

The JSON was captured and processed
programmatically using Python.

Raw plan data was not submitted.

## 17.1 Resource Inventory Verification

```text
PASS - Exactly 24 managed resource instances
PASS - All proposed actions are creations
PASS - aws_vpc: 1/1
PASS - aws_subnet: 9/9
PASS - aws_internet_gateway: 1/1
PASS - aws_route_table: 3/3
PASS - aws_route: 1/1
PASS - aws_route_table_association: 9/9
PASS - No unexpected resource types
PASS - Exact 24-resource address inventory
```

## 17.2 VPC Verification

```text
PASS - Correct VPC CIDR
PASS - VPC DNS support enabled
PASS - VPC DNS hostnames enabled
```

## 17.3 Subnet Verification

```text
PASS - public | us-east-1a | 10.20.1.0/24
PASS - public | us-east-1b | 10.20.2.0/24
PASS - public | us-east-1c | 10.20.3.0/24

PASS - private1 | us-east-1a | 10.20.11.0/24
PASS - private1 | us-east-1b | 10.20.12.0/24
PASS - private1 | us-east-1c | 10.20.13.0/24

PASS - private2 | us-east-1a | 10.20.21.0/24
PASS - private2 | us-east-1b | 10.20.22.0/24
PASS - private2 | us-east-1c | 10.20.23.0/24
```

Each subnet check also verified the expected
public IPv4 assignment setting.

## 17.4 Gateway and Route Table Verification

```text
PASS - Correct Internet Gateway Name tag
PASS - public route table tags correct
PASS - private1 route table tags correct
PASS - private2 route table tags correct
```

## 17.5 Default Route Verification

```text
PASS - Correct IPv4 default destination
PASS - Only one standalone route proposed
```

## 17.6 Association Verification

```text
PASS - public: exact three AZ-keyed associations
PASS - private1: exact three AZ-keyed associations
PASS - private2: exact three AZ-keyed associations
```

## 17.7 Output Verification

```text
PASS - All nine expected Terraform outputs
```

## 17.8 Complete Managed Resource Address Inventory

```text
aws_internet_gateway.balerica
aws_route.public_internet
aws_route_table.private1
aws_route_table.private2
aws_route_table.public
aws_route_table_association.private1["us-east-1a"]
aws_route_table_association.private1["us-east-1b"]
aws_route_table_association.private1["us-east-1c"]
aws_route_table_association.private2["us-east-1a"]
aws_route_table_association.private2["us-east-1b"]
aws_route_table_association.private2["us-east-1c"]
aws_route_table_association.public["us-east-1a"]
aws_route_table_association.public["us-east-1b"]
aws_route_table_association.public["us-east-1c"]
aws_subnet.private1["us-east-1a"]
aws_subnet.private1["us-east-1b"]
aws_subnet.private1["us-east-1c"]
aws_subnet.private2["us-east-1a"]
aws_subnet.private2["us-east-1b"]
aws_subnet.private2["us-east-1c"]
aws_subnet.public["us-east-1a"]
aws_subnet.public["us-east-1b"]
aws_subnet.public["us-east-1c"]
aws_vpc.balerica
```

## 17.9 Final Verification Result

```text
Verification checks passed: 32/32
PASS - Cumulative saved plan verified

Managed resources proposed: 24
Gate 10 resources proposed: 10
Gate 11 resources proposed: 14
Unexpected resources: 0
Modifications proposed: 0
Destructions proposed: 0

AWS resources deployed by this checker: 0
```

Actual attachment and association identifiers
remain subject to live deployment and
independent AWS verification.

---

# 18. Terraform Apply Procedures

## 18.1 Definition

Terraform apply implements the infrastructure
changes described by an execution plan.

A saved execution plan should be reviewed
and approved before implementation.

## 18.2 Official Apply Command

```bash
terraform apply -lock-timeout=30s gate11.tfplan
```

This command is included for instructional
reference.

It was not executed during this assignment.

## 18.3 Deployment Preconditions

Before official Gate 11 deployment:

1. Verify the approved deployment identity.
2. Verify the AWS account.
3. Verify the AWS region.
4. Verify the application backend.
5. Verify the default workspace.
6. Establish the ten-resource Gate 10 baseline.
7. Confirm the Gate 10 zero-change plan.
8. Generate the official Gate 11 saved plan.
9. Review fourteen additions.
10. Confirm zero modifications.
11. Confirm zero destructions.
12. Obtain instructor approval.
13. Apply the approved saved plan.

## 18.4 Saved-Plan Approval

A saved plan applies without an additional
interactive approval prompt.

Therefore, approval and plan inspection
must occur before execution.

## 18.5 Prohibited Shortcuts

Do not use:

```text
-auto-approve
-lock=false
-target
```

Do not make unauthorized manual AWS
Console modifications to force success.

## 18.6 Partial Deployment Response

If Terraform apply fails:

1. Stop further infrastructure changes.
2. Preserve existing state.
3. Review the error.
4. Inspect Terraform-managed resources.
5. Independently inspect AWS.
6. Identify any partial deployment.
7. Determine the underlying problem.
8. Prepare a corrective plan.
9. Obtain approval for the corrective plan.
10. Verify the resulting infrastructure.

Do not automatically destroy partially
deployed infrastructure.

---

# 19. Mock Deployment Test

## 19.1 Purpose

The mock deployment tested Terraform
resource references and output consistency
without creating live AWS infrastructure.

Terraform's mocked AWS provider generated
simulated resource attributes.

Distinct fictional subnet and route table
identifiers were provided through resource
overrides.

## 19.2 Test Location

```text
.bootstrap-venv/gate11-preview/gate11_mock.tftest.hcl
```

This file remains inside the ignored
supplemental preview directory.

## 19.3 Test Execution

```bash
terraform -chdir=".bootstrap-venv/gate11-preview" test \
    -filter=gate11_mock.tftest.hcl \
    -no-color
```

The test used:

```hcl
mock_provider "aws" {
}
```

The actual mock configuration also supplied
fictional VPC and Internet Gateway identifiers
and distinct subnet and route table overrides.

The test run explicitly selected the mocked
AWS provider.

## 19.4 Assertions

| Assertion | Result |
|---|---|
| Correct VPC CIDR and DNS settings | PASS |
| Internet Gateway references intended VPC | PASS |
| Three distinct custom route tables | PASS |
| Public default route references correct gateway and table | PASS |
| Three correct public associations | PASS |
| Three correct Private 1 associations | PASS |
| Three correct Private 2 associations | PASS |
| Nine distinct fictional subnet identifiers | PASS |
| Four Gate 11 routing outputs | PASS |
| Three Gate 10 subnet output maps | PASS |

## 19.5 Terraform Test Output

```text
gate11_mock.tftest.hcl... in progress
  run "verify_balerica_routing"... pass
gate11_mock.tftest.hcl... tearing down
gate11_mock.tftest.hcl... pass

Success! 1 passed, 0 failed.
```

## 19.6 Final Result

```text
Terraform test runs: 1/1 PASS
Mock deployment assertions: 10/10 PASS
Live AWS resources created: 0
```

The teardown message refers to cleanup of
simulated test resources.

The test did not establish actual AWS packet
connectivity, deployment permissions or
live infrastructure convergence.

---

# 20. Independent AWS Verification

## 20.1 Purpose

Independent verification compares Terraform's
recorded infrastructure with actual AWS
infrastructure.

It avoids relying exclusively on Terraform
apply success messages or resource Name tags.

## 20.2 Expected Live Infrastructure

| Component | Expected Count |
|---|---:|
| Terraform-managed resources | 24 |
| Nondefault VPC | 1 |
| Subnets | 9 |
| Attached Internet Gateway | 1 |
| AWS route tables | 4 |
| Terraform-managed custom route tables | 3 |
| Explicit subnet associations | 9 |
| Public Internet default routes | 1 |
| Private Internet default routes | 0 |
| NAT Gateways in this VPC | 0 |
| EC2 instances in this VPC | 0 |

## 20.3 Official Verification Commands

The following commands are reference material
for the eventual approved live deployment.

```bash
terraform state list

terraform output

VPC_ID=$(terraform output -raw vpc_id) || exit 1

[[ "$VPC_ID" =~ ^vpc-[0-9a-f]+$ ]] || exit 1
```

Verify the Internet Gateway:

```bash
aws ec2 describe-internet-gateways \
    --region us-east-1 \
    --filters "Name=attachment.vpc-id,Values=$VPC_ID" \
    --query 'InternetGateways[].{ID:InternetGatewayId,Attachments:Attachments}'
```

Verify route tables:

```bash
aws ec2 describe-route-tables \
    --region us-east-1 \
    --filters "Name=vpc-id,Values=$VPC_ID" \
    --query 'RouteTables[].{ID:RouteTableId,Routes:Routes,Associations:Associations}' \
    --output json
```

The exact Terraform-managed VPC identifier
must be used.

An unrelated VPC with a matching Name tag
is not an acceptable substitute.

## 20.4 AWS Console Verification Procedure

After successful live deployment:

1. Open the AWS Management Console.
2. Select US East (N. Virginia).
3. Open the VPC service.
4. Select Your VPCs.
5. Identify the exact Terraform-managed VPC.
6. Inspect the Resource map.
7. Open Route tables.
8. Inspect each table's Routes tab.
9. Inspect each table's Subnet associations tab.
10. Confirm the correct Internet Gateway attachment.
11. Confirm the nine explicit subnet associations.
12. Confirm that private route tables remain local-only.
13. Confirm that the main route table remains unchanged.

## 20.5 Verification Status

Live AWS routing verification remains
outstanding.

No unrelated VPC was used to fabricate
deployment evidence.

No live routing screenshots are claimed.

---

# 21. Automated Routing Checker

The official Gate 11 checker compares actual
AWS routing information with Terraform outputs.

Its input sources are:

```text
terraform output -json
aws ec2 describe-route-tables
aws ec2 describe-internet-gateways
```

The checker uses the actual resource
identifiers recorded in Terraform outputs.

It does not depend solely on Name tags.

## 21.1 Expected Verification Criteria

The official checker examines:

1. Four route tables including main.
2. Correct Internet Gateway attachment.
3. Exactly one main route table.
4. Three correct public associations.
5. An active public local route.
6. An active public IGW default route.
7. Three correct Private 1 associations.
8. An active Private 1 local route.
9. Private 1 local-only routing.
10. Three correct Private 2 associations.
11. An active Private 2 local route.
12. Private 2 local-only routing.
13. Main active local-only routing.
14. No explicit subnet associations to main.

## 21.2 Official Checker Limitations

The official checker assumes the exact
IPv4-only Gate 11 lab topology.

It is not a general-purpose enterprise
routing auditor.

It does not test application connectivity
or actual packet delivery.

A successful routing check does not
guarantee that all security controls
permit communication.

## 21.3 Live Checker Status

The official checker was not executed
against deployed Gate 11 infrastructure.

Instead, a supplemental adaptation of
its verification logic was tested using
fictional fixtures.

---

# 22. Simulated Routing Checker Tests

## 22.1 Purpose

The supplemental checker tested whether
correct routing configurations could be
accepted and incorrect configurations
could be rejected.

The exercise used fictional VPC, Internet
Gateway, route table and subnet identifiers.

No real AWS infrastructure was queried
by this simulation.

## 22.2 Positive Verification Tests

```text
PASS - Four route tables including main
PASS - Correct IGW attached
PASS - One main route table
PASS - public: exact three associations
PASS - public: active local route
PASS - Public: active IGW default route
PASS - private1: exact three associations
PASS - private1: active local route
PASS - private1: local only
PASS - private2: exact three associations
PASS - private2: active local route
PASS - private2: local only
PASS - Main: active local route only
PASS - No explicit subnet associations to main
```

```text
Positive checks passed: 14/14
```

## 22.3 Negative Verification Tests

Four deliberate configuration problems
were introduced into separate copies of
the fictional infrastructure data.

### Negative Test 1

An Internet default route was added to
the Private 1 route table.

Expected result:

```text
Reject configuration
```

Observed result:

```text
PASS - Rejected private Internet default route
```

### Negative Test 2

The public default route was changed
from active to blackhole.

Expected result:

```text
Reject configuration
```

Observed result:

```text
PASS - Rejected blackhole default route
```

### Negative Test 3

A public subnet association was replaced
with an incorrect Private 1 subnet
identifier.

Expected result:

```text
Reject configuration
```

Observed result:

```text
PASS - Rejected incorrect subnet association
```

### Negative Test 4

The Internet Gateway attachment was
changed to an incorrect VPC identifier.

Expected result:

```text
Reject configuration
```

Observed result:

```text
PASS - Rejected incorrect IGW attachment
```

## 22.4 Final Verification

```text
Positive checks passed: 14/14
Negative tests passed: 4/4
Total checks passed: 18/18

PASS - Simulated routing checker verified

Live AWS verification performed: No
AWS resources created or modified: 0
```

These tests demonstrate the behavior of
the supplemental verification logic.

They do not establish that the actual
AWS routing configuration exists.

---

# 23. Backend and State Preservation

## 23.1 Purpose

The protected S3 backend stores the
authoritative Terraform application state.

The backend was established during Gate 8.

Gate 9 addressed state protection,
locking and access controls.

Gate 11 supplemental exercises were
isolated from the application backend.

## 23.2 Backend Configuration

The expected application state key is:

```text
module1/lab4a/terraform.tfstate
```

The state lock key is:

```text
module1/lab4a/terraform.tfstate.tflock
```

The following settings were verified:

| Setting | Result |
|---|---|
| AWS account | Matches expected account |
| Region | us-east-1 |
| Backend type | S3 |
| Application key | Correct |
| Backend encryption | Enabled |
| S3 lockfile setting | Enabled |
| Account guard | Configured |
| Initialized backend | Matches configuration |
| S3 bucket versioning | Enabled |

## 23.3 Read-Only AWS Operations

The verification program used:

```text
aws sts get-caller-identity
aws s3api get-bucket-versioning
aws s3api list-object-versions
```

The program parsed existing Terraform
configuration locally.

It used the expected AWS account and
configured bucket information without
displaying them.

The initialized backend metadata was
compared against backend.hcl.

## 23.4 Initial State History Verification

Before the later application-directory
plan, the following results were observed:

```text
Application state versions: 0
Application state delete markers: 0

Lock file versions: 0
Lock file delete markers: 0
```

## 23.5 Verification Results

```text
PASS - AWS account matches expected account
PASS - Application region correct
PASS - Correct application state key
PASS - Backend encryption enabled
PASS - S3 state locking enabled
PASS - Backend account guard configured
PASS - Initialized backend is S3
PASS - Initialized backend matches backend configuration
PASS - S3 bucket versioning enabled
PASS - No application state versions found
PASS - No application state delete markers found
PASS - No lock file versions found
PASS - No lock file delete markers found
```

```text
Verification checks passed: 13/13
PASS - Expected backend conditions verified
PASS - No application state or lock history visible
Raw application state downloaded: No
AWS resources created or modified: 0
```

The initial inspection was consistent
with the absence of live application state.

Zero visible versions alone cannot prove
that historical versions never existed
if they were permanently removed.

No such deletion was performed during
these exercises.

---

# 24. Application-Directory Plan and Final Lock Verification

## 24.1 Additional Planning Operation

During the convergence lesson, the
following reference command was
inadvertently executed from the main
application directory:

```bash
terraform plan -lock-timeout=30s -detailed-exitcode
```

The command successfully generated
a cumulative application-directory plan.

```text
Plan: 24 to add, 0 to change, 0 to destroy.
```

This result is consistent with the
absence of previously deployed
Terraform-managed application resources.

The command was not a successful
zero-change convergence check.

The detailed exit-code semantics imply
exit code 2 for the displayed result,
although the shell exit code was not
captured at the time.

## 24.2 Saved-Plan Status

Terraform reported that the -out option
had not been used.

Consequently, this application-directory
plan was not saved for deployment.

It was not applied.

## 24.3 Interrupted Metadata Command

The subsequent reference procedure
prompted for the verified backend bucket.

That prompt was canceled.

The bucket name was not entered into
the prompt for submission purposes.

No successful state-object metadata
result was obtained from that operation.

## 24.4 Final Backend Recheck

Because the application-directory
plan could acquire and release an S3
state lock, an additional read-only
backend inspection was performed.

The following results were observed:

```text
=== FINAL BACKEND RECHECK ===

Application state versions: 0
Application state delete markers: 0
Application state currently present: False

Lock file versions: 1
Lock file delete markers: 1
Lock file currently present: False

=== VERIFICATION COMPLETE ===

Read-only inspection performed
AWS resources modified: 0

=== CURRENT WORKSPACE ===

default

=== PROJECT GIT STATUS ===

 M outputs.tf
?? routing.tf
```

## 24.5 Before-and-After Comparison

| Measurement | Initial Inspection | Final Inspection |
|---|---:|---:|
| Application state versions | 0 | 0 |
| Application state delete markers | 0 | 0 |
| Application state currently present | No visible versions | False |
| Lock file versions | 0 | 1 |
| Lock file delete markers | 0 | 1 |
| Current active lock | No visible versions | False |

## 24.6 Interpretation

The observed lock history is consistent
with normal Terraform S3 locking behavior.

Terraform appears to have acquired the
state lock before planning and released
it afterward.

Because bucket versioning is enabled,
the lock object version and subsequent
delete marker remain visible in history.

The application state object was not
created.

No active state lock remained at the
time of the final inspection.

The historical lock version and delete
marker were preserved.

## 24.7 Locking Verification Limitations

These observations provide supplemental
evidence consistent with actual S3
lock acquisition and release.

They do not independently establish:

- Concurrent lock enforcement.
- Restricted IAM policy enforcement.
- Recovery from an abandoned lock.
- Live application state version recovery.

No force-unlock operation was performed.

No historical state or lock version
was deleted.

No corrective infrastructure action
was necessary.

---

# 25. Convergence and Exit Codes

## 25.1 Definition

Convergence occurs when Terraform
detects no additional changes necessary
to reconcile managed infrastructure
with its intended configuration.

## 25.2 Official Convergence Command

```bash
terraform plan -lock-timeout=30s -detailed-exitcode
```

## 25.3 Detailed Exit Codes

| Exit Code | Meaning |
|---:|---|
| 0 | Successful plan with no changes |
| 1 | Planning error |
| 2 | Successful plan containing changes |

Exit code 2 does not necessarily
indicate a failure.

It indicates that Terraform has
proposed infrastructure changes.

## 25.4 Supplemental Convergence Simulation

The following Python logic modeled
Terraform's detailed exit-code behavior:

```python
def plan_exit_code(add, change, destroy, error=False):
    if error:
        return 1

    if add + change + destroy == 0:
        return 0

    return 2
```

## 25.5 Test Results

```text
PASS - Converged infrastructure: Exit code 0
PASS - Gate 11 incremental plan: Exit code 2
PASS - Gate 11 cumulative plan: Exit code 2
PASS - Infrastructure drift: Exit code 2
PASS - Unexpected destruction: Exit code 2
PASS - Planning error: Exit code 1
```

```text
Convergence tests passed: 6/6
PASS - Detailed exit code logic verified
AWS resources created or modified: 0
```

This simulation demonstrates the meaning
of Terraform's detailed exit codes.

It does not establish actual live
infrastructure convergence.

## 25.6 Remote State Metadata Verification

After approved live deployment, the
official state-object metadata verification
procedure is:

```bash
read -r -p 'Verified backend bucket: ' STATE_BUCKET

aws s3api head-object \
    --bucket "$STATE_BUCKET" \
    --key module1/lab4a/terraform.tfstate \
    --region us-east-1 \
    --query '{Version:VersionId,Encryption:ServerSideEncryption,Modified:LastModified}'
```

The expected metadata includes:

- State object version.
- Server-side encryption.
- Last modification timestamp.

The head-object command retrieves
metadata rather than the raw state file.

## 25.7 Convergence Status

Live convergence remains outstanding.

The application-directory plan proposed
twenty-four additions.

A future successful live Gate 11
convergence plan must propose no changes.

---

# 26. Troubleshooting Procedures

## 26.1 Internet Gateway Already Attached

Problem:

AWS reports that an Internet Gateway
is already attached to the VPC.

Required response:

- Verify the exact VPC identifier.
- Inspect Terraform state.
- Inspect any partial deployment.
- Determine existing resource ownership.
- Do not detach an unknown gateway.

## 26.2 RouteAlreadyExists

Problem:

The proposed route already exists.

Required response:

- Inspect the route table.
- Inspect Terraform state.
- Identify which configuration manages the route.
- Do not blindly delete the existing route.

## 26.3 Association Conflict

Problem:

A subnet already has an association
that conflicts with the proposed one.

Required response:

- Determine whether the association is
  implicit or explicit.
- Verify the existing route table.
- Inspect Terraform ownership.
- Prepare an approved corrective plan.

## 26.4 Blackhole Route

Problem:

A route points toward an unavailable
target.

Required response:

- Verify target existence.
- Verify target attachment.
- Investigate the cause.
- Do not blindly replace the route.

## 26.5 Invalid for_each

Problem:

Terraform cannot correctly process the
resource collection.

Required response:

- Verify Gate 10 subnet resource names.
- Verify Availability Zone keys.
- Verify the collection reference.
- Confirm the expected resource map.

## 26.6 Unexpected Private Default Route

Problem:

A private route table contains an
unexpected Internet default route.

Required response:

- Stop further changes.
- Investigate possible infrastructure drift.
- Investigate unauthorized modifications.
- Preserve existing evidence.
- Prepare an approved corrective plan.

## 26.7 AccessDenied

Problem:

The current identity lacks a required
permission.

Required response:

- Identify the required operation.
- Verify the approved deployment identity.
- Request narrowly scoped approved permissions.
- Do not modify IAM privileges without authorization.

## 26.8 State Lock Error

Problem:

Terraform cannot acquire the state lock.

Required response:

- Follow Gate 9 lock investigation procedures.
- Determine whether another operation is active.
- Preserve state and locking evidence.
- Do not bypass locking.

## 26.9 No Internet Connectivity Test Possible

Problem:

No EC2 instance exists to conduct
an Internet connectivity test.

Required response:

Recognize that this is expected during
Gate 11.

Connectivity testing occurs in later
gates after compute infrastructure
is established.

---

# 27. Sith Infrastructure Policy

A route table change can disrupt an
entire application tier.

A default route is not merely an
inconsequential string in a configuration file.

Infrastructure changes must be reviewed
and authorized.

## Required Incident Response

1. Stop further infrastructure changes.
2. Preserve Terraform configuration.
3. Preserve Terraform state.
4. Review the reported error.
5. Inspect Terraform-managed infrastructure.
6. Independently inspect AWS.
7. Identify the underlying cause.
8. Prepare a corrective plan.
9. Obtain required approval.
10. Implement authorized corrections.
11. Verify the corrected infrastructure.
12. Confirm convergence.

## Prohibited Actions

Do not modify the main route table
merely to make a test pass.

Do not detach an unknown Internet Gateway.

Do not blindly delete route associations.

Do not open private subnet Internet
routing to conceal a configuration problem.

Do not delete authoritative state.

Do not disable state locking.

Do not destroy unrelated infrastructure.

Do not substitute the separate Bash-created
VPC for the Terraform-managed application.

Chewbacca does not recognize a networking
error as authorization to dismantle
the network.

---

# 28. Operational Command Reference

The following commands summarize the
operational procedures studied during
Gate 11.

Deployment-dependent commands are
reference material unless their
required preconditions have been met.

| Operation | Command |
|---|---|
| Display working directory | pwd |
| Display Terraform version | terraform version |
| Verify AWS identity | aws sts get-caller-identity |
| Display workspace | terraform workspace show |
| Format HCL | terraform fmt |
| Check formatting | terraform fmt -check |
| Validate HCL | terraform validate |
| List managed resources | terraform state list |
| Display Terraform outputs | terraform output |
| Retrieve VPC identifier | terraform output -raw vpc_id |
| Generate saved plan | terraform plan -lock-timeout=30s -out=gate11.tfplan |
| Review saved plan | terraform show gate11.tfplan |
| Apply approved plan | terraform apply -lock-timeout=30s gate11.tfplan |
| Check convergence | terraform plan -lock-timeout=30s -detailed-exitcode |
| Describe Internet Gateways | aws ec2 describe-internet-gateways |
| Describe route tables | aws ec2 describe-route-tables |
| Verify state metadata | aws s3api head-object |
| Verify bucket versioning | aws s3api get-bucket-versioning |
| Inspect state version history | aws s3api list-object-versions |
| Run Terraform tests | terraform test |
| Display Git changes | git --no-pager diff |
| Display Git status | git status --short |
| Verify ignored files | git check-ignore -v |

---

# 29. Written Assessment

## Question 1

### What makes a subnet public?

A route to an Internet Gateway makes a
subnet public. Actual IPv4 Internet
connectivity also requires public
addressing and permitted traffic.

Score: 1/1

---

## Question 2

### Does public IP assignment create a route?

No. Public IP assignment provides public
addressing but does not establish a route.

Score: 1/1

---

## Question 3

### Which route wins for 10.20.21.10?

The local 10.20.0.0/16 route wins because
/16 is more specific than /0.

Score: 1/1

---

## Question 4

### What does 0.0.0.0/0 mean?

0.0.0.0/0 represents the default IPv4
destination prefix. It matches all possible
IPv4 addresses, covering approximately
4.29 billion addresses, and is used when
no more specific matching route takes
precedence.

Score: 1/1

The original response correctly explained
that the prefix matches all possible IPv4
addresses.

The submitted answer incorporates the
recommended terminology refinement.

---

## Question 5

### How many route tables exist?

Four route tables, including the
automatically created main route table
and three Terraform-managed custom
route tables.

Score: 1/1

---

## Question 6

### Why not modify main?

We preserve the main route table to
maintain its default behavior and
prevent unintended routing changes
to implicitly associated subnets.

Score: 1/1

---

## Question 7

### Can three subnets share one route table?

Yes. Multiple subnets can share the
same route table.

Score: 1/1

---

## Question 8

### Can one subnet use two effective route tables?

No. Each subnet can have only one
effective route table at a time.

Score: 1/1

---

## Question 9

### What is each.value.id in an association?

each.value.id retrieves the identifier
of the current Terraform-managed subnet
being associated with a route table.

Score: 1/1

---

## Question 10

### Can Private 1 reach Private 2?

Yes. Local VPC routing permits communication
between Private 1 and Private 2, but security
controls determine whether that communication
succeeds.

Score: 1/1

---

## Question 11

### Why no NAT?

A NAT Gateway is not required for the
current public application tier.

Private Internet egress is deferred.

Score: 1/1

---

## Question 12

### How many managed resources after Gate 11?

Twenty-four Terraform-managed resources:
ten from Gate 10 plus fourteen from Gate 11.

Score: 1/1

---

# 30. Assessment Results

| Question | Subject | Score |
|---|---|---:|
| 1 | Public subnet requirements | 1/1 |
| 2 | Public IP assignment versus routing | 1/1 |
| 3 | Longest-prefix matching | 1/1 |
| 4 | Default IPv4 destination prefix | 1/1 |
| 5 | Route table inventory | 1/1 |
| 6 | Main route table preservation | 1/1 |
| 7 | Multiple subnet associations | 1/1 |
| 8 | Effective route table limitations | 1/1 |
| 9 | Terraform resource references | 1/1 |
| 10 | Private subnet communication | 1/1 |
| 11 | NAT Gateway requirements | 1/1 |
| 12 | Managed resource inventory | 1/1 |
| Total | Written Assessment | 12/12 |

```text
Written Assessment: 12/12
Percentage: 100%
Instructional Grade: A+
Incorrect Answers: 0
Points Deducted: 0
```

This is a supplemental instructional
assessment grade, not an official
grade issued by the instructor.

---

# 31. Master Vocabulary Glossary

| Term | Definition |
|---|---|
| Internet Gateway | A VPC component that enables appropriately configured Internet communication. |
| VPC | A logically isolated virtual network in AWS. |
| Subnet | A smaller network segment within a VPC. |
| Public subnet | A subnet with a route to an Internet Gateway. |
| Private subnet | A subnet without a direct route to an Internet Gateway. |
| Route | An instruction directing network traffic toward a destination. |
| Route table | A collection of routing instructions. |
| Main route table | The automatically created default VPC route table. |
| Custom route table | A separately created route table for designated subnets. |
| Local route | A route permitting traffic within the VPC. |
| Default route | A fallback route selected when no more specific route matches. |
| Destination prefix | An address range to which a route applies. |
| Route target | The destination component to which matching traffic is directed. |
| CIDR | Classless Inter-Domain Routing notation for IP address ranges. |
| IPv4 | Internet Protocol version 4. |
| Public IPv4 address | An IPv4 address usable for appropriately configured public Internet communication. |
| Elastic IP | A static public IPv4 address allocation in AWS. |
| Longest-prefix matching | Selecting the most specific matching destination prefix. |
| Availability Zone | An isolated infrastructure location within an AWS Region. |
| Explicit association | Direct assignment of a subnet to a route table. |
| Implicit association | Automatic use of the main route table. |
| Effective route table | The route table currently used by a subnet. |
| NAT Gateway | An AWS service that can provide outbound connectivity for private resources. |
| Egress | Network traffic leaving a resource or network. |
| Ingress | Network traffic entering a resource or network. |
| Security group | A stateful virtual firewall controlling permitted resource traffic. |
| Network ACL | A stateless subnet-level traffic control mechanism. |
| Host firewall | A firewall operating within a host operating system. |
| Resource declaration | HCL code defining infrastructure Terraform should manage. |
| Resource instance | An individual managed instance of a resource declaration. |
| Resource object | Terraform's representation of a resource and its attributes. |
| Resource identifier | A unique identifier assigned to an infrastructure resource. |
| Resource address | Terraform's internal address for a managed resource instance. |
| Resource attribute | Information associated with an infrastructure resource. |
| for_each | Terraform construct creating instances for collection members. |
| each.key | The current collection member's key. |
| each.value | The current collection member's value. |
| Dependency | A relationship requiring another resource or operation. |
| Dependency graph | Terraform's representation of resource dependencies. |
| Implicit dependency | A dependency established through a resource reference. |
| Explicit dependency | A dependency directly declared in configuration. |
| Standalone route | A route managed using a separate aws_route resource. |
| Inline route | A route declared inside a route table resource. |
| Competing ownership | Multiple management declarations attempting to control the same configuration. |
| Tag | Metadata attached to an AWS resource. |
| Output | Information Terraform makes available after configuration evaluation and deployment. |
| Output map | An output containing associated keys and values. |
| Formatting | Standardizing code presentation. |
| Validation | Checking configuration syntax and internal consistency. |
| Provider | A Terraform component that communicates with an infrastructure platform. |
| Provider schema | Rules defining the provider's supported arguments and attributes. |
| Provider lock file | A file recording provider dependency selections and checksums. |
| Execution plan | Terraform's calculated proposed infrastructure changes. |
| Saved plan | A file containing a specific calculated execution plan. |
| Incremental plan | A plan extending or changing an existing infrastructure baseline. |
| Cumulative plan | A plan proposing resources from multiple stages together. |
| Known value | Information available during planning. |
| Unknown value | Information not yet determined during planning. |
| Apply | Implementing Terraform's proposed infrastructure changes. |
| Partial deployment | An operation in which some resources were implemented before a failure. |
| Mock provider | A simulated provider used to test configuration behavior. |
| Mock deployment | Simulated infrastructure creation without deploying real resources. |
| Assertion | A programmed condition that must be satisfied. |
| Override | A supplied value replacing a generated or default value. |
| Test fixture | Prepared fictional or controlled data used for testing. |
| Positive test | A test confirming that correct information is accepted. |
| Negative test | A test confirming that incorrect information is rejected. |
| JSON | A structured data format used to exchange information. |
| Machine-readable | Information organized for automated interpretation. |
| Automated checker | A program that verifies specified conditions. |
| Independent verification | Comparing infrastructure information using a separate source. |
| Active route | A route with an available target. |
| Blackhole route | A route whose target is unavailable. |
| Infrastructure drift | A difference between actual and expected infrastructure. |
| Convergence | A successful plan finding no further infrastructure changes necessary. |
| Exit code | A numerical indication of a command's result. |
| Backend | The mechanism Terraform uses to store its state. |
| Terraform state | Terraform's records of managed infrastructure. |
| State integrity | Maintaining accurate and trustworthy state records. |
| State lock | A mechanism preventing conflicting Terraform operations. |
| Lock timeout | The time allowed to acquire a state lock. |
| Versioning | Retaining multiple versions of stored objects. |
| Object version | A particular saved version of an S3 object. |
| Delete marker | A record indicating an object is deleted from its current visible location. |
| Metadata | Information describing an object or resource. |
| Encryption | Encoding information to protect its confidentiality. |
| Account guard | A restriction preventing operations against an unexpected account. |
| Read-only operation | An operation retrieving information without modifying resources. |
| State preservation | Protecting state records from unintended changes. |
| Sanitization | Removing sensitive or unnecessary information from reports. |
| Least privilege | Granting only permissions necessary for approved responsibilities. |
| Troubleshooting | Investigating the cause of a technical problem. |
| Remediation | Correcting an identified problem. |
| Corrective plan | A reviewed plan addressing a configuration or infrastructure problem. |
| Incident response | An organized procedure for investigating and resolving problems. |
| Teardown | Removal of infrastructure or simulated resources after authorized use. |
| Git diff | A command displaying differences between file versions. |
| Git pager | A utility displaying lengthy Git output one screen at a time. |
| Git ignore | Rules excluding designated files from normal Git tracking. |

---

# 32. Security and Infrastructure Preservation

The following security practices were
maintained throughout the supplemental
Gate 11 exercises:

- Actual AWS account identifiers were
  excluded from submission evidence.

- Actual S3 bucket names were excluded.

- AWS credentials were not submitted.

- Private Terraform variable files
  remained ignored.

- Backend configuration remained ignored.

- Saved binary plans remained ignored.

- Raw Terraform state was not submitted.

- Historical state and lock object
  contents were not submitted.

- Supplemental testing files remained
  inside the ignored preview directory.

- The existing Gate 10 HCL was preserved.

- The existing provider dependency
  selection was retained.

- The main route table was not modified.

- No private Internet route was added.

- No NAT Gateway was created.

- No EC2 instance was created.

- No Application Load Balancer was created.

- No Aurora database was created.

- No unauthorized security group changes
  were performed.

- No unrelated VPC was modified.

- No live Terraform apply was performed.

- No IAM permissions were changed.

- No state or historical lock versions
  were deleted.

The application-directory plan produced
lock history consistent with normal
Terraform operation.

The final inspection confirmed that
no active lock remained.

---

# 33. Practical Verification Summary

## 33.1 Supplemental Checks

| Exercise | Passed | Total |
|---|---:|---:|
| Longest-prefix matching | 6 | 6 |
| Main and custom route tables | 8 | 8 |
| Internet Gateway declaration | 6 | 6 |
| Three route table declarations | 8 | 8 |
| Public default route | 8 | 8 |
| Complete routing and association configuration | 10 | 10 |
| Output declarations | 7 | 7 |
| Saved-plan verification | 32 | 32 |
| Mock deployment assertions | 10 | 10 |
| Simulated routing checker | 18 | 18 |
| Backend preservation | 13 | 13 |
| Convergence simulation | 6 | 6 |
| Total | 132 | 132 |

## 33.2 Additional Verification

The following additional results were
obtained outside the numbered
132-check supplemental total:

| Verification | Result |
|---|---|
| Terraform formatting | PASS |
| Terraform formatting check | PASS |
| Terraform validation | PASS |
| Existing configuration integrity | PASS |
| Provider initialization | PASS |
| Preliminary plan generation | PASS |
| Saved-plan Git protection | PASS |
| Mock test execution | PASS |
| Final backend history recheck | PASS |
| Final workspace verification | PASS |
| Final configuration Git status | Correct |

## 33.3 Combined Instructional Results

| Category | Passed | Total |
|---|---:|---:|
| Supplemental practical verification | 132 | 132 |
| Written assessment | 12 | 12 |
| Combined instructional checks and answers | 144 | 144 |

```text
Supplemental practical checks: 132/132 PASS
Written assessment: 12/12
Instructional grade: A+
Combined success rate: 100%
```

These measurements are supplemental
instructional results.

They do not constitute official
acceptance of the outstanding live
deployment requirements.

---

# 34. Official Completion Checklist

The following checklist distinguishes
completed configuration work from
outstanding live infrastructure work.

## Official Preflight

- [x] Correct application directory identified.
- [x] Terraform version verified.
- [x] AWS account verified.
- [x] AWS region verified.
- [x] Default workspace verified.
- [x] Application backend verified.
- [x] Existing Gate 10 configuration preserved.
- [ ] Approved deployment identity established.
- [ ] Complete deployment permission and override preflight.
- [ ] Ten live Gate 10 resources verified.
- [ ] Gate 10 zero-change plan verified.
- [ ] Live Gate 10 VPC and routing baseline verified.

## Configuration

- [x] Internet Gateway declared.
- [x] Three custom route tables declared.
- [x] Public default route declared.
- [x] Nine subnet associations declared.
- [x] Complete routing.tf created.
- [x] Four outputs appended.
- [x] Five Gate 10 outputs preserved.
- [x] Terraform formatting passed.
- [x] Terraform validation passed.
- [x] Main route table left unmanaged by this configuration.

## Planning

- [x] Isolated preliminary saved plan generated.
- [x] Cumulative 24-resource plan verified.
- [x] No unexpected planned resources identified.
- [x] No modifications proposed.
- [x] No destructions proposed.
- [ ] Official incremental 14-resource plan generated.
- [ ] Official saved plan reviewed and approved.

## Deployment

- [x] Mock deployment completed.
- [x] Ten mock assertions passed.
- [ ] Official live Terraform apply completed.

## Independent Verification

- [x] Supplemental routing checker simulation passed.
- [x] Four incorrect routing scenarios rejected.
- [ ] Live AWS Internet Gateway verified.
- [ ] Four actual AWS route tables verified.
- [ ] Nine actual subnet associations verified.
- [ ] Actual route targets and states verified.
- [ ] No NAT or EC2 in the deployed application VPC verified.
- [ ] Official live routing checker passed.
- [ ] Live AWS screenshots obtained.

## State and Convergence

- [x] Backend configuration verified.
- [x] Bucket versioning verified.
- [x] Initial application state history inspected.
- [x] Final lock history inspected.
- [x] No active lock at final inspection.
- [x] Convergence exit-code simulation completed.
- [ ] Live state object metadata verified.
- [ ] Live zero-change convergence plan verified.
- [ ] Deployed infrastructure and state retained for Gate 12.

## Assessment and Submission

- [x] Twelve written assessment questions completed.
- [x] Supplemental instructional assessment graded.
- [x] Sanitized verification results documented.
- [x] Outstanding requirements documented.
- [ ] GitHub submission committed and pushed.
- [ ] GitHub submission independently verified.
- [ ] Required live evidence submitted through approved class channel.

---

# 35. Outstanding Requirements

The following official requirements remain
outstanding:

1. Establish the approved deployment identity.

2. Complete the required permission and
   override preflight.

3. Establish and independently verify the
   ten-resource Gate 10 live baseline.

4. Confirm a zero-change Gate 10 plan.

5. Generate the official Gate 11 incremental
   saved plan containing fourteen additions,
   zero modifications and zero destructions.

6. Review and obtain approval for the
   official saved plan.

7. Apply the approved saved plan.

8. Independently verify the actual
   Internet Gateway attachment.

9. Verify the four actual AWS route tables.

10. Verify all nine actual explicit
    subnet associations.

11. Verify the active public default route
    and private local-only routing.

12. Execute the official live routing checker.

13. Verify live Terraform state metadata.

14. Verify zero-change infrastructure
    convergence.

15. Obtain and submit the required live
    infrastructure screenshots and checker
    evidence.

16. Retain the deployed infrastructure
    and protected state for Gate 12.

17. Obtain instructor acceptance of the
    completed official requirements and
    any supplemental evidence.

The absence of the live baseline is not
a demonstrated defect in the Gate 11 HCL.

However, successful validation, planning
and mock testing do not replace actual
deployment verification.

Gate 11 official completion is therefore
not claimed by this document.

---

# 36. Submission Inventory

The intended GitHub submission contains:

```text
module1/lesson4a_terraform/routing.tf
module1/lesson4a_terraform/outputs.tf
module1/lesson4a_terraform/gate11_answers.md
```

The routing.tf file contains the complete
Gate 11 routing configuration.

The outputs.tf file preserves the five
Gate 10 outputs and adds four Gate 11 outputs.

The gate11_answers.md file documents
the assessment, configuration, supplemental
verification and outstanding requirements.

## Files Excluded from Submission

```text
terraform.tfvars
backend.hcl
*.tfplan
*.tfstate
*.tfstate.*
.bootstrap-venv/
.terraform/
```

Actual identifiers, private backend
configuration, credentials and raw
infrastructure state are excluded.

## GitHub Submission Status

At the time this document was prepared,
the Gate 11 commit and push remained
pending.

Final commit and remote repository
verification will be performed separately.

No unverified commit identifier is
claimed in this document.

---

# 37. Conclusion

Gate 11 expanded the Balerica Bank
Terraform configuration to include
Internet Gateway and route table
functionality.

The configuration introduces fourteen
additional intended managed resource
instances while preserving the ten
resource instances declared during
Gate 10.

The cumulative intended architecture
contains twenty-four Terraform-managed
resources and nine outputs.

The completed configuration correctly
declares an Internet Gateway, three
custom route tables, one public default
route and nine explicit subnet associations.

The existing Gate 10 configuration
was preserved.

Terraform formatting and validation
completed successfully.

The isolated preliminary plan proposed
twenty-four additions, zero modifications
and zero destructions.

All thirty-two saved-plan verification
checks passed.

The mocked Terraform deployment passed
all ten assertions.

The supplemental routing checker accepted
the correct fictional architecture and
rejected four deliberately incorrect
configurations.

The backend preservation checks passed.

The final state and lock history inspection
showed no application state object and
no currently active lock.

The historical lock version and delete
marker were consistent with the observed
application-directory planning operation.

The convergence simulation correctly
demonstrated all three detailed Terraform
exit-code outcomes.

The written assessment received a
supplemental instructional grade of A+
with a score of twelve out of twelve.

The cumulative supplemental practical
verification score was 132 out of 132.

The configuration is prepared for
eventual approved deployment, subject
to completion of the outstanding
official prerequisites.

The official live Gate 11 deployment,
independent AWS verification, state
metadata verification and convergence
remain outstanding.

No official instructor approval,
live completion or acceptance of the
supplemental exercises is claimed.

---

# 38. References

## Official SEIR Foundations Assignment

Gate 11 — Internet Gateway and Route Tables

https://github.com/hasanjohnson-rgb/SEIR-Foundations/blob/main/module1/lesson4a_terraform/gate11.md

## AWS Documentation

Amazon VPC Route Tables

https://docs.aws.amazon.com/vpc/latest/userguide/VPC_Route_Tables.html

Internet Gateways

https://docs.aws.amazon.com/vpc/latest/userguide/VPC_Internet_Gateway.html

## Terraform AWS Provider Documentation

aws_route

https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/route

aws_route_table_association

https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/route_table_association

## HashiCorp Terraform Documentation

for_each Meta-Argument

https://developer.hashicorp.com/terraform/language/meta-arguments/for_each

Terraform Plan

https://developer.hashicorp.com/terraform/cli/commands/plan

Terraform Apply

https://developer.hashicorp.com/terraform/cli/commands/apply

Terraform Mock Providers

https://developer.hashicorp.com/terraform/language/tests/mocking

Terraform S3 Backend

https://developer.hashicorp.com/terraform/language/backend/s3

---

# Final Instructional Summary

Student: T. Hasan Johnson

Assignment: Gate 11 — Internet Gateway and Route Tables

Supplemental Practical Verification: 132/132 PASS

Written Assessment: 12/12

Instructional Grade: A+

Written Assessment Percentage: 100%

Combined Instructional Checks and Answers: 144/144

New Intended Managed Resources: 14

Cumulative Intended Managed Resources: 24

Terraform Outputs: 9

Configuration Validation: PASS

Mock Deployment: PASS

Final Backend Recheck: PASS

Live Deployment: Outstanding

Official Instructor Acceptance: Outstanding

GitHub Submission: Pending at document preparation

Next Assignment:

Gate 12 — Security Groups and EC2 Deployment

---

END OF GATE 11 DOCUMENTATION