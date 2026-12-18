# GCP Cloud Foundation

**Infrastructure as Code · Platform Engineering · Cloud Networking · Security · Automation**


A reusable, secure, and automated cloud foundation on Google Cloud Platform (GCP), provisioned and managed using Terraform.


## Overview

This project demonstrates the design and implementation of a cloud foundation intended to support application workloads and engineering teams.

The objective is to establish reusable infrastructure patterns with clear security boundaries, controlled access, repeatable deployments, and operational visibility

Rather than treating Terraform as a resource-provisioning tool, this project explores infrastructure as a software engineering discipline: modular design, state management, lifecycle operations, automation, security, and governance.



## Objectives 

- Design and provision a custom GCP network foundation
- Build reusable Terraform modules with explicit interfaces.
- Apply least-privilege IAM and secure workload identity patterns.
- Implement remote state management and environment separation.
- Automate Terraform validation and deployment workflows.
- Establish infrastructure security and governance standards.
- Document architectural decisions, operational procedures, and trade-offs.



## Architecture

The initial platform will consist of the following components:

| Component | Responsibilites |
|---|---|
| Networking | Custom VPC, regional subnets, firewall policies, controlled egress |
| Compute | Compute Engine workloads, startup configuration, service identities |
| Storage | Private Cloud Storage buckets, versioning, lifecycle policies |
| IAM | Dedicated service accounts, least-privilege role bindings |
| Terraform | Reusable modules, environment configuration, remote state |
| CI/CD | GitHub Actions, automated validation and plan workflows |
| Operations | Monitoring, logging, cost controls, operational documentation |

## Repository Structure

```text

gcp-cloud-foundation/
├── environments/
│   ├── dev/
│   └── staging/
├── modules/
│   ├── network/
│   ├── compute/
│   ├── storage/
│   ├── iam/
│   └── monitoring/
├── bootstrap/
├── policies/
├── scripts/
├── docs/
│   ├── architecture.md
│   ├── security.md
│   ├── decisions/
│   └── runbooks/
├── tests/
├── .github/
│   └── workflows/
└── README.md
```

## Technology Stack

- **Cloud:** Google Cloud Platform
- **Infrastructure as Code:** Terraform
- **Provider:** HashiCorp Google Provider
- **CI/CD:** GitHub Actions
- **Version Control:** Git and GitHub
- **Networking:** GCP VPC, Subnets, Firewall, Cloud NAT
- **Compute:** Google Compute Engine
- **Storage:** Google Cloud Storage
- **Identity:** Google Cloud IAM
- **Observability:** Google Cloud Monitoring and Logging



## Implementation Scope

### 1. Cloud Networking

- Custom-mode VPC.
- Regional subnet design and IP address planning.
- Firewall rules based on least privilege.
- Private Google Access.
- Cloud NAT and controlled outbound connectivity.
- Network segmentation and traffic-flow documentation.

### 2. Compute Platform

- Compute Engine instance provisioning.
- Startup scripts and application deployment.
- Dedicated workload service accounts.
- Private VM access and OS Login.
- Instance templates and managed instance groups (advanced).

### 3. Storage and Data

- Cloud Storage buckets.
- Uniform bucket-level access.
- Public access prevention.
- Object versioning and lifecycle policies.
- IAM-based access control.
- Encryption considerations.


### 4. IAM and Security

- Dedicated service accounts.
- Least-privilege IAM roles.
- Workload Identity Federation.
- Avoidance of long-lived service account keys.
- Secret management principles.
- Security boundaries and threat considerations.

### 5. Terraform Architecture

- Input variables, outputs, locals, and expressions.
- Data sources and resource dependencies.
- `count`, `for_each`, and dynamic blocks.
- Reusable modules and module interfaces.
- Module version constraints.
- Environment separation.
- State management and resource refactoring.
- Resource import and lifecycle management.

### 6. State and Lifecycle Management

- GCS remote backend.
- State locking and concurrent execution considerations.
- State security and access control.
- Resource import.
- State migration and refactoring.
- Drift detection and reconciliation.
- State recovery procedures.

### 7. CI/CD and Automation

- GitHub Actions workflows.
- Automated Terraform formatting and validation.
- Pull request plan generation.
- Controlled infrastructure deployment.
- GitHub OIDC and Workload Identity Federation.
- Policy and security checks.

### 8. Operations and Governance

- Cloud Monitoring and Logging.
- Billing budgets and alerts.
- Resource labels and ownership.
- Operational runbooks.
- Failure scenarios and recovery.
- Cost and capacity considerations.


## Engineering Principles

### Infrastructure as Code

All infrastructure changes are represented through version-controlled Terraform configuration.

### Modularity

Infrastructure components expose intentional inputs and outputs and avoid unnecessary coupling.

### Security by Default

Resources should use private access, least-privilege IAM, and secure identity patterns wherever practical.


### Reproducibility

Environments should be deployable consistently using documented configuration and version constraints.

### Operational Readiness

Infrastructure should include monitoring, logging, cost controls, failure considerations, and recovery procedures.

### Reviewable Changes

Infrastructure changes should be formatted, validated, and reviewed through automated workflows before deployment.

## Development Workflow

Run Terraform commands from the relevant environment directory.


```bash
cd environments/dev

terraform init
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
```


Changes should be reviewed through a Terraform plan before applying.

State files, credentials, and environment-specific secret values must never be committed to source control.

## Architecture Documentation

Significant design decisions will be documented as Architecture Decision Records (ADRs), including:

- Why custom VPC networking is used.
- How network segmentation and egress are controlled.
- How Terraform state is secured and managed.
- How module boundaries are established.
- How workload identity is implemented.
- How environments are separated.
- How infrastructure changes are reviewed and deployed.

## Operational Considerations

The platform will document:

- Infrastructure ownership and resource labels.
- Billing budgets and cost controls.
- Monitoring and alerting.
- Infrastructure drift and reconciliation.
- State recovery and migration.
- Resource lifecycle and cleanup.

## Project Roadmap

| Phase | Milestone | Status |
|---|---|---|
| 1 | GCP project and Terraform configuration | Complete |
| 2 | Network foundation | Complete |
| 3 | Compute and storage provisioning | Complete |
| 4 | IAM and security controls | Planned |
| 5 | Terraform module architecture | In Progress |
| 6 | Remote state and environment separation | Planned |
| 7 | CI/CD automation | Planned |
| 8 | Operational readiness and documentation | Planned |


## Non-Goals

- Building a Kubernetes platform as the initial objective.
- Introducing unnecessary microservices.
- Implementing multi-region infrastructure without a clear requirement.
- Adding managed services solely to increase resource count.
- Claiming production readiness without appropriate validation.


## Disclaimer

This is an engineering portfolio and learning project. It is not presented as a production-certified cloud landing zone.

Production adoption would require organization-specific security, compliance, reliability, networking, and operational reviews.

---

**Focus:** Building cloud infrastructure that is not only deployable, but secure, maintainable, observable, and reusable.