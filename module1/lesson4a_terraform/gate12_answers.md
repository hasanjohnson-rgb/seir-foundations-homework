# SEIR Foundations — Module 1
# Special Lab 4A
# Gate 12 — Security Groups and EC2 Deployment

**Student:** Dr. T. Hasan Johnson
**Instructor:** Theo
**Date:** December 7, 2026
**AWS Region:** us-east-1
**Terraform Workspace:** default

---

## 1. Executive Summary

Gate 12 integrates the student's personal Balerica Bank AMI,
Terraform-managed VPC configuration, subnet architecture,
Internet Gateway, routing configuration, security groups,
EC2 configuration and application outputs.

All required Gate 12 Terraform declarations were written,
formatted, validated and subjected to preliminary planning
and supplemental verification.

The cumulative isolated Terraform plan proposed:

- 29 managed resource additions.
- 0 resource modifications.
- 0 resource destructions.
- 2 successful existing data source lookups.
- 15 output declarations.

Supplemental native Terraform mock deployment and simulated
infrastructure and application verification exercises were
completed successfully.

The official incremental deployment remains outstanding
because the live Gate 11 infrastructure baseline has not
been established.

No live application infrastructure was deployed during
these Gate 12 exercises.

---

## 2. Official Assignment Reference

SEIR Foundations — Module 1 — Special Lab 4A — Gate 12:

https://github.com/hasanjohnson-rgb/SEIR-Foundations/blob/main/module1/lesson4a_terraform/gate12.md

The supplemental exercises documented here demonstrate
configuration correctness and instructional understanding.
They do not replace the official live deployment requirements.

---

## 3. Learning Objectives

- Understand stateful AWS security groups.
- Restrict inbound access to an authorized IPv4 address.
- Configure standalone ingress and egress rules.
- Retrieve an existing personal AMI using a data source.
- Retrieve an existing AWS key pair using a data source.
- Deploy an EC2 instance into a specified custom subnet.
- Understand explicit and implicit dependencies.
- Require IMDSv2.
- Configure encrypted root storage.
- Understand instance replacement and data loss.
- Generate and inspect saved Terraform plans.
- Distinguish infrastructure health from application health.
- Understand convergence and operational troubleshooting.
- Preserve the independent S3 state backend.

---

## 4. Preflight and Baseline Preservation

The existing Terraform project was reviewed before making
Gate 12 configuration changes.

The following were verified:

- Expected AWS account identity.
- Correct AWS region.
- Existing S3 backend configuration.
- Expected backend state key.
- Backend encryption configuration.
- State locking configuration.
- Account guard configuration.
- Default Terraform workspace.
- Gate 11 configuration preservation.
- Absence of application state at the preflight inspection.

Preflight supplemental checks: 14/14.

The official Gate 11 baseline of 24 deployed managed
resources was not established.

Consequently, the preliminary Gate 12 plan was generated
in an isolated local planning environment rather than
applied to the existing remote backend.

---

## 5. Intended Infrastructure Architecture

The intended Balerica Bank access path is:

Authorized student IPv4 /32
    |
Internet Gateway
    |
Public route table
    |
First configured public subnet
    |
EC2 security group
    |
Balerica Bank EC2 instance
    |
Systemd / FastAPI / COBOL / SQLite

The security group is associated with the EC2 network
interface rather than the subnet itself.

The existing private subnets remain reserved.

No NAT Gateway, Application Load Balancer, Aurora database
or Auto Scaling Group was added.

---

## 6. Network Configuration

| Component | Configuration |
|---|---|
| Region | us-east-1 |
| VPC | balerica-vpc |
| VPC CIDR | 10.20.0.0/16 |
| Availability zones | us-east-1a, us-east-1b, us-east-1c |
| Public subnet 1 | 10.20.1.0/24 |
| Public subnet 2 | 10.20.2.0/24 |
| Public subnet 3 | 10.20.3.0/24 |
| Private1 subnet 1 | 10.20.11.0/24 |
| Private1 subnet 2 | 10.20.12.0/24 |
| Private1 subnet 3 | 10.20.13.0/24 |
| Private2 subnet 1 | 10.20.21.0/24 |
| Private2 subnet 2 | 10.20.22.0/24 |
| Private2 subnet 3 | 10.20.23.0/24 |

