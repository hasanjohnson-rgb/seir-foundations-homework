locals {
  site_files = {
    "index.html" = "text/html"
    "error.html" = "text/html"
    "styles.css" = "text/css"
    "main.js"    = "text/javascript"
    "img.png"    = "image/png"
  }
}

resource "aws_s3_object" "site" {
  for_each = local.site_files

  bucket       = aws_s3_bucket.site.id
  key          = each.key
  source       = "${path.module}/site/${each.key}"
  content_type = each.value
  etag         = filemd5("${path.module}/site/${each.key}")
}
