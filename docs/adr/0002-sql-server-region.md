# ADR 0002: SQL server deployed in Central US

## Status

Accepted

## Context

The first apply of the data tier failed when creating the SQL server in East US with
`ProvisioningDisabled`: "Provisioning is restricted in this region."

The SQL capabilities API confirmed the restriction for this subscription:

| Region | Status | SQL server creation |
| --- | --- | --- |
| East US | Visible | Restricted |
| East US 2 | Visible | Restricted |
| Central US | Available | Allowed |

All other resources (VNets, Key Vault, private endpoints, AKS) are in East US.

## Options considered

1. Open a support request for an East US exception. No design change, but can take days.
2. Move the whole stack to another region. Large change for a single-service limit.
3. Move only the SQL server to Central US and keep a cross-region private endpoint in the
   East US spoke.

## Decision

Option 3. A new variable `sql_location` (default `centralus`) sets the SQL server region.
The database follows its server. The private endpoint stays in `snet-data` in East US,
so the app still connects through a private IP and the network design is unchanged.

## Consequences

- A few milliseconds of extra latency between the app (East US) and SQL (Central US).
  Acceptable for dev.
- Cross-region data transfer charges apply to app-to-SQL traffic. Negligible at dev volume.
- If the East US restriction is lifted, set `sql_location = "eastus"` in tfvars. This
  recreates the server, so plan a data migration first (`prevent_destroy` blocks it until then).

## Follow-up: server name

The retry in Central US failed with `InvalidResourceLocation`: the name
`sql-aeb-dev-euxd16` was still reserved for East US by the earlier failed create,
although no resource was visible in ARM. The server name now includes a region code
derived from `sql_location` (`sql-aeb-dev-cus-euxd16`), following CAF naming. The new
name was confirmed with the `Microsoft.Sql/checkNameAvailability` API before applying.

Lesson: `terraform plan` does not check global name availability. After a failed
create, check name availability before retrying.
