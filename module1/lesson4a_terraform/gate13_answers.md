# SEIR Foundations — Module 1
# Special Lab 4A
# Gate 13 — Terraform Commands and Execution Plans

**Student:** Dr. T. Hasan Johnson
**Instructor:** Theo
**Date:** December 7, 2026
**AWS Region:** us-east-1
**Terraform Workspace:** default

---

## 1. Executive Summary

Gate 13 focuses on the professional operation,
maintenance, inspection and controlled modification
of Terraform-managed infrastructure.

The assignment introduces Terraform command
classification, execution plans, detailed exit codes,
resource addresses, controlled changes, saved plan
execution, configuration rollback, replacement
previews, destruction previews and state reconciliation.

All supplemental practical exercises and assessment
questions were completed successfully.

The official live AWS exercise requires an established
baseline of 29 deployed managed resources from Gate 12.

That live deployment remains outstanding.

Consequently, an isolated local Terraform sandbox
was established to demonstrate the required operational
procedures without modifying actual AWS infrastructure
or the existing S3 backend.

The supplemental exercises included actual Terraform
planning, saved plan execution, controlled modification,
rollback and convergence verification using Terraform's
built-in terraform_data resource.

Final supplemental practical results: 124/124.
Written assessment: 15/15.
Combined resolved checks: 139/139.

---

## 2. Official Assignment Reference

SEIR Foundations — Module 1 — Special Lab 4A — Gate 13:

https://github.com/hasanjohnson-rgb/SEIR-Foundations/blob/main/module1/lesson4a_terraform/gate13.md

The official assignment authorizes a temporary EC2
tag modification and its reversal under change control.

Replacement, destruction, import and state surgery
are outside the authorized scope of Gate 13.

The supplemental local exercises documented here
do not replace the official live AWS requirements.

---

## 3. Learning Objectives

- Distinguish Terraform command categories.
- Understand configuration validation.
- Inspect recorded infrastructure state.
- Interpret Terraform resource addresses.
- Understand execution plan symbols.
- Interpret detailed exit codes.
- Establish a no-change baseline.
- Limit infrastructure change scope.
- Generate and review saved execution plans.
- Understand sensitive plan artifacts.
- Develop automated plan verification logic.
- Execute reviewed saved plans.
- Verify resource identity after modification.
- Reverse changes through configuration.
- Preview replacement without executing it.
- Preview destruction without executing it.
- Understand refresh-only planning.
- Understand infrastructure drift.
- Preserve authoritative state and configuration.
- Apply professional troubleshooting procedures.

---

## 4. Technical Environment

| Component | Verified configuration |
|---|---|
| Operating system | Windows 11 |
| Terminal | UCRT64 Bash |
| Editor | Visual Studio Code |
| Terraform | v1.17.3 |
| AWS CLI | v2.42.4 |
| Python | v3.14.10 |
| AWS provider | v6.75.0 |
| AWS provider constraint | ~> 6.0 |
| AWS region | us-east-1 |
| Workspace | default |
| Remote backend | S3 |
| Git branch | main |
| Gate 12 baseline | 43d66f5 |

The Gate 12 baseline commit was:

43d66f55e2a13ef196e2751aa9ce6dc868dd3eab

Commit message:

Complete Lab 4A Terraform Gate 12

The existing Python environment included python-hcl2
for examining Terraform configuration.

---

## 5. Initial Environment Preflight

The initial preflight examined:

1. Correct project directory.
2. Terraform version.
3. AWS CLI version.
4. Python version.
5. AWS provider version.
6. Terraform workspace.
7. Git baseline.
8. Assignment directory cleanliness.
9. Unexpected Terraform environment overrides.
10. Terraform formatting.
11. Terraform configuration validation.

The existing Gate 12 Git baseline was preserved.

No unexpected Terraform environment variable overrides
were detected among the inspected variable names.

Terraform formatting passed.

Terraform validation returned:

```text
Success! The configuration is valid.
```

Initial environment checks: 11/11.

Terraform validation establishes configuration
consistency but does not independently verify every
referenced AWS resource.

---

## 6. Private AWS Identity and Backend Verification

Read-only AWS queries and local configuration
comparisons were performed.

The following checks passed:

1. AWS account matches expected account.
2. Configured AWS region is correct.
3. Correct Terraform workspace.
4. Expected Gate 08 backend bucket.
5. Correct backend state key.
6. Correct backend region.
7. Backend encryption configured.
8. State locking configured.
9. Backend account guard matches.
10. Initialized backend is S3.
11. Initialized backend matches configuration.
12. Actual S3 bucket region verified.
13. Actual S3 bucket versioning enabled.

Private identity and backend checks: 13/13.

Combined preflight checks: 24/24.

Actual account identifiers, bucket names and private
configuration values are omitted from this document.

These checks establish account and backend consistency.
They do not independently establish approval of the
deployment identity required by Gate 09.

