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
