# Week 11 — YAML and Pipeline Drills

| YAML drill | My prediction | Loud or silent? | Did actionlint catch it? | Error or observation | Why it happened |
|---|---|---|---|---|---|
| 1 | Loud | Loud | Yes | Actionlint flagged indentation; GitHub failed | Tab instead of spaces |
| 2 | Loud | Loud | Yes | Actionlint and GitHub rejected the command | Unquoted colon |
| 3 | Silent | Loud | Yes | Invalid dependency rejected | Display name instead of job ID |
| 4 | Silent | Loud | Yes | Invalid context rejected | Misspelled github.actor |
| 5 | Silent | Silent | No | Job succeeded but omitted #1 | Hash interpreted as a comment |
| 6 | Loud | Silent | No | Push succeeded but no workflow started | Wrong branch name |

## Reflection

Drills 5 and 6 were especially difficult to notice because neither
produced an error message. On a real team, I would compare the actual
job name with the intended name and verify that every intended push
triggered a workflow. With large amounts of code, checking the actual
outcome is just as important as checking for successful execution.

## Report Job

Tested successfully on yaml-test, integrated into practice.yml,
and merged into main. All three jobs succeeded in sequence.

---

## BAM 11.11 — Break and Fix the Pipeline

Student: T. Hasan Johnson
Date: December 29, 2026

## Repository

https://github.com/hasanjohnson-rgb/wk11-drills-THJ

## Pipeline Drills

| Pipeline drill | My prediction | Step that failed | Exact error line | Was anything built or changed? | How I fixed it |
|---|---|---|---|---|---|
| 1. Missing AWS secret | Last step; no resources built | Configure AWS Credentials | 'aws-secret-access-key' must be provided if 'aws-access-key-id' is provided | No | Added the missing AWS secret access key and manually reran the workflow. |
| 2. Incorrect formatting | After pipeline checks; resources would be built | Terraform Format Check | Error: Terraform exited with code 3. | No | Ran terraform fmt, committed and pushed the correction. |
| 3. Incorrect resource reference | Terraform Plan; resources would be built | Terraform Validate | Error: Reference to undeclared resource | No | Corrected aws_vpc.exmaple.id to aws_vpc.example.id, committed and pushed. |
| 4. Incorrect S3 bucket | Terraform Validate; resources would be built | Terraform Init | Error: Failed to get existing workspaces: S3 bucket "***-nope" does not exist. | No | Removed the -nope suffix from the backend bucket reference, committed and pushed. |

## Commit History

| Drill | Break commit | Repair commit |
|---|---|---|
| 1 | 18eec40 | Added missing secret; manual rerun |
| 2 | e4b7ef3 | 6fa88af |
| 3 | cd511d0 | 52ae001 |
| 4 | a6dab55 | bc17679 |

## Reflection Questions

### 1. Did the Apply job run in any failed drill? What stopped it?

No, the Apply job did not run in any of the failed drills. There was a missing secret, unnecessary spaces, a reference to an undeclared resource, and an incorrect S3 state bucket reference. These errors prevented the Plan job from completing successfully, which prevented the Apply job from running.

### 2. Put the four drills in order from the earliest failing step to the latest. Why is earlier better?

The order is 1, 2, 4, 3: AWS Credentials, Terraform Format Check, Terraform Init, and Terraform Validate. It is better for the pipeline to fail early so that problems can be identified and repaired sooner, minimizing potential damage to infrastructure and avoiding unnecessary work.

## Required Evidence

- [drill1.jpg](bam11/screenshots/drill1.jpg)
- [drill2.jpg](bam11/screenshots/drill2.jpg)
- [drill3.jpg](bam11/screenshots/drill3.jpg)
- [drill4.jpg](bam11/screenshots/drill4.jpg)
- [drills_history.jpg](bam11/screenshots/drills_history.jpg)

## Final Cleanup

- All four failed pipelines successfully repaired.
- Final Terraform Destroy workflow successful.
- Terraform state verified empty.
- Remaining lab VPCs: 0.
- Remaining lab subnets: 0.
- Remaining temporary AWS access keys: 0.
- Temporary GitHub repository secrets removed.
- Shared S3 state bucket preserved.

## Implementation Note

The S3 bucket name was supplied through a GitHub secret
to protect the AWS account number. Drill 4 therefore
introduced the incorrect bucket suffix through the
workflow's backend configuration rather than hardcoding
the bucket name in main.tf.
