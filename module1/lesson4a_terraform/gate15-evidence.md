# SEIR Foundations — Module 1
# Special Lab 4A — Gate 15
## Git, Configuration Management and Drift

**Student:** Dr. T. Hasan Johnson
**Instructor:** Theo
**Date:** December 7, 2026
**AWS Region:** us-east-1
**AWS Account:** ************
**Terraform Workspace:** default
**Git Branch:** lab4a-gate15

---

## 1. Mission

Maintain Balerica Bank infrastructure as an auditable
system through configuration management, drift
detection, controlled reconciliation, and evidence
preservation.

Git preserves approved configuration history.
S3 stores Terraform state.
AWS hosts the actual infrastructure.

None is a substitute for the others.

## 2. Preflight

| Verification | Result |
|---|---|
| Correct assignment directory | PASS |
| Expected AWS account | PASS |
| Expected AWS region | PASS |
| Initialized S3 backend matches configuration | PASS |
| Default workspace | PASS |
| Terraform configuration validation | PASS |
| Assignment directory cleanliness | PASS |
| Live Terraform state availability | FAIL - unavailable |

Terraform reported:

"No state file was found!"

The required live infrastructure baseline was
therefore unavailable.

Live drift operations were not performed.

No new backend was created.

## 3. Git Hygiene

**Result:** PASS - applicable local checks

The existing .gitignore rules were preserved.

The following six rules were added:

- *.tfplan.json
- *.tfstate.json
- *.tfbackend
- *.key
- .venv/
- __pycache__/

The tracked-file check returned no matching sensitive
files within the assignment scope.

The following private files and plan paths were
confirmed to be ignored:

- terraform.tfvars
- backend.hcl
- gate15-reconcile.tfplan
- terraform.tfstate

These checks are not a comprehensive secret scanner.

The provider dependency lock file remains eligible
for version control.

Ignore rules do not encrypt files or remove previously
committed information from Git history.

## 4. Git Baseline

**Result:** PASS - local baseline established

**Previous Gate 14 commit:**

749451eebcfc0a1b598060aeca4001f477dee573

**Gate 15 branch:**

lab4a-gate15

**Local baseline commit:**

3208148368fb6087a954d630def02bfb8e0bc1be

**Commit message:**

Establish Balerica Lab 4A infrastructure baseline

One file was committed:

- .gitignore

The commit contained 12 inserted lines.

Previously committed Terraform configuration was
preserved.

Unrelated homework changes were not staged, modified,
or removed.

The baseline was established locally.
Formal instructor approval was not established.

## 5. Initial Terraform Convergence

**Result:** SKIPPED

Reason: The required deployed infrastructure baseline
and live Terraform state were unavailable.

No live no-change plan was established.

No Terraform apply was performed to conceal or
bypass the missing baseline.

## 6. Controlled Drift Change Request

**Reference:** G15-DRIFT-01

Intended scope:

- Resource: aws_instance.balerica_bank
- Temporary tag: Gate15Drift
- Temporary value: clickops-demo
- Expected impact: metadata only

**Result:** SKIPPED

The required deployed EC2 instance and approved
baseline were unavailable.

No AWS tags were created, changed, or removed.

No AWS infrastructure was modified.

## 7. Drift Detection

**Result:** SKIPPED

The official refresh-only preview and normal
reconciliation plan require the controlled drift
change to exist.

Neither live plan was generated.

No refresh-only apply was executed.

No recorded state was modified.

## 8. Automated Plan Guard

**Deliverable:** check_gate15_plan.py

**Result:** CREATED

The Python script supplied in Section 10 of
Theo's Gate 15 assignment was saved.

The checker is designed to verify:

- Supported Terraform plan format.
- Plan readiness.
- Exactly one changed managed resource.
- Expected EC2 resource address.
- In-place update only.
- Unchanged EC2 identity.
- Expected temporary tag removal.
- No unexpected tag changes.
- No unexpected non-tag attribute changes.
- No unexpected unknown planned values.
- No additional resource drift.
- No unexpected output changes.

**Live execution:** SKIPPED

No live reconciliation plan was available.

The script was not represented as having passed
a live plan inspection.

The checker does not independently authorize
infrastructure changes.

## 9. Reconciliation and Independent Verification

**Result:** SKIPPED

The official reconciliation workflow requires:

- Approved live infrastructure baseline.
- Observed synthetic tag drift.
- Reviewed reconciliation plan.
- Successful plan guard result.
- Human approval.
- In-place tag removal.
- Unchanged EC2 instance identity.
- Successful Gate 14 read-only application checks.
- Final Terraform plan exit code 0.

These live requirements remain outstanding.

No infrastructure reconciliation apply was performed.

## 10. Accepting or Rejecting Drift

| Situation | Appropriate response |
|---|---|
| Unapproved tag | Reconcile to approved HCL |
| Approved emergency change | Review and update HCL through Git |
| Externally deleted resource | Investigate and assess data loss |
| Resource created outside Terraform | Inventory and approved ownership decision |
| Unexpected replacement | Stop and assess downtime and persistence |
| Missing state or lock conflict | Follow incident response procedures |

Refresh-only apply updates recorded state and
outputs rather than correcting AWS infrastructure.

An approved change should be incorporated through
configuration review and controlled reconciliation.

## 11. Git Change Management

The approved change management process includes:

1. Create a branch.
2. Review focused configuration changes.
3. Obtain independent review.
4. Generate and inspect the Terraform plan.
5. Obtain approval.
6. Perform the controlled apply.
7. Independently verify the result.
8. Preserve sanitized evidence.

