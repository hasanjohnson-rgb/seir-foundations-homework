# SEIR Foundations — Module 1 | Special Lab 4A

## Gate 09 — State Locking, Versioning and Security

**Student:** T. Hasan Johnson
**Project:** Balerica Bank
**AWS Region:** us-east-1
**Date:** December 6, 2026
**Gate:** 09 of 16
**Written Assessment:** 15/15 — 100% — A+
**IAM Policy Simulation:** 19/19 — PASS
**Assessment Grade:** Instructional assessment; official instructor evaluation pending.

---

## 1. Executive Summary

Gate 09 focuses on protecting Terraform state through native S3 locking, versioning, encryption, IAM authorization, auditing, and controlled recovery procedures.

The existing S3 backend established during Gate 08 was verified without changing its configuration or security controls.

A scoped runtime IAM policy was generated and reviewed. All 19 AWS IAM custom policy simulations returned the expected permission decisions.

Offline demonstrations were conducted to illustrate state-lock contention and the preservation of historical state records.

CloudTrail configuration was inspected through a read-only AWS CLI query. No existing trails were returned by that query.

Incident response procedures for missing state, unexpected state changes, and potentially stale locks were reviewed.

No application infrastructure was deployed during this gate. No VPCs, subnets, or EC2 instances were created as part of these exercises.

Live runtime role enforcement and live S3 concurrency and versioning exercises remain pending. The offline demonstrations are documented as educational exercises rather than instructor-approved live-test substitutes.

---

## 2. Learning Objectives

The objectives of Gate 09 are to:

- Understand Terraform state locking and concurrency.
- Distinguish native S3 locking from provider dependency locking.
- Understand S3 versioning and historical state preservation.
- Verify the existing backend and its security controls.
- Generate and review a least-privilege runtime IAM policy.
- Understand the precedence of explicit denies.
- Distinguish encryption from authorization.
- Understand the role of CloudTrail in infrastructure auditing.
- Develop appropriate incident response and recovery procedures.
- Preserve the independent lifecycle of the Terraform backend.

---

## 3. Technical Environment

| Component | Configuration |
|---|---|
| Operating system | Windows |
| Terminal | UCRT64 Bash |
| Code editor | Visual Studio Code |
| Terraform version | 1.17.3 |
| AWS provider version | 6.75.0 |
| AWS CLI version | 2.42.4 |
| Python version | 3.14.10 |
| Python HCL parser | python-hcl2 |
| Python environment | .bootstrap-venv |
| AWS region | us-east-1 |
| Terraform workspace | default |
| Backend type | S3 |
| Native S3 locking | Enabled in backend configuration |
| Backend encryption | Enabled |
| Git branch | main |

Account-specific identifiers, credentials, bucket names, and private configuration values have been intentionally omitted.

---

## 4. Gate 08 Backend Verification

The existing S3 backend was inspected before proceeding with Gate 09.

The backend configuration was compared against the private Terraform input variables.

The expected AWS account was also compared with the active AWS identity.

### 4.1 Configuration Validation

| Verification | Result |
|---|---|
| Expected account identifier format | PASS |
| Expected AWS region | PASS |
| State bucket prefix and naming requirements | PASS |
| Bucket name length | PASS |
| Backend bucket matches expected bucket | PASS |
| Backend region matches expected region | PASS |
| Backend state key matches expected key | PASS |
| Backend encryption enabled | PASS |
| Native S3 lockfile enabled | PASS |
| Backend allowed account guard matches expected account | PASS |

**Backend configuration checks: 10/10 PASS.**

Additional verification confirmed that the active AWS account matched the expected account and the Terraform workspace was default.

### 4.2 Application State Key

The application backend uses the following state key:

    module1/lab4a/terraform.tfstate

This is the application's authoritative Terraform state location.

The key was not changed during Gate 09.

### 4.3 Backend Security Controls

| Security control | Verified configuration | Result |
|---|---|---|
| S3 versioning | Enabled | PASS |
| Block Public Access | All four settings enabled | PASS |
| Server-side encryption | AES256 / SSE-S3 | PASS |
| Object ownership | BucketOwnerEnforced | PASS |
| Transport security | Explicit denial of insecure transport | PASS |

**Backend security controls: 5/5 PASS.**

### 4.4 Public Access Protection

The following settings were verified:

- BlockPublicAcls: true
- IgnorePublicAcls: true
- BlockPublicPolicy: true
- RestrictPublicBuckets: true

These controls protect against public access grants but do not replace appropriate IAM authorization.

### 4.5 Backend Transport Security

The existing bucket policy denies requests using insecure transport.

The bucket policy was not replaced or modified during Gate 09.

The runtime IAM policy generated during this gate is an identity policy, not a replacement bucket policy.

### 4.6 Backend Lifecycle

The S3 backend was created separately from the application infrastructure during Gate 08.

It remains independent of the application's creation and destruction lifecycle.

No application state was written, overwritten, or deleted during the Gate 09 exercises.

---

## 5. Independent Infrastructure Security Controls

Each security control serves a different purpose.

| Control | Primary responsibility | Limitation |
|---|---|---|
| SSE-S3 | Encryption at rest | Does not prevent authorized deletion |
| TLS | Encryption in transit | Does not establish proper authorization |
| IAM | Authorization | Does not guarantee correct engineering decisions |
| Native S3 locking | Coordinates cooperating Terraform operations | Does not prevent direct S3 API writes |
| Versioning | Preserves historical object versions | Does not guarantee immutability or automatic recovery |
| CloudTrail | Audits configured AWS activity | Does not prevent unauthorized changes |

These controls complement one another.

No single control provides complete protection against every infrastructure risk.

---

## 6. IAM Separation of Duties

The Gate 09 security architecture distinguishes three principal administrative responsibilities.

