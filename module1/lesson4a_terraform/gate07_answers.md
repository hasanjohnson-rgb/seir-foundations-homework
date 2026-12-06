# Special Lab 4A — Terraform Foundations
## Gate 07 — Terraform State and Professional Conduct

**Student:** T. Hasan Johnson
**Date:** December 5, 2026
**Module:** 1
**Status:** Instruction and Offline Practical Completed

---

## Exercise 1 — The Three Realities of Terraform

- Desired infrastructure: Infrastructure you want to exist,
  as described in your HCL configuration.
- Recorded infrastructure: Infrastructure information maintained
  in Terraform state.
- Actual infrastructure: Resources that exist in AWS.

Terraform state is a protected operational record, not a
disposable cache.

## Exercise 2 — Resource Identity

- Terraform resource address: The logical identifier Terraform
  uses to reference a resource in its configuration.
- AWS object ID: A unique identifier AWS assigns to a
  particular resource.
- AWS Name tag: A human-readable label assigned to an AWS
  resource that can be changed or duplicated.

Two different VPCs can have identical Name tags but distinct
AWS object IDs.

## Exercise 3 — State Deletion

Deleting Terraform state does not delete an EC2 instance.

Instead, it removes Terraform's recorded infrastructure
information and resource mappings.

Terraform may subsequently attempt to create additional
infrastructure because it has lost its records of existing
resources, potentially increasing AWS costs.

## Exercise 4 — Configuration Deletion

If a resource block is deleted, Terraform may compare the
remaining configuration with its state and conclude that
the resource is no longer wanted.

Terraform may therefore propose destroying the resource.

If other resource declarations still reference the missing
resource, Terraform may instead produce validation or
planning errors.

Deleting HCL does not immediately destroy actual AWS
infrastructure.

## Exercise 5 — Infrastructure Drift

Infrastructure drift is a difference between actual
infrastructure and its expected configuration or recorded
attributes.

For example, a Balerica Bank employee opens SSH access
through the AWS Management Console without updating the HCL.

The engineer must investigate whether the manual change
was authorized before applying a proposed correction.

## Exercise 6 — Refresh-Only Operations

A refresh-only apply does not change HCL.

It updates Terraform state and outputs to reflect changes
observed in AWS without modifying the actual managed
infrastructure.

## Exercise 7 — The Two Terraform Lockfiles

The provider dependency lockfile, `.terraform.lock.hcl`,
records selected provider versions and checksums to ensure
consistency in the provider software Terraform uses.

The S3 state lockfile, `terraform.tfstate.tflock`,
coordinates Terraform operations so competing processes
cannot simultaneously modify the same state.

The provider dependency lockfile should be committed to Git.
The temporary S3 state lockfile should not be committed.

Deleting the provider dependency lockfile does not release
the S3 state lock.

## Exercise 8 — Sensitive Information

The `sensitive = true` setting does not remove values
from Terraform state.

Its purpose is to conceal designated values from ordinary
Terraform displays.

Raw Terraform state should never be publicly shared because
it may expose sensitive information, including credentials,
passwords and private infrastructure details.

## Exercise 9 — AWS Provider Account Guard

The AWS provider account guard does not automatically
protect the S3 backend.

The `allowed_account_ids` provider setting specifies
which AWS accounts are permitted.

Engineers must independently verify the backend's AWS
account identity, region, permissions, S3 bucket and
state key before deployment.

## Exercise 10 — Independent Infrastructure Lifecycles

The personal AMI should be preserved because it allows
us to launch future EC2 instances using the existing
machine image.

Preserving the S3 backend maintains protected storage
for Terraform state and preserves operational records
for investigation and authorized recovery.

Terraform state does not provide a backup of the
application's SQLite database.

Application data must be preserved separately when required.

## Exercise 11 — Interpreting a Replacement Plan

Instructional replacement plan:

```text
# aws_instance.balerica_bank must be replaced

-/+ resource "aws_instance" "balerica_bank" {
      ~ ami = "ami-OLD" -> "ami-NEW" # forces replacement
    }

Plan: 1 to add, 0 to change, 1 to destroy.
```