The intended EC2 placement is the first configured public
availability zone, us-east-1a, corresponding to the
10.20.1.0/24 public subnet.

No AWS-generated subnet identifiers were hardcoded.

---

## 7. Security Group Fundamentals

AWS security groups are stateful, allow-only virtual
firewalls.

Return traffic associated with an allowed connection
is automatically permitted.

Network ACLs are separate, stateless, subnet-level
security controls.

Routing establishes a network path. Security controls
determine whether traffic may use that path.

A public IP address alone does not establish connectivity.

The supplemental security rule model passed 15/15 checks.

---

## 8. Private Terraform Input Verification

Existing student-specific inputs were reviewed in the
private terraform.tfvars file.

Relevant variables included:

- instance_type
- balerica_ami_id
- key_name
- allowed_client_cidr
- application_port

The instance type is t3.micro.

The application port is 8000.

The authorized client CIDR is restricted to one IPv4
address using a /32 prefix.

Actual personal identifiers and public client IP addresses
are intentionally omitted from this documentation.

Private input verification: 12/12 resolved checks.

---

## 9. Personal AMI Verification

The personal Balerica Bank AMI created during Gate 04
was reviewed using read-only AWS queries.

The following characteristics were verified:

- Owned by the student's AWS account.
- Available in the intended region.
- x86_64 architecture.
- HVM virtualization.
- EBS-backed root device.
- Compatible with t3.micro.
- Previously prepared Balerica Bank application.
- Previously enabled banking service.

The configured AMI identifier was compared with the
student's retained Gate 04 AMI record.

The identifiers matched after extracting the AMI identifier
from the existing multiline record.

The original AMI record was preserved.

---

## 10. Regional Key Pair Verification

The configured regional AWS key pair was verified.

The corresponding local private key was located outside
the Git repository.

The public key derived from the local private key was
compared with the public key registered in AWS.

The public keys matched.

The private key was not displayed, copied into Terraform
configuration or uploaded to GitHub.

AMI and regional key compatibility checks: 16/16.

Private key possession and matching checks: 5/5.

---

## 11. Authorized Client IP Verification

The client's public IPv4 address was retrieved from an
IP-check service using the student's local environment.

The retrieved address was compared with the configured
allowed_client_cidr.

The configured value:

- Was a valid IPv4 CIDR.
- Used a /32 prefix.
- Matched the client's public IPv4 at the time of testing.

This verification does not guarantee that the address
will remain unchanged in the future.

Client IP verification: 5/5.

---

## 12. Security Group Configuration

The security_groups.tf file was created.

It contains four managed resource declarations:

1. aws_security_group.balerica_app
2. aws_vpc_security_group_ingress_rule.ssh
3. aws_vpc_security_group_ingress_rule.application
4. aws_vpc_security_group_egress_rule.ipv4

The security group references the custom Balerica VPC.

The configuration consistently uses standalone security
group rules rather than mixing standalone and inline rules.

Security group declaration verification: 8/8.

---

## 13. Ingress Configuration

| Direction | Protocol | Port | Source |
|---|---|---|---|
| Ingress | TCP | 22 | Authorized student IPv4 /32 |
| Ingress | TCP | 8000 | Authorized student IPv4 /32 |

Port 22 supports authorized SSH access.

Port 8000 supports authorized access to the Balerica Bank
application.

Neither ingress rule permits access from the entire
IPv4 Internet.

No IPv6 ingress rule was configured.

Ingress verification: 15/15.

---

## 14. Egress Configuration

| Direction | Protocol | Ports | Destination |
|---|---|---|---|
| Egress | All | All | 0.0.0.0/0 |

The egress rule uses:

```hcl
cidr_ipv4   = "0.0.0.0/0"
ip_protocol = "-1"
```

The broad IPv4 egress configuration is an intentional
introductory lab requirement.

It is not presented as a production least-privilege design.

No IPv6 egress rule was configured.

Complete security group verification: 12/12.

---

## 15. AMI and Key Pair Data Sources

The ec2.tf file contains two data source declarations.

- data.aws_ami.balerica
- data.aws_key_pair.student

The AMI lookup restricts ownership to the student's
AWS account using:

```hcl
owners = ["self"]
```

The AMI lookup additionally requires:

- Exact configured image ID.
- Available image state.
- x86_64 architecture.
- HVM virtualization.
- EBS root device type.

The key pair data source retrieves the existing key
pair using the configured variable.

Data sources retrieve information about existing objects.
They do not create additional managed infrastructure.

Data source declaration verification: 11/11.

---

## 16. EC2 Resource Configuration

The ec2.tf file also contains:

```hcl
resource "aws_instance" "balerica_bank"
```

The intended instance configuration includes:

- Personal Gate 04 AMI.
- t3.micro instance type.
- Existing regional key pair.
- First configured public subnet.
- Balerica application security group.
- Public IPv4 assignment.
- IMDSv2 requirement.
- Encrypted EBS root volume.
- Root volume deletion on termination.
- Common resource tags.

No default VPC or default security group is intentionally
used.

No IAM instance profile or unnecessary application
installation user data was configured.

EC2 configuration verification: 21/21.

---

## 17. Deterministic Subnet Placement

The EC2 instance uses the following resource reference:

```hcl
subnet_id = aws_subnet.public[var.availability_zones[0]].id
```

This dynamically retrieves the selected subnet ID.

It also establishes an implicit dependency between the
EC2 instance and the managed subnet.

Index zero selects the first availability zone in the
configured list, ensuring deterministic placement.

---

## 18. Explicit Dependencies

The EC2 resource contains five explicit dependencies:

- aws_route.public_internet
- aws_route_table_association.public
- aws_vpc_security_group_ingress_rule.ssh
- aws_vpc_security_group_ingress_rule.application
- aws_vpc_security_group_egress_rule.ipv4

These dependencies establish the intended creation order
so that the required routing and security rules are
configured before the instance launches.

---

## 19. Instance Metadata Security

The EC2 resource requires IMDSv2:

```hcl
metadata_options {
  http_endpoint               = "enabled"
  http_tokens                 = "required"
  http_put_response_hop_limit = 1
}
```

IMDSv2 requires a temporary session token for metadata access.

This reduces certain metadata abuse risks.

It does not grant AWS IAM permissions.

---

## 20. Root Volume Encryption and Lifecycle

The root block device is configured as follows:

```hcl
root_block_device {
  encrypted             = true
  delete_on_termination = true
}
```

Encryption protects data stored on the intended root volume.

Deletion on termination is deliberate for this synthetic,
disposable lab environment.

If the EC2 instance is replaced, local SQLite data may be
lost because Terraform does not automatically migrate
that data to the replacement instance.

The source AMI and its snapshots remain independent of
the instance lifecycle.

---

## 21. Application Startup

The personal Gate 04 AMI already contains the installed
Balerica Bank application and enabled systemd service.

Consequently, no new application installation user data
is required for Gate 12.

The intended banking service is:

balerica-bank.service

Actual application startup on the Gate 12 instance has
not been tested because the instance has not been deployed.

---

## 22. Terraform Outputs

The existing nine Gate 10 and Gate 11 outputs were preserved.

Six new outputs were appended to outputs.tf:

1. instance_id
2. instance_public_ip
3. instance_private_ip
4. instance_subnet_id
5. security_group_id
6. application_url

Total output declarations: 15.

The application URL is dynamically constructed using the
EC2 public IPv4 address and configured application port.

Output verification: 11/11.

An automatically assigned public IPv4 address is not
necessarily permanent and may change after stop/start.

