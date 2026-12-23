# SEIR Foundations - Module 1, Lesson 4A
## Week 9: Build It, Check It, Destroy It

**Student:** Dr. T. Hasan Johnson
**Instructor:** Theo
**Started:** December 9, 2026
**Time zone:** America/Los_Angeles (PST)
**Deadline:** December 22, 2026, 9:00 AM PST

## Previous Homework

- [Week 7 Submission](https://github.com/hasanjohnson-rgb/seir-foundations-homework/tree/main/module1/lesson4_vpc)
- [Week 8 Submission](https://github.com/hasanjohnson-rgb/seir-foundations-homework/tree/week8-homework/module1/lesson4a_terraform)

## Previous Homework Verification

| Requirement | Status | Evidence |
|---|---|---|
| Week 7 homework | Previously submitted | Week 7 link above |
| BAM_7.1-7.7 | All screenshot files committed | Week 7 screenshots |
| Week 7 network architecture | CIDRs verified | Week 7 architecture document |
| BAM_7.4 | Individual subnet CIDRs not visible in screenshot | Week 7 evidence |
| BAM_7.5 | Due date updated to December 22 | screenshots/BAM_7.5_Week9.jpg |
| Week 8 homework | GitHub push verified | Week 8 link above |
| Terraform prerequisite check | Passed; redaction updated | screenshots/tf_prereq_check.jpg |
| Initial Class 5 apply | Complete | screenshots/tf_apply.jpg |
| Initial Class 5 console verification | Complete | screenshots/tf_vpc_console.jpg |
| BAM_8.1 | Teardown verified | screenshots/BAM_8.1.jpg |

## Verified Infrastructure Baseline

| Item | Result |
|---|---|
| Class 5 resource | aws_vpc.app1 |
| Class 5 region | eu-west-1 |
| Class 5 VPC ID | vpc-0224171f22229162d |
| Class 5 CIDR | 10.32.0.0/16 |
| Class 5 state | Remote S3 state preserved |
| Class 5 VPC status | Destroyed and verified |
| Assigned Week 7 CIDR | 10.174.0.0/16 |
| BAM_8.1 state list | Empty |
| BAM_8.1 AWS teardown | Verified December 9, 2026 |

BAM_8.1 screenshot shows the destruction plan rather
than the earlier state show output. Subsequent checks
confirmed an empty state list and no matching AWS VPC.

## Week 9 Required Evidence

| Requirement | Status | Evidence |
|---|---|---|
| Maarek Section 12 quiz | Complete - 7/7 (100%) | screenshots/Maarek_Section12_quiz.jpg |
| Maarek Section 13 quiz | Complete - 9/9 (100%) | screenshots/Maarek_Section13_quiz.jpg |
| Udemy Terraform Associate Sections 3-4 | Lectures complete - 21/21; practice documented | screenshots/Udemy_TFCert_Sections3-4.jpg |
| Udemy Terraform on AWS Sections 2-3 | Complete - 15/15 lectures; both AWS deployments verified and destroyed | screenshots/Udemy_AWSTF_Sections2-3.jpg |
| Required videos | Pending | Notes |
| Deep-dive reading | Pending | Notes |
| S3 bootstrap | Complete | screenshots/tf_bootstrap.jpg |
| Remote state migration | Complete | screenshots/tf_migrate.jpg |
| Network deployment | Complete; 18 resources verified | screenshots/tf_network_apply.jpg |
| Network console verification | Complete | screenshots/tf_network_console.jpg |
| Network destruction | Complete; 18 destroyed | screenshots/tf_destroy.jpg |
| S3 state bucket preserved | Verified | Notes |
| 21 Terraform deployments | 21 of 21 complete | runs/ |
| Terraform interview quiz | Complete - 12 of 12 | [Interview Answers](terraform_interview_THasanJohnson.txt) |
| Terraform notes | In progress | lesson4a_notes.md |

## 21 Deployment Runs

Starting CIDR: 10.174.0.0/16
Ending CIDR: 10.194.0.0/16

Maximum seven runs per calendar day.
Every run must end with destruction and an empty state list.

| Run | VPC CIDR | Resource Map | Saved Plan | Status |
|---|---|---|---|---|
| run01 | 10.174.0.0/16 | [Screenshot](runs/run01/run01_resource_map.jpg) | [Plan](runs/run01/tfplan-1796877347.txt) | Complete |
| run02 | 10.175.0.0/16 | [Screenshot](runs/run02/run02_resource_map.jpg) | [Plan](runs/run02/tfplan-1796879791.txt) | Complete - manual recovery |
| run03 | 10.176.0.0/16 | [Screenshot](runs/run03/run03_resource_map.jpg) | [Plan](runs/run03/tfplan-1796881902.txt) | Complete - manual recovery |
| run04 | 10.177.0.0/16 | [Screenshot](runs/run04/run04_resource_map.jpg) | [Plan](runs/run04/tfplan-1796883580.txt) | Complete |
| run05 | 10.178.0.0/16 | [Screenshot](runs/run05/run05_resource_map.jpg) | [Plan](runs/run05/tfplan-1796884447.txt) | Complete |
| run06 | 10.179.0.0/16 | [Resource Map](runs/run06/run06_resource_map.jpg) | [Plan](runs/run06/tfplan-1796924778.txt) | Complete - manual recovery |
| run07 | 10.180.0.0/16 | [Resource Map](runs/run07/run07_resource_map.jpg) | [Plan](runs/run07/tfplan-1796926286.txt) | Complete |
| run08 | 10.181.0.0/16 | [Resource Map](runs/run08/run08_resource_map.jpg) | [Plan](runs/run08/tfplan-1796927548.txt) | Complete |
| run09 | 10.182.0.0/16 | [Resource Map](runs/run09/run09_resource_map.jpg) | [Plan](runs/run09/tfplan-1796930343.txt) | Complete |
| run10 | 10.183.0.0/16 | [Resource Map](runs/run10/run10_resource_map.jpg) | [Plan](runs/run10/tfplan-1796931074.txt) | Complete |
| run11 | 10.184.0.0/16 | [Resource Map](runs/run11/run11_resource_map.jpg) | [Plan](runs/run11/tfplan-1796931873.txt) | Complete |
| run12 | 10.185.0.0/16 | [Resource Map](runs/run12/run12_resource_map.jpg) | [Plan](runs/run12/tfplan-1796934009.txt) | Complete |
| run13 | 10.186.0.0/16 | [Resource Map](runs/run13/run13_resource_map.jpg) | [Plan](runs/run13/tfplan-1797008400.txt) | Complete |
| run14 | 10.187.0.0/16 | [Resource Map](runs/run14/run14_resource_map.jpg) | [Plan](runs/run14/tfplan-1797009352.txt) | Complete |
| run15 | 10.188.0.0/16 | [Resource Map](runs/run15/run15_resource_map.jpg) | [Plan](runs/run15/tfplan-1797010274.txt) | Complete |
| run16 | 10.189.0.0/16 | [Resource Map](runs/run16/run16_resource_map.jpg) | [Plan](runs/run16/tfplan-1797010879.txt) | Complete |
| run17 | 10.190.0.0/16 | [Resource Map](runs/run17/run17_resource_map.jpg) | [Plan](runs/run17/tfplan-1797011431.txt) | Complete |
| run18 | 10.191.0.0/16 | [Resource Map](runs/run18/run18_resource_map.jpg) | [Plan](runs/run18/tfplan-1797012656.txt) | Complete |
| run19 | 10.192.0.0/16 | [Resource Map](runs/run19/run19_resource_map.jpg) | [Plan](runs/run19/tfplan-1797013741.txt) | Complete |
| run20 | 10.193.0.0/16 | [Resource Map](runs/run20/run20_resource_map.jpg) | [Plan](runs/run20/tfplan-1797143071.txt) | Complete |
| run21 | 10.194.0.0/16 | [Resource Map](runs/run21/run21_resource_map.jpg) | [Plan](runs/run21/tfplan-1797143834.txt) | Complete |

[Deployment run log](runs/run_log.md)

## Week 9 Extra Credit

| Assignment | Status |
|---|---|
| BAM_9.1 - Rename without destroying | Complete - [Evidence](screenshots/BAM_9.1.jpg) |
| BAM_9.2 - One NAT per AZ | Complete - [Resource map](screenshots/BAM_9.2.jpg) and [Destroy](screenshots/BAM_9.2_destroy.jpg) |
| BAM_9.3 - Automate the 21 runs | Complete - [Evidence](screenshots/BAM_9.3.jpg) |
| BAM_9.4 - Jira change control | Complete - [SNH-20](https://hasanjohnson.atlassian.net/browse/SNH-20) - [Evidence](screenshots/BAM_9.4.jpg) - [Approval](screenshots/BAM_9.4_approval.jpg) - [Apply](screenshots/BAM_9.4_apply.jpg) |
| BAM_9.5 - Jira approval gate | Complete - [SNH-21](https://hasanjohnson.atlassian.net/browse/SNH-21) - [Terminal](screenshots/BAM_9.5.jpg) - [Jira](screenshots/BAM_9.5_jira.jpg) |
| BAM_9.6 - Variables and validation | Complete - [Evidence](screenshots/BAM_9.6.jpg) |
| BAM_9.7 - Module refactoring | Complete - [Refactoring](screenshots/BAM_9.7.jpg) and [Destroy](screenshots/BAM_9.7_destroy.jpg) |

## Security and Operational Rules

- Follow IPAD: init, plan, apply, destroy.
- Read every plan before applying.
- Confirm the working directory before destroying.
- Never commit Terraform state, state backups, credentials,
  binary plan files, .tfvars files, or .terraform directories.
- Redact AWS account numbers from screenshots.
- Destroy temporary infrastructure after each exercise.
- Preserve the designated S3 backend bucket.
