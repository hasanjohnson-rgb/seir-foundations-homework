# SEIR Foundations — Lesson 4B (Week 11)

## GitHub Actions with Terraform

**Student:** Dr. T. Hasan Johnson

**Deadline:** January 5, 2027, 9:00 AM Pacific

## Assignment Progress

| Requirement | Status |
|---|---|
| Seven GitHub Actions runs | 7/7 complete; spotter verification received |
| S3 static website | Complete: built, tested, personalized, destroyed, documented |
| Terraform Cert Sections 5–6 | Complete: code and evidence included |
| AWS Terraform Section 4 | Complete: code and evidence included |
| CI/CD interview and spotter work | Spotter check complete; two group meetings held; all 12 questions discussed; actual follow-up records pending |
| Maarek Sections 8 and 11 | Completed quizzes; screenshots included |
| BAM 11 extra credit | See the evidence and status table below |

## Existing Work

- [S3 Static Website](s3-static-site/)
- [Week 10 Terraform exercises](../%28Week%2010%29%20Lesson4a_Terraform/)
- [December 21 GitOps Lab](https://github.com/hasanjohnson-rgb/terraform-github-actions-lab-12-21-26)
- [December 22 Actions Practice Lab](https://github.com/hasanjohnson-rgb/actions-practice-12-22-26)

## Pipeline Run Evidence

| Run | Date | Repo URL | State key | Stamp | Spotter | VPC ID | Destroyed? |
|---|---|---|---|---|---|---|---|
| 01 | 2026-12-24 | [Repository](https://github.com/hasanjohnson-rgb/wk11-run01-THJ) | `wk11/run01/terraform.tfstate` | 19:06 PST | Ben Tucker | `vpc-0075515dd4b621a2a` | Yes |
| 02 | 2026-12-24 | [Repository](https://github.com/hasanjohnson-rgb/wk11-run02-THJ) | `wk11/run02/terraform.tfstate` | 20:16 PST | Not individually required | `vpc-0e410211b94851ee0` | Yes |
| 03 | 2026-12-24 | [Repository](https://github.com/hasanjohnson-rgb/wk11-run03-THJ) | `wk11/run03/terraform.tfstate` | 20:35 PST | Not individually required | `vpc-02c3607bead29b64d` | Yes |
| 04 | 2026-12-24 | [Repository](https://github.com/hasanjohnson-rgb/wk11-run04-THJ) | `wk11/run04/terraform.tfstate` | 20:54 PST | Not individually required | `vpc-0c11e1c48ade62cd4` | Yes |
| 05 | 2026-12-24 | [Repository](https://github.com/hasanjohnson-rgb/wk11-run05-THJ) | `wk11/run05/terraform.tfstate` | 21:12 PST | Not individually required | `vpc-0655230b46720bf57` | Yes |
| 06 | 2026-12-24 | [Repository](https://github.com/hasanjohnson-rgb/wk11-run06-THJ) | `wk11/run06/terraform.tfstate` | 21:26 PST | Not individually required | `vpc-0135d83cfb4415f16` | Yes |
| 07 | 2026-12-24 | [Repository](https://github.com/hasanjohnson-rgb/wk11-run07-THJ) | `wk11/run07/terraform.tfstate` | 21:37 PST | Not individually required | `vpc-0ed34a2572254fbc8` | Yes |

## Pipeline Evidence Links

| Run | Commit | Deploy workflow | Destroy workflow | Screenshots |
|---|---|---|---|---|
| 01 | [377537b](https://github.com/hasanjohnson-rgb/wk11-run01-THJ/commit/377537b) | [Success](https://github.com/hasanjohnson-rgb/wk11-run01-THJ/actions/runs/51716629658) | [Success](https://github.com/hasanjohnson-rgb/wk11-run01-THJ/actions/runs/51719057288) | [4 screenshots](runs/run01/) |
| 02 | [df79dae](https://github.com/hasanjohnson-rgb/wk11-run02-THJ/commit/df79dae) | [Success](https://github.com/hasanjohnson-rgb/wk11-run02-THJ/actions/runs/51723412257) | [Success](https://github.com/hasanjohnson-rgb/wk11-run02-THJ/actions/runs/51724754076) | [4 screenshots](runs/run02/) |
| 03 | [fd6a32b](https://github.com/hasanjohnson-rgb/wk11-run03-THJ/commit/fd6a32b) | [Success](https://github.com/hasanjohnson-rgb/wk11-run03-THJ/actions/runs/51725776339) | [Success](https://github.com/hasanjohnson-rgb/wk11-run03-THJ/actions/runs/51726980936) | [4 screenshots](runs/run03/) |
| 04 | [36d8419](https://github.com/hasanjohnson-rgb/wk11-run04-THJ/commit/36d8419) | [Success](https://github.com/hasanjohnson-rgb/wk11-run04-THJ/actions/runs/51728164383) | [Success](https://github.com/hasanjohnson-rgb/wk11-run04-THJ/actions/runs/51728882129) | [4 screenshots](runs/run04/) |
| 05 | [d190290](https://github.com/hasanjohnson-rgb/wk11-run05-THJ/commit/d190290) | [Success](https://github.com/hasanjohnson-rgb/wk11-run05-THJ/actions/runs/51730302114) | [Success](https://github.com/hasanjohnson-rgb/wk11-run05-THJ/actions/runs/51731299827) | [4 screenshots](runs/run05/) |
| 06 | [c234b23](https://github.com/hasanjohnson-rgb/wk11-run06-THJ/commit/c234b23) | [Success](https://github.com/hasanjohnson-rgb/wk11-run06-THJ/actions/runs/51732090012) | [Success](https://github.com/hasanjohnson-rgb/wk11-run06-THJ/actions/runs/51732724693) | [4 screenshots](runs/run06/) |
| 07 | [dc42b2f](https://github.com/hasanjohnson-rgb/wk11-run07-THJ/commit/dc42b2f) | [Success](https://github.com/hasanjohnson-rgb/wk11-run07-THJ/actions/runs/51733485387) | [Success](https://github.com/hasanjohnson-rgb/wk11-run07-THJ/actions/runs/51734269019) | [4 screenshots](runs/run07/) |

## AWS Cleanup Verification

Verified on December 24, 2026 (Pacific Time).

- Seven successful Terraform plan and apply pipelines.
- Seven successful Terraform destroy workflows.
- All seven VPC deletions independently verified using AWS CLI.
- All 28 screenshot files accounted for.
- Temporary GitHub Actions IAM access key deleted.
- Terraform S3 state bucket preserved in eu-west-1.
- Spotter check complete; both group interview meetings held; written responses recorded, follow-up records pending.

## S3 Static Website — Section 7

- Website region: us-west-2.
- Remote state region: eu-west-1.
- State key: `wk11/s3-site/terraform.tfstate`.
- Single deployment: 9 resources added.
- Invert Colors button and custom error page tested.
- Homepage personalized with student name and Week 11.
- Header change: 0 added, 1 changed, 0 destroyed.
- Final destruction: 9 resources destroyed.
- Remaining managed website resources: 0.

### Evidence

- [Successful deployment](screenshots/s3_site_apply.jpg)
- [Personalized website](screenshots/s3_site_live.jpg)
- [Custom error page](screenshots/s3_site_error.jpg)
- [Header change and destruction](screenshots/s3_site_destroy.jpg)
- [Written answers](lesson4b_notes.md)

## Udemy Terraform Coursework

Previously completed Week 10 source code is preserved in the
Week 10 folder and copied into the required Week 11 structure.

| Coursework | Source code | Lecture evidence | Execution evidence |
|---|---|---|---|
| Terraform Certification Sections 5–6 | [Code](udemy/tf_cert/) | [Completed lectures](screenshots/Udemy_TFCert_Sections5-6.jpg) | [Execution](screenshots/Udemy_TFCert_run.jpg) |
| AWS Terraform Section 4 | [Code](udemy/aws_tf/) | [Completed lectures](screenshots/Udemy_AWSTF_Section4.jpg) | [Execution](screenshots/Udemy_AWSTF_run.jpg) |

New execution evidence was collected using a local random-pet
exercise and an AWS Terraform plan without redeploying EC2 resources.

## BAM 11 YAML Extra Credit

| Assignment | Evidence | Status |
|---|---|---|
| BAM 11.9 — YAML food table | [Code](food.yml), [Validation](bam11/screenshots/yaml_food.jpg) | Complete |
| BAM 11.10 — Six YAML drills | [Drill notes](drills_THasanJohnson.md), [History](bam11/screenshots/yaml_history.jpg) | Complete |
| BAM 11.10 — Report job | [Workflow](bam11/practice.yml), [Evidence](bam11/screenshots/yaml_new_job.jpg) | Complete |

- [YAML practice repository](https://github.com/hasanjohnson-rgb/wk11-yaml-THJ)
- [Successful three-job pipeline](https://github.com/hasanjohnson-rgb/wk11-yaml-THJ/actions/runs/52047092646)
- No AWS resources created during either BAM.

## BAM 11 Extra-Credit Evidence and Status

The screenshots already captured are retained in [the BAM evidence folder](bam11/screenshots/). The following records distinguish completed technical work from outstanding review or exact evidence requirements.

| BAM | Technical status | Evidence |
|---|---|---|
| 11.1 — Week 9 network pipeline | Deploy and destruction performed; final destruction completed in two stages | [Deploy](bam11/screenshots/BAM_11.1.jpg), [Destroy](bam11/screenshots/BAM_11.1_destroy.jpg) |
| 11.2 — Terraform failures | Six local failure/recovery drills performed; VPC and subnets destroyed | [Six screenshots](bam11/screenshots/) |
| 11.3 — Spotter triggers workflows | Spotter-dependent; pending | — |
| 11.4 — GitHub approval gate | Spotter-dependent; pending | — |
| 11.5 — Jira plan posting | Two automated Jira tickets created; lab VPC and temporary key removed | [Jira evidence](bam11/screenshots/BAM_11.5.jpg), [Repository](https://github.com/hasanjohnson-rgb/wk11-bam5-THJ) |
| 11.6 — Slack control room | Apply approved, another apply rejected, investigation demonstrated, destroy approved; exact four-run sequence not fully evidenced | [Slack and GitHub screenshots](bam11/screenshots/), [Repository](https://github.com/hasanjohnson-rgb/wk11-bam6-THJ) |
| 11.7 — OIDC | Main-branch login and deployment succeeded, non-main branch refused, IAM role and provider removed; combined evidence completed | [Combined evidence](bam11/screenshots/BAM_11.7.jpg), [Refused branch](bam11/screenshots/BAM_11.7_not_main.jpg), [Cleanup](bam11/screenshots/BAM_11.7_cleanup.jpg), [Repository](https://github.com/hasanjohnson-rgb/wk11-bam7-THJ) |
| 11.8 — PR security scan | Red-to-green scan, spotter review, merge, deployment, destruction and credential cleanup completed | [Red](bam11/screenshots/BAM_11.8a.jpg), [Combined evidence](bam11/screenshots/BAM_11.8b.jpg), [Spotter review](bam11/screenshots/BAM_11.8_spotter.jpg), [Pull request](https://github.com/hasanjohnson-rgb/wk11-bam8-THJ/pull/1) |
| 11.9 — YAML food | Completed | [YAML](food.yml), [PASS](bam11/screenshots/yaml_food.jpg) |
| 11.10 — YAML drills | Completed | [Drill notes](drills_THasanJohnson.md), [History](bam11/screenshots/yaml_history.jpg), [New job](bam11/screenshots/yaml_new_job.jpg) |
| 11.11 — Pipeline drills | Four failed pipelines repaired, resources destroyed and temporary key removed | [Drill notes](drills_THasanJohnson.md), [History](bam11/screenshots/drills_history.jpg), [Cleanup](bam11/screenshots/drills_cleanup.jpg), [Repository](https://github.com/hasanjohnson-rgb/wk11-drills-THJ) |

No additional optional drills are planned.

- [Archived BAM source code](bam11/)
- [BAM written reflections](lesson4b_notes.md)
- BAM 11.7 and 11.8 composite evidence is complete.
- BAM 11.8 [post-merge deployment](https://github.com/hasanjohnson-rgb/wk11-bam8-THJ/actions/runs/52677096775)
  and [destruction](https://github.com/hasanjohnson-rgb/wk11-bam8-THJ/actions/runs/52677351295) succeeded.
- BAM 11.8 Terraform state is empty, the VPC is gone, and temporary
  AWS access keys were removed.
- BAM 11.6 retains its available evidence; the exact four-run
  sequence was not fully demonstrated.
- Account numbers in archived configuration copies are masked.
  Original execution workspaces are preserved.

## Section 12 Evidence Checklist

| Requirement | Evidence | Status |
|---|---|---|
| Maarek Section 8 quiz | [Quiz](screenshots/Maarek_Section8_quiz.jpg) | Complete |
| Maarek Section 11 quiz | [Quiz](screenshots/Maarek_Section11_quiz.jpg) | Complete |
| Terraform Cert Sections 5–6 | [Code and evidence](udemy/tf_cert/) | Complete |
| AWS Terraform Section 4 | [Code and evidence](udemy/aws_tf/) | Complete |
| Week 7 | [Archive](../%28Week%2007%29%20Lesson4_VPC/) | Technical evidence archived |
| Week 8 | [Archive](../%28Week%2008%29%20Lesson4a_Terraform/) | Technical evidence archived |
| Week 9 | [Archive](../%28Week%2009%29%20Lesson4a_Terraform/) | 21 runs and BAM evidence archived |
| S3 website | [Evidence](s3-static-site/) | Complete |
| Four S3 questions | [Answers](lesson4b_notes.md) | Complete |
| Seven pipelines | [Runs](runs/) | Complete |
| Spotter verification | [Ben Tucker's screenshot](runs/run01/run01_spotter.jpg) | Complete |
| Run evidence table | Above | Complete |
| CI/CD interview | [Written responses and session record](cicd_interview_THasanJohnson.txt) | Two meetings held; 12/12 questions discussed; follow-up and interviewer details pending |
| Spotter and group log | [Log](spotter_THasanJohnson.txt) | Spotter and both group meetings recorded |
| Spotter outreach evidence | Not applicable | Not needed |

- Spotter checked Run 01.
- Group quiz: 12 of 12 questions covered during the first group interview, December 30, 2026, approximately 5:00 PM Pacific. The second group meeting took place December 31, approximately 4:15 PM Pacific, reviewing the study guide and discussing the questions again.
- Written responses are in the interview file; actual follow-up questions and some interviewer details were not recorded and remain to be confirmed. The group meeting dates and participants appear in the spotter and group log.
- Previously completed Terraform coursework preserved.
- Required reading/video completion is student-confirmed. Final interview credit depends on the actual interviewer and follow-up information required by Section 10.
- S3 website destroyed; Terraform website state empty.
- All seven pipeline VPC deletions verified.
- Temporary Week 11 IAM access key deleted.
- Submission deadline: January 5, 2027, 9 AM Pacific.