---

## 7. Terraform Command Classification

Terraform commands can be divided into several
operational categories.

### Initialization and Preparation

| Command | Purpose |
|---|---|
| terraform version | Display installed version |
| terraform init | Initialize backend and dependencies |
| terraform init -upgrade | Reconsider dependency selections |
| terraform fmt | Format configuration |
| terraform fmt -check | Check formatting |
| terraform validate | Check configuration consistency |
| terraform providers | Display provider requirements |

### Inspection

| Command | Purpose |
|---|---|
| terraform workspace show | Identify active workspace |
| terraform console | Evaluate expressions |
| terraform output | Read recorded output values |
| terraform state list | List recorded resource addresses |
| terraform state show ADDRESS | Inspect recorded resource |
| terraform show | Display state |
| terraform show FILE | Inspect saved execution plan |

### Planning

| Command | Purpose |
|---|---|
| terraform plan | Calculate proposed changes |
| terraform plan -out=FILE | Generate saved execution plan |
| terraform plan -refresh-only | Preview state reconciliation |
| terraform plan -replace=ADDRESS | Preview replacement |
| terraform plan -destroy | Preview destruction |

### Execution and Recovery

| Command | Purpose |
|---|---|
| terraform apply FILE | Execute saved plan |
| terraform apply -refresh-only | Reconcile recorded state and outputs |
| terraform destroy | Execute infrastructure destruction |
| terraform import ADDRESS ID | Associate existing resource with state |
| terraform state mv | Change recorded resource address |
| terraform state rm | Remove recorded management association |
| terraform state push | Write state contents |
| terraform force-unlock LOCK_ID | Release a confirmed abandoned lock |

The command reference is not an execution script.

Specialized recovery and destructive operations require
appropriate authorization and operational justification.

The built-in Terraform command manual was successfully
examined using:

```bash
terraform -help
```

---

## 8. Recorded State and Resource Inventory

Terraform operates with three infrastructure
representations:

- Desired infrastructure described by configuration.
- Recorded infrastructure represented in Terraform state.
- Actual infrastructure observed through providers.

These representations do not necessarily agree.

The existing application state was inspected using:

```bash
terraform state list
```

Actual result:

```text
Exit code: 1
RESULT - No application state file found
Official deployed baseline not established
```

A repeated read-only inspection returned the same result.

The existing S3 backend remained configured and available.

No state repair, migration, deletion or replacement
operation was performed.

The absence of application state was consistent with
the outstanding Gate 12 deployment.

---

## 9. Intended Managed Infrastructure Inventory

| Gate | Infrastructure | Managed resources |
|---|---|---:|
| Gate 10 | VPC and nine subnets | 10 |
| Gate 11 | Internet Gateway and routing | 14 |
| Gate 12 | Security group, rules and EC2 | 5 |
| Total | Intended managed infrastructure | 29 |

Detailed inventory:

| Resource type | Quantity |
|---|---:|
| VPC | 1 |
| Public subnets | 3 |
| Private1 subnets | 3 |
| Private2 subnets | 3 |
| Internet Gateway | 1 |
| Route tables | 3 |
| Public default route | 1 |
| Route table associations | 9 |
| Security group | 1 |
| Ingress rules | 2 |
| Egress rule | 1 |
| EC2 instance | 1 |
| Total | 29 |

Additional data sources: 2.

Output declarations: 15.

Data sources are read operations and are not
independently managed AWS resources.

AWS-created default objects and EBS volumes represented
within the EC2 declaration are not separate Terraform
managed resource addresses in this lab.

---

## 10. Terraform Resource Addresses

A Terraform resource address identifies a resource
within the configuration and state.

Example:

```hcl
aws_subnet.public["us-east-1a"]
```

Components:

- aws_subnet: resource type.
- public: local resource name.
- us-east-1a: instance key.

An availability-zone-keyed address provides a stable
identity for each resource instance in a map.

Recorded state information does not independently
establish current AWS infrastructure conditions.

Official independent AWS inspection remains outstanding
because the Gate 12 application is not deployed.

---

## 11. Execution Plan Anatomy

Terraform evaluates configuration, prior state and
provider observations to calculate proposed changes.

| Symbol | Meaning |
|---|---|
| + | Create |
| ~ | Update in place |
| - | Destroy |
| -/+ | Destroy, then create replacement |
| +/- | Create replacement, then destroy original |
| <= | Read data source during apply |
| known after apply | Value not yet determined |

A replacement counts as both an addition and a
destruction in the plan summary.

A plan is not a guarantee that the proposed operation
will succeed.

Permissions, quotas, concurrent changes and API
errors may affect execution.

An existing isolated Gate 12 saved plan was examined
using Terraform's machine-readable JSON representation.

Actual results:

| Plan component | Quantity |
|---|---:|
| Managed resource entries | 29 |
| Additions | 29 |
| In-place updates | 0 |
| Destructions | 0 |
| Replacements | 0 |
| Resources containing unknown values | 29 |

