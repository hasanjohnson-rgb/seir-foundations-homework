# SEIR Foundations — Module 1
## Special Lab 4A — Gate 04: Personal Balerica Bank AMI Preparation

**Student:** T. Hasan Johnson  
**Date:** December 5, 2026

---

## Section 1: Student Assessment Questions

### 1. Explain the difference between an AMI and an EC2 instance.

An AMI (Amazon Machine Image) is a reusable image containing launch-time disk contents and metadata. An EC2 instance is an individual virtual computer in AWS that can be running or stopped.

### 2. Does an AMI preserve running Uvicorn processes?

An AMI preserves installed software and disk contents, but it does not preserve actively running processes or their memory, such as Uvicorn processes.

### 3. Which systemd command enables startup at boot?

The `systemctl enable` command configures a service to start automatically at boot. The `systemctl enable --now` command also starts the service immediately.

### 4. Why do we stop writes before capturing SQLite?

If writes continue during image capture, the resulting copy could contain inconsistent information.

### 5. Can a us-east-1 AMI ID be used unchanged in us-west-2?

No. AMI IDs are region-specific. Copying an AMI to another region creates a new AMI ID.

### 6. Why does an x86_64 AMI not launch on an ARM-only instance type?

It is not architecturally compatible. The operating system and machine instructions must be compatible with the processor architecture.

### 7. Does an AMI determine the target VPC?

No. The subnet selected when launching the EC2 instance determines its VPC membership.

### 8. Why use owners = ["self"] in our data source?

It restricts the search to images owned by my AWS account.

### 9. What happens to the AMI after Terraform destroys the bank instance?

The AMI is preserved because it exists independently of the Terraform-managed application infrastructure. Terraform destroys the bank instance but does not destroy the personal AMI or its associated snapshots.

### 10. Why must credentials not be included in the image?

If files containing credentials are included in an AMI, every new instance launched from that image could inherit those credentials, potentially exposing them to unauthorized individuals.

### 11. Why is a fresh-instance test stronger evidence than a source reboot alone?

Restarting an existing computer demonstrates that its current configuration works after a reboot. However, launching an entirely new computer from an AMI provides stronger evidence that the image itself contains everything necessary to run the application.

### 12. Why will three instances cloned from this image not share a single SQLite balance?

Each instance has its own EBS volume and SQLite database file. Changes to one database are not automatically synchronized with the others.

---

## Section 2: Practical Evidence

### 2.1 Existing AMI Verification

| Component | Result |
|---|---|
| Source AMI name | Post Lesson 3 11-21-26 |
| Creation date | November 21, 2026 |
| Region | us-east-1 |
| Architecture | x86_64 |
| Root device | EBS |
| Platform | Linux/UNIX |
| Availability | Available |
| Public access | Disabled |
| Additional launch permissions | None |
| Application contents | Pending inspection |
| Credential sanitization | Pending |

### 2.2 Temporary Network Verification

A dedicated temporary VPC was created to avoid modifying the existing default VPC.

| Component | Configuration |
|---|---|
| VPC name | gate04-temp-vpc |
| VPC CIDR | 10.40.0.0/16 |
| Public subnet CIDR | 10.40.1.0/24 |
| Availability Zone | us-east-1a |
| Internet Gateway | Attached |
| Public route | Active |
| Subnet route table association | Verified |
| NAT gateways | None |
| Default VPC | Preserved |
| Instructor authorization | Pending confirmation |

### 2.3 SSH Access Preparation

Existing AWS key pairs and their corresponding local private key filenames were identified. The mybank key pair was selected for potential reuse.

No private key contents or credentials are included in this report.

### 2.4 Application Preparation and Image Creation

An existing personal AMI was inspected and found to contain
potentially sensitive Jira and Slack configuration files.

Rather than imaging the previously credential-bearing disk,
a clean Amazon Linux 2023 instance was created. Balerica Bank
was installed using the original SEIR course installation script.

| Component | Verified Result |
|---|---|
| AWS Region | us-east-1 |
| Operating System | Amazon Linux 2023 |
| Instance Type | t3.micro |
| Architecture | x86_64 |
| Application Directory | /opt/balerica-bank |
| Python Environment | venv |
| Banking Core | GnuCOBOL |
| Database | SQLite |
| Database Contents | Synthetic banking records |
| Application Server | Uvicorn and FastAPI |
| Application Port | 8000 |
| Service Account | ec2-user |
| Automatic Startup | systemd enabled |
| Reboot Validation | Passed |
| SQLite Integrity | ok |
| IMDSv2 | Required |

#### Image Sanitization

The application was rebuilt from clean course source files.
Existing Jira and Slack credential files, configuration backups,
Git histories and private keys were not transferred.

