# ADR-0001: Terraform state backend is created out-of-band

- Status: Accepted
- Date: 2026-12-29

## Context

Terraform needs a remote backend (Azure Storage) before any layer can run.
If a Terraform layer manages the same storage account that holds its own
state, it creates a chicken-and-egg problem at build time and a
self-destruct problem at teardown.

## Decision

Create the state resource group, storage account and `tfstate` container
once with the Azure CLI. Every Terraform layer, including `00-bootstrap`,
uses it as a backend. No layer manages it.

Security settings:
- TLS 1.2 minimum, HTTPS only
- Public blob access disabled
- Shared key access disabled (Entra ID + RBAC only)
- Blob versioning and 7-day soft delete enabled

## Alternatives considered

- Bootstrap layer creates the storage with local state, then migrates
  state into it. This works, but the layer then owns its own backend,
  which makes teardown fragile.
- Terraform Cloud / HCP as the backend. Rejected to keep everything in Azure.

## Consequences

- The backend is not tracked in Terraform. It is tagged `managed_by=cli`
  and documented here.
- Teardown order: destroy all layers first, delete the state resource group last.
