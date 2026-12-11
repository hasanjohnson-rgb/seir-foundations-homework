# SEIR Foundations - Module 1, Lesson 4A
## Week 8 Terraform Notes

Student: Dr. T. Hasan Johnson
Date: December 9, 2026

## What Terraform Did

Terraform allowed me to create AWS infrastructure
using declarative configuration files instead of
manually creating resources in the AWS console.

The terraform init command initialized my working
directory and installed the HashiCorp AWS provider.

The terraform fmt and terraform validate commands
formatted my configuration and verified its validity.

The terraform plan command showed me what Terraform
intended to create before making changes to AWS.

I reviewed the plan and confirmed that it would add
one resource without changing or destroying anything.

The terraform apply command created aws_vpc.app1
in eu-west-1 with a CIDR of 10.32.0.0/16.

Terraform recorded the deployed resource in the local
terraform.tfstate file inside my class5 directory.

I used terraform state list and terraform state show
to verify the resource address, VPC ID, CIDR and tags.

I independently verified the VPC in the AWS console.

The deployment succeeded without technical errors,
although I encountered difficulties locating the
correct VPC and organizing my screenshot evidence.

The class VPC and its state file remain intact
for the next classroom exercise.

## Mistakes I Made

- Initially confused the advanced Terraform gate
  assignments with the regular Week 8 homework.
- Initially worked from my existing terraform5
  project instead of a separate class5 directory.
- Had difficulty locating app1 in the AWS console
  because the VPC table was vertically collapsed.
- Initially saved my Week 8 screenshots in the
  Week 7 screenshots directory.
- Corrected the screenshot locations and verified
  the proper assignment folder.
- Learned to redact AWS account information before
  submitting screenshots.

## Commands I Now Know by Heart

- whoami - Display my current username.
- date - Display the current date and time.
- pwd - Identify my current working directory.
- ls -la - List files, including hidden files.
- terraform version - Display the Terraform version.
- terraform init - Initialize the working directory.
- terraform fmt - Format Terraform configuration.
- terraform validate - Validate the configuration.
- terraform plan - Preview infrastructure changes.
- terraform apply - Execute approved changes.
- terraform state list - List managed resources.
- terraform state show - Inspect a managed resource.
- terraform destroy - Remove managed infrastructure
  when explicitly authorized.
- git status - Inspect repository changes.

## Infrastructure Safety

I learned that separate Terraform working directories
help prevent unrelated infrastructure from being
managed or destroyed accidentally.

Terraform state files, private variable files,
credentials and the .terraform directory must not
be committed to GitHub.

The class5 VPC must not be destroyed because
it is required for the next class.


## BAM_8.1 - My Own Terraform VPC

- Date: December 9, 2026
- Working directory: bam8_mine
- AWS region: us-east-1
- Resource address: aws_vpc.mine
- VPC name: Balerica
- VPC ID: vpc-0e69723966a64fb48
- CIDR: 10.174.0.0/16
- Owner: Chewbacca
- Apply result: 1 added, 0 changed, 0 destroyed.
- Destroy result: 1 resource destroyed.
- Final state list: Empty.
- State list exit code: 0.

The Owner tag came from the tags block in my
1-VPC.tf configuration file.

I created a separate bam8_mine directory so that
its Terraform configuration and local state were
independent of the class5 environment.

Before destruction, I used pwd to verify my
working directory and reviewed the destruction
plan to confirm that only aws_vpc.mine would
be destroyed.

After destruction, I verified that the state list
was empty. I also independently confirmed using
the AWS CLI that the class VPC in Ireland remained
available and unchanged in its ID and CIDR.

Evidence: screenshots/BAM_8.1.jpg

The screenshot shows the destruction plan,
CIDR, Owner tag, successful destruction,
and empty state list. State show was performed
before destruction but is not visible in this
screenshot.


---

## Week 9 - Remote State and the Network

Date: December 9, 2026

I migrated my local Terraform state to an encrypted
S3 backend in eu-west-1. The bootstrap configuration
created five resources, including the bucket, versioning,
encryption, public access protection and folder marker.

Remote state allows Terraform to maintain its recorded
infrastructure in a centralized location. State locking
helps prevent conflicting operations against that state.

I corrected outdated AWS provider syntax by replacing
the Elastic IP vpc argument with domain = "vpc" and
converting both route tables to inline route blocks.

I reviewed a saved network plan containing 17 additions,
zero changes and zero destructions. The completed network
contained 18 Terraform-managed resources, including the
original VPC and six subnets across three Availability Zones.

### Why Use One NAT Gateway?

The classroom network uses one NAT gateway in the public
subnet in eu-west-1a. All three private subnets use this
gateway for outbound internet access.

A single NAT gateway reduces costs compared with deploying
one in every Availability Zone. However, it introduces
a dependency on one Availability Zone and can generate
cross-AZ data transfer charges. If that gateway becomes
unavailable, all three private subnets can lose their
outbound internet connectivity through it.

### Duplicate Apply and State Protection

My command history showed that I executed the saved
network apply command twice. The second attempt was
rejected because the saved plan was stale.

Terraform state contained exactly 18 resources, and
an independent AWS verification confirmed that the VPC
and NAT gateway were available. A subsequent Terraform
plan reported no changes.

