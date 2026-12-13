# SEIR Foundations — Module 1
# Special Lab 4A — Gate 14
## Application Validation and Business Reconciliation

**Student:** Dr. T. Hasan Johnson
**Date:** December 7, 2026
**Instructor:** Theo
**AWS Region:** us-east-1
**AWS Account ID:** ************
**Terraform Workspace:** default

---

## 1. Objective

Gate 14 establishes the distinction between infrastructure
deployment, operating system health, application availability,
database integrity, and business correctness.

A successful Terraform apply or healthy EC2 instance does
not independently establish that Balerica Bank functions
correctly.

## 2. Execution Scope

Read-only AWS discovery and isolated local technical exercises
were performed.

The live Terraform-managed Balerica Bank application baseline
was unavailable. No matching named application VPC, EC2 instance,
or application security group was discovered.

No AWS infrastructure was created, modified, or destroyed
during these exercises.

No remote Terraform state was modified.

Local supplemental results are distinguished from official
live application validation requirements.

## 3. Workstation Preflight

**Result:** PASS — Local and read-only preflight

Checks passed: 9/9.

- Correct Terraform assignment directory.
- Terraform environment inspected.
- Expected preceding Git commit verified.
- Assignment directory cleanliness verified.
- Expected AWS account verified.
- AWS region verified.
- Default Terraform workspace verified.
- S3 backend configuration inspected.
- Terraform configuration validated.

Remote application state was unavailable.

Live infrastructure validation remains outstanding.

## 4. AWS Infrastructure Discovery

**Result:** PASS — Read-only discovery

Matching named resources:

| Resource | Count |
|---|---:|
| Balerica VPC | 0 |
| Nonterminated Balerica instances | 0 |
| Running Balerica instances | 0 |
| Application security groups | 0 |

Discovery was based on expected application naming
conventions and was not an exhaustive AWS inventory.

### Personal AMI Verification

| Test | Result |
|---|---|
| AMI identifier matches configuration | PASS |
| AMI ownership verified | PASS |
| AMI available | PASS |
| x86_64 architecture | PASS |
| HVM virtualization | PASS |
| EBS root device | PASS |

AMI checks passed: 6/6.

AMI availability does not independently establish
application functionality.

### Live Infrastructure Validation

**Result:** SKIPPED

Reason: No verified deployed application baseline.

Outstanding verification includes EC2 status checks,
VPC and subnet associations, security groups, public
routing, IMDSv2, and deployed EBS encryption.

## 5. HTTP Smoke Testing

**Supplemental result:** PASS — 6/6

A temporary loopback-only HTTP server was used to verify:

- HTTP 200 status response.
- Expected status JSON.
- Successful synthetic account lookup.
- Correct account identity.
- Expected synthetic business fields.
- HTTP 404 for an unknown account.

The temporary server was stopped after testing.

**Official remote HTTP validation:** SKIPPED

Reason: No verified running Balerica Bank instance.

## 6. SSH and Operating System Inspection

**Supplemental result:** PASS — 6/6

Workstation observations:

- Windows operating system.
- AMD64 architecture.
- 64-bit Python.
- OpenSSH 10.6p1.
- OpenSSL 3.5.9.
- 195.87 GiB available local disk storage.
- Correct assignment directory.

**Official remote SSH and Linux inspection:** SKIPPED

Reason: No verified deployed EC2 application instance.

No private SSH key contents were accessed.

## 7. Systemd and Listener Validation

**Supplemental result:** PASS — 6/6

A temporary local TCP listener was created on 127.0.0.1.

Verified:

- TCP listener established.
- Listener restricted to loopback.
- Local connection accepted.
- Expected request received.
- Expected response returned.
- Temporary listener closed.

**Official systemd and EC2 listener validation:** SKIPPED

Outstanding checks:

- Enabled service.
- Active service.
- Non-root service identity.
- Working directory.
- Main process ID.
- Restart count.
- TCP port 8000 listener.
- Application service journal.

## 8. Python and COBOL Runtime Verification

**Supplemental result:** PASS — 6/6

Observed:

- Python version 3.14.10.
- SQLite version 3.50.4.
- Active Python virtual environment.
- Successful SQLite query.
- Successful subprocess execution.
- Expected subprocess output.
- Correct detection of subprocess failure.

FastAPI and Uvicorn were unavailable or failed to import
in the local environment.

The COBOL compiler was not found locally.

These observations concern the Windows workstation,
not the contents of the personal AWS AMI.

**Official EC2 runtime and COBOL validation:** SKIPPED

Actual COBOL banking processing was not tested.

## 9. SQLite Database Validation

**Supplemental result:** PASS — 9/9

A temporary synthetic SQLite database was created
and inspected.

Verified:

- PRAGMA integrity_check returned ok.
- Accounts and transactions tables existed.
- Account schema matched the practice configuration.
- Transaction schema matched the practice configuration.
- Expected synthetic account count.
- Correct synthetic account retrieved.
- Read-only connection rejected a write.
- Database checksum remained unchanged.
- Temporary database removed.

