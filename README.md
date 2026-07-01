# aws-lambda-aurora-route53

Serverless REST API on AWS: Node.js Lambda + Amazon Aurora (MySQL) + API Gateway + Route 53. Infrastructure as Code with Terraform.

## Architecture

```
Client
  │
  ▼
Route 53 (DNS)
  │
  ▼
API Gateway (HTTP API)
  │
  ▼
Lambda Function (Node.js / Express / serverless-http)
  │
  ▼
Aurora MySQL Cluster (private subnets)
  │
Secrets Manager (credentials)
```

## Stack

| Tool | Purpose |
|------|---------|
| Node.js + Express | Application logic |
| serverless-http | Wraps Express for Lambda handler |
| AWS Lambda | Serverless compute |
| Amazon Aurora (MySQL) | Managed relational database |
| AWS Secrets Manager | DB credentials storage |
| API Gateway (HTTP API) | Public HTTP entry point |
| Route 53 | DNS management |
| Terraform | Infrastructure as Code |

## Terraform Modules

```
terraform/modules/
├── networking/    # VPC, private subnets
├── security/      # Security groups (Lambda → Aurora), VPC endpoints
├── database/      # Aurora cluster + Secrets Manager secret
├── lambda/        # Lambda function, IAM role, S3 artifacts bucket
├── api_gateway/   # HTTP API + Lambda integration + permissions
└── dns/           # Route 53 records
```

## Application

The app (`serverless-api/`) is an Express.js application wrapped with `serverless-http`.
It auto-detects its runtime environment:

- When `ENVIRONMENT=lambda` — exports a Lambda handler
- Otherwise — starts a local Express server on port `3000`

## Quick Start

**Prerequisites:** Node.js, AWS credentials, Terraform

```bash
# 1. Install dependencies
cd serverless-api/
npm install

# 2. Deploy infrastructure
cd ../terraform/
terraform init
terraform apply
```

## Project Structure

```
serverless-api/
  index.js               # Entry point — Lambda handler or local server
  api/
    routes/routes.js     # Express routes
    services/service.js  # DB service (Sequelize)
  package.json
terraform/
  main.tf
  modules/
    networking/
    security/
    database/
    lambda/
    api_gateway/
    dns/
```