Execution plan inspection: 7/7.

The raw JSON and sensitive configuration values
were not displayed.

The existing saved plan was not applied.

---

## 12. Detailed Terraform Exit Codes

Terraform's detailed planning exit codes are:

| Exit code | Meaning |
|---|---|
| 0 | Successful plan containing no changes |
| 1 | Planning error |
| 2 | Successful plan containing proposed changes |

Exit code 2 does not indicate an unsuccessful plan.

It indicates a successful plan containing differences.

The official baseline procedure is:

```bash
terraform plan -input=false \
  -lock-timeout=30s \
  -detailed-exitcode

PLAN_RC=$?

printf 'Plan exit code: %s\n' "$PLAN_RC"
```

This official procedure was studied but not executed
against the live AWS application environment.

The required live baseline remains outstanding.

---

## 13. Isolated Local Terraform Sandbox

An isolated local Terraform practice environment
was created inside the ignored .bootstrap-venv directory.

Its location was recorded locally for subsequent exercises.

The sandbox contains one built-in terraform_data
resource rather than an actual AWS EC2 instance.

Initial configuration:

```hcl
terraform {
  required_version = ">= 1.10, < 2.0"
}

resource "terraform_data" "balerica_practice" {
  input = {
    instance_id = "i-DEMO1"
    tags = {
      Name = "balerica-bank"
    }
  }
}
```

The practice instance identifier is fictional.

The sandbox does not use the AWS provider or the
remote S3 backend.

The actual application Terraform configuration
remained unchanged.

The sandbox and its generated artifacts are excluded
from Git.

---

## 14. Local No-Change Baseline

The following operations were completed inside
the isolated local sandbox:

| Operation | Exit code |
|---|---:|
| Terraform initialization | 0 |
| Initial local creation plan | 2 |
| Saved initial plan apply | 0 |
| Subsequent no-change plan | 0 |

Terraform reported:

```text
No changes. Your infrastructure matches the configuration.
```

One local practice resource was established.

Local baseline verification: 4/4.

This was an actual Terraform no-change baseline
for the local terraform_data resource.

It was not a live AWS baseline for the intended
29 managed application resources.

---

## 15. Controlled Change Request

Official fictional classroom ticket:

G13-CHANGE-01

| Component | Official requested change |
|---|---|
| Resource | aws_instance.balerica_bank |
| Modification | Add TrainingGate = "13" |
| Additions | 0 |
| In-place updates | 1 |
| Destructions | 0 |
| Replacement | None |
| Network changes | None intended |
| Application data changes | None intended |

The official EC2 configuration change is:

```hcl
tags = merge(local.common_tags, {
  Name         = "${var.project_name}-bank"
  TrainingGate = "13"
})
```

The modification must be restricted to the EC2 tags
block rather than the shared local.common_tags value.

Changing common tags would broaden the change scope
and potentially modify unrelated resources.

The official AWS change was studied but not applied.

---

## 16. Local Controlled Tag Modification

The local practice configuration was modified to
represent the official tag-only exercise.

```hcl
resource "terraform_data" "balerica_practice" {
  input = {
    instance_id = "i-DEMO1"
    tags = {
      Name         = "balerica-bank"
      TrainingGate = "13"
    }
  }
}
```

The original local configuration was preserved
in a separate local baseline backup.

The following checks passed:

1. Isolated sandbox location verified.
2. Original baseline configuration preserved.
3. Only one local practice resource.
4. Practice instance identity value preserved.
5. Original Name tag preserved.
6. Temporary training tag added.
7. No unrelated configuration changes.
8. Tracked assignment directory unchanged.

Terraform formatting and validation succeeded.

Controlled modification checks: 8/8.

The actual ec2.tf and locals.tf files were not modified.

---

## 17. Saved Execution Plan

A saved local execution plan was generated:

gate13-tag.tfplan

The plan produced the expected detailed exit code 2.

Actual human-readable plan summary:

```text
Plan: 0 to add, 1 to change, 0 to destroy.
```

The local resource was proposed for an in-place update.

The plan showed:

```text
+ TrainingGate = "13"
```

The computed terraform_data output was identified as
known after apply.

That computed output behavior did not indicate
resource destruction or replacement.

Saved plan verification checks:

1. Saved plan exists.
2. Exactly one managed change.
3. Correct practice resource.
4. In-place update only.
5. Original recorded input verified.
6. Only intended tag added.
7. Local state unchanged.
8. Assignment directory unchanged.

Saved plan verification: 8/8.

The plan remained local and excluded from Git.

---

## 18. Sensitive Plan Artifacts

Saved plans can contain:

- Terraform configuration.
- Input variables.
- Recorded infrastructure state.
- Resource identifiers.
- Unredacted sensitive values.

Sensitive terminal redaction is not encryption.

A saved plan must be protected from unauthorized access.

