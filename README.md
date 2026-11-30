# Automated Infrastructure with Terraform: Modular AWS Architecture

## 1. Overview

This project provisions AWS infrastructure using Terraform with a modular architecture.

The infrastructure is divided into four reusable modules:

- **VPC:** Creates the VPC, public and private subnets, Internet Gateway, route tables, and optional NAT Gateway.
- **Security Group:** Manages inbound and outbound traffic rules using Terraform dynamic blocks.
- **IAM:** Creates the IAM role, attaches SSM and CloudWatch managed policies, and provisions the EC2 instance profile.
- **Resources:** Provisions the EC2 instance using the networking, security, and IAM resources.

The root configuration connects these modules through input variables and output values. This separates infrastructure responsibilities and allows modules to be reused across different environments.

The project also implements an Amazon S3 remote state backend with native state locking. This centralizes Terraform state management and helps prevent conflicting infrastructure operations.

## 2. Architecture

The infrastructure follows a modular architecture where networking, security, identity management, and compute resources are maintained independently.

The root configuration integrates these modules to build the complete AWS infrastructure. Each module has a defined responsibility, while the root configuration coordinates how they work together.

### Architecture Diagram

```mermaid
flowchart TD
    A["Root Terraform Configuration"]
    A --> B["VPC Module"]
    A --> C["Security Group Module"]
    A --> D["IAM Module"]
    A --> E["Resources Module"]

    B --> F["Public and Private Subnets"]
    C --> G["Security Rules"]
    D --> H["IAM Role and Instance Profile"]

    F --> E
    G --> E
    H --> E

    E --> I["EC2 Instance"]
    J["dev.tfvars"] --> A
    A <--> K["S3 Remote State"]
```

### Module Integration

The root configuration acts as the orchestration layer. Each module manages its own resources and exposes required attributes through outputs.

For example, the VPC module exposes the public subnet ID, the Security Group module exposes the security group ID, and the IAM module exposes the instance profile name.

The root configuration passes these values to the Resources module, which uses them to provision the EC2 instance.

Terraform automatically identifies these references and creates the required resource dependencies. This ensures that networking, security, and IAM resources are available before EC2 is created.

### Infrastructure Deployment Flow

The deployment begins with the root Terraform configuration, which reads environment-specific values from `dev.tfvars` and passes them to the appropriate modules. Terraform evaluates the module configurations, identifies dependencies, and determines which resources can be created in parallel and which must wait for other resources. Once the dependencies are satisfied, the EC2 instance is provisioned with the required subnet, security group, and IAM instance profile.

This approach avoids managing infrastructure resources independently or manually coordinating their creation order. Terraform uses its dependency graph to manage the provisioning process, while the root configuration maintains a clear relationship between the different infrastructure components.

### Infrastructure Design

The architecture separates the networking, security, identity, and compute layers so that each can be maintained and extended independently. For example, the networking module can be expanded to support additional Availability Zones or private subnets without changing the internal implementation of the IAM module. Similarly, security group rules can be modified through variables without rewriting the EC2 configuration.

The design also supports future infrastructure expansion. Additional EC2 instances, private workloads, monitoring resources, and deployment environments can be introduced by extending or reusing the existing modules. This provides a foundation for evolving the project while keeping infrastructure definitions organized and avoiding unnecessary code duplication.

### Networking

The VPC contains one public subnet and one private subnet in the configured Availability Zone.

The public subnet uses an Internet Gateway for internet connectivity. The private subnet has no direct internet route.

An optional NAT Gateway can provide outbound internet access to private subnet resources. It is disabled in the current development configuration to avoid unnecessary costs.

### Security and IAM

The Security Group module uses dynamic blocks to generate rules from configurable port lists.

The IAM module creates an EC2 role with SSM and CloudWatch managed policy attachments. An instance profile connects the role to the EC2 instance, allowing it to obtain temporary AWS credentials.

## 3. Remote State Backend – Amazon S3

Terraform state is stored remotely in Amazon S3 instead of relying on local state files.

**Backend configuration:**

| Property | Value |
|---|---|
| Bucket | `ophoidardlreol` |
| Region | `eu-north-1` |
| State key | `dev/terraform.tfstate` |
| Encryption | Enabled |
| State locking | S3 native locking |

The backend uses `use_lockfile = true` to prevent conflicting Terraform operations against the same state.

S3 bucket security settings:

- Block all public access.
- Enable versioning.
- Enable server-side encryption.
- Restrict access through IAM permissions.

The S3 backend region is independent of the AWS provider region used to deploy infrastructure.

## 4. Environment Configuration

Environment-specific values are maintained in `.tfvars` files.

For example, `dev.tfvars` defines:

- Project and environment names.
- VPC and subnet CIDRs.
- Availability Zone.
- NAT Gateway enablement.
- EC2 AMI and instance type.
- Security group ports.

The same modules can be reused with different configuration files, such as `dev.tfvars`, `test.tfvars`, and `prod.tfvars`.

Each environment should have a separate Terraform state key.

## 5. Getting Started

### Step 1: Configure AWS credentials

```powershell
aws configure
aws sts get-caller-identity
```

### Step 2: Initialize Terraform

```powershell
terraform init
```

For the initial migration of existing local state to S3:

```powershell
terraform init -migrate-state
```

### Step 3: Format and validate

```powershell
terraform fmt -recursive
terraform validate
```

### Step 4: Review the infrastructure plan

```powershell
terraform plan -var-file="dev.tfvars"
```

### Step 5: Deploy infrastructure

```powershell
terraform apply -var-file="dev.tfvars"
```

Review the plan and enter `yes` to confirm.

### Step 6: Inspect resources

```powershell
terraform state list
terraform output
```

### Step 7: Visualize dependencies

```powershell
terraform graph | Out-File -Encoding utf8 graph.dot
```

If Graphviz is installed:

```powershell
dot -Tpng graph.dot -o graph.png
```

### Step 8: Destroy infrastructure

```powershell
terraform destroy -var-file="dev.tfvars"
```

Review the destruction plan before confirming.

**Note:** The S3 backend bucket is separate from the infrastructure managed by the main configuration. Do not delete it while the state is still required.

## 6. Repository Hygiene

Recommended `.gitignore` entries:

```gitignore
.terraform/
*.tfstate
*.tfstate.*
*.tfstate.backup
*.tfplan
*.tfvars
*.tfvars.json
crash.log
crash.*.log
```

Commit `.terraform.lock.hcl` to maintain consistent provider versions.

Never commit AWS credentials, secrets, or Terraform state files.

## 7. Conclusion

This project demonstrates a modular approach to provisioning AWS infrastructure using Terraform.

The separation of networking, security, identity management, and compute into individual modules provides clear ownership of infrastructure responsibilities.

The root configuration connects these modules through inputs and outputs, allowing Terraform to construct a dependency graph and determine the appropriate resource creation order.

Environment-specific variable files make the infrastructure reusable across multiple environments without duplicating module implementations.

Finally, Amazon S3 remote state storage with native state locking provides centralized state management and helps prevent conflicting infrastructure operations.

The result is a reusable and maintainable foundation for expanding AWS infrastructure using Terraform.