Actual deployed output values are not available yet.

---

## 23. Terraform Formatting and Validation

The following Gate 12 files were formatted:

- security_groups.tf
- ec2.tf
- outputs.tf

Terraform formatting checks passed.

Terraform validation returned:

Success! The configuration is valid.

Previous infrastructure configuration was compared
with the Gate 11 Git baseline and preserved.

All nine previous output declarations remained unchanged.

Private file exclusion rules and tracked output
whitespace checks also passed.

Formatting and validation checks: 8/8.

---

## 24. Isolated Planning Environment

An isolated planning environment was created inside an
ignored local working directory.

Twelve required configuration and dependency files were
copied into the isolated environment.

The remote backend configuration was deliberately excluded.

The existing AWS provider dependency lockfile was retained.

AWS provider version 6.75.0 was initialized successfully
using the existing dependency lockfile.

The isolated configuration passed Terraform validation.

Isolated environment preparation checks: 7/7.

The isolated environment was used only for preliminary
planning and supplemental mock testing.

---

## 25. Saved Terraform Plan

A preliminary saved plan was generated using the actual
Terraform AWS provider.

The plan was generated in the isolated environment with
managed-resource refresh disabled.

The AWS AMI and key pair data source reads completed
successfully.

The cumulative plan reported:

```text
Plan: 29 to add, 0 to change, 0 to destroy.
```

This plan describes the cumulative intended infrastructure
starting without managed application state.

It is not the official incremental five-addition
Gate 12 deployment plan.

Saved plan generation checks: 5/5.

The saved plan and its diagnostic log were excluded
from Git.

The saved plan was not applied.

---

## 26. Managed Resource Inventory

| Gate | Infrastructure | Managed resources |
|---|---|---:|
| Gate 10 | VPC and nine subnets | 10 |
| Gate 11 | Internet Gateway and routing | 14 |
| Gate 12 | Security group, rules and EC2 | 5 |
| Total | Cumulative intended infrastructure | 29 |

Detailed cumulative resource inventory:

| Resource type | Quantity |
|---|---:|
| VPC | 1 |
| Subnets | 9 |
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

Total output declarations: 15.

---

## 27. Saved Plan Inspection

The saved plan was examined using Terraform's
machine-readable JSON representation.

| Verification category | Passed |
|---|---:|
| Resource inventory | 5/5 |
| VPC and subnets | 11/11 |
| Routing | 3/3 |
| Data source inspection | 3/3 |
| Security group | 9/9 |
| EC2 configuration | 11/11 |
| Outputs | 1/1 |
| Total | 43/43 |

The plan contained the exact intended resource inventory.

No managed resource modifications, destruction or
replacement were proposed.

The evaluated AMI and key pair matched the configured
private inputs.

The evaluated security group rules, encryption settings
and IMDSv2 configuration matched the intended requirements.

Resource identifiers that depend on actual deployment
remain unverified against live AWS infrastructure.

---

## 28. Verification Script Corrections

Two verification issues were encountered and resolved.

### AMI Record Comparison

An initial verification script incorrectly treated the
entire multiline Gate 04 AMI record as a bare AMI identifier.

The verification logic was corrected to extract the
single AMI identifier from the record.

The extracted identifier matched the configured AMI.

No Terraform configuration changes were necessary.

### Saved Plan Data Source Inspection

The initial saved plan inspection searched only the
planned_values section of Terraform's JSON representation.

The initial result was 40/43.

The two evaluated data sources were subsequently located
in the prior_state section.

The plan log confirmed both completed data source reads.

The corrected inspection verified both resolved values.

Final saved plan inspection result: 43/43.

The earlier anticipated count of 48 checks was also
corrected to the actual count of 43.

No infrastructure configuration changes were necessary
to resolve either verification issue.

---

## 29. Native Terraform Mock Deployment

A supplemental native Terraform test was executed using
an explicitly configured mock AWS provider.

The test used fictional resource identifiers and simulated
provider values.

The following assertions passed:

