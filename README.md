# Automated Infra with Terraform: Modular Design & Remote State Backend

## Overview
This project achieves a modular Terraform setup for AWS, enabling reuse of VPC, subnets, security groups, and compute resources across multiple environments. Variable blocks are declared both in each module and in the root configuration. 

The use of `dev.tfvars` provides a clear and practical way to manage environment-specific values. For multiple environments, simply pass the desired variable file (e.g., `dev.tfvars`, `test.tfvars`, `prod.tfvars`) to Terraform. This makes switching between environments easy and avoids code duplication.

Remote state backend is implemented using S3 and DynamoDB. The S3 bucket stores the Terraform state file remotely, so it is not kept locally and is always up to date for all team members. DynamoDB provides state locking: when one developer is running Terraform, the lock prevents others from making changes at the same time, avoiding state corruption and ensuring safe collaboration.

I have followed a modular structure with a remote state backend for this approach, prioritizing clarity and real-world best practices.

## Project Structure
A modular approach is used for AWS infrastructure, with separate modules for VPC, security groups, EC2 resources, and a remote state backend (S3, DynamoDB):

- **vpc module:**
  - Manages the VPC and both public and private subnets.
- **security_group module:**
  - Contains security group resources. Uses a dynamic block for ingress/egress rules, making it easy to add or update rules by changing variables.
- **resources module:**
  - Provisions EC2 instances and attaches them to the VPC and security groups.
- **Root `main.tf` and `dev.tfvars`:**
  - The root `main.tf` wires the modules together and passes variables. The `dev.tfvars` file supplies environment-specific values.
- **output.tf:**
  - Each module includes an `output.tf` to expose key resource IDs and attributes for use in other modules or the root.

### Remote State Backend
- Terraform state is stored in an S3 bucket, so the state file is always available and consistent for all users.
- DynamoDB is used for state locking. When one developer runs Terraform, a lock is created in DynamoDB. Other developers must wait until the lock is released, preventing concurrent changes and state file conflicts.
- The S3 bucket and DynamoDB table are created in a separate `remote` folder and initialized separately. This keeps state management resources safe from accidental deletion and supports multi-environment workflows.

## Usage
1. **Create remote state resources:**
   - Go to the `remote` folder and run:
     ```
     terraform init
     terraform apply
     ```
2. **Initialize backend in the main project:**
   - In the root folder, run:
     ```
     terraform init
     ```
3. **Plan and apply infrastructure:**
   - For development environment:
     ```
     terraform plan -var-file="dev.tfvars"
     terraform apply -var-file="dev.tfvars"
     ```
   - For other environments, use `test.tfvars`, `prod.tfvars`, etc.

---
This project showcases my  proficiency in Terraform concepts: the Terraform workflow, modules, dynamic blocks, remote state backend (S3), and state locking (DynamoDB).
