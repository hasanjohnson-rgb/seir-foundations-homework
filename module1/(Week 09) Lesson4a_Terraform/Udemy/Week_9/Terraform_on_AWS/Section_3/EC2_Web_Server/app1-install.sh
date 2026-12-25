#!/bin/bash
set -e

dnf install -y httpd

systemctl enable httpd
systemctl start httpd

echo "<h1>Welcome to Stack Simplify App1</h1>" \
  > /var/www/html/index.html

mkdir -p /var/www/html/app1

echo "<h1>Terraform Demo Application V1</h1>" \
  > /var/www/html/app1/index.html

TOKEN=$(curl -fsS -X PUT \
  "http://169.254.169.254/latest/api/token" \
  -H "X-aws-ec2-metadata-token-ttl-seconds: 60")

curl -fsS \
  -H "X-aws-ec2-metadata-token: $TOKEN" \
  http://169.254.169.254/latest/dynamic/instance-identity/document \
  | python3 -c 'import json,sys; d=json.load(sys.stdin); print(json.dumps({k:d[k] for k in ("instanceId","instanceType","availabilityZone","region","imageId")},indent=2))' \
  > /var/www/html/app1/metadata.html
