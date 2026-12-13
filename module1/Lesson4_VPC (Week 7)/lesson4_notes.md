# Module 1 — Lesson 4: VPC
## Week 7 — Hasan Johnson

## How I put each EC2 in a different public subnet

I manually created my VPC, SEIR-Net-Hasan, using the CIDR block 10.174.0.0/16 in the us-east-1 region.

During the EC2 launch process, I selected my VPC under Network settings and placed each instance in a different public subnet.

I placed instance A in public-a (10.174.1.0/24) in us-east-1a, instance B in public-b (10.174.2.0/24) in us-east-1b, and instance C in public-c (10.174.3.0/24) in us-east-1c.

I enabled automatic public IPv4 assignment for all three public subnets and enabled DNS hostnames for my VPC.

I attached an Internet Gateway to my VPC and configured the public route table with a default route of 0.0.0.0/0 pointing to the Internet Gateway.

I associated all three public subnets with the public route table and created a security group allowing inbound HTTP traffic on port 80 from my IP address.

I used the class user-data script to automatically install Apache and generate the class lab webpage on each instance.

One issue I encountered was locating the Public IPv4 DNS field because the AWS console displayed it as Public DNS. I resolved this by locating the correct DNS address in the instance summary and adding the http:// prefix.

I captured screenshots of the class webpages showing the private IP addresses, Availability Zones, VPC ID, browser address bar, and computer clock.

After completing the lab, I terminated all three EC2 instances, verified that no EBS volumes, Elastic IPs, or NAT Gateways remained in us-east-1, and deleted my lab VPC.

My initial AWS billing review showed an estimated grand total of $0.00. I scheduled a follow-up billing review in 48 hours to check for delayed charges.


## BAM 7.1 — Check Your Math with Python

### Network Configuration

- Region: us-east-1
- VPC Name: SEIR-Net-Hasan
- VPC CIDR: 10.174.0.0/16
- Public subnets: 3
- Private subnets: 6
- Total subnets: 9

### Hand Calculations

**Public Subnet A: 10.174.1.0/24**

- Network bits: 24
- Host bits: 32 − 24 = 8
- Subnet mask: 255.255.255.0
- Total addresses: 2^8 = 256
- AWS reserved addresses: 5
- AWS usable addresses: 256 − 5 = 251
- Usable range: 10.174.1.4–10.174.1.254

**Private Subnet 2 B: 10.174.22.0/24**

- Network bits: 24
- Host bits: 32 − 24 = 8
- Subnet mask: 255.255.255.0
- Total addresses: 2^8 = 256
- AWS reserved addresses: 5
- AWS usable addresses: 256 − 5 = 251
- Usable range: 10.174.22.4–10.174.22.254

### Python Validation Results

The Python script confirmed the calculated subnet masks and usable address counts for both subnets. All nine subnets passed validation, providing a combined total of 2,259 AWS-usable IPv4 addresses.

### Intentional Overlap Test

I deliberately changed Public Subnet B from 10.174.2.0/24 to 10.174.1.0/24, creating an overlap with Public Subnet A.

The script returned the following error:

    PLAN FAILED:
      - public-a 10.174.1.0/24 OVERLAPS public-b 10.174.1.0/24

This demonstrated that the Python script can detect overlapping network address ranges before infrastructure is deployed in AWS.

### Evidence

Screenshot: screenshots/BAM_7.1.jpg

Validation date: November 26, 2026

Execution environment: Local computer, VS Code, Bash and Python 3.

## BAM 7.2 — Jira Infrastructure Planning

### Jira Space Information

- Space name: SEIR-Net_HasanJohnson
- Space key: SNH
- Project methodology: Scrum
- AWS Region: us-east-1 (N. Virginia)
- VPC name: SEIR-Net-Hasan
- VPC CIDR: 10.174.0.0/16
- Story point estimation: Enabled
- Date completed: November 26, 2026
- Time zone: America/Los_Angeles (PST)

### Jira Work Items

| Key | Work Type | Summary | Story Points |
|---|---|---|---:|
| SNH-1 | Epic | Build us-east-1 VPC (10.174.0.0/16) | N/A |
| SNH-2 | Story | As the public tier, I need three public subnets across three Availability Zones to support internet-facing resources. | 3 |
| SNH-3 | Story | As the private application tier, I need three private subnets across three Availability Zones to support application resources. | 3 |
| SNH-4 | Story | As the private database tier, I need three isolated private subnets across three Availability Zones to support database resources. | 3 |
| SNH-5 | Task | [Shared] Create VPC SEIR-Net-Hasan (10.174.0.0/16) | 2 |
| SNH-6 | Task | [Shared] Create and attach Internet Gateway | 1 |
| SNH-7 | Task | [Public] Create and configure public route table | 2 |
| SNH-8 | Task | [Private1] [Private2] Create and configure private route table | 2 |
| SNH-9 | Task | [Public] Create public-a subnet (10.174.1.0/24) | 1 |
| SNH-10 | Task | [Public] Create public-b subnet (10.174.2.0/24) | 1 |
| SNH-11 | Task | [Public] Create public-c subnet (10.174.3.0/24) | 1 |
| SNH-12 | Task | [Private1] Create private1-a subnet (10.174.11.0/24) | 1 |
| SNH-13 | Task | [Private1] Create private1-b subnet (10.174.12.0/24) | 1 |
| SNH-14 | Task | [Private1] Create private1-c subnet (10.174.13.0/24) | 1 |
| SNH-15 | Task | [Private2] Create private2-a subnet (10.174.21.0/24) | 1 |
| SNH-16 | Task | [Private2] Create private2-b subnet (10.174.22.0/24) | 1 |
| SNH-17 | Task | [Private2] Create private2-c subnet (10.174.23.0/24) | 1 |