The network apply screenshot documents post-deployment
verification rather than the original apply completion
message.

### Destruction and Cleanup

I reviewed a saved destruction plan containing exactly
18 resource deletions and no S3 resource deletions.

The destruction completed successfully.

- Resources destroyed: 18
- Remaining network resources: 0
- VPC: Deleted
- NAT gateway: Deleted
- Elastic IP: Released
- S3 remote state: Preserved
- S3 encryption: AES256
- S3 verification exit code: 0

The S3 state object remained accessible after teardown.

The earlier Week 8 statements about preserving the
classroom VPC describe its status before this Week 9
exercise, not its current status.

### Evidence

- screenshots/tf_bootstrap.jpg
- screenshots/tf_migrate.jpg
- screenshots/tf_network_apply.jpg
- screenshots/tf_network_console.jpg
- screenshots/tf_destroy.jpg
- change_control/network-plan-20261209-184414.txt


## BAM 9.3 - Terraform Automation

Date: December 9, 2026

I developed a Bash automation script named run_lab.sh
to simplify the required 21 Terraform deployments.
The script generates a unique VPC name and CIDR for
each run while preserving the classroom network design.

I use human approval gates to ensure that automated
operations follow the intended deployment plan.
Human oversight allows me to troubleshoot unexpected
results, exercise judgment, and respond creatively
to unforeseen circumstances before proceeding.

The script requires approval before preparation,
initialization, planning, applying, destruction planning,
and destruction. It also checks for screenshot evidence,
enforces the seven-run daily limit, verifies cleanup,
and records deployment activity in run_log.md.

I destroy the network after every run to minimize AWS
infrastructure costs, prevent unnecessary resource
consumption, and maintain oversight of each deployment.
This reinforces responsible cloud resource management
and allows me to evaluate each Terraform run independently.

### Deployment Results

- Five successful deployments.
- Three uninterrupted automated runs: 01, 04 and 05.
- Two automated deployments with manual recovery: 02 and 03.
- Terraform-managed resources created: 90.
- Terraform-managed resources destroyed: 90.
- Remaining lab resources: 0.
- Required deployments remaining: 16.

### Troubleshooting and Lessons Learned

Runs 02 and 03 required manual recovery because of
screenshot location problems and script interruption.
I reviewed separate destruction plans, destroyed all
resources, independently verified AWS cleanup, and
documented both recoveries in the run log.

I improved the screenshot checkpoint to allow retries
without terminating the automation. I learned that
Ctrl+C in Bash interrupts an active process, whereas
copying files in Windows Explorer does not.

Run 01 took 24 minutes and 40 seconds from its logged
start to completion. Run 05 took 8 minutes and 18 seconds.
Repeated practice and automation reduced the elapsed
deployment cycle time.

### Execution Environment

The script was executed from a separate class5_21runs
technical workspace using local Terraform state.
The workspace contains the six classroom Terraform
configuration files and an immutable templates directory.

The submitted script and templates are retained under
bam9/. The script uses my local workspace and evidence
paths, which must be adjusted for another environment.

Example commands from the configured technical workspace:

    bash run_lab.sh 06 --check
    bash run_lab.sh 06 --execute

The first command performs offline safety checks.
The second starts the human-controlled deployment workflow.

### Evidence

- screenshots/BAM_9.3.jpg
- bam9/run_lab.sh
- bam9/templates/
- runs/run_log.md
- runs/run01/ through runs/run05/


## Phase 5 Progress - December 10, 2026

I completed seven additional Terraform deployments today,
bringing my cumulative total to twelve of twenty-one runs.
Each deployment used a different VPC name and CIDR block.
The automation maintained human approval gates and enforced
the daily deployment limit. Run 06 required manual recovery
after its destruction approval was rejected, but all resources
were destroyed and AWS cleanup was independently verified.
Runs 07 through 12 completed through the automated workflow.
Across all twelve runs, I deployed and destroyed 216
Terraform-managed resources. No deployment network resources
remain active. This exercise reinforced the importance of
repeatable infrastructure, human oversight, evidence collection,
state management, and responsible cloud cost management.


## BAM 9.1 - Rename Without Destroying

Completed December 10, 2026.

The original renaming plan proposed one addition and one
destruction. After adding the moved block, Terraform planned
zero additions, changes, or destructions. The original VPC ID
was preserved. The VPC was subsequently destroyed, the state
list was empty, and AWS cleanup was independently verified.

### Reflection

If aws_vpc.mine contained 17 dependent resources, the original
renaming plan could have resulted in the destruction and
reconstruction of the entire network. In a production
environment, this could cause significant operational disruptions,
financial expenses, and potentially affect customers.
By using a moved block, I can communicate to Terraform that
the resource address has changed without requiring the
destruction of existing infrastructure. This directly relates
to interview Question 6 because it demonstrates the importance
of understanding how Terraform identifies and manages resources
through its state. This exercise also reinforces the importance
of reviewing every plan before applying it, exercising human
judgment, and practicing responsible infrastructure management.

### Evidence notes

The screenshot displays extracted genuine terminal results.
A saved destruction plan was applied, resulting in an
Apply complete message confirming one resource destroyed.
ChatGPT assisted with commands, evidence organization,
and reflection editing.