1. AMI relationship.
2. Key pair relationship.
3. VPC and subnet placement.
4. Security group attachment.
5. SSH ingress configuration.
6. Application ingress configuration.
7. IPv4 egress configuration.
8. Instance type and public IPv4 configuration.
9. IMDSv2 configuration.
10. Root volume encryption and lifecycle.
11. Infrastructure output relationships.
12. Application URL construction.

Native Terraform test result:

```text
Success! 1 passed, 0 failed.
```

Individual assertions: 12/12.

Additional preparation and isolation checks: 4/4.

Combined supplemental mock deployment checks: 16/16.

No real AWS application resources were created.

No persistent application state was produced by the
mock deployment exercise.

---

## 30. Independent AWS Verification Simulation

A supplemental Python verification program examined
fictional AWS response fixtures.

Positive checks included:

- Correct custom VPC.
- Correct public subnet.
- Correct personal AMI.
- Correct instance type.
- Public IPv4 assignment.
- Intended security group attachment.
- Exactly two ingress rules.
- Restricted ingress permissions.
- Exactly one intended IPv4 egress rule.
- No IPv6 security rules.
- Correct security group rule ownership.
- IMDSv2 requirement.
- Root volume encryption.
- Running instance status.
- EC2 infrastructure health.

Positive checks: 15/15.

Negative tests correctly detected:

- Incorrect VPC.
- Incorrect subnet.
- Incorrect AMI.
- Unrestricted SSH.
- Unrestricted application access.
- Missing IMDSv2 requirement.
- Unencrypted root volume.
- Unhealthy EC2 instance.

Negative tests: 8/8.

Combined simulated verification checks: 23/23.

These tests demonstrate verification logic using fictional
responses. They do not establish the existence or health
of actual deployed AWS resources.

---

## 31. Application Smoke Test Simulation

Six simulated application health scenarios were evaluated.

| Scenario | Expected diagnosis |
|---|---|
| Healthy infrastructure and application | Smoke tests passed |
| Unhealthy EC2 infrastructure | Investigate infrastructure health |
| Automatic startup disabled | Investigate service startup |
| Banking service inactive | Investigate systemd and logs |
| Local HTTP failure | Investigate application and listening port |
| Local success but remote failure | Investigate network access |

Simulated smoke tests: 6/6.

No live SSH connection or application HTTP request
was attempted.

No payment transactions were submitted.

Actual Gate 12 application health remains unverified.

---

## 32. Official Deployment Procedure

The following commands document the official deployment
procedure. They were studied but not executed.

An authorized live deployment requires the established
Gate 11 baseline and an approved exact incremental plan.

```bash
terraform plan -lock-timeout=30s -out=gate12.tfplan
terraform show gate12.tfplan
```

Expected incremental plan:

```text
Plan: 5 to add, 0 to change, 0 to destroy.
```

Following authorized review:

```bash
terraform apply -lock-timeout=30s gate12.tfplan
terraform output
terraform state list
```

Applying a saved plan does not prompt for an additional
confirmation.

If an apply operation fails partially, preserve state,
investigate the cause and generate a fresh reviewed plan.

Do not blindly rerun the same saved plan.

---

## 33. Official Independent Verification Procedure

Following an authorized successful deployment, retrieve
the deployed resource identifiers from Terraform outputs.

```bash
INSTANCE_ID=$(terraform output -raw instance_id)
SG_ID=$(terraform output -raw security_group_id)
VPC_ID=$(terraform output -raw vpc_id)
```

Wait for the instance to reach running and healthy status:

```bash
aws ec2 wait instance-running \
  --region us-east-1 \
  --instance-ids "$INSTANCE_ID"

aws ec2 wait instance-status-ok \
  --region us-east-1 \
  --instance-ids "$INSTANCE_ID"
```

Independently inspect the EC2 instance:

```bash
aws ec2 describe-instances \
  --region us-east-1 \
  --instance-ids "$INSTANCE_ID"
```

Independently inspect the security group rules:

