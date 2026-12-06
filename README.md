# Azure DevSecOps CI/CD Pipelines

[![GitHub Actions](https://img.shields.io/badge/GitHub_Actions-DevSecOps-2088FF?style=for-the-badge&logo=githubactions&logoColor=white)](https://github.com/features/actions)
[![Checkov](https://img.shields.io/badge/Security-Checkov_%26_TFSec-FF6B6B?style=for-the-badge)](https://www.checkov.io/)
[![Infracost](https://img.shields.io/badge/FinOps-Infracost-8B5CF6?style=for-the-badge)](https://www.infracost.io/)

Reusable, multi-stage **DevSecOps CI/CD Pipeline Templates** for Azure Infrastructure & Application delivery, enforcing **Validate -> Security Scan -> Cost Estimation -> Apply -> Drift Detection**.

---

## Pipeline Architecture

```mermaid
flowchart LR
    A["Git Push / PR"] --> B["Stage 1: Validate & Lint"]
    B --> C["Stage 2: Security Scan (Checkov/TFSec)"]
    C --> D["Stage 3: FinOps Cost Estimation"]
    D --> E{"Manual Approval (Prod)"}
    E --> F["Stage 4: Terraform Apply"]
    F --> G["Stage 5: Scheduled Drift Detection"]
```

---

## Repository Structure

```text
azure-devsecops-cicd-pipelines/
├── .github/
│   └── workflows/
│       └── azure-iac-devsecops.yml
├── templates/
│   ├── validate.yml
│   ├── security-scan.yml
│   ├── cost-estimation.yml
│   └── drift-detection.yml
├── scripts/
│   └── check-drift.ps1
├── .gitignore
└── README.md
```

---

## Quick Start

```yaml
# Reference the reusable workflow in your repository
jobs:
  deploy:
    uses: anandjkit2007-source/azure-devsecops-cicd-pipelines/.github/workflows/azure-iac-devsecops.yml@main
    with:
      environment: prod
      working_directory: environments/prod
```
