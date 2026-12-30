# Week 11 — Lesson 4B Notes

**Student:** Dr. T. Hasan Johnson

## Section 7 — S3 Static Website

### 1. What goes wrong if the bucket policy is created before the public access settings change?

AWS chooses to reject the public bucket policy if public policies are still blocked; thus, Terraform may fail during deployment.

### 2. What does a browser do with index.html if you leave out content_type?

I think the browser might download the file instead of displaying it as a webpage.

### 3. Why is the website endpoint different from the normal S3 address of index.html?

I believe the S3 endpoint provides access to stored objects, while the website endpoint serves both the configured homepage and the custom error page.

### 4. What could you add to this bucket by hand that would make terraform destroy fail?

Uploading an extra picture or document through the AWS Console could cause the problem. Because Terraform doesn't manage that file, the configuration prevents automatic deletion of leftover objects in a non-empty bucket.


## BAM 11.1 — Network Pipeline

The formatting check is designed to reject incorrectly formatted
Terraform code before deployment. My first recorded deployment
succeeded because the configuration had already been prepared.
During Week 9, manual execution did not enforce the same automated
checks before deployment.

## BAM 11.2 — Terraform Failures

### State locking

Terraform prevents two operations from modifying the same state
simultaneously. Force-unlocking during another apply could allow
overlapping operations and leave the state inconsistent with AWS.

### Validation versus planning

Validate checks the configuration's syntax and internal consistency.
Plan calculates proposed infrastructure changes, but it cannot
guarantee that AWS will accept every requested operation. AWS rejected
the subnet CIDR because it was outside the VPC's address range.

### Most damaging failure

The invalid subnet replacement could be particularly damaging in
production because Terraform destroyed the original subnet before
AWS rejected the replacement. This could interrupt services until
the configuration is repaired.

## BAM 11.5 — Jira Automation

Creating a Jira ticket before apply provides an audit trail, but the
ticket itself does not require approval. A separate approval gate
would be needed to prevent unauthorized deployment.

Blocking deployment when Jira fails preserves change-management
requirements. Allowing deployment to continue improves availability
when Jira is temporarily unavailable, but could leave infrastructure
changes without a complete audit record.

## BAM 11.6 — Slack Control Room

Silence counts as no because infrastructure should not change without
explicit authorization. This is a fail-closed approval process.

The approval gate does not need AWS credentials because its purpose
is to obtain a decision, not modify infrastructure. This limits
credential exposure and separates approval from execution.

A larger organization could use asynchronous approvals, such as
deployment environments or an event-driven approval service, without
keeping a runner active while waiting.

## BAM 11.7 — OIDC Authentication

The StringEquals condition on
token.actions.githubusercontent.com:sub restricted access to the
specific repository and refs/heads/main. The not-main branch did
not match, so AWS refused the role assumption.

A production environment would change the subject to an
environment-specific claim rather than the branch-specific claim.
The trust policy would therefore need an appropriately restricted
environment subject.

Reference:
https://docs.github.com/en/actions/reference/security/oidc

## BAM 11.8 — Pull Request Security Scanning

Skipping a finding is appropriate only when the risk is understood,
documented, and accepted by an authorized reviewer. The flow-log
exception was justified for this temporary training VPC, while the
default security group finding was actually remediated.

Required status checks in a branch protection rule or ruleset can
prevent merging while a check is failing. A red check alone does
not necessarily block a merge if those protections are absent.

Ben reviewed the plan and confirmed that the proposed changes were
appropriate after the PR description was corrected. The merge,
deployment, destruction, and AWS access-key removal were successful.

Reference:
https://docs.github.com/en/pull-requests/reference/status-checks