### Bootstrap Administrator

Responsible for establishing the backend and its security controls.

Responsibilities include:

- Creating the state bucket.
- Configuring versioning.
- Configuring encryption.
- Establishing ownership controls.
- Blocking public access.
- Establishing the TLS bucket policy.

### Runtime Deployment Identity

Responsible for ordinary Terraform operations.

Responsibilities include:

- Listing the backend bucket.
- Reading Terraform state.
- Writing Terraform state.
- Acquiring temporary state locks.
- Releasing temporary state locks.

The generated backend runtime policy does not provide EC2 or VPC deployment permissions.

Application infrastructure permissions must be managed separately.

### Recovery Administrator

Responsible for exceptional, authorized recovery operations.

Responsibilities may include:

- Investigating missing or damaged state.
- Reviewing historical state versions.
- Preserving incident evidence.
- Performing approved state recovery.
- Handling confirmed abandoned locks through controlled procedures.

Separating these responsibilities reduces unnecessary administrative access and supports the principle of least privilege.

---

## 7. Runtime IAM Policy Generation

The following Python generator was created in the project directory:

    generate_backend_policy.py

The generator reads verified environment variables:

- ACCOUNT
- REGION
- BUCKET
- KEY

It validates the expected account format, AWS region, bucket naming requirements, and exact application state key.

The generator then constructs a policy scoped to the verified S3 backend.

### 7.1 Policy Generation Commands

The following commands were executed:

```bash
umask 077
python generate_backend_policy.py
python -m json.tool backend-runtime-policy.json >/dev/null
```

### 7.2 Results

| Verification | Result |
|---|---|
| Python generator created | PASS |
| Expected environment variables available | PASS |
| Runtime policy generated | PASS |
| JSON syntax validated | PASS |
| Exclusive file creation implemented | PASS |
| Generated policy excluded from Git | PASS |

The generated account-specific policy file is:

    backend-runtime-policy.json

This file is excluded from Git.

The reusable Python generator is intended for submission.

The generator uses exclusive file creation to prevent accidentally overwriting an existing runtime policy.

### 7.3 Git Protection

The following command confirmed that the generated policy is ignored:

```bash
git check-ignore -v backend-runtime-policy.json
```

The simulation input was stored inside the ignored Python virtual environment:

    .bootstrap-venv/gate09-policy-list.json

Neither account-specific policy document is intended for GitHub submission.

---

## 8. Runtime IAM Policy Review

The generated policy contains six statements.

| Statement | Effect | Purpose |
|---|---|---|
| ListBackend | Allow | Permit listing the dedicated backend bucket |
| ReadWriteState | Allow | Permit reading and writing application state |
| ManageLock | Allow | Permit reading, writing, and releasing the state lock |
| DenyStateDeletion | Deny | Prevent ordinary and permanent state deletion |
| DenyVersionDeletion | Deny | Prevent permanent deletion of object versions |
| DenyBackendControlChanges | Deny | Prevent specified backend administration changes |

### 8.1 State Object Permissions

The runtime policy permits:

- s3:GetObject
- s3:PutObject

The runtime policy explicitly denies:

- s3:DeleteObject
- s3:DeleteObjectVersion

### 8.2 State Lock Object Permissions

The runtime policy permits:

- s3:GetObject
- s3:PutObject
- s3:DeleteObject

The runtime policy explicitly denies:

- s3:DeleteObjectVersion

The ordinary deletion permission is necessary for Terraform to release the current lock after completing an operation.

### 8.3 Bucket Administration Permissions

The runtime policy permits:

- s3:ListBucket

The runtime policy explicitly denies:

- s3:DeleteBucket
- s3:PutBucketVersioning
- s3:PutBucketPolicy
- s3:DeleteBucketPolicy
- s3:PutBucketPublicAccessBlock
- s3:PutEncryptionConfiguration
- s3:PutBucketOwnershipControls
- s3:PutLifecycleConfiguration
- s3:PutReplicationConfiguration
- s3:PutBucketAcl

The ListBucket permission applies to the dedicated backend bucket rather than only a single prefix.

This supports Terraform backend workspace discovery.

### 8.4 Policy Scope

The policy is intended for the default workspace and exact application state key.

It does not independently authorize the Gate 09 demonstration state key.

It does not grant application infrastructure permissions.

It does not establish role trust or authorize role assumption.

A narrow allow in one policy does not cancel broader allows granted through other policies.

Effective permissions must be evaluated across all applicable policies and organizational restrictions.

### 8.5 Role Attachment Status

The generated policy was reviewed but was not attached to a deployment role during this exercise.

No IAM permissions were modified.

Live role enforcement remains pending.

---

## 9. IAM Policy Simulation

AWS IAM custom policy simulation was used to evaluate the generated policy document without executing the actual S3 operations.

The custom policy simulator was used rather than principal policy simulation against an attached deployment role.

Consequently, these results establish the decisions produced by the supplied policy document, not the complete effective permissions of a live deployment role.

### 9.1 Initial Simulation Error

The initial simulation command returned:

    InvalidInput:
    Policy input list item 1 has invalid content

The problem was that the original command supplied a standalone JSON policy object where the AWS CLI expected a list of policy documents represented as JSON strings.

The generated IAM policy itself was valid JSON.

### 9.2 Troubleshooting and Resolution

A separate simulation input file was generated inside the ignored Python virtual environment.

```python
import json
from pathlib import Path

policy = json.loads(
    Path("backend-runtime-policy.json").read_text()
)

destination = Path(
    ".bootstrap-venv/gate09-policy-list.json"
)

destination.write_text(
    json.dumps([json.dumps(policy)]),
    encoding="utf-8"
)
```

The simulation command was updated to use:

    file://.bootstrap-venv/gate09-policy-list.json