The final application credential-pattern scan returned exit
code 1, indicating no matching patterns.

These checks constitute a lab sanitization review, not a
comprehensive forensic security guarantee.

The existing API credentials and previous AMIs were preserved.

#### Personal AMI Verification

| Property | Result |
|---|---|
| AMI Name | balerica-bank-v1-20261206T073220Z |
| Ownership | Self |
| Availability | available |
| Architecture | x86_64 |
| Root Device | EBS |
| Public Access | False |
| Additional Launch Permissions | None |
| Snapshot Sharing Permissions | None |
| Storage | 12 GiB gp3 |
| Snapshot Encryption | Not encrypted |

The personal AMI is retained for subsequent Terraform gates.
Its actual AMI ID is maintained outside the public submission.

### 2.5 Fresh-Instance Testing

A new t3.micro EC2 instance was launched from the personal AMI
inside the temporary lab VPC.

The instance successfully initialized and automatically started
Balerica Bank without manually starting Uvicorn.

| Test | Result |
|---|---|
| Correct Personal AMI | Verified |
| SSH Access | Successful |
| Distinct SSH Host Identity | Verified |
| Cloud-init | done |
| Automatic Startup | enabled |
| Banking Service | active |
| Banking API | online |
| Account Lookup | Successful |
| Synthetic Account Balance | $5,000.00 |
| SQLite Integrity | ok |

The fresh-instance test demonstrated that the image can reproduce
an operational Balerica Bank server.

Independent SSH fingerprint verification against the EC2 system
log was not documented.

### 2.6 Temporary Resource Cleanup

All temporary Gate 04 compute and networking resources were
removed after functional testing.

| Resource | Final Status |
|---|---|
| Original Temporary Builder | Terminated |
| Clean Builder | Terminated |
| AMI Test Instance | Terminated |
| Three Temporary EBS Volumes | Deleted |
| Temporary Network Interfaces | None remaining |
| Temporary VPC | Deleted |
| Default VPC | Preserved |
| Four Previous AMIs | Preserved |
| New Personal AMI | Available and private |
| Remaining Non-Terminated EC2 Instances in us-east-1 | Zero |

Retained AMI snapshots may continue to incur storage charges.
No claim of zero total AWS charges is made.

### 2.7 Redacted Technical Evidence

The following excerpts reproduce selected verified terminal
results without exposing account IDs, private keys, public IP
addresses or authentication credentials.

#### AMI Availability

    Architecture: x86_64
    Public: False
    RootDevice: ebs
    State: available
    LaunchPermissions: []
    CreateVolumePermissions: []

#### Fresh-Instance Application Validation

    === CLOUD-INIT STATUS ===
    status: done

    === AUTOMATIC STARTUP ===
    enabled

    === SERVICE STATUS ===
    active

    === BANK API STATUS ===
    {"platform":"Balerica Legacy Bank","environment":"Amazon EC2","api":"online","core_banking":"GnuCOBOL"}

    === ACCOUNT LOOKUP ===
    {"account":"100001","name":"Alice Johnson","status":"ACTIVE","balance":5000.0,"currency":"USD","source":"account_lookup.cob"}

    === DATABASE INTEGRITY ===
    ok

#### Resource Cleanup

    Original builder: terminated
    Clean builder: terminated
    Test instance: terminated
    Temporary volumes: InvalidVolume.NotFound
    Temporary network interfaces: []
    Remaining non-terminated instances: []

---

## Section 3: Gate Completion Checklist

- [x] Existing personal AMI identified.
- [x] AMI ownership and availability verified.
- [x] AMI architecture and root storage verified.
- [x] Private launch permissions verified.
- [x] Existing key pair identified.
- [x] Temporary VPC created and verified.
- [x] Default VPC preserved.
- [x] All 12 assessment questions completed.
- [ ] Instructor authorization independently confirmed.
- [x] Restricted security group configured.
- [x] Balerica Bank builder instance launched.
- [x] Application and operating system inspected.
- [x] Image sanitization review completed.
- [x] Automatic startup configured.
- [x] Reboot validation successful.
- [x] SQLite integrity verified.
- [x] New personal AMI created and verified.
- [x] Fresh-instance testing completed.
- [x] Temporary resources cleaned up.
- [x] Remaining snapshot storage costs acknowledged.
- [x] Redacted technical evidence prepared.
- [x] Personal AMI ID local record confirmed.
- [x] AWS Billing Dashboard reviewed.
- [ ] GitHub submission completed and verified.

**Status:** Written assessment and technical implementation
completed successfully. Billing review completed.
Instructor authorization and GitHub submission verification remain pending.