```bash
aws ec2 describe-security-group-rules \
  --region us-east-1 \
  --filters "Name=group-id,Values=$SG_ID"
```

Verify:

- Correct custom VPC.
- First configured public subnet.
- Correct personal AMI.
- Correct security group.
- Exactly two restricted ingress rules.
- Exactly one intended IPv4 egress rule.
- IMDSv2 requirement.
- Root EBS encryption.

These official live verification commands were not
executed because the application instance was not deployed.

---

## 34. Official Application Smoke Test Procedure

After a successful live deployment, retrieve the public IP.

```bash
PUBLIC_IP=$(terraform output -raw instance_public_ip)
```

Connect using the matching private key from the
authorized client.

```bash
ssh -i /path/to/student-key.pem ec2-user@"$PUBLIC_IP"
```

The SSH server host key must be verified through an
approved trusted source.

On the EC2 instance:

```bash
systemctl is-enabled balerica-bank.service
systemctl is-active balerica-bank.service
sudo systemctl status balerica-bank.service --no-pager
curl --fail --show-error --max-time 10 \
  http://127.0.0.1:8000/status
exit
```

From the authorized local client:

```bash
APP_URL=$(terraform output -raw application_url)

curl --fail --show-error --max-time 15 \
  "$APP_URL/status"
```

The local test verifies that the application responds
from inside the EC2 instance.

The remote test verifies accessibility from the
authorized client.

EC2 infrastructure health checks alone do not establish
FastAPI application health.

These procedures were studied but not executed against
a live Gate 12 instance.

---

## 35. Convergence and State Preservation

Convergence occurs when the desired configuration,
recorded Terraform state and actual infrastructure agree.

Following successful deployment, the official
convergence command is:

```bash
terraform plan -lock-timeout=30s -detailed-exitcode
```

| Exit code | Meaning |
|---|---|
| 0 | Successful plan with no changes |
| 1 | Terraform encountered an error |
| 2 | Successful plan containing proposed changes |

The expected post-deployment result is exit code 0.

The S3 state backend must be retained independently
of the application instance lifecycle.

State metadata and version history should be examined
without disclosing sensitive state contents.

State locking must not be bypassed.

Actual deployed infrastructure convergence has not
been established during these supplemental exercises.

---

## 36. Troubleshooting Procedures

| Symptom | Required investigation |
|---|---|
| AMI not found | Account, region, ownership, state, architecture, ID |
| Key pair not found | Region and exact key pair name |
| UnauthorizedOperation | Approved deployment role, IAM and SCP restrictions |
| Capacity or quota error | Approved AZ and service quota |
| SSH timeout | Client IP, public IP, route, NACL and SG |
| SSH permission denied | Username, matching key and authorized_keys |
| HTTP refused | Systemd, application port and logs |
| Local HTTP works but remote fails | Network path and security controls |
| Encryption-related launch failure | Snapshot and KMS permissions |
| State lock error | Wait or escalate without bypassing locking |
| Unexpected replacement | Investigate AMI/subnet changes and data loss |

If the authorized client IP changes:

1. Verify the new public IPv4 address.
2. Update only allowed_client_cidr in terraform.tfvars.
3. Retain the /32 restriction.
4. Generate a new Terraform plan.
5. Review the proposed security rule change.
6. Apply the authorized change.

Do not open SSH or the application port to the entire
Internet to troubleshoot access problems.

---

## 37. Sith Infrastructure Policy

Technical ability does not constitute authorization.

The following practices are prohibited:

- Attaching AdministratorAccess to bypass AccessDenied.
- Deleting state to resolve infrastructure errors.
- Deleting AMIs or snapshots to troubleshoot.
- Opening SSH ingress to the entire Internet.
- Opening application ingress to the entire Internet.
- Manually replacing Terraform-managed infrastructure.
- Manually modifying security groups behind Terraform.
- Bypassing Terraform state locking.
- Blindly rerunning a failed saved plan.
- Publishing private keys, state or sensitive plans.