### Planning Summary

- Total Epics: 1
- Total Stories: 3
- Total Tasks: 13
- Total Work Items: 17
- Total Story Points: 25
- Parent Epic for all stories and tasks: SNH-1
- Initial Status: To Do

### Technical Planning

The Jira space organizes the proposed VPC infrastructure
into three network tiers: public, private application,
and private database. Each tier contains three subnets
distributed across us-east-1a, us-east-1b, and us-east-1c.

Each subnet task documents its CIDR block, subnet mask,
Availability Zone, total IPv4 addresses, AWS usable
IPv4 addresses, usable IP range, route table association,
automatic public IPv4 assignment setting, and completion
criteria.

The public subnets will use a public route table with
a default route targeting the Internet Gateway. The six
private subnets will use a private route table containing
only the local VPC route. No NAT Gateway is planned.

Jira provides a documented implementation plan before
AWS resources are deployed, allowing infrastructure
requirements, estimates, and completion criteria to
be reviewed and tracked.

### Screenshot Evidence

- [BAM_7.2a.jpg](screenshots/BAM_7.2a.jpg)
  - Complete Jira work item list and story point estimates.
  - Captured November 26, 2026, at 9:56 PM PST.

- [BAM_7.2b.jpg](screenshots/BAM_7.2b.jpg)
  - SNH-9 subnet task showing technical specifications,
    parent Epic, completion criteria, and story point estimate.
  - Captured November 26, 2026, at 10:03 PM PST.

### Result

BAM 7.2 completed. All 17 initial Jira work items
were created and the required screenshot evidence
was captured. AWS infrastructure deployment remains
pending change request approval.


## BAM 7.3 — Change Request and Peer Approval

- Change request: SNH-18
- Reviewer: John Walker
- Approval date: November 27, 2026
- Approval status: APPROVED

John asked whether visual confirmation could be added to the validation plan to verify that potentially billable resources were removed. I updated the validation plan to include timestamped screenshots of terminated EC2 instances, EBS volumes, Elastic IPs, NAT Gateways, VPC deletion, and AWS billing. I also scheduled a follow-up billing review to check for delayed charges.

## BAM 7.4 — Complete VPC Build and Rollback

- VPC name: SEIR-Net-Hasan
- VPC ID: vpc-0e6ff8fb563bc4e68
- Region: us-east-1
- CIDR: 10.174.0.0/16
- Public subnets: 3
- Private subnets: 6
- Route tables: 2 custom route tables
- Internet Gateway: igw-0f2ac7185bd675a6d

No architectural errors were discovered. I double-checked all nine subnet CIDR blocks, Availability Zones, route table associations, DNS settings, and Internet Gateway connectivity.

I completed the corresponding Jira infrastructure tasks and captured the VPC resource map.

I terminated all three EC2 instances and verified that no EBS volumes, Elastic IPs, or NAT Gateways remained in us-east-1. I then deleted the VPC and its associated networking resources. AWS did not refuse the deletion.

The initial billing review showed an estimated grand total of $0.00, with a follow-up review scheduled to check for delayed charges.

### Evidence

- BAM_7.3a.jpg
- BAM_7.3b.jpg
- BAM_7.4.jpg
- EC2_terminated.jpg
- EBS_cleanup.jpg
- EIP_cleanup.jpg
- NAT_cleanup.jpg
- VPC_cleanup.jpg
- Billing_cleanup.jpg


## BAM 7.6 — Plan as Code

- Jira space: SEIR-NetCode_HasanJohnson
- Space key: SNC
- Epic: SNC-1
- Tasks: SNC-2 through SNC-15
- Total tickets created: 15
- Execution date: November 28, 2026
- Dry run: Successful
- Jira verification: Successful
- Import state file: vpc-jira-import.json
- Evidence: screenshots/BAM_7.6.jpg

### 1. Which subnet task is more accurate, and why?

I compared my manually created subnet task SNH-9 with the Python-generated task SNC-7. Both contain accurate CIDR blocks, subnet masks, address counts, usable IP ranges, and public IPv4 settings.

However, my manually created task is more complete because it specifies the Availability Zone (us-east-1a), the exact route table name, and a story point estimate of 1. The automated task provides accurate network calculations but requires additional implementation details.

### 2. Where in the code would I add Availability Zones?

I would modify the build_items() function in vpc_to_jira.py. Specifically, I would add an Availability Zone mapping within the subnet task generation section and include the corresponding AZ in each task description.

### 3. Why does the script save vpc-jira-import.json after every ticket?

Saving after every ticket preserves a record of successfully created tickets if the script fails or is interrupted. This prevents accidental duplicate imports and allows me to identify exactly which tickets were created before the interruption.

### Troubleshooting

I initially copied the BAM 7.1 script into vpc_to_jira.py by mistake. I identified the problem during the dry run, replaced it with the correct BAM 7.6 script, and successfully repeated the validation before creating any Jira tickets.


## BAM 7.7 — Runbook Preparation (Steps 0–3)

- Operating system: Windows 11
- Shell: UCRT64 Bash in VS Code (Windows Bash environment)
- AWS CLI version: 2.42.4
- AWS caller identity: Verified
- Bash version: 5.3.15
- Script: create_balerica_vpc.sh
- Syntax check: SYNTAX OK
- Execution date: November 28, 2026
- Evidence: screenshots/BAM_7.7.jpg

All prerequisite checks passed. I downloaded the official script using curl and verified its syntax using bash -n.

No installation, credential, or CRLF line-ending problems were encountered. I initially had difficulty capturing all terminal output in one screenshot, which I resolved by running each verification command individually.

I stopped after Step 3 as instructed. The VPC creation script was not executed, and no AWS infrastructure was created.
