# AWS Infrastructure Automation Using Terraform & GitHub Actions

## Project Overview

This project demonstrates automated provisioning and deployment of AWS infrastructure using Terraform and GitHub Actions. It implements Infrastructure as Code (IaC), reusable Terraform modules, secure AWS authentication, remote state management and manually authorized infrastructure deployment.

An Nginx web server is automatically configured using EC2 User Data and made accessible through an Elastic IP address.

## Project Objectives

- Automate AWS infrastructure provisioning using Terraform.
- Implement reusable networking and compute modules.
- Configure remote state storage and state locking.
- Establish secure AWS authentication using GitHub OIDC.
- Implement automated Terraform validation and planning.
- Require manual authorization before infrastructure deployment.
- Verify deployed infrastructure and application accessibility.

## Architecture

```mermaid
flowchart TD
    A[Developer] --> B[GitHub Repository]
    B --> C[GitHub Actions CI Pipeline]
    C --> D[Terraform Format and Init]
    D --> E[Terraform Validate]
    E --> F[Terraform Plan]
    F --> G[Plan Artifact]
    G --> H[Manual Deployment Authorization]
    H --> I[Terraform Apply]
    F <--> K[S3 Remote State]
    I <--> K
    I --> J[AWS Infrastructure]
    J --> L[VPC and Public Subnets]
    J --> M[EC2 and Security Group]
    J --> N[S3 Application Bucket]
    J --> O[IAM Role and Instance Profile]
    M --> P[Elastic IP]
    P --> Q[Nginx Web Application]
```

## Technologies Used

| Technology | Purpose |
|---|---|
| AWS | Cloud infrastructure |
| Terraform | Infrastructure as Code |
| GitHub | Version control |
| GitHub Actions | CI/CD automation |
| OpenID Connect (OIDC) | Secure AWS authentication |
| Amazon S3 | Remote state and application storage |
| Nginx | Web server |
| Ubuntu | EC2 operating system |
| Bash | Automated web server configuration |

## Repository Structure

```text
aws-terraform-github-actions/
├── .github/
│   └── workflows/
│       ├── terraform.yml
│       └── terraform-apply.yml
├── modules/
│   ├── networking/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   └── compute/
│       ├── main.tf
│       ├── variables.tf
│       ├── outputs.tf
│       └── user_data.sh
├── .gitattributes
├── .gitignore
├── .terraform.lock.hcl
├── backend.tf
├── iam.tf
├── main.tf
├── outputs.tf
├── providers.tf
├── s3.tf
├── variables.tf
└── README.md
```

## AWS Infrastructure

| Resource | Configuration |
|---|---|
| AWS Region | us-east-2 |
| Environment | dev |
| VPC | 10.0.0.0/16 |
| Public Subnet 1 | 10.0.1.0/24 |
| Public Subnet 2 | 10.0.2.0/24 |
| Internet Gateway | Public internet connectivity |
| Route Table | Public routing and subnet associations |
| EC2 Instance | t3.micro |
| Security Group | Inbound HTTP on port 80 |
| Elastic IP | Static public IPv4 address |
| Application S3 Bucket | Versioning, encryption and public access protection |
| IAM Role | Restricted S3 read-only permissions |
| Instance Profile | IAM role association with EC2 |

## Terraform Modules

### Networking Module

Provisions the VPC, two public subnets, Internet Gateway, public route table and subnet associations.

### Compute Module

Provisions the EC2 instance, security group and Elastic IP. The module also integrates the IAM instance profile and automatically configures Nginx through EC2 User Data.

## Remote State Management

Terraform state is stored in a dedicated Amazon S3 backend with native S3 state locking.

The remote backend provides centralized state management, versioning and protection against concurrent state modifications.

Terraform state files and local variable configuration files are excluded from version control.

## CI/CD Pipeline

### Continuous Integration – terraform.yml

The workflow automatically executes on repository pushes to the configured branch.

1. Checkout the repository.
2. Set up Terraform.
3. Authenticate with AWS using OIDC.
4. Verify AWS authentication.
5. Check Terraform formatting.
6. Initialize Terraform.
7. Validate Terraform configuration.
8. Generate the Terraform execution plan.
9. Upload the saved plan as a GitHub Actions artifact.

### Controlled Deployment – terraform-apply.yml

Infrastructure deployment requires explicit manual authorization.