Supplemental convergence and policy decision tests
passed 11/11.

---

## 38. Official Gate 12 Assessment

### Question 1

Why use owners = ["self"]?

**Answer:**

We use `owners = ["self"]` to restrict Terraform's AMI
lookup to images owned by our own AWS account.

### Question 2

Does an AMI include its original VPC?

**Answer:**

No. An AMI does not include its original VPC. Its
networking environment is determined when a new
instance is launched.

### Question 3

Why use a subnet resource reference?

**Answer:**

We use a subnet resource reference to dynamically
retrieve the correct subnet ID and establish an
implicit dependency between the subnet and the EC2
instance.

### Question 4

Why select AZ index zero?

**Answer:**

AZ index zero provides deterministic placement by
selecting the first availability zone in the
student's configuration.

### Question 5

Does a public IP alone provide connectivity?

**Answer:**

No. A public IP alone does not provide connectivity.
Routing and security controls must also permit the
connection.

### Question 6

Are security groups stateful?

**Answer:**

Yes. Security groups are stateful, meaning return
traffic for an allowed connection is automatically
permitted.

### Question 7

Why restrict ingress to /32?

**Answer:**

We restrict ingress to `/32` because it permits
traffic from only one authorized IPv4 address.

### Question 8

Why require IMDSv2?

**Answer:**

We require IMDSv2 because token-based metadata access
reduces certain metadata abuse and security risks.

### Question 9

Why no user data?

**Answer:**

No user data is necessary because the validated
Gate 04 AMI already contains the installed Balerica
Bank application and its enabled service.

### Question 10

Does the key pair data source create a key?

**Answer:**

No. The key pair data source retrieves information
about an existing AWS key pair. It does not create
a new one.

### Question 11

Why five additions rather than seven?

**Answer:**

Terraform expects five additions rather than seven
because the two data sources only read existing
information and do not create managed infrastructure.

### Question 12

What happens to SQLite on instance replacement?

**Answer:**

Local SQLite data may be lost when the instance is
replaced because the original root volume is deleted
and Terraform does not automatically migrate the data.

### Question 13

Does an EC2 status check prove FastAPI works?

**Answer:**

No. EC2 status checks verify infrastructure health,
not FastAPI application health. Separate application
smoke tests are necessary.

### Question 14

Why retain the state bucket?

**Answer:**

We retain the state bucket because it has an
independent lifecycle and preserves Terraform's
protected operational history.

### Question 15

What if the client IP changes?

**Answer:**

If the client IP changes, update only the appropriate
value in `terraform.tfvars`, review a new Terraform
plan and apply the authorized security rule change.

---

## 39. Instructional Assessment Results

The fifteen assessment answers were reviewed against
the official Gate 12 instructor answer key.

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

Instructional assessment percentage: 100%.

Instructional grade: A+.

This is an AI-assisted instructional evaluation,
not an official instructor-issued grade.

---

## 40. Comprehensive Supplemental Verification Results

| Task | Checks passed |
|---|---:|
| Preflight and baseline preservation | 14/14 |
| Security group fundamentals | 15/15 |
| Private input verification | 12/12 |
| AMI and key compatibility | 16/16 |
| Private key matching | 5/5 |
| Client IP verification | 5/5 |
| Security group declaration | 8/8 |
| Ingress configuration | 15/15 |
| Complete security group verification | 12/12 |
| Data source declarations | 11/11 |
| EC2 configuration | 21/21 |
| Output verification | 11/11 |
| Formatting and validation | 8/8 |
| Isolated planning environment | 7/7 |
| Saved plan generation | 5/5 |
| Saved plan inspection | 43/43 |
| Mock deployment and isolation | 16/16 |
| Simulated independent verification | 23/23 |
| Simulated application smoke tests | 6/6 |
| Simulated convergence and policy | 11/11 |
| Supplemental practical total | 264/264 |
| Written assessment | 15/15 |
| Combined total | 279/279 |