The `-/+` symbol means Terraform will destroy the existing
instance and then create a replacement.

The resource `aws_instance.balerica_bank` is being replaced
because of a change to its AMI.

The application may become temporarily unavailable, and
information stored on the original instance may be destroyed.

Before approving a replacement plan, an engineer must
examine the complete plan, investigate its potential impact,
verify the approved scope, ensure necessary data protection
and obtain authorization.

## Exercise 12 — Professional Incident Response

An engineer should never delete Terraform state simply
to resolve an error.

The appropriate response is to:

1. Stop deployment attempts.
2. Preserve records, state versions and evidence.
3. Notify the infrastructure owner or incident lead.
4. Verify the deployment scope, including account, region,
   backend key and workspace.
5. Obtain an approved recovery plan.
6. Validate recovered resource mappings.
7. Review a fresh Terraform plan and obtain authorization
   before resuming infrastructure changes.
8. Document the incident, its cause and remediation.

Never delete state or bypass locks to make an error disappear.

## Exercise 13 — Offline State Detective

The managed VPC is `vpc-DEMO1`.

The untracked VPC is `vpc-DEMO2`.

Both VPCs have the Name tag `balerica-vpc`, but Name tags
are not unique identifiers.

Terraform does not automatically assume ownership of a
resource simply because it has the same Name tag as a
managed resource.

Terraform uses its recorded mapping to identify the
specific AWS object it manages.

### Offline Practical Exercise

A separate directory named `gate07-offline` was created
outside the homework repository.

A fictional file named `state-model.json` was created
using Visual Studio Code and verified using the terminal.

No real Terraform state was copied, created or modified.

### Terminal Verification Evidence

The following commands were executed in UCRT64.
Personal filesystem and account identifiers are omitted.

```bash
cd ~/TheoWAF/"Cloud Fundamentals"
mkdir -p gate07-offline
cd gate07-offline
pwd
code state-model.json
ls -l state-model.json
cat state-model.json
```

Verification results:

- Directory: Cloud Fundamentals/gate07-offline
- Filename: state-model.json
- File size: 230 bytes
- Date verified: December 5, 2026
- File contents: Confirmed

### Original Fictional State Model

Verified output from `cat state-model.json`:

```json
{
  "recorded": {
    "aws_vpc.balerica": "vpc-DEMO1",
    "aws_instance.balerica_bank": "i-DEMO1"
  },
  "actual": {
    "vpc-DEMO1": "balerica-vpc",
    "i-DEMO1": "balerica-bank",
    "vpc-DEMO2": "balerica-vpc"
  }
}
```

### Resource Identification

| AWS Object ID | Name Tag | Recorded in State |
|---|---|---|
| vpc-DEMO1 | balerica-vpc | Yes |
| i-DEMO1 | balerica-bank | Yes |
| vpc-DEMO2 | balerica-vpc | No |

### Simulated Loss of Recorded Mappings

The following simulation was performed conceptually.
The original JSON file was not modified.

```json
{
  "recorded": {},
  "actual": {
    "vpc-DEMO1": "balerica-vpc",
    "i-DEMO1": "balerica-bank",
    "vpc-DEMO2": "balerica-vpc"
  }
}
```

| Component | Before State Loss | After State Loss |
|---|---:|---:|
| Recorded mappings | 2 | 0 |
| Actual VPCs | 2 | 2 |
| Actual EC2 instances | 1 | 1 |
| Total actual resources | 3 | 3 |

Three actual AWS resources remain because only the records
were removed.

Terraform may attempt to recreate already existing resources
if an engineer applies a plan against unexpectedly empty
state, potentially creating duplicates, conflicts and
additional costs.

The correct response is to stop and escalate rather
than apply against unexpectedly empty state.

## Exercise 14 — Restoring Previous State

Restoring yesterday's state is not automatically safe
because it might not contain updated information.

For example, an older state version might omit a recently
created resource such as the fictional `subnet-DEMO1`.

Authorized engineers must examine:

- State version history.
- State serial.
- State lineage.
- Configuration history.
- Actual AWS resources.

Older state may contain stale mappings or omit recently
created resources. Restoration must be investigated,
reviewed and authorized.

## Exercise 15 — Permissions versus Operational Authority

Administrator access does not authorize an unapproved
infrastructure change.

Technical permissions give an engineer the ability to
perform an action, but the engineer has not necessarily
received organizational approval to do so.

Operational authority determines whether the action
has been approved.

The engineer remains responsible for executing commands,
even when those commands are provided by an AI assistant.

---

## Supplemental Knowledge Review

### Terraform Command Classifications

These commands were studied but not executed during Gate 07.

| Command | Classification | Purpose |
|---|---|---|
| terraform fmt -check | Inspection | Check formatting |
| terraform validate | Configuration check | Validate configuration |
| terraform state list | Inspection | List recorded addresses |
| terraform state show ADDRESS | Sensitive inspection | Display recorded attributes |
| terraform state pull | Sensitive inspection | Retrieve raw state |
| terraform plan | Planning | Preview infrastructure changes |
| terraform plan -refresh-only | Planning | Preview state reconciliation |
| terraform apply | Controlled change | Execute approved changes |
| terraform apply -refresh-only | Controlled state change | Update state and outputs |
| terraform import | Controlled state change | Associate an existing object with an address |
| terraform destroy | Destructive change | Destroy managed infrastructure |
| terraform state mv | Restricted | Change a recorded address |
| terraform state rm | Restricted | Remove a state mapping without deleting the remote object |
| terraform state push | Restricted recovery | Write supplied state |
| terraform force-unlock LOCK_ID | Restricted recovery | Release a state lock |

Inspection still requires authorized access. Planning
may communicate with AWS, acquire state locks and
produce sensitive information.

### Terraform Plan Symbols

| Symbol | Meaning |
|---|---|
| + | Create |
| ~ | Update in place |
| - | Destroy |
| -/+ | Destroy, then create replacement |
| +/- | Create replacement, then destroy original |

### State Metadata

- Version: Internal state format version.
- Serial: Revision counter within a state history.
- Lineage: Identifier distinguishing independent state histories.
- Resources: Recorded resources, attributes and associated
  metadata.

State JSON must not be manually constructed or manipulated
as a routine recovery operation.

### Enterprise Change Workflow

1. Document the proposed infrastructure change.
2. Identify the approved configuration revision.
3. Verify the AWS account, region, identity and backend.
4. Generate and examine the Terraform plan.
5. Verify the proposed scope and obtain approval.
6. Execute the authorized Terraform apply.
7. Verify service functionality and document the outcome.

If the proposed changes fall outside the approved scope,
stop, investigate, verify and obtain authorization before
proceeding.

### Professional Conduct

- Preserve authoritative Terraform state.
- Preserve authoritative HCL and approved revision history.
- Never manipulate state simply to eliminate an error.
- Never bypass state locks or disable security controls.
- Never approve an unread plan.
- Verify account, region and backend before deployment.
- Never disclose credentials, raw state or saved plans.
- Never destroy resources outside approved scope.
- Distinguish technical permissions from operational authority.
- Accept responsibility for commands executed.

---

## Infrastructure and Safety Confirmation

- All 15 official assessment questions completed.
- Offline State Detective practical exercise completed.
- Fictional state-model.json created and verified.
- Conceptual state loss simulation completed.
- Supplemental knowledge review completed.
- No AWS infrastructure deployed.
- No AWS infrastructure destroyed.
- No real Terraform state modified or deleted.
- No state locks bypassed.
- No real credentials or private infrastructure identifiers
  included in this submission.

---

## Mandatory Exit Statement

I understand that Terraform state is a protected operational
record. I will preserve authoritative configuration, verify
the deployment scope, review plans and obtain authorization
before infrastructure or state changes. If state is missing
or inconsistent, I will stop and escalate rather than
improvise destructive recovery.

**Acknowledgment:** I acknowledge and agree.

**Date:** December 5, 2026

---

**Gate 07 — Instruction and Offline Practical Completed**