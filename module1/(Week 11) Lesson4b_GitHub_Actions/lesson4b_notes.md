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
