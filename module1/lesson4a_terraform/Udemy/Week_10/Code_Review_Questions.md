# Week 10 — Questions for Terraform Code Review

## 1. Resource references

Why does Terraform require the local resource name rather than the
AWS Name tag when referencing another resource?

https://developer.hashicorp.com/terraform/language/expressions/references

## 2. Collections

Why does Terraform represent security group ingress rules as a set
rather than a list? When should a for expression be used?

https://developer.hashicorp.com/terraform/language/expressions/types

## 3. Availability zones

When would dynamically retrieving availability zones be preferable
to hardcoding their names?

https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/availability_zones

## 4. Dependencies

Why does a NAT gateway need an explicit depends_on reference to
the internet gateway when Terraform already resolves many dependencies?

https://developer.hashicorp.com/terraform/language/meta-arguments/depends_on

## 5. Security group design

What are the advantages of separate security group rule resources
compared with inline ingress and egress blocks?

https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/security_group

## 6. State management

Why are state migration, state locking, and dependency locking
different concepts?

https://developer.hashicorp.com/terraform/language/backend/s3

## 7. Validation

What types of errors can terraform validate detect, and what types
require terraform plan or terraform apply?

https://developer.hashicorp.com/terraform/cli/commands/validate
