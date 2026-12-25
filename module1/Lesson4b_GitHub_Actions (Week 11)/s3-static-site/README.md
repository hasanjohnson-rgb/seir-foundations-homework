# Week 11 — S3 Static Website with Terraform

## Results

- Website region: us-west-2
- Remote state region: us-east-1
- AWS provider tested: 6.75.0
- Resources created: 9
- Website objects uploaded: 5
- Homepage: HTTP 200
- Custom error page: HTTP 404
- Complete deployment from empty state: PASS
- Resources destroyed: 9
- Remaining website resources: 0
- Original remote state preserved.

## Run the Lab

    terraform init -backend-config="bucket=YOUR_EXISTING_BACKEND_BUCKET"
    terraform fmt
    terraform validate
    terraform plan
    terraform apply
    terraform output website_url
    terraform destroy

## Evidence

- [Working website](screenshots/01-website-home.jpg)
- [Custom error page](screenshots/02-website-error.jpg)
- [Five S3 objects](screenshots/03-s3-objects.jpg)

## Design Decisions

- Unique bucket name using bucket_prefix.
- Five objects created using for_each.
- Content types specified for every file.
- filemd5 detects local file changes.
- Public object reads through a bucket policy.
- Public ACLs remain blocked.
- Separate remote state key.

## Code Review Questions

1. Why does the bucket policy require depends_on?
2. Why can the backend and website use different regions?
3. How would we add HTTPS support?
4. What happens when content_type is omitted?

## References

- [Aaron's S3 Static Site Lab](https://github.com/aaron-dm-mcdonald/class8-notes/blob/main/terraform/s3-static-site-resources/README.md)
- [Completed GitHub Actions Lab](https://github.com/hasanjohnson-rgb/actions-practice-12-22-26)

The website was destroyed after successful testing.