The official assignment recommends umask 077 on
systems supporting Unix permission semantics.

Windows filesystem permissions must also be considered
when protecting local artifacts.

Raw plan JSON, state and private input values were
not included in this documentation.

---

## 19. Automated Machine-Readable Plan Checker

A supplemental Python plan checker was developed
and executed against the actual local saved plan.

It examined machine-readable Terraform plan information
without displaying the raw JSON.

The adapted checker verified:

- Plan applicability.
- Absence of reported drift.
- Exactly one managed change.
- Correct practice resource address.
- In-place update action.
- Expected original input values.
- Expected revised input values.
- Preservation of non-input and non-output attributes.
- Absence of unexpected unknown input values.

The local terraform_data computed output was permitted
to remain unknown until apply.

This exception applies only to the supplemental
terraform_data exercise.

It is not a weakening of the official EC2 checker.

The official optional check_gate13_plan.py is designed
for aws_instance.balerica_bank and checks tags and
tags_all while rejecting unexpected attribute changes
and unknown planned values.

The supplemental checker was executed as an inline
Python program rather than installed as the official
standalone checker file.

The official AWS checker was not executed against
a deployed EC2 modification plan.

---

## 20. Automated Plan Checker Test Results

The checker accepted the actual correct local plan.

Eight deliberately corrupted copies were generated
in Python memory.

| Test | Result |
|---|---|
| Correct local plan accepted | PASS |
| Replacement rejected | PASS |
| Wrong resource rejected | PASS |
| Name tag change rejected | PASS |
| Extra tag rejected | PASS |
| Identity change rejected | PASS |
| Unknown input rejected | PASS |
| Additional resource change rejected | PASS |
| Unexpected drift rejected | PASS |

Positive tests: 1/1.

Negative tests: 8/8.

Combined plan checker verification: 9/9.

The actual saved plan remained unchanged.

A SHA-256 fingerprint was recorded for subsequent
plan integrity verification.

A matching fingerprint does not constitute
organizational authorization or guarantee that
infrastructure conditions remain unchanged.

---

## 21. Controlled Local Saved Plan Apply

The reviewed local saved plan was executed after
confirming its fingerprint and expected resource
change.

Actual Terraform result:

```text
Apply complete! Resources: 0 added, 1 changed, 0 destroyed.
```

Post-apply checks confirmed:

1. Reviewed plan fingerprint matched.
2. Original local resource verified.
3. Exact local update reconfirmed.
4. Terraform resource identity unchanged.
5. Practice instance identity unchanged.
6. Expected tag configuration recorded.
7. Computed output matched updated input.
8. Original Name tag preserved.
9. No-change plan confirmed.
10. Tracked assignment directory unchanged.

Controlled local apply checks: 10/10.

The temporary tag value was recorded as:

TrainingGate = 13

The actual Terraform-generated identifier remained
unchanged.

The subsequent plan returned detailed exit code 0.

No AWS resources or remote state were modified.

---

## 22. Official AWS Apply Procedure

The following is the official live procedure for
study and documentation only.

It was not executed against AWS.

After establishing the live baseline and obtaining
approval for the exact saved AWS plan:

```bash
BEFORE_ID=$(terraform output -raw instance_id)

terraform apply -lock-timeout=30s gate13-tag.tfplan

AFTER_ID=$(terraform output -raw instance_id)

test "$BEFORE_ID" = "$AFTER_ID" \
  && echo 'PASS: instance identity unchanged'

aws ec2 describe-tags --region us-east-1 \
  --filters "Name=resource-id,Values=$AFTER_ID" \
  'Name=key,Values=TrainingGate' \
  --query 'Tags[].{Key:Key,Value:Value}'

APP_URL=$(terraform output -raw application_url)

curl --fail --show-error --max-time 15 \
  "$APP_URL/status"

terraform plan -lock-timeout=30s
```

Expected results:

- Same EC2 instance identifier.
- Temporary TrainingGate tag present.
- Application status endpoint successful.
- No further infrastructure changes proposed.

These official live results remain unverified.

---

## 23. Rollback Through Configuration

Terraform state is not an infrastructure rollback
mechanism.

Restoring an older state file does not automatically
reverse changes to actual infrastructure.

The proper procedure is to:

1. Modify configuration to reverse the intended change.
2. Format and validate the configuration.
3. Generate a new saved execution plan.
4. Review the proposed reversal.
5. Apply the authorized rollback plan.
6. Independently verify the result.
7. Confirm convergence.

The original local sandbox configuration was restored
from its retained configuration backup.

No previous state version was restored.

---

## 24. Local Rollback Planning

A new saved rollback plan was generated:

gate13-rollback.tfplan

Actual plan summary:

```text
Plan: 0 to add, 1 to change, 0 to destroy.
```

The proposed operation removed:

```text
- TrainingGate = "13"
```

The rollback plan passed the following checks:

1. Saved rollback plan exists.
2. Exactly one intended in-place update.
3. Current training tag verified.
4. Only temporary tag removed.
5. Resource identity and other attributes preserved.
6. No unexpected drift or unknown inputs.
7. Local state unchanged during planning.
8. Tracked assignment directory unchanged.

Rollback plan verification: 8/8.

A SHA-256 fingerprint of the reviewed rollback plan
was recorded locally.

The original state remained unchanged until the
rollback apply operation.

---

## 25. Local Rollback Execution

The reviewed local rollback plan was executed.

Actual Terraform result:

```text
Apply complete! Resources: 0 added, 1 changed, 0 destroyed.
```

Post-rollback checks confirmed:

1. Reviewed rollback fingerprint matched.
2. Existing training tag verified.
3. Exact rollback operation reconfirmed.
4. Terraform resource identity preserved.
5. Practice instance identity preserved.
6. Temporary training tag removed.
7. Original Name tag preserved.
8. Original input and output values restored.
9. Final no-change plan confirmed.
10. Tracked assignment directory unchanged.

Rollback execution verification: 10/10.

Final convergence result:

```text
No changes. Your infrastructure matches the configuration.
```

Final detailed plan exit code: 0.

The temporary tag was absent.

The local practice resource was not replaced.

No old state was restored.

---

## 26. Official AWS Rollback Procedure

The official live rollback requires removing only
TrainingGate = "13" from the existing EC2 tags block.

The following commands were studied but not executed
against the actual AWS application configuration.

```bash
terraform fmt ec2.tf

terraform validate

terraform plan -input=false \
  -lock-timeout=30s \
  -out=gate13-rollback.tfplan

terraform show gate13-rollback.tfplan

python3 check_gate13_plan.py \
  gate13-rollback.tfplan remove
```

After review and fresh approval:

```bash
terraform apply -lock-timeout=30s \
  gate13-rollback.tfplan

terraform plan -lock-timeout=30s

aws ec2 describe-tags --region us-east-1 \
  --filters "Name=resource-id,Values=$AFTER_ID" \
  'Name=key,Values=TrainingGate'
```

The expected live outcome is removal of the temporary
tag while retaining the original instance identity
and confirming no further changes.

Official live AWS rollback remains outstanding.

---

## 27. Replacement Preview

The official AWS replacement preview is:

```bash
terraform plan -input=false \
  -lock-timeout=30s \
  -replace=aws_instance.balerica_bank
```

This official command was studied but not executed.

Instead, an actual replacement preview was generated
inside the local sandbox using:

```bash
terraform plan -input=false \
  -lock-timeout=30s \
  -detailed-exitcode \
  -replace=terraform_data.balerica_practice
```

Actual result:

```text
-/+ destroy and then create replacement

Plan: 1 to add, 0 to change, 1 to destroy.
```

The replacement preview returned exit code 2.

Verification confirmed:

- Correct replacement target.
- One proposed addition.
- One proposed destruction.
- No saved replacement plan.
- Original local state unchanged.
- Subsequent normal plan exit code 0.
- Tracked assignment directory unchanged.

Replacement preview verification: 7/7.

Replacement was not executed.

An initial decorative character-encoding issue was
observed in the terminal output. It did not affect
Terraform's operation or the verification result.

Subsequent Python subprocess output used explicit
UTF-8 decoding.

---

## 28. Replacement and Application Data

The intended Balerica Bank EC2 configuration uses:

```hcl
root_block_device {
  encrypted             = true
  delete_on_termination = true
}
```

Replacing the instance may delete the original
root volume and its current SQLite data.

A replacement may also result in:

- A different instance identifier.
- A different public IPv4 address.
- Application downtime.
- Loss of recent root-volume data.

The personal AMI is not a live backup of current
application data.

No actual EC2 replacement or application data
loss occurred during the supplemental exercises.

---

## 29. Destruction Preview

The official AWS destruction preview is:

```bash
terraform plan -destroy \
  -input=false \
  -lock-timeout=30s
```

The expected official result for the complete,
unchanged deployment is:

```text
Plan: 0 to add, 0 to change, 29 to destroy.
```

This live AWS preview remains outstanding.

An actual destruction preview was generated instead
for the single local practice resource.

Actual local result:

```text
Plan: 0 to add, 0 to change, 1 to destroy.
```

The preview returned detailed exit code 2.

Verification confirmed:

1. Destruction preview exit code is 2.
2. Correct practice resource proposed for destruction.
3. Only one destruction proposed.
4. No saved destruction plan created.
5. Original local state unchanged.
6. Practice resource remains recorded.
7. Normal baseline still returns exit code 0.
8. Tracked assignment directory unchanged.

Destruction preview verification: 8/8.

No destruction was executed.

The UTF-8 decoding correction resolved the earlier
decorative character display issue.

---

## 30. Destruction Scope and Independent Resources

