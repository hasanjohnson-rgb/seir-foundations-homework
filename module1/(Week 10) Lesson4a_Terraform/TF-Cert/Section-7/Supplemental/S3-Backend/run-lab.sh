#!/usr/bin/env bash

set -e
set -o pipefail

cd "$(dirname "$0")"

export AWS_PAGER=""

if [ -f .lab-bucket ]; then
  echo "STOP: A previous lab bucket may still exist."
  cat .lab-bucket
  exit 1
fi

BUCKET="seir-w10-backend-$(date +%s)-$RANDOM"
KEY="week10/terraform.tfstate"

echo "=== VERIFY AWS AUTHENTICATION ==="

aws sts get-caller-identity

echo "=== CREATE TEMPORARY S3 BUCKET ==="

printf '%s\n' "$BUCKET" > .lab-bucket

aws s3api create-bucket \
  --bucket "$BUCKET" \
  --region us-east-1

echo "=== BLOCK PUBLIC ACCESS ==="

aws s3api put-public-access-block \
  --bucket "$BUCKET" \
  --public-access-block-configuration \
  BlockPublicAcls=true,IgnorePublicAcls=true,BlockPublicPolicy=true,RestrictPublicBuckets=true

echo "=== INITIALIZE REMOTE BACKEND ==="

terraform fmt

terraform init -reconfigure \
  -backend-config="bucket=$BUCKET"

terraform validate

echo "=== PLAN AND APPLY ==="

terraform plan -out=remote.tfplan

terraform apply remote.tfplan

echo "=== VERIFY TERRAFORM STATE ==="

terraform state list
terraform output

echo "=== VERIFY STATE STORED IN AWS ==="

aws s3api head-object \
  --bucket "$BUCKET" \
  --key "$KEY" \
  --query '{Bytes:ContentLength,Encryption:ServerSideEncryption}'

echo "=== LIST REMOTE STATE OBJECT ==="

aws s3 ls "s3://$BUCKET/week10/"

echo "=== DESTROY TERRAFORM RESOURCE ==="

terraform destroy -auto-approve

echo "=== VERIFY EMPTY STATE ==="

if [ -n "$(terraform state list)" ]; then
  echo "STOP: Resources remain in Terraform state."
  exit 1
fi

echo "PASS: Terraform state is empty."

echo "=== REMOVE TEMPORARY STATE OBJECT ==="

aws s3api delete-object \
  --bucket "$BUCKET" \
  --key "$KEY"

echo "=== DELETE TEMPORARY BUCKET ==="

aws s3api delete-bucket \
  --bucket "$BUCKET" \
  --region us-east-1

rm .lab-bucket

echo "=== S3 BACKEND EXERCISE COMPLETE ==="
