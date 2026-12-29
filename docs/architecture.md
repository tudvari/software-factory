# Software Factory Architecture

## Components

### 1. Work intake

GitHub Issues are the source of work. Each item must identify its user outcome,
scope, acceptance criteria, security impact and rollback conditions.

### 2. Automation plane

GitHub Actions executes deterministic, version-controlled jobs. Actions should:

- be read-only until a pull request is created
- use short-lived credentials
- avoid deploying without an approval gate
- produce machine-readable results
- link all changes to an issue or traceability identifier

### 3. Quality plane

Every change passes the same policy independent of the programming stack:

1. formatting and syntax
2. dependency integrity
3. build
4. unit and integration tests
5. secret and code scanning
6. artifact provenance
7. deployment verification

Product repositories should replace the placeholder quality script with native
formatters, test runners and security tooling.

### 4. Release plane

The CI/CD system publishes immutable artifacts. The release record should contain:

- source commit SHA
- artifact digest
- test and scan results
- approver
- target environment
- deployment timestamp
- verification result
- rollback reference

### 5. Control plane

Branch protection, CODEOWNERS and environment approvals enforce policy.
Privileges remain separate by role: developer, approver, release operator and
system administrator.

## Recommended repository topology

```text
factory-reference/     reusable architecture and policies
product-app/           application source
platform/              infrastructure and environment definitions
shared-components/     libraries and templates
release-evidence/      generated deployment evidence
```

For a small organization, start with one repository and adopt the topology only
when ownership boundaries justify it.

## Trust boundaries

- Never permit an autonomous agent to merge or deploy.
- Store credentials in the target CI/CD secret manager, never in source.
- Scope credentials to one environment or service.
- Require a signed or reviewable record for production deployments.
- Keep rollback independent of the normal deployment pipeline.
