# AWS Lambda + RDS + API Gateway

Serverless REST API deployed on AWS using Terraform. Node.js/Express application running on Lambda, connected to a PostgreSQL database (RDS), with credentials managed by Secrets Manager — all inside a private VPC.

## Architecture

```
Client
  │
  ▼
API Gateway (HTTP API)
  │
  ▼
Lambda Function (Node.js / Express / serverless-http)
  │          │
  ▼          ▼
RDS         Secrets Manager
PostgreSQL  (DB credentials)
(private    via VPC Interface
 subnet)    Endpoint
```

## Tech Stack

- **Runtime:** Node.js 18, Express.js, `serverless-http`
- **Compute:** AWS Lambda
- **Database:** Amazon RDS PostgreSQL 17, Sequelize ORM
- **Security:** AWS Secrets Manager, VPC private subnets, Security Groups
- **Entry point:** API Gateway v2 (HTTP API)
- **IaC:** Terraform (6 modules)

## Terraform Modules

```
terraform/modules/
├── networking/    # VPC, 2 private subnets across 2 AZs
├── security/      # Security groups + VPC endpoints (S3 Gateway, SM Interface)
├── database/      # RDS PostgreSQL + Secrets Manager secret
├── lambda/        # Lambda function, IAM role, S3 artifact bucket
├── api_gateway/   # HTTP API + ANY /{proxy+} route + Lambda permission
└── dns/           # Route 53 (optional)
```

## API Endpoints

| Method | Path | Description |
|--------|------|-------------|
| GET | `/healthz` | Health check |
| POST | `/user` | Create user |
| GET | `/user/:id` | Get user (Basic Auth) |
| PUT | `/user/:id` | Update user (Basic Auth) |
| POST | `/product` | Create product (Basic Auth) |
| GET | `/product/:id` | Get product |
| PUT | `/product/:id` | Update product (Basic Auth) |
| DELETE | `/product/:id` | Delete product (Basic Auth) |
| POST | `/product/:id/image` | Upload product image to S3 |

## Prerequisites

- AWS account + credentials configured
- Terraform >= 1.0
- Node.js 18+

## Deploy

```bash
# 1. Install app dependencies
cd serverless-api/
npm install

# 2. Configure variables
cd ../terraform/
cp terraform.tfvars.example terraform.tfvars
# Edit terraform.tfvars with your values

# 3. Deploy
terraform init
terraform apply

# 4. Test
curl https://<api-gateway-url>/healthz
```

## Key Concepts

- **serverless-http** wraps Express — the same app runs locally and on Lambda
- **VPC Interface Endpoint** for Secrets Manager avoids internet egress from private subnets
- **S3 Gateway Endpoint** for artifact storage without NAT Gateway cost
- Lambda reads DB credentials at startup from Secrets Manager, not from env vars
