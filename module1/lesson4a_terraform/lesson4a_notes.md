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

