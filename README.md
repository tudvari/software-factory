# Software Factory Reference Architecture

A platform-agnostic reference implementation for converting GitHub work items into
auditable, tested and releasable software.

## System flow

```text
Issue → implementation plan → branch → pull request
     → automated quality gates → human review → staging
     → approval → production release → verification → rollback
```

## Included MVP

- A structured engineering-work Issue form
- Pull request and CODEOWNERS policies
- A GitHub Actions quality pipeline
- A reusable quality script for local and CI execution
- Architecture, operating and rollout guidance
- Explicit human approval points

## Run locally

```bash
./scripts/quality.sh
```

The default quality script performs repository structure, shell syntax and
Markdown/link checks. Replace or extend its checks for the programming stack
and deployment platform used by a real product repository.

## Repository structure

```text
.github/
  ISSUE_TEMPLATE/work-item.yml
  PULL_REQUEST_TEMPLATE.md
  workflows/quality.yml
docs/
  architecture.md
  implementation-plan.md
  operations.md
scripts/
  quality.sh
CODEOWNERS
```

## Quality gates

1. The work item is complete and has an implementation plan.
2. The branch passes formatting, build, test and static-analysis checks.
3. A code owner approves the pull request.
4. Staging deployment succeeds.
5. An authorized reviewer approves production.
6. Post-deployment verification passes; otherwise rollback is initiated.

See [architecture](docs/architecture.md), [implementation plan](docs/implementation-plan.md),
and [operations](docs/operations.md).
