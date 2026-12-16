# AWS Landing Zone Terraform 

![AWS Landing Zone Architecture Diagram](diagrams/aws_landing_zone_architecture.png)

## Overview

This repository implements a proof-of-concept AWS Landing Zone using Terraform, designed to work within AWS Free Tier limits. The solution automates the provisioning of core infrastructure with GitHub Actions CI/CD pipelines.

## Features

- **Core Networking**: VPC, subnets, route tables, and internet gateway
- **Compute Resources**: EC2 instances with security groups
- **Centralized Logging**: VPC Flow Logs to S3 and CloudWatch
- **Environment Isolation**: Separate pre-prod and prod environments
- **Automated Deployment**: CI/CD pipeline via GitHub Actions

## Repository Structure

```
test_aws_land_zone/
├── README.md
├── diagrams
│   ├── architecture.py
│   ├── aws_landing_zone_architecture.png
│   ├── workflow.mermaid
│   └── workflow.png
├── environments
│   ├── pre-prod
│   │   ├── backend.hcl
│   │   ├── main.tf
│   │   ├── outputs.tf
│   │   ├── terraform.tfvars.example
│   │   ├── variables.tf
│   │   └── versions.tf
│   └── prod
│       ├── backend.hcl
│       ├── main.tf
│       ├── outputs.tf
│       ├── terraform.tfvars.example
│       ├── variables.tf
│       └── versions.tf
├── modules
│   ├── compute
│   │   ├── main.tf
│   │   ├── outputs.tf
│   │   └── variables.tf
│   ├── logging
│   │   ├── main.tf
│   │   ├── outputs.tf
│   │   └── variables.tf
│   └── networking
│       ├── main.tf
│       ├── outputs.tf
│       └── variables.tf
└── remote_state_S3.sh

```

## CI/CD Workflow

![Workflow Diagram](diagrams/workflow.png)

The GitHub Actions pipeline:
1. On every pull request to `main`, checks formatting, validates both environments and runs `terraform plan` for each
2. Never runs on push, so merging changes nothing in AWS
3. Applies only when you start it by hand: **Actions → Terraform → Run workflow**, pick the environment and `apply`. It runs from `main` only
4. Uses the GitHub environment of the same name, so required reviewers there add an approval step
5. Keeps a separate state file for each environment

## Getting Started

### Prerequisites
- AWS account with Free Tier eligibility
- Terraform installed (v1.10+)
- GitHub repository access

### Deployment Steps

1. Clone the repository:
```bash
git clone https://github.com/98-Anas/test_aws_land_zone.git
cd test_aws_land_zone
```

2. Deploy to pre-production:
```bash
cd environments/pre-prod
terraform init -backend-config=backend.hcl
terraform plan
terraform apply
```

3. Deploy to production:
```bash
cd ../prod
terraform init -backend-config=backend.hcl
terraform plan
terraform apply
```

### CI/CD Pipeline
- Pull requests get a plan for both environments
- Deploys happen only through **Run workflow** with `apply`

## Terraform Commands

```bash
# Initialize Terraform
terraform init

# Validate configuration
terraform validate

# Show execution plan
terraform plan

# Apply changes
terraform apply

# Destroy infrastructure
terraform destroy
```

## Resource Naming Convention

All resources follow the pattern: `poc-<env>-<resource>`
- Example VPC: `poc-pre-prod-vpc`
- Example EC2 instance: `poc-prod-instance1`
- Example log group: `poc-prod-logs`

## Future Enhancements

1. Implement more granular IAM policies
2. Add monitoring and alerting
3. Expand logging capabilities
4. Implement cost monitoring
5. Add security scanning in CI/CD pipeline

## License

MIT License - see [LICENSE](LICENSE) file for details.
