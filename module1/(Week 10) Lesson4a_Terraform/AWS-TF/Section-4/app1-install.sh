#!/bin/bash
set -e

dnf install -y httpd

systemctl enable --now httpd

mkdir -p /var/www/html/app1

cat > /var/www/html/index.html <<'HTML'
<!DOCTYPE html>
<html>
<head>
<title>SEIR Week 10</title>
</head>
<body style="background:black;color:gold;font-family:Arial;text-align:center;padding:60px;">
<h1>SEIR Foundations - Week 10</h1>
<h2>Hasan Johnson</h2>
<h3>Terraform on AWS - Section 4</h3>
<p>EC2 deployment successful.</p>
<p>Infrastructure as Code</p>
<a href="/app1/" style="color:white;">Application 1</a>
</body>
</html>
HTML

cp /var/www/html/index.html /var/www/html/app1/index.html

TOKEN=$(curl -fsS -X PUT \
  "http://169.254.169.254/latest/api/token" \
  -H "X-aws-ec2-metadata-token-ttl-seconds: 60")

INSTANCE_TYPE=$(curl -fsS \
  -H "X-aws-ec2-metadata-token: $TOKEN" \
  http://169.254.169.254/latest/meta-data/instance-type)

echo "<h1>EC2 Metadata</h1><p>Instance type: $INSTANCE_TYPE</p>" \
  > /var/www/html/app1/metadata.html
