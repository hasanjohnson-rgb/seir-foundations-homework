# SEIR Foundations - Module 1, Lesson 4A
## Week 8: Catch Up, Then Terraform It

**Student:** Dr. T. Hasan Johnson
**Instructor:** Theo
**Completion date:** December 9, 2026
**Time zone:** America/Los_Angeles (PST)

## Homework Evidence Checklist

| Requirement | Status | Evidence |
|---|---|---|
| Week 7 homework | Previously submitted | ../lesson4_vpc/ |
| BAM_7.1-7.7 | Screenshots uploaded | ../lesson4_vpc/screenshots/ |
| BAM_7.5 teardown ticket due date | Complete - December 8, 2026 | Jira SNH-19 |
| Terraform prerequisite check | Complete | screenshots/tf_prereq_check.jpg |
| Class5 configuration | Complete | 0-Auth.tf and 1-VPC.tf in local class5 folder |
| Terraform initialization | Passed | AWS provider installed |
| Terraform validation | Passed | Configuration valid |
| Terraform plan | Passed | 1 to add, 0 to change, 0 to destroy |
| Terraform apply | Complete | screenshots/tf_apply.jpg |
| AWS console verification | Complete | screenshots/tf_vpc_console.jpg |
| Terraform notes | Complete | lesson4a_notes.md |
| Class VPC preserved | Yes | aws_vpc.app1 |
| Terraform state preserved | Yes | Local class5 state |

## Terraform Deployment Evidence

| Item | Result |
|---|---|
| Deployment date | December 9, 2026 |
| Deployment time | 12:23 PM PST |
| Time zone | America/Los_Angeles |
| AWS region | eu-west-1 (Ireland) |
| Terraform version | 1.17.3 |
| AWS provider version | 6.75.0 |
| AWS CLI version | 2.42.4 |
| Terraform resource | aws_vpc.app1 |
| VPC ID | vpc-0224171f22229162d |
| VPC CIDR | 10.32.0.0/16 |
| Plan result | 1 to add, 0 to change, 0 to destroy |
| Apply result | 1 added, 0 changed, 0 destroyed |
| State list | aws_vpc.app1 |
| AWS VPC status | Available |
| VPC IDs match | Yes |
| State location | Local class5/terraform.tfstate |
| VPC destroyed | No |

## VPC Tags

| Key | Value |
|---|---|
| Name | app1 |
| Owner | Chewbacca |
| Planet | Mustafar |
| Service | application1 |

## Screenshots

- [Terraform prerequisite check](screenshots/tf_prereq_check.jpg)
- [Terraform apply and state verification](screenshots/tf_apply.jpg)
- [AWS Ireland VPC console](screenshots/tf_vpc_console.jpg)

## Infrastructure Preservation

The class VPC and its Terraform state have been preserved
for the next classroom exercise. Sensitive state files
and AWS credentials must not be committed to GitHub.


## BAM_8.1 - Extra Credit

| Requirement | Result |
|---|---|
| Separate bam8_mine directory | Complete |
| Resource | aws_vpc.mine |
| VPC ID | vpc-0e69723966a64fb48 |
| CIDR | 10.174.0.0/16 |
| Owner | Chewbacca |
| Creation plan | 1 to add |
| Apply | 1 resource added |
| Destruction plan | 1 to destroy |
| Destroy | 1 resource destroyed |
| Final state list | Empty |
| Class VPC preserved | Verified available |
| Screenshot | [BAM_8.1.jpg](screenshots/BAM_8.1.jpg) |

Screenshot evidence includes the destruction plan
rather than the earlier state show output.