Commit identifiers, account, workspace, plan summary,
reviewer, and results should be documented.

Raw state and plan JSON must not be published.

## 12. Drift Monitoring

Terraform plan with detailed exit codes can help
identify infrastructure differences.

| Exit code | Meaning |
|---|---|
| 0 | No changes |
| 1 | Operational error |
| 2 | Successful plan with differences |

A drift alert does not automatically authorize
infrastructure remediation.

## 13. CloudTrail Audit Exercise

**Result:** SKIPPED - optional exercise

No controlled live tag mutation was performed.

The optional CloudTrail exercise was not required
for the current instructional submission.

## 14. Incident Response

When state disappears or unexpected changes occur:

1. Stop infrastructure mutations.
2. Preserve evidence.
3. Verify account, region, workspace, and backend.
4. Verify the Git commit.
5. Identify affected resources.
6. Notify the infrastructure owner.
7. Assess application impact.
8. Obtain approved recovery instructions.
9. Verify convergence.
10. Document the incident.

Never conceal unauthorized changes by deleting
state or rewriting Git history.

## 15. Sith Commandments

- Do not secretly change Terraform-managed
  infrastructure through ClickOps.
- Do not commit state, credentials, or saved plans.
- Do not confuse refresh-only apply with remediation.
- Do not use ignore_changes to conceal an incident.
- Do not automatically apply every drift alert.
- Do not erase authoritative HCL or state to
  silence an error.

## 16. Official Assessment

Source: Gate 15, Section 18.

### Question 1

What does Git preserve?

**Answer:** Approved configuration history.

### Question 2

Is Git a state backend?

**Answer:** No.

### Question 3

Is the provider lock file committed?

**Answer:** Yes.

### Question 4

Is the S3 lock object committed?

**Answer:** No.

### Question 5

Does gitignore remove tracked secrets?

**Answer:** No.

### Question 6

What is drift?

**Answer:** An out-of-band difference in managed
infrastructure.

### Question 7

Does refresh-only apply fix AWS?

**Answer:** No; it updates state and outputs.

### Question 8

What does normal plan exit 2 mean?

**Answer:** Successful plan with differences.

### Question 9

Should a drift alert auto-apply?

**Answer:** Not without an approved policy and scope.

### Question 10

Why use a tag?

**Answer:** Low-impact metadata change in an
isolated lab.

### Question 11

Why verify the instance ID?

**Answer:** To detect unintended replacement.

### Question 12

Can Terraform detect every external resource?

**Answer:** No.

### Question 13

How do we accept approved drift?

**Answer:** Review and update configuration,
plan and approve reconciliation.

### Question 14

Why protect plan JSON?

**Answer:** It may expose sensitive values.

### Question 15

What happens if state disappears?

**Answer:** Stop and follow incident response,
not a blind apply.

### Assessment Result

All 15 answers matched Theo's supplied instructor key.

Instructional assessment: 15/15 - 100%.

Formal instructor grading remains separate.

## 17. Official Completion Checklist

- [ ] Approved Git baseline and commit SHA recorded.
  Local baseline recorded; formal approval outstanding.

- [ ] Ignore rules and tracked-file checks reviewed.
  Required local changes and scoped checks completed;
  comprehensive repository review not established.

- [ ] Initial plan exit 0.
  Live baseline unavailable.

- [ ] Approved synthetic tag drift introduced and observed.
  Skipped.

- [ ] Refresh-only preview and normal plan compared.
  Skipped.

- [ ] Plan guard passed and human approval recorded.
  Script created; live execution outstanding.

- [ ] Tag removed through Terraform; EC2 identity unchanged.
  Skipped.

- [ ] Gate 14 read-only checks passed.
  Live application validation outstanding.

- [ ] Final plan exit 0; state preserved.
  Live convergence outstanding; state was not modified.

- [ ] Sanitized evidence submitted.
  Evidence prepared; submission pending.

## 18. Outstanding Remediation

Establish the authorized deployed infrastructure
baseline before executing the outstanding live
drift and reconciliation procedures.

Preserve existing backend configuration, state,
approved HCL, and banking data.

Follow the official Gate 15 workflow once its
prerequisites are satisfied.

## 19. Security and Evidence Preservation

No private keys, credentials, raw Terraform state,
saved plans, raw plan JSON, database exports,
or real customer records are included.

No AWS resources were modified.

No remote Terraform state was modified.

## 20. Conclusion

The required Git hygiene changes, local Git baseline,
Python plan guard creation, and written assessment
were completed.

Live drift detection, reconciliation, and independent
application verification remain outstanding because
the required deployed baseline was unavailable.

Git history, Terraform state, and actual AWS
infrastructure must be independently preserved
and verified.

Next: Gate 16 - Controlled Teardown and State Preservation.

## December 12, 2026 - Live Completion Addendum

- Live baseline established with 29 managed resources.
- Initial Terraform convergence confirmed.
- Temporary Gate15Drift tag introduced directly in AWS.
- Terraform detected the external configuration change.
- Refresh-only preview reviewed but not applied.
- Reconciliation plan: 0 add, 1 change, 0 destroy.
- Automated reconciliation guard passed.
- Saved reconciliation plan applied successfully.
- Drift tag removed.
- EC2 identity and original HCL unchanged.
- Application validation passed.
- Final Terraform convergence confirmed with exit code 0.

Live drift reconciliation completed.
Instructor approval records remain subject to verification.