**Official Balerica SQLite validation:** SKIPPED

The actual Balerica database was not accessed.

## 10. Local Application and API Validation

**Supplemental result:** PASS — 9/9

A temporary HTTP application was integrated with
a genuine SQLite practice database.

Verified:

- Application status.
- Database-backed HTTP account lookup.
- OpenAPI document retrieval.
- Expected documented read-only operations.
- Account path parameter.
- HTTP 404 for a missing account.
- Temporary HTTP server shutdown.
- Database contents unchanged.
- Temporary database removal.

The practice application was not the actual FastAPI
and COBOL Balerica Bank implementation.

**Official local EC2 API validation:** SKIPPED

**Official remote EC2 API validation:** SKIPPED

## 11. Automated Application Checker

**Deliverable:** check_gate14.py

**Supplemental result:** PASS — 11/11

Theo's supplied checker was retained and its syntax
was verified.

### Positive scenarios

| Test | Result |
|---|---|
| Healthy application response | PASS |
| Nested account response | PASS |

### Negative scenarios

| Test | Result |
|---|---|
| Empty status response rejected | PASS |
| Missing API operation rejected | PASS |
| Incorrect account identity rejected | PASS |
| HTTP 500 detected | PASS |
| Invalid JSON rejected | PASS |
| Invalid base URL rejected | PASS |

### Additional verification

| Test | Result |
|---|---|
| All HTTP requests used GET | PASS |
| Temporary server stopped | PASS |
| Checker retained unchanged | PASS |

Positive tests: 2/2.
Negative tests: 6/6.
Additional verification: 3/3.

No payment requests were executed by the checker.

The checker was tested against a temporary local fixture.
Its execution against the actual deployed Balerica
application remains outstanding.

## 12. Controlled Business Transaction

**Official optional live payment:** SKIPPED

Reason: A verified deployed application baseline
and payment approval were not established.

A supplemental isolated SQLite transaction exercise
was completed successfully.

Supplemental checks passed: 11/11.

The exercise verified transaction recording, balance
reconciliation, ledger consistency, structural integrity,
and temporary database cleanup.

No actual Balerica payment or real financial
transaction occurred.

No live payment balances or transaction records
are submitted as evidence.

## 13. Reboot and Data Persistence

**Official optional EC2 reboot:** SKIPPED

Reason: No verified live application instance.

A supplemental process-level persistence exercise
was completed successfully.

Supplemental checks passed: 9/9.

Committed synthetic database records survived the
termination of the writer process and were retrieved
by a separate reader process.

Database integrity and read-only preservation
were verified.

This exercise does not establish persistence across
an actual EC2 reboot or automatic systemd startup.

## 14. Troubleshooting Matrix

Supplemental diagnostic assessment: 9/9.

| Symptom | First investigation |
|---|---|
| EC2 status failure | EC2 console and system logs |
| SSH timeout | Client CIDR, route, NACL, public IP |
| SSH permission denied | Key, user, host identity |
| Local HTTP refused | Systemd, listener, journal |
| Local works, remote fails | SG, NACL, route, client IP, firewall |
| HTTP 500 | Bridge logs, executable permissions, data paths |
| SQLite locked | Active writers and transactions |
| Payment timeout | Ledger and logs before retry |
| AMI defect | Correct builder and plan replacement separately |

Infrastructure should be diagnosed before it is
modified or replaced.

## 15. Terraform Convergence

**Supplemental result:** PASS — 9/9

An isolated local Terraform project using the built-in
terraform_data resource was used.

| Operation | Exit code |
|---|---:|
| Local initialization | 0 |
| Initial creation plan | 2 |
| Local resource apply | 0 |
| Initial convergence | 0 |
| Synthetic database balance change | 0 |
| Terraform configuration change | 2 |
| Deliberately invalid configuration | 1 |
| Restored original configuration | 0 |

The invalid configuration error was intentional.

Terraform did not detect changes to the independent
synthetic SQLite balance.

The temporary practice directory was removed.

**Official live Terraform convergence:** SKIPPED

Reason: No verified deployed infrastructure baseline.

## 16. Sith Policy

Supplemental professional policy assessment: 10/10.

1. Do not confuse a running instance with a functioning
   application.

2. Do not open SSH or HTTP to the world to make
   a test pass.

3. Do not delete state, HCL, database files or journals
   to conceal a failure.

4. Do not retry a financial transaction whose outcome
   is unknown.

5. Do not claim that a skipped test passed.

These principles were maintained throughout the
documented supplemental exercises.

## 17. Official Gate 14 Assessment

Source: Gate 14, Section 18.

### Question 1

Does EC2 status OK prove FastAPI is running?

**Answer:** No.

### Question 2

Does a successful Terraform apply prove business correctness?

**Answer:** No.

### Question 3

What starts the application after reboot?

**Answer:** An enabled systemd unit.

### Question 4

Why use local and remote HTTP tests?

**Answer:** To isolate application versus network faults.

### Question 5

Why verify the service user?

**Answer:** Least privilege and file access.

### Question 6