The intended application destruction scope contains
29 managed resources.

The following separately established objects are
outside that configuration's managed resource scope:

- Gate 08 S3 state backend.
- Personal Gate 04 AMI.
- Source AMI snapshots.
- Existing AWS key pair.
- Unrelated AWS infrastructure.
- Any separately created VPC not managed by this state.

A destroy preview does not execute destruction.

Even during an authorized future teardown, resources
outside the application's managed scope must be
identified and preserved as required.

Gate 16 handles authorized teardown.

---

## 31. Refresh-Only Planning and Infrastructure Drift

Infrastructure drift occurs when actual infrastructure
differs from the intended configuration.

A normal Terraform plan evaluates the desired
configuration against observed infrastructure.

A refresh-only plan instead previews changes to
recorded state and outputs.

| Operation | Purpose |
|---|---|
| Normal plan | Preview infrastructure reconciliation |
| Refresh-only plan | Preview state reconciliation |
| Normal apply | Execute planned infrastructure changes |
| Refresh-only apply | Update recorded state and outputs |

Refresh-only apply does not change HCL.

Recording an unauthorized external modification
does not make that modification authorized.

The official AWS command is:

```bash
terraform plan -refresh-only \
  -input=false \
  -lock-timeout=30s
```

The official live exercise remains outstanding.

A refresh-only apply is not permitted in this gate.

---

## 32. Local Refresh-Only Verification

A genuine refresh-only preview was performed
inside the existing local sandbox.

The local refresh-only plan returned exit code 0.

Actual output:

```text
No changes. Your infrastructure still matches the configuration.
```

Verification checks:

1. Refresh-only preview returns exit code 0.
2. Original local state unchanged.
3. Original configuration unchanged.
4. No new saved execution plan created.
5. Practice resource remains recorded.
6. Normal baseline returns exit code 0.
7. Tracked assignment directory unchanged.

Refresh-only preview verification: 7/7.

No refresh-only apply was executed.

The exercise demonstrates refresh-only behavior
against a consistent local practice resource.

It does not establish actual AWS drift detection.

---

## 33. Troubleshooting Decision Table

| Symptom | Required response |
|---|---|
| Lock acquisition failure | Wait or contact lock owner |
| Wrong account or workspace | Stop and verify identity, workspace and backend |
| Unexpected destruction | Inspect configuration, inputs, addresses and state; escalate |
| Stale saved plan | Generate and review a new plan |
| AMI lookup failure | Verify exact ID, ownership, region and availability |
| AccessDenied | Identify missing authorized action and request narrowly scoped access |
| Partial apply | Preserve evidence, inspect resources and state, and replan with approval |
| Missing or unexpectedly empty state | Stop and follow Gate 07 incident response |
| Application unreachable | Check IP, /32, routes, security group and service |

Do not bypass state locking or escalate personal
IAM privileges to circumvent authorization.

Do not open application or SSH ingress globally
as a troubleshooting shortcut.

The supplemental Python troubleshooting exercise
correctly evaluated all nine scenarios.

Troubleshooting decision checks: 9/9.

---

## 34. Professional Conduct — Sith Policy

A plan is not permission.

IAM access does not constitute authorization
from the infrastructure owner.

A saved plan is not permanent authorization.

AI-generated instructions do not replace the
organization's change-control procedures.

Prohibited or restricted practices include:

- Bypassing an active state lock.
- Deleting authoritative Terraform state.
- Deleting authoritative HCL.
- Applying an unreviewed plan.
- Executing destruction during Gate 13.
- Executing an unauthorized replacement.
- Bypassing access controls.
- Blindly rerunning a failed saved plan.
- Using routine targeting to hide unexpected changes.
- Disabling refresh to conceal discrepancies.
- Using automatic approval to bypass review.

The supplemental policy decision tests rejected:

1. Bypassing an active lock.
2. Deleting authoritative state.
3. Applying an unreviewed plan.
4. Executing destruction during Gate 13.
5. Bypassing access controls.

Professional policy checks: 5/5.

Combined troubleshooting and policy checks: 14/14.

These tests demonstrate simulated decision logic,
not the resolution of actual infrastructure incidents.

---

## 35. Partial Apply and Incident Response

Terraform apply is not necessarily an all-or-nothing
transaction.

Some operations may succeed before another
operation fails.

The appropriate response is to:

1. Stop further execution.
2. Preserve logs and other evidence.
3. Inspect recorded Terraform state.
4. Independently inspect actual infrastructure.
5. Identify successful and failed operations.
6. Investigate the cause of failure.
7. Generate a fresh execution plan.
8. Review the recovery plan under change control.

Never assume that a failed apply made no changes.

Do not blindly reapply a previously failed or
stale saved plan.

Preserve authoritative state and configuration.

---

## 36. Official Gate 13 Assessment

### Question 1

Does `validate` prove the AMI exists?

**Answer:**

No. Provider lookup and AWS verification are needed.

