# Operating the Software Factory

## Change lifecycle

1. The requester creates a work item.
2. A maintainer verifies scope and acceptance criteria.
3. A branch or generated change is linked to the work item.
4. The quality pipeline runs on every pull request.
5. Required code owners review the resulting diff.
6. Approved changes merge to the default branch.
7. Staging deployment and verification complete.
8. An authorized reviewer approves production.
9. Post-deployment verification records success or triggers rollback.

## Required evidence

Each release record should include source revision, artifact identity, test
result, security scan result, deployment approver, environment and verification
status.

## Rollback

Rollback is an operational control, not a pull-request reversion. Preserve the
previous immutable artifact and retain an environment-specific rollback command.
If automated rollback cannot guarantee state consistency, require a named human
operator.

## Exceptions

An exception must document:

- policy bypassed
- reason and risk
- compensating controls
- owner
- expiration date
- incident or work-item reference

Exceptions should never become permanent undocumented policy.

## Metrics

- lead time to merge
- lead time to production
- deployment frequency
- change failure rate
- mean time to recovery
- pull request size
- review wait time
- escaped defect rate
- agent acceptance and rework rate
- policy and security gate duration