What does PRAGMA integrity_check verify?

**Answer:** SQLite structural integrity, not business
correctness.

### Question 7

Does cobc -V prove COBOL processing works?

**Answer:** No.

### Question 8

What does the account lookup exercise?

**Answer:** HTTP, application and legacy bridge path.

### Question 9

Why inspect OpenAPI?

**Answer:** To confirm the actual deployed contract.

### Question 10

Why capture the balance before a payment?

**Answer:** To establish a reconciliation baseline.

### Question 11

What if a payment times out?

**Answer:** Investigate the commit outcome before any retry.

### Question 12

Does a Terraform plan detect a changed SQLite balance?

**Answer:** No.

### Question 13

Why not use real data?

**Answer:** Lab HTTP and application controls are not
production-grade.

### Question 14

Why not replace EC2 to fix a transient error?

**Answer:** Data loss and unnecessary infrastructure change.

### Question 15

What is the future Aurora baseline?

**Answer:** Verified API behavior and reconciled business
transactions.

### Assessment Result

All 15 answers matched the supplied instructor key.

Instructional assessment score: 15/15 — 100%.

Formal instructor grading remains separate.

## 18. Supplemental Verification Summary

| Activity | Checks passed |
|---|---:|
| Workstation preflight | 9/9 |
| AWS AMI verification | 6/6 |
| HTTP smoke testing | 6/6 |
| SSH workstation readiness | 6/6 |
| TCP listener validation | 6/6 |
| Local runtime verification | 6/6 |
| SQLite validation | 9/9 |
| Integrated API testing | 9/9 |
| Automated application checker | 11/11 |
| Local transaction reconciliation | 11/11 |
| Process-level persistence | 9/9 |
| Troubleshooting assessment | 9/9 |
| Local Terraform convergence | 9/9 |
| Sith policy assessment | 10/10 |
| Official assessment practice | 15/15 |
| **Total** | **131/131** |

These totals represent instructional and supplemental
verification, not formal instructor acceptance of
the live infrastructure requirements.

## 19. Official Completion Checklist

- [ ] AWS identity and live infrastructure verified.
  Identity and AMI discovery passed; deployed
  infrastructure validation remains outstanding.

- [ ] OS, service, listener, and runtime verified.
  Supplemental local exercises passed; live checks
  remain outstanding.

- [ ] SQLite integrity and synthetic account lookup
  verified against the actual application.
  Supplemental exercises passed.

- [ ] Local and remote live API checks passed.
  Supplemental local API testing passed.

- [ ] Automated checker executed against the deployed
  application and findings reviewed.
  Checker created and locally tested.

- [x] Optional payment and reboot documented as skipped
  with reasons.

- [ ] Live Terraform convergence confirmed.
  Isolated local convergence passed.

- [ ] Sanitized evidence submitted.
  GitHub submission pending.

## 20. Outstanding Remediation

Establish the authorized Terraform-managed application
baseline before completing the outstanding live tests.

Required follow-up:

- Verify deployed AWS infrastructure.
- Verify remote Linux environment.
- Verify systemd and application listener.
- Verify actual Python and COBOL runtime.
- Inspect actual SQLite database in read-only mode.
- Execute local and authorized remote API tests.
- Execute check_gate14.py against the deployed application.
- Confirm live Terraform convergence.
- Update evidence with actual results.

Instructor acceptance of supplemental exercises
as alternatives has not been established.

## 21. Security and Evidence Preservation

No private keys, credentials, actual customer records,
state files, saved plans, database files, or full logs
are included in this evidence document.

AWS account identifiers are masked.

No AWS resources were modified during the documented
Gate 14 activities.

No remote Terraform state was modified.

## 22. References

- SEIR Foundations, Special Lab 4A, Gate 14.
- AWS EC2 Instance Status Checks.
- SQLite PRAGMA integrity_check documentation.
- FastAPI documentation.
- HashiCorp Terraform Plan documentation.

## 23. Conclusion

The instructional assessment and supplemental technical
exercises were completed successfully.

The automated application checker was created and
tested locally.

Official live application validation remains outstanding
and must not be represented as having passed.

The central lesson of Gate 14 is that infrastructure
health, application health, database integrity, and
business correctness require independent verification.

Next: Gate 15 — Git, Configuration Management and Drift.

## December 12, 2026 - Live Completion Addendum

- All 29 Terraform-managed resources deployed successfully.
- AWS networking, security and encrypted storage verified.
- SSH host fingerprint verified.
- Amazon Linux 2023 and banking service verified.
- Python 3.9.25, FastAPI, Uvicorn and SQLite verified.
- GnuCOBOL 3.2.0 and both compiled executables verified.
- Database integrity check passed.
- Three synthetic accounts and database schemas verified.
- Local and remote HTTP validation passed.
- Account identity checker corrected to recognize the account field.
- Terraform convergence confirmed with exit code 0.

Gate 13 live tag addition and rollback also completed.
EC2 identity remained unchanged, the temporary tag was
removed, and convergence was restored.

Live technical validation completed.
Instructor acceptance remains separate.
