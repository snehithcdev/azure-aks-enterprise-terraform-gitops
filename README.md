# Azure AKS Enterprise Platform (Terraform + GitOps)

A single-region, enterprise-baseline AKS platform on Azure, built entirely with Terraform and GitHub Actions, and delivered with Helm and Argo CD.

## Architecture (planned)

- Hub-and-spoke networking with Azure Firewall for all egress
- Application Gateway with WAF as the only public entry point
- AKS with Workload Identity and internal-only ingress
- Azure SQL reached only through a private endpoint
- Log Analytics for platform and workload logs
- Security scanning on every pull request: tflint, Checkov, Trivy

## Status

| Phase | Component | Status |
| --- | --- | --- |
| 0 | Repo and CI guardrails | In progress |
| 1 | Bootstrap (state, OIDC identities) | Planned |
| 2 | Hub and spoke networking | Planned |
| 3 | Shared services | Planned |
| 4 | Data tier (Azure SQL) | Planned |
| 5 | Azure Firewall and egress routing | Planned |
| 6 | AKS | Planned |
| 7 | Application (Helm) | Planned |
| 8 | GitOps (Argo CD) | Planned |
| 9 | Application Gateway with WAF | Planned |