The original runtime policy was not modified.

No additional AWS privileges were granted.

The corrected simulation commands succeeded.

---

## 10. State Object Permission Simulation

The state object permissions were evaluated independently.

### Sanitized Command

```bash
aws iam simulate-custom-policy \
  --policy-input-list file://.bootstrap-venv/gate09-policy-list.json \
  --action-names \
    s3:GetObject \
    s3:PutObject \
    s3:DeleteObject \
    s3:DeleteObjectVersion \
  --resource-arns "arn:aws:s3:::$BUCKET/$KEY" \
  --query 'EvaluationResults[].{Action:EvalActionName,Decision:EvalDecision}' \
  --output table
```

### Actual Results

| Action | Expected | Observed | Result |
|---|---|---|---|
| s3:GetObject | allowed | allowed | PASS |
| s3:PutObject | allowed | allowed | PASS |
| s3:DeleteObject | explicitDeny | explicitDeny | PASS |
| s3:DeleteObjectVersion | explicitDeny | explicitDeny | PASS |

**State object simulation: 4/4 PASS.**

The policy permits Terraform to read and update its operational records while explicitly denying ordinary deletion and permanent version deletion.

---

## 11. Lockfile Permission Simulation

The temporary Terraform lock object was evaluated separately.

### Sanitized Command

```bash
aws iam simulate-custom-policy \
  --policy-input-list file://.bootstrap-venv/gate09-policy-list.json \
  --action-names \
    s3:GetObject \
    s3:PutObject \
    s3:DeleteObject \
    s3:DeleteObjectVersion \
  --resource-arns "arn:aws:s3:::$BUCKET/$KEY.tflock" \
  --query 'EvaluationResults[].{Action:EvalActionName,Decision:EvalDecision}' \
  --output table
```

### Actual Results

| Action | Expected | Observed | Result |
|---|---|---|---|
| s3:GetObject | allowed | allowed | PASS |
| s3:PutObject | allowed | allowed | PASS |
| s3:DeleteObject | allowed | allowed | PASS |
| s3:DeleteObjectVersion | explicitDeny | explicitDeny | PASS |

**Lockfile simulation: 4/4 PASS.**

The policy permits ordinary lock acquisition and release without permitting permanent deletion of historical lock versions.

---

## 12. Bucket Administration Simulation

The bucket-level permissions were evaluated separately from the state and lock objects.

### Sanitized Command

```bash
aws iam simulate-custom-policy \
  --policy-input-list file://.bootstrap-venv/gate09-policy-list.json \
  --action-names \
    s3:ListBucket \
    s3:DeleteBucket \
    s3:PutBucketVersioning \
    s3:PutBucketPolicy \
    s3:DeleteBucketPolicy \
    s3:PutBucketPublicAccessBlock \
    s3:PutEncryptionConfiguration \
    s3:PutBucketOwnershipControls \
    s3:PutLifecycleConfiguration \
    s3:PutReplicationConfiguration \
    s3:PutBucketAcl \
  --resource-arns "arn:aws:s3:::$BUCKET" \
  --query 'EvaluationResults[].{Action:EvalActionName,Decision:EvalDecision}' \
  --output table
```

### Actual Results

| Action | Expected | Observed | Result |
|---|---|---|---|
| s3:ListBucket | allowed | allowed | PASS |
| s3:DeleteBucket | explicitDeny | explicitDeny | PASS |
| s3:PutBucketVersioning | explicitDeny | explicitDeny | PASS |
| s3:PutBucketPolicy | explicitDeny | explicitDeny | PASS |
| s3:DeleteBucketPolicy | explicitDeny | explicitDeny | PASS |
| s3:PutBucketPublicAccessBlock | explicitDeny | explicitDeny | PASS |
| s3:PutEncryptionConfiguration | explicitDeny | explicitDeny | PASS |
| s3:PutBucketOwnershipControls | explicitDeny | explicitDeny | PASS |
| s3:PutLifecycleConfiguration | explicitDeny | explicitDeny | PASS |
| s3:PutReplicationConfiguration | explicitDeny | explicitDeny | PASS |
| s3:PutBucketAcl | explicitDeny | explicitDeny | PASS |

**Bucket administration simulation: 11/11 PASS.**

---

## 13. Final IAM Simulation Results

| Simulation category | Passed | Total |
|---|---:|---:|
| State object permissions | 4 | 4 |
| Lock object permissions | 4 | 4 |
| Bucket administration permissions | 11 | 11 |
| Total | 19 | 19 |

### Permission Decision Distribution

- Allowed decisions: 6
- Explicitly denied decisions: 13
- Unexpected decisions: 0
- Successful simulations: 19
- Simulation accuracy: 100%

All simulated permission decisions matched the expected results.

No destructive S3 operations were performed.

No state objects, historical versions, bucket settings, or IAM permissions were modified by these simulations.

---

## 14. State Locking and Concurrency

Concurrency refers to multiple operations occurring during the same period.

Without state locking, cooperating Terraform processes could read the same old state and perform incompatible infrastructure changes.

Native S3 state locking uses conditional object creation to acquire the lock.

A competing Terraform process must wait or fail when another operation holds the lock.

### 14.1 Concurrency Sequence

```mermaid
sequenceDiagram
    participant A as Engineer A
    participant S as S3 Backend
    participant B as Engineer B

    A->>S: Acquire lock conditionally
    S-->>A: Lock acquired
    B->>S: Attempt lock acquisition
    S-->>B: Lock already held
    A->>S: Persist updated state
    A->>S: Release lock
    B->>S: Retry lock acquisition
    S-->>B: Lock acquired
```

State locking coordinates cooperating Terraform processes.

It does not prevent direct S3 API operations by identities with sufficient permissions.