1. Manually trigger the deployment workflow.
2. Provide the reviewed Terraform plan workflow run ID.
3. Confirm deployment authorization.
4. Verify the selected plan run and commit.
5. Authenticate with AWS using OIDC.
6. Download the reviewed Terraform plan artifact.
7. Initialize Terraform.
8. Apply the saved execution plan.
9. Display Terraform outputs.

This approach prevents infrastructure deployment without explicit authorization and ensures that the reviewed execution plan is used.
Manual authorization is implemented through an explicit workflow input rather than independent reviewer approval. Both Plan and Apply workflows authenticate using the same AWS IAM role through GitHub OIDC.

## Security Implementation

- AWS authentication through GitHub OIDC without long-lived AWS access keys in GitHub.
- IAM permissions restricted to project-related operations and resources where supported.
- S3 server-side encryption using Amazon S3 managed keys.
- S3 bucket versioning and public access protection.
- Encrypted EC2 root storage.
- IMDSv2 enforcement.
- Public inbound access limited to TCP port 80, with no inbound SSH rule.
- Terraform state and sensitive local files excluded from Git.
- Manual deployment authorization.
- Deployment environment restricted to the main branch.

## Deployment Instructions

### Prerequisites

- AWS account
- Terraform
- AWS CLI
- Git
- GitHub repository with GitHub Actions enabled

### Initial Configuration

1. Clone the repository.
2. Configure the AWS OIDC identity provider and GitHub Actions IAM role.
3. Create and configure the S3 remote state backend.
4. Update the backend configuration for your AWS environment.
5. Configure the required GitHub repository variables.
6. Create the dev deployment environment and restrict deployment to the main branch.
7. Configure local Terraform variables if local validation is required.

### GitHub Repository Variables

| Variable | Purpose |
|---|---|
| AWS_ROLE_ARN | GitHub Actions IAM role ARN |
| AWS_REGION | AWS deployment region |
| ENVIRONMENT | Deployment environment |
| VPC_CIDR | VPC CIDR block |
| PUBLIC_SUBNET_CIDRS | Public subnet CIDR list |
| INSTANCE_TYPE | EC2 instance type |
| AMI_ID | Region-specific Ubuntu AMI ID |

### Local Configuration Validation

```bash
terraform fmt -recursive
terraform init
terraform validate
```

### Automated Deployment

Push the Terraform configuration to the main branch and monitor the Terraform CI/CD Pipeline in GitHub Actions.

Review the generated execution plan and confirm that the proposed infrastructure changes are correct.

Manually trigger the Terraform Approved Deployment workflow using the successful plan run ID and explicit deployment authorization.

## Deployment Results

The infrastructure was successfully provisioned through GitHub Actions.

| Operation | Result |
|---|---|
| Terraform initialization | Successful |
| Terraform validation | Successful |
| Terraform plan | Successful |
| Plan artifact upload | Successful |
| Manual deployment authorization | Successful |
| Terraform apply | Successful |
| Resources created | 18 |
| Application accessibility | Verified |

## Application Verification

The custom Nginx landing page was successfully accessed through the allocated Elastic IP address.

**Verified deployment URL:** http://13.58.237.132

The URL represents the successfully tested deployment and will become unavailable following infrastructure cleanup.

## Challenges and Resolutions

| Challenge | Resolution |
|---|---|
| AWS OIDC authentication failure | Corrected IAM trust policy conditions to match GitHub OIDC claims |
| Terraform subnet variable parsing error | Corrected the list variable format |
| Deployment authorization | Implemented a manually triggered deployment workflow |
| Plan consistency | Implemented workflow run and commit verification before applying the saved plan |

## Resource Cleanup

After project evaluation and evidence collection, Terraform-managed infrastructure can be removed using an authorized Terraform destroy operation.

The remote state backend and project-specific CI/CD authentication resources should be removed only after successful infrastructure destruction and verification.

## Conclusion

This project demonstrates a complete Infrastructure as Code deployment workflow using Terraform, AWS and GitHub Actions. It combines modular infrastructure provisioning, secure authentication, remote state management, automated validation and controlled deployment.

The successful provisioning of 18 infrastructure resources and verification of the deployed web application demonstrate the effectiveness of the implemented automation workflow.

## Author

**Prem Vishal**

DevOps – Project 03