### Question 2

What does exit code 2 mean with detailed exit codes?

**Answer:**

Successful plan containing differences.

### Question 3

Does plan normally execute proposed resource changes?

**Answer:**

No. It previews changes.

### Question 4

Why is a saved plan sensitive?

**Answer:**

It contains inputs, state and potentially
unredacted sensitive values.

### Question 5

Does saved-plan apply prompt again?

**Answer:**

No.

### Question 6

What does `-/+` mean?

**Answer:**

Destroy, then create replacement.

### Question 7

Why use an AZ-keyed address?

**Answer:**

Stable identity for each map instance.

### Question 8

Does `state show` guarantee current AWS reality?

**Answer:**

No. It displays recorded state.

### Question 9

What does refresh-only apply change?

**Answer:**

State and outputs, not intended infrastructure
resources.

### Question 10

Why not restore old state to undo a tag?

**Answer:**

State is not rollback; use a new authorized
configuration plan.

### Question 11

Why not change common tags in this exercise?

**Answer:**

It broadens the change scope.

### Question 12

What happens to current SQLite data on replacement?

**Answer:**

Current root-volume data may be lost.

### Question 13

What if another engineer holds the lock?

**Answer:**

Wait or escalate; never bypass.

### Question 14

Does destroy preview delete the S3 backend?

**Answer:**

No. It is outside the managed configuration.

### Question 15

What if apply fails halfway?

**Answer:**

Preserve evidence, inspect resources and state,
and replan with approval.

---

## 37. Instructional Assessment Results

The assessment answers were compared with Section 17
of the official Gate 13 instructor answer key.

| Question | Instructional score |
|---|---:|
| 1 | 1/1 |
| 2 | 1/1 |
| 3 | 1/1 |
| 4 | 1/1 |
| 5 | 1/1 |
| 6 | 1/1 |
| 7 | 1/1 |
| 8 | 1/1 |
| 9 | 1/1 |
| 10 | 1/1 |
| 11 | 1/1 |
| 12 | 1/1 |
| 13 | 1/1 |
| 14 | 1/1 |
| 15 | 1/1 |
| Total | 15/15 |

Instructional percentage: 100%.

Instructional grade: A+.

This is an AI-assisted instructional evaluation,
not an official instructor-issued grade.

---

## 38. Comprehensive Supplemental Verification Results

| Exercise | Checks passed |
|---|---:|
| Initial environment inspection | 11/11 |
| Private identity and backend verification | 13/13 |
| Execution plan anatomy | 7/7 |
| Local no-change baseline | 4/4 |
| Controlled tag modification | 8/8 |
| Saved execution plan | 8/8 |
| Automated plan checker | 9/9 |
| Controlled local apply | 10/10 |
| Rollback planning | 8/8 |
| Rollback execution | 10/10 |
| Replacement preview | 7/7 |
| Destruction preview | 8/8 |
| Refresh-only preview | 7/7 |
| Troubleshooting and policy | 14/14 |
| Supplemental practical total | 124/124 |
| Written assessment | 15/15 |
| Combined total | 139/139 |

The command reference and state inspection exercises
were also completed.

These totals represent supplemental checks and
assessment questions, including some overlapping
configuration and procedural checks.

They are not a count of independent official
instructor requirements.

---

## 39. Infrastructure Operation Summary

| Operation | Environment | Result |
|---|---|---|
| Initial creation | Local | 1 added |
| Baseline plan | Local | No changes |
| Tag modification plan | Local | 1 in-place update |
| Tag modification apply | Local | 1 changed |
| Post-apply plan | Local | No changes |
| Rollback plan | Local | 1 in-place update |
| Rollback apply | Local | 1 changed |
| Post-rollback plan | Local | No changes |
| Replacement preview | Local | 1 add, 1 destroy proposed |
| Destruction preview | Local | 1 destroy proposed |
| Refresh-only preview | Local | No changes |
| Live AWS application apply | AWS | Not executed |

Local practice resources retained: 1.

Actual AWS application resources modified: 0.

Actual AWS application resources destroyed: 0.

Replacement executed: No.

Destruction executed: No.

Refresh-only apply executed: No.

Remote application state modified: No.

Temporary local training tag present: No.

Original local resource identity preserved: Yes.

---

## 40. Key Vocabulary