State locking also does not make an entire AWS deployment transactional.

A failed Terraform apply can partially succeed.

---

## 15. The Two Terraform Lockfiles

| File | Location | Purpose |
|---|---|---|
| .terraform.lock.hcl | Git-managed project | Provider versions and checksums |
| terraform.tfstate.tflock | S3 backend | Temporary state-operation lock |

The provider dependency lockfile should be committed to Git.

The temporary state lock should not be committed to Git.

Native S3 state locking is configured through:

    use_lockfile = true

DynamoDB locking is not required for this lab.

Historical versions of the temporary lock object may remain in a versioned bucket after the current lock has been released.

Historical lock versions alone do not establish that an active lock exists.

---

## 16. Offline State-Locking Demonstration

The official live S3 concurrency exercise requires a separate training state key and an appropriately authorized temporary deployment identity.

A separately authorized demo identity was not established during this exercise.

Therefore, the live Terraform S3 concurrency exercise was not performed.

The instructor's concurrency sequence was reviewed, and an additional local Python demonstration was conducted to illustrate exclusive lock acquisition.

### Demonstration Code

```python
from pathlib import Path
from tempfile import TemporaryDirectory

with TemporaryDirectory() as directory:
    lock = Path(directory) / "demo.tfstate.tflock"

    print("=== STATE LOCKING DEMONSTRATION ===")

    with lock.open("x") as f:
        f.write("Engineer A")

    print("PASS - Engineer A acquired lock")

    try:
        with lock.open("x") as f:
            f.write("Engineer B")
    except FileExistsError:
        print("PASS - Engineer B blocked by existing lock")

    lock.unlink()
    print("PASS - Engineer A released lock")

    with lock.open("x") as f:
        f.write("Engineer B")

    print("PASS - Engineer B acquired lock after release")

    lock.unlink()
    print("PASS - Engineer B released lock")

print("=== DEMONSTRATION COMPLETE ===")
```

### Actual Terminal Output

```text
=== STATE LOCKING DEMONSTRATION ===
PASS - Engineer A acquired lock
PASS - Engineer B blocked by existing lock
PASS - Engineer A released lock
PASS - Engineer B acquired lock after release
PASS - Engineer B released lock
=== DEMONSTRATION COMPLETE ===
```

### Demonstration Results

| Operation | Result |
|---|---|
| Engineer A acquires exclusive lock | PASS |
| Engineer B blocked by existing lock | PASS |
| Engineer A releases lock | PASS |
| Engineer B acquires lock following release | PASS |
| Engineer B releases lock | PASS |

**Offline demonstration: 5/5 PASS.**

### Demonstration Limitations

This exercise used a temporary local file to demonstrate exclusive file creation and release.

It did not execute Terraform against S3.

It did not test actual S3 conditional requests or simultaneous Terraform processes.

It did not modify the application backend.

The temporary directory and fictional lockfile were cleaned up automatically.

Instructor acceptance of the offline demonstration as a substitute for the live exercise remains pending.

---

## 17. Separate Demonstration State Key

The official Gate 09 live demonstration uses:

    module1/lab4a/gate09-demo/terraform.tfstate

The application state uses:

    module1/lab4a/terraform.tfstate

These keys must remain separate.

The runtime policy generated during this gate is scoped to the application state and does not independently authorize the demonstration key.

A live demonstration would require:

1. A separate working directory outside the application root.
2. An unused demonstration state key.
3. Verification of historical versions and delete markers.
4. An appropriately authorized demo identity.
5. Verification of the AWS account in both terminals.
6. A reviewed Terraform plan containing only the intended terraform_data resource.
7. Observation of lock contention.
8. Verification that a subsequent plan succeeds following lock release.

The official live demonstration would not deploy VPCs or EC2 instances.

The application policy was not broadened to enable this exercise.

No demonstration state object was created in S3.

---

## 18. S3 Versioning

S3 versioning preserves historical copies of an object when new versions are written.

For Terraform, these historical versions preserve earlier infrastructure records.

They are not snapshots of the actual AWS infrastructure.

Versioning can support investigation and controlled recovery, but it does not automatically restore deleted or modified AWS resources.

### Important Distinctions

- An S3 version ID is not a Terraform serial number.
- Versioning is not immutability.
- Versioning is not S3 Object Lock.
- Restoring state is not the same as restoring infrastructure.
- An identity with sufficient PutObject permissions can still damage state.
- Historical versions must be protected against unauthorized permanent deletion.

---

## 19. Offline State-Versioning Demonstration

A local Python demonstration was conducted to illustrate the preservation of historical infrastructure records.

The demonstration created three fictional records inside a temporary local directory.

### Demonstration Code

```python
import json
from pathlib import Path
from tempfile import TemporaryDirectory

with TemporaryDirectory() as directory:
    folder = Path(directory)

    print("=== STATE VERSIONING DEMONSTRATION ===")

    for revision, servers in [(1, 2), (2, 4), (3, 6)]:
        state = {
            "revision": revision,
            "recorded_servers": servers
        }

        file = folder / f"version-{revision}.json"
        file.write_text(json.dumps(state))

        print(f"PASS - Version {revision} saved: {servers} servers")

    versions = sorted(folder.glob("version-*.json"))

    print("\n=== VERSION HISTORY ===")

    for file in versions:
        state = json.loads(file.read_text())
        print(
            f"Version {state['revision']}: "
            f"{state['recorded_servers']} servers"
        )

    assert len(versions) == 3

    print("\nPASS - All three historical records retained")

    previous = json.loads(
        (folder / "version-1.json").read_text()
    )

    print("PASS - Earlier record remains readable")
    print("Historical server count:", previous["recorded_servers"])

    print("No actual infrastructure restored or modified")

print("=== DEMONSTRATION COMPLETE ===")
```

