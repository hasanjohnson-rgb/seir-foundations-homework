# Week 10 — Terraform Break-and-Fix Experiments

Each broken example was tested using terraform validate.
Each corrected example passed validation.

| Experiment | Observed error | Correction |
|---|---|---|
| Resource reference | Reference to undeclared resource | Use the declared subnet name |
| Data source reference | Reference to undeclared resource | Use the declared data source name |
| Set indexing | Invalid index | Iterate through the set using a for expression |
| List indexing | Invalid index | Use an index within the collection's boundaries |

Each experiment contains the broken example, corrected example,
actual error message, and successful validation result.

The example files do not use the active .tf extension, so they
will not accidentally be loaded into a Terraform configuration.

No infrastructure was deployed during these experiments.

## Relevant documentation

- https://developer.hashicorp.com/terraform/cli/commands/validate
- https://developer.hashicorp.com/terraform/language/expressions/references
- https://developer.hashicorp.com/terraform/language/expressions/types
- https://developer.hashicorp.com/terraform/language/expressions/for
- https://developer.hashicorp.com/terraform/language/data-sources