| Term | Definition |
|---|---|
| Baseline | Known starting condition used for comparison |
| Convergence | Condition in which no additional changes are proposed |
| Drift | Actual infrastructure differing from intended configuration |
| Execution plan | Proposed infrastructure operations |
| Saved plan | Stored executable Terraform plan |
| In-place update | Modification without resource replacement |
| Replacement | Removing an original resource and creating another |
| Destruction preview | Planning resource removal without executing it |
| Exit code | Numerical result of a command |
| Resource address | Terraform's identifying address for a resource |
| Instance key | Identifier for a resource within a collection |
| Change control | Formal management of infrastructure modifications |
| Blast radius | Scope of systems potentially affected by a change |
| Rollback | Reversal of a previously implemented change |
| State reconciliation | Updating recorded state to reflect observed conditions |
| Refresh-only plan | Preview of state and output reconciliation |
| Stale plan | Previously generated plan no longer valid for current conditions |
| State lock | Protection against conflicting state operations |
| SHA-256 | Cryptographic method for calculating a digital fingerprint |
| Partial apply | Execution in which some operations succeed before failure |
| Least privilege | Providing only necessary permissions |
| Escalation | Referring an issue to appropriate authority |
| Sandbox | Isolated environment for safe practice |
| Evidence preservation | Retaining information needed for investigation |

---

## 41. Official Gate Completion Checklist

### Established or completed

- [x] AWS account, region, workspace and backend verified.
- [x] Existing Gate 12 configuration preserved.
- [x] Terraform formatting and validation passed.
- [x] Terraform command reference examined.
- [x] Intended 29-resource inventory understood.
- [x] Data sources distinguished from managed resources.
- [x] Existing application state inspected.
- [x] Existing cumulative saved plan examined.
- [x] Local practice sandbox established.
- [x] Local no-change baseline established.
- [x] Local temporary tag modification completed.
- [x] Local saved execution plan reviewed.
- [x] Supplemental automated plan checker tested.
- [x] Local reviewed tag plan applied.
- [x] Local resource identity preserved.
- [x] Local post-apply convergence verified.
- [x] Local rollback plan reviewed and applied.
- [x] Temporary local tag removed.
- [x] Local final convergence established.
- [x] Local replacement preview completed, not applied.
- [x] Local destruction preview completed, not applied.
- [x] Local refresh-only preview completed, not applied.
- [x] Troubleshooting and policy exercises completed.
- [x] All fifteen assessment questions answered.
- [x] Comprehensive sanitized documentation prepared.

### Outstanding official live requirements

- [ ] Approved deployment identity independently established.
- [ ] Live baseline of 29 managed application resources.
- [ ] Official live no-change plan recorded.
- [ ] Official EC2 tag-only plan generated and approved.
- [ ] Official live EC2 tag change applied.
- [ ] Actual EC2 identity and tag value verified.
- [ ] Actual application status endpoint verified.
- [ ] Official live rollback approved and applied.
- [ ] Actual AWS tag removal independently verified.
- [ ] Actual post-rollback convergence established.
- [ ] Official AWS replacement preview reviewed.
- [ ] Official 29-resource destruction preview reviewed.
- [ ] Official AWS refresh-only preview reviewed.
- [ ] Balerica Bank running for Gate 14.
- [ ] Final GitHub submission verified.
- [ ] Official instructor acceptance.

The supplemental exercises do not constitute
completion of these outstanding live requirements.

---

## 42. Submission and Artifact Protection

The intended Gate 13 submission file is:

gate13_answers.md

The existing AWS Terraform configuration was preserved.

The following materials remain local and excluded
from the intended GitHub submission:

- terraform.tfvars
- backend.hcl
- Terraform state files
- Saved execution plans
- Raw JSON plan information
- Private SSH keys
- Private AWS identifiers
- Local sandbox configuration
- Local sandbox baseline backup
- Local plan fingerprints
- Temporary testing artifacts

Local saved plan artifacts should be retained or
securely disposed of according to instructor policy.

No authoritative state or HCL should be deleted
as a cleanup operation.

---

## 43. Final Results and Outstanding Requirements

Gate 13 supplemental practical exercises: completed.

Supplemental practical verification: 124/124.

Written assessment: 15/15.

Combined resolved checks: 139/139.

Local controlled change cycle: completed.

Local rollback: completed.

Original local resource identity: preserved.

Temporary local training tag: removed.

Local final convergence: verified.

Actual AWS infrastructure modifications: 0.

Actual AWS application deployment: outstanding.

The supplemental approach was selected to support
instructional progress while preserving the existing
AWS configuration and remote backend.

Official live AWS operations and instructor
acceptance remain outstanding.

---

## 44. References

Official Gate 13 assignment:

https://github.com/hasanjohnson-rgb/SEIR-Foundations/blob/main/module1/lesson4a_terraform/gate13.md

Terraform Plan:

https://developer.hashicorp.com/terraform/cli/commands/plan

Terraform Apply:

https://developer.hashicorp.com/terraform/cli/commands/apply

Terraform Show:

https://developer.hashicorp.com/terraform/cli/commands/show

Terraform JSON Format:

https://developer.hashicorp.com/terraform/internals/json-format

Terraform State:

https://developer.hashicorp.com/terraform/cli/commands/state

Terraform S3 Backend:

https://developer.hashicorp.com/terraform/language/backend/s3

---

**End of Gate 13 Documentation**

**Next:** Gate 14 — Balerica Bank Application Validation.