These totals represent resolved supplemental checks and
assessment questions, including some overlapping
configuration and procedural checks.

They are not a count of independent official instructor
requirements.

---

## 41. Official Gate Completion Checklist

- [x] Verified identity, region, backend and workspace.
- [x] Preserved previous Gate 11 configuration.
- [ ] Established live Gate 11 baseline of 24 resources.
- [x] Verified personal AMI and regional key pair.
- [x] Created security_groups.tf.
- [x] Created ec2.tf.
- [x] Appended six new outputs.
- [x] Preserved nine previous outputs.
- [x] Formatted and validated Terraform configuration.
- [x] Generated isolated cumulative saved plan.
- [x] Inspected 29-addition preliminary plan.
- [ ] Reviewed and approved official five-addition plan.
- [x] Completed supplemental native mock deployment.
- [ ] Deployed live EC2 instance in the custom VPC.
- [ ] Independently verified live security group rules.
- [ ] Independently verified live IMDSv2 and EBS encryption.
- [ ] Completed live EC2 infrastructure health checks.
- [ ] Completed live local and remote application smoke tests.
- [x] Completed simulated verification and smoke tests.
- [x] Completed simulated convergence and policy exercises.
- [ ] Established actual post-deployment convergence.
- [x] Preserved the existing backend configuration.
- [x] Verified private file exclusion rules.
- [x] Completed all fifteen assessment questions.
- [x] Prepared comprehensive Gate 12 documentation.
- [ ] Completed final GitHub submission verification.
- [ ] Received official instructor acceptance.

---

## 42. Files Prepared for Submission

The following four files constitute the intended
Gate 12 Git submission:

- security_groups.tf
- ec2.tf
- outputs.tf
- gate12_answers.md

Existing Terraform infrastructure declarations and
backend configuration were preserved.

The following private or generated materials are
excluded from the intended submission:

- terraform.tfvars
- backend.hcl
- Terraform state files
- Saved Terraform plans
- Private SSH keys
- Private diagnostic logs
- Isolated planning directories
- Temporary mock testing artifacts

---

## 43. Technical Environment

- Windows UCRT64 Bash environment.
- Visual Studio Code.
- Terraform CLI.
- AWS CLI.
- Python with python-hcl2.
- Git and GitHub.
- AWS provider 6.75.0.
- Existing protected S3 backend.
- Isolated local Terraform planning environment.
- Native Terraform mock testing framework.

---

## 44. Final Results and Outstanding Requirements

Required Gate 12 HCL coding: completed.

Terraform formatting and validation: passed.

Cumulative preliminary plan: 29 additions, 0 changes,
0 destructions.

Data source reads: 2/2.

Output declarations: 15/15.

Supplemental practical verification: 264/264.

Written assessment: 15/15.

Combined supplemental and assessment checks: 279/279.

Live Gate 12 EC2 instances launched: 0.

Live application resources created during these
Gate 12 exercises: 0.

The official incremental plan, authorized live deployment,
independent live AWS verification, live application
smoke tests and actual infrastructure convergence
remain outstanding.

The supplemental mock and simulation exercises were
selected to support instructional progress while
preserving the existing infrastructure and backend.

Official Gate 12 completion remains subject to the
instructor's requirements and acceptance.

---

## 45. References

Official Gate 12 instructions:

https://github.com/hasanjohnson-rgb/SEIR-Foundations/blob/main/module1/lesson4a_terraform/gate12.md

Terraform AWS Instance:

https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/instance

Terraform AWS AMI Data Source:

https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/ami

Terraform AWS Key Pair Data Source:

https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/key_pair

Terraform AWS Security Group Ingress Rule:

https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/vpc_security_group_ingress_rule

AWS Instance Metadata Service:

https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/configuring-instance-metadata-service.html

AWS VPC Security Groups:

https://docs.aws.amazon.com/vpc/latest/userguide/vpc-security-groups.html

---

**End of Gate 12 Documentation**

**Next:** Gate 13 — Terraform Commands and Execution Plans.