### Actual Terminal Output

```text
=== STATE VERSIONING DEMONSTRATION ===
PASS - Version 1 saved: 2 servers
PASS - Version 2 saved: 4 servers
PASS - Version 3 saved: 6 servers

=== VERSION HISTORY ===
Version 1: 2 servers
Version 2: 4 servers
Version 3: 6 servers

PASS - All three historical records retained
PASS - Earlier record remains readable
Historical server count: 2
No actual infrastructure restored or modified
=== DEMONSTRATION COMPLETE ===
```

### Historical Records

| Version | Recorded server count | Result |
|---|---:|---|
| Version 1 | 2 | PASS |
| Version 2 | 4 | PASS |
| Version 3 | 6 | PASS |

All three historical records were retained and remained readable during the exercise.

The first historical record was successfully examined.

No actual servers were created, restored, or modified.

### Demonstration Limitations

The demonstration used separate local files to illustrate historical record preservation.

It did not create actual S3 object versions.

It did not test S3 version IDs, actual delete markers, or AWS infrastructure restoration.

Live S3 versioning behavior was not tested during this gate.

The existing backend's Enabled versioning configuration was verified independently.

---

## 20. Delete Markers and Historical Locks

When versioning is enabled, ordinary deletion of an S3 object normally creates a delete marker.

The delete marker makes the current object appear deleted without permanently removing earlier object versions.

For example:

| Object history | Meaning |
|---|---|
| Current delete marker | No current live object |
| Historical version 3 | Previous object contents |
| Historical version 2 | Earlier object contents |
| Historical version 1 | Original object contents |

Terraform normally releases its active S3 lock through an ordinary deletion operation.

Consequently, historical lock versions can remain after the active lock has been released.

Historical lock objects must never be restored to troubleshoot ordinary state-locking problems.

---

## 21. Encryption, Ownership, and Transport

### SSE-S3

SSE-S3 protects stored objects using encryption keys managed by Amazon S3.

It protects information at rest.

It does not prevent an identity with sufficient permissions from deleting or overwriting information.

### SSE-KMS

SSE-KMS introduces additional key-management permissions, costs, and operational dependencies.

It is not required for this lab.

### TLS

TLS protects information during network transmission.

The existing Gate 08 bucket policy explicitly denies insecure transport.

### BucketOwnerEnforced

BucketOwnerEnforced disables access control lists and establishes bucket-owner control over objects.

### Block Public Access

Block Public Access protects against public access grants.

It does not replace least-privilege IAM permissions.

---

## 22. CloudTrail and Infrastructure Auditing

AWS CloudTrail records supported account activity and can assist with infrastructure investigations.

CloudTrail distinguishes management events from data events.

### Management Events

Examples include:

- Creating an S3 bucket.
- Changing bucket versioning.
- Modifying a bucket policy.
- Creating an IAM role.

### Data Events

Examples include:

- Reading an S3 object.
- Writing Terraform state.
- Deleting an S3 object.
- Creating a temporary state lock.
- Releasing a temporary state lock.

S3 object-level data events are not included in ordinary CloudTrail Event history by default.

Appropriate data-event logging must be configured separately.

### 22.1 Existing CloudTrail Inspection

The following read-only command was executed:

```bash
aws cloudtrail describe-trails \
  --region "$REGION" \
  --query 'trailList[].{Region:HomeRegion,MultiRegion:IsMultiRegionTrail}' \
  --output json
```

### Actual Terminal Output

```json
[]
```

### Inspection Results

| Verification | Result |
|---|---|
| AWS CLI query completed | PASS |
| Existing trails returned by query | 0 |
| S3 object-level data logging verified | No |
| New CloudTrail trails created | None |
| Event selectors modified | None |

The empty response establishes that no trails were returned by this query.

It does not establish that every possible CloudTrail logging mechanism is absent.

No new trail, event data store, or data-event selector was configured.

### 22.2 Required Audit Information

An appropriate infrastructure audit should identify:

- AWS principal or identity.
- Operation performed.
- Affected resource.
- Date and time.
- Operation outcome.
- Associated Jira change approval, where applicable.

Audit records should be protected against unauthorized modification.

Additional data-event logging may incur charges.

### 22.3 CloudTrail Limitations

CloudTrail provides accountability and investigative evidence.

It is not a state lock.

It is not an authorization mechanism.

It does not provide immediate prevention of unauthorized changes.

---

## 23. Incident Response: Missing Terraform State

Missing Terraform state can cause Terraform to lose track of existing infrastructure.

A missing state object may be normal for a verified fresh backend.

An unexpectedly missing state object in an established deployment must be treated as an infrastructure incident.

### Required Recovery Procedure

1. Stop Terraform applies, destroys, imports, and direct S3 modifications.

2. Notify the responsible infrastructure owner.

3. Verify the AWS account, assumed role, region, bucket, state key, workspace, and approved Git revision.

4. Inspect object metadata, historical versions, and available audit records using an appropriate recovery identity.

5. Compare the actual infrastructure with the approved Terraform configuration.

6. Preserve incident evidence securely.

7. Inspect Terraform lineage and serial information without manually modifying either value.

8. Establish an approved recovery procedure and exclusive change window.

9. Allow only an authorized recovery operator to perform the required state recovery.

10. Review a new Terraform plan against actual infrastructure before resuming normal operations.

11. Document the incident, recovery actions, and final outcome.

Restoring an incorrect historical state record can result in duplicate or destructive infrastructure changes.

No universal restoration command should be used without understanding the specific incident.

---

## 24. Incident Response: Potentially Stale State Lock

An old lock does not necessarily indicate an abandoned operation.

Another engineer or automated deployment may still be performing an infrastructure operation.

