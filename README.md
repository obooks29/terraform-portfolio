# Project 3 — Infrastructure as Code with Terraform

This folder contains the entire AWS infrastructure for the portfolio site
defined as code. Every resource that was previously clicked in the console
is now reproducible with one command.

## What this provisions

| Resource | Purpose |
|---|---|
| S3 Bucket | Hosts the built portfolio site |
| S3 Public Access Block | Ensures bucket stays private |
| CloudFront OAC | Secure origin access control |
| CloudFront Distribution | Global CDN + HTTPS |
| S3 Bucket Policy | Allows only CloudFront to read |
| IAM Role + Policies | Lambda execution permissions |
| Lambda Function | Contact form handler (Python) |
| API Gateway HTTP API | POST /contact endpoint |
| API Gateway Stage | Auto-deploy enabled |
| Lambda Permission | Allows API Gateway to invoke Lambda |

## Prerequisites

- AWS CLI configured (`aws configure`)
- Terraform installed (v1.5+)

## First-time setup

### 1. Create the remote state backend (run ONCE)
```bash
chmod +x setup-backend.sh
./setup-backend.sh
```

### 2. Initialise Terraform
```bash
terraform init
```

### 3. Preview what will be created
```bash
terraform plan
```
Read this carefully — it shows every resource Terraform will create.

### 4. Apply (create everything)
```bash
terraform apply
```
Type `yes` when prompted. Takes about 2–3 minutes.

### 5. See your outputs
```bash
terraform output
```
This shows your CloudFront URL, API Gateway URL, etc.

## Deploying site files

After `terraform apply`, upload your built site:
```bash
cd ../portfolio
npm run build
aws s3 sync dist/ s3://$(terraform -chdir=../terraform-portfolio output -raw s3_bucket_name) --delete
```

## Tear everything down

```bash
terraform destroy
```
This removes ALL resources cleanly. Use this after you've documented
the project so you don't pay for idle resources.

## Why this matters

Before Terraform: clicking in the AWS console takes 30+ minutes and
can't be reviewed, version-controlled, or reproduced.

After Terraform: the entire infrastructure is reproducible in < 3 minutes,
reviewable in a pull request, and destroyable with one command.
This is how real engineering teams manage cloud infrastructure at scale.
