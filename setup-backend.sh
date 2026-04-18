#!/bin/bash
# Run this ONCE before terraform init to create the remote state bucket + lock table

REGION="us-east-1"
STATE_BUCKET="bukolajimoh-terraform-state"
LOCK_TABLE="terraform-state-lock"

echo "Creating S3 state bucket..."
aws s3api create-bucket \
  --bucket $STATE_BUCKET \
  --region $REGION

echo "Enabling versioning on state bucket..."
aws s3api put-bucket-versioning \
  --bucket $STATE_BUCKET \
  --versioning-configuration Status=Enabled

echo "Blocking public access on state bucket..."
aws s3api put-public-access-block \
  --bucket $STATE_BUCKET \
  --public-access-block-configuration \
    BlockPublicAcls=true,IgnorePublicAcls=true,BlockPublicPolicy=true,RestrictPublicBuckets=true

echo "Creating DynamoDB lock table..."
aws dynamodb create-table \
  --table-name $LOCK_TABLE \
  --attribute-definitions AttributeName=LockID,AttributeType=S \
  --key-schema AttributeName=LockID,KeyType=HASH \
  --billing-mode PAY_PER_REQUEST \
  --region $REGION

echo "✅ Remote state backend ready!"
echo "Now run: terraform init"