### Required Operational Procedure

1. Stop competing infrastructure operations.

2. Inspect the lock ID, owner, operation, and creation time.

3. Contact the responsible engineer.

4. Check active Terraform processes and CI/CD jobs.

5. Preserve relevant evidence.

6. Establish that no active writer remains.

7. Establish an approved recovery procedure and exclusive change window.

8. Allow only an authorized recovery operator to remove a confirmed stale lock.

9. Review a new Terraform plan before resuming operations.

10. Document the incident and recovery outcome.

Never disable locking simply to overcome a lock error.

Never restore a historical lock object.

Never use force-unlock merely because a lock is old.

The age of a lock alone does not justify removing it.

---

## 25. Terraform State Metadata

| Term | Definition |
|---|---|
| Lineage | An identifier connecting related Terraform state snapshots |
| Serial | A number tracking successive Terraform state revisions |
| Lock ID | An identifier associated with a particular state lock |
| S3 Version ID | An identifier assigned to an S3 object version |
| Recovery window | A controlled period reserved for recovery operations |

State lineage and serial information can help identify related snapshots.

They should never be manually changed as an ordinary troubleshooting procedure.

---

## 26. Troubleshooting Reference

| Symptom | Appropriate response |
|---|---|
| InvalidInput during custom policy simulation | Verify the required JSON list format |
| AccessDenied on state | Verify account, state key, approved role, and GetObject/PutObject permissions |
| AccessDenied on lock | Verify exact lock ARN, GetObject/PutObject/DeleteObject permissions, and applicable denies |
| Lock already held | Wait or contact the owner; do not bypass the lock |
| Unexpectedly missing state | Stop operations and initiate incident response |
| No state in verified fresh backend | May be normal before the first state-writing operation |
| Historical lock versions | Inspect current object status; history alone is not proof of an active lock |
| Missing CloudTrail object events | Review data-event selectors and log delivery |
| Unexpected backend configuration change | Stop; do not automatically migrate or reconfigure |
| Failed Terraform apply | Investigate actual infrastructure; partial changes may have occurred |

Do not grant AdministratorAccess or weaken backend protections to resolve ordinary deployment errors.

---

## 27. Written Assessment

### Question 1 — Why do we lock Terraform state?

Terraform state locking prevents cooperating Terraform operations from holding the same state lock simultaneously.

It coordinates Terraform writers and reduces the risk of incompatible operations overwriting or damaging shared infrastructure records.

### Question 2 — Does Terraform state locking stop direct S3 API writes?

No.

Terraform's locking mechanism works because cooperating Terraform processes follow the same locking rules.

However, someone with sufficient AWS permissions could interact directly with the S3 bucket without using Terraform.

Terraform's state lock does not automatically prevent those direct operations.

### Question 3 — Why permit DeleteObject on the lockfile?

Terraform creates a temporary lock object when it needs exclusive access to state.

When the operation finishes, Terraform needs to remove that lock so another operation can proceed.

That is why the runtime IAM policy allows s3:DeleteObject on the .tflock object.

### Question 4 — Why deny deletion of the state object?

Unlike the lockfile, Terraform state is a persistent operational record.

It tells Terraform which infrastructure resources it manages.

Deleting that record could cause Terraform to lose track of existing infrastructure.

Explicitly denying ordinary state deletion protects this persistent operational record.

### Question 5 — Can PutObject still damage state even when deletion is denied?

Yes.

An employee may be forbidden from deleting a document but still have permission to rewrite its contents.

Similarly, the AWS PutObject permission allows Terraform to write state.

That permission could also be used to overwrite correct state with incorrect information.

Deletion protection alone does not guarantee state integrity.

Authorized writers must be protected, and historical versions should be retained.

### Question 6 — Does restoring a previous state version automatically restore AWS infrastructure?

No.

S3 versioning preserves previous copies of Terraform's records.

However, Terraform state is a description of infrastructure, not the infrastructure itself.

Restoring an earlier state record does not automatically recreate deleted AWS resources or reverse infrastructure changes.

### Question 7 — Does a historical lock version necessarily indicate an active lock?

No.

Because the S3 bucket has versioning enabled, previous versions of a lock object may remain after Terraform releases the active lock.

An ordinary deletion normally creates a delete marker in a versioned bucket.

The older lock versions may still exist even though there is no active lock.

The current object status and associated operation must be investigated to determine whether a lock is active.

### Question 8 — Which wins when an applicable allow and explicit deny conflict?

An applicable explicit deny takes precedence over an allow.

The operation remains denied despite an applicable permission that would otherwise allow it.

### Question 9 — Does SSE-S3 encryption prevent deletion?

No.

SSE-S3 protects information while it is stored.

It does not prevent an identity with sufficient permissions from deleting the encrypted information.

Encryption and authorization are separate infrastructure security controls.

### Question 10 — Why should recovery require a separate recovery identity?

Different cloud engineers have different responsibilities.

A person performing routine operations should not automatically receive all the powerful permissions necessary for emergency recovery.

Separating the runtime and recovery identities supports least privilege and restricts exceptional operations.

### Question 11 — Are S3 object events included in ordinary CloudTrail Event history by default?

No.

Ordinary CloudTrail Event history does not include S3 object-level data events by default.

Appropriate S3 data-event logging must be configured through an approved CloudTrail trail or event data store.

### Question 12 — Does policy simulation definitively establish live permissions?

No.

During this exercise, the generated policy document was simulated rather than all the permissions of an actual deployed role.

Other policies, organizational restrictions, session permissions, and conditions may affect real-world access.

A simulator result must therefore be considered alongside the complete effective permission structure.

Successful policy simulation is not definitive proof of live AWS authorization.

### Question 13 — What should you do when you discover an unusually old state lock?

Required operational procedure:

1. Stop competing infrastructure operations.
2. Inspect the lock ID, owner, operation, and creation time.
3. Contact the responsible engineer.
4. Check active Terraform processes and CI/CD jobs.
5. Preserve relevant evidence.
6. Establish that no active writer remains.
7. Obtain an approved recovery procedure and allow only an authorized recovery operator to remove a confirmed stale lock.
8. Review the infrastructure plan before resuming operations.

Never disable locking, restore a historical lock object, or use force-unlock merely because a lock is old.

The age of a lock alone does not establish that it is stale.

### Question 14 — Why use a separate demonstration state key?

Testing infrastructure behavior against the actual application state could accidentally contaminate its official records.

A separate demonstration key isolates experimental operations from the application backend.

This protects the application's authoritative state from unintended modification.

### Question 15 — Does application destruction remove the separately bootstrapped backend?

No.

Terraform's application infrastructure and its backend serve different purposes.

The application contains the resources Terraform manages.

The backend contains the operational records Terraform needs to manage those resources.

The S3 backend was deliberately created separately during Gate 08.

A successful application destruction may update Terraform's state to reflect that no application resources remain, while the backend continues to exist.

The backend therefore has an independent lifecycle.

---

## 28. Written Assessment Results

| Question | Topic | Points |
|---|---|---:|
| 1 | Purpose of state locking | 1/1 |
| 2 | Direct S3 API writes | 1/1 |
| 3 | Lockfile deletion | 1/1 |
| 4 | State deletion protection | 1/1 |
| 5 | PutObject and state integrity | 1/1 |
| 6 | Versioning versus infrastructure restoration | 1/1 |
| 7 | Historical lock versions | 1/1 |
| 8 | Explicit deny versus allow | 1/1 |
| 9 | SSE-S3 encryption | 1/1 |
| 10 | Separate recovery identity | 1/1 |
| 11 | CloudTrail data events | 1/1 |
| 12 | Policy simulator limitations | 1/1 |
| 13 | Old state-lock response | 1/1 |
| 14 | Separate demonstration state key | 1/1 |
| 15 | Independent backend lifecycle | 1/1 |
| Total | Written assessment | 15/15 |

**Instructional score: 100%.**

**Instructional letter grade: A+.**

The written answers have been lightly expanded for clarity and alignment with the instructor's expected answers.

Questions 7 and 11 include additional operational clarification concerning current lock status and data-event configuration.

### Instructional Clarification — Question 12

The instructional explanation initially described the limitations of policy simulation without directly stating the yes-or-no answer.

The student correctly identified the simulator's limitations.

The explicit answer was subsequently clarified: successful simulation does not definitively establish live permissions.

Full instructional credit was awarded.

This assessment result is not an official instructor-issued grade.

---

## 29. Vocabulary Glossary

| Term | Definition |
|---|---|
| Backend | The system Terraform uses to store and manage state |
| Terraform state | Terraform's operational record of managed infrastructure |
| Concurrency | Multiple operations occurring during the same period |
| State locking | Coordinating Terraform operations using a shared state |
| Lock contention | Multiple operations competing for the same lock |
| Conditional write | Writing information only when a required condition is satisfied |
| Exclusive access | Allowing one operation to hold control at a time |
| Lockfile | A temporary object used to coordinate state operations |
| Stale lock | A lock left behind by an operation that is no longer active |
| IAM | Identity and Access Management |
| Least privilege | Granting only the permissions needed for a responsibility |
| Separation of duties | Assigning different responsibilities to different identities |
| Runtime identity | Identity used for ordinary infrastructure operations |
| Recovery identity | Identity used for authorized exceptional recovery |
| Explicit deny | A rule specifically forbidding an action |
| Implicit deny | Refusal because no effective permission grants access |
| Effective permissions | Permissions resulting from applicable security controls |
| Policy simulator | A tool for evaluating hypothetical authorization decisions |
| ARN | Amazon Resource Name identifying an AWS resource |
| S3 object key | The name or path identifying an object within a bucket |
| GetObject | Permission to retrieve an S3 object |
| PutObject | Permission to create or overwrite an S3 object |
| DeleteObject | Permission to perform ordinary object deletion |
| DeleteObjectVersion | Permission to permanently delete a specified object version |
| Versioning | Preserving previous copies of an object |
| Version ID | An identifier distinguishing an S3 object version |
| Delete marker | A versioning record that makes an object appear deleted |
| State snapshot | A saved representation of infrastructure records |
| State restoration | Recovering an earlier infrastructure record |
| Infrastructure restoration | Recovering actual infrastructure resources |
| Immutability | Protection against modification or deletion |
| Lineage | An identifier connecting related Terraform state snapshots |
| Serial | A number tracking successive Terraform state revisions |
| SSE-S3 | Server-side encryption using S3-managed keys |
| SSE-KMS | Server-side encryption using AWS KMS keys |
| AES256 | An encryption standard using a 256-bit key |
| TLS | A protocol protecting information during transmission |
| ACL | Access control list |
| CloudTrail | AWS's account activity-recording service |
| Management event | An operation managing an AWS resource |
| Data event | An operation involving data within a resource |
| Event selector | A setting determining which events are recorded |
| Audit trail | A historical record of operations |
| Incident response | Organized investigation and resolution of an incident |
| Evidence preservation | Protecting information needed for an investigation |
| Recovery window | A controlled period reserved for recovery |
| CI/CD | Automated software and infrastructure integration and deployment processes |
| Force-unlock | A controlled Terraform operation for removing an abandoned lock |
| State contamination | Mixing experimental or incorrect records into application state |
| Lifecycle separation | Managing different systems independently |
| Backend bootstrap | Establishing state storage separately from application deployment |

---

## 30. Practical Verification Summary

| Practical exercise | Result |
|---|---|
| Backend configuration validation | 10/10 PASS |
| Backend security controls | 5/5 PASS |
| Runtime policy generation | PASS |
| Runtime policy JSON validation | PASS |
| Six IAM policy statements reviewed | PASS |
| State object simulation | 4/4 PASS |
| Lock object simulation | 4/4 PASS |
| Bucket administration simulation | 11/11 PASS |
| Total IAM simulations | 19/19 PASS |
| Offline state-locking demonstration | 5/5 PASS |
| Offline versioning demonstration | PASS |
| CloudTrail inspection | PASS |
| Incident response instruction | Completed |
| Written assessment | 15/15 — A+ |

### Outstanding Live Verification

| Requirement | Status |
|---|---|
| Runtime role attachment | Pending |
| Live runtime IAM enforcement | Not tested |
| Live S3 lock contention | Not tested |
| Live S3 version creation | Not tested |
| Instructor acceptance of offline exercises | Pending |
| S3 object-level CloudTrail logging | Not verified |

The completed simulations and local demonstrations are not represented as live AWS infrastructure tests.

---

## 31. Security and Operational Compliance

The following safeguards were observed during the Gate 09 exercises:

- The existing application backend configuration was preserved.
- No application state objects were written or deleted.
- No actual historical S3 versions were deleted.
- No bucket security settings were weakened.
- Native state locking was not disabled.
- No actual state lock was force-unlocked.
- No actual historical lock versions were restored.
- No IAM policies were attached to a deployment role.
- No additional IAM privileges were granted.
- No application infrastructure was deployed.
- No new VPCs or EC2 instances were created.
- No new CloudTrail trails were created.
- Generated account-specific policy files were excluded from Git.

The backend remained independent of the application infrastructure lifecycle.

S3 storage and requests may incur charges; no assertion is made that the AWS account has zero costs.

---

## 32. Official Gate 09 Completion Checklist

Based on Section 18 of the instructor's Gate 09 instructions:

- [x] Gate 08 controls and default workspace verified.

- [x] Runtime policy generated and reviewed; role attachment explicitly marked pending.

- [x] State and lock permissions distinguished; no destructive permission tests performed.

- [ ] Isolated live concurrency and versioning exercise completed or instructor-approved simulation documented.

  Offline locking and versioning demonstrations were completed successfully.
  The instructor's concurrency sequence was reviewed.
  Live exercises and formal instructor acceptance of the offline demonstrations remain pending.

- [x] Audit requirements and recovery processes explained.

- [x] Application state untouched during the exercises; no VPC or EC2 deployment performed.

- [ ] Submit gate09_answers.md and sanitized evidence without state contents, credentials, or saved plans.

  Documentation prepared. GitHub submission verification remains the final step.

### Submission Files

The intended GitHub submission consists of:

- gate09_answers.md
- generate_backend_policy.py
- .gitignore

### Excluded Files

The following files and directories must remain excluded from the submission:

- terraform.tfvars
- backend.hcl
- backend-runtime-policy.json
- .bootstrap-venv/
- .terraform/
- Terraform state files
- Saved Terraform plan files
- Credential files
- Private keys
- Account-specific simulation input files

---

## 33. Security Policy Statement

Your ability to overwrite state does not authorize you to overwrite state.

Terraform state is a critical operational record that must be protected against unauthorized modification, deletion, and conflicting operations.

Encryption, IAM authorization, native state locking, versioning, and auditing provide complementary protections.

When an unexpected infrastructure condition occurs, the appropriate response is to stop, investigate, preserve evidence, establish an approved recovery procedure, and verify the results before resuming operations.

Backend protections should never be weakened merely to overcome a failed deployment.

---

## 34. References

1. SEIR Foundations — Module 1, Special Lab 4A, Gate 09: State Locking, Versioning and Security.

   https://github.com/hasanjohnson-rgb/SEIR-Foundations/blob/main/module1/lesson4a_terraform/gate09.md

2. HashiCorp — Terraform S3 Backend.

   https://developer.hashicorp.com/terraform/language/backend/s3

3. HashiCorp — Terraform State Locking.

   https://developer.hashicorp.com/terraform/language/state/locking

4. AWS — Using Versioning in S3 Buckets.

   https://docs.aws.amazon.com/AmazonS3/latest/userguide/Versioning.html

5. AWS — IAM Policy Evaluation Logic.

   https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_evaluation-logic.html

6. AWS — Testing IAM Policies with the IAM Policy Simulator.

   https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_testing-policies.html

7. AWS — CloudTrail Data Events.

   https://docs.aws.amazon.com/awscloudtrail/latest/userguide/logging-data-events-with-cloudtrail.html

---

## 35. Final Status

**Gate:** 09 — State Locking, Versioning and Security

**Student:** T. Hasan Johnson

**Written Assessment:** 15/15 — 100% — A+

**IAM Policy Simulation:** 19/19 — PASS

**Backend Configuration Validation:** 10/10 — PASS

**Backend Security Controls:** 5/5 — PASS

**Offline Locking Demonstration:** 5/5 — PASS

**Offline Versioning Demonstration:** PASS

**Application Infrastructure Deployment:** None during Gate 09

**Application State:** Unmodified during Gate 09 exercises

**Live Role Enforcement:** Pending

**Live S3 Concurrency and Versioning:** Not performed

**Instructor Acceptance of Offline Exercises:** Pending

**GitHub Submission:** Prepared; verification pending

**Instructional Status:** Completed

The instructional exercises, policy simulations, written assessment, and supporting documentation have been completed.

Outstanding live verification and instructor acceptance requirements are recorded separately.

**Next Gate: Gate 10 — VPC and Dynamic Subnet Creation.**