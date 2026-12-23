# DIAMOND KING ENGINE — Canonical Mother Record

- Repository: `TRTT-VOYAGE/TRTT-VOYAGE-AFFILIATE-COMPASS`
- Human Owner: ABU TAHER
- Visibility: public (linked GitHub repository inventory, 2026-12-23)
- Default branch: `main`
- Classification: TRTT-owned affiliate planning and operations workspace
- Record lifecycle: proposed in this PR; metadata-only
- Review date: 2026-12-23

## Purpose and product boundary

The README describes Affiliate Compass as a TRTT-owned workspace for organizing affiliate partners, tracked links, campaigns, content placements and provider-reported performance observations. It complements affiliate-provider dashboards and does not replace them.

The inspected playbook is an operating specification, not proof of a working database, Travelpayouts API integration, automated import, analytics dashboard or production service. No live capability is inferred by this record.

## Source-backed operating contracts

The inspected `docs/AFFILIATE-OPERATIONS-PLAYBOOK.md` defines:
- stable records for partners, links, campaigns, placements and metric snapshots;
- a propose → verify → approve → publish → monitor → review → retire link lifecycle;
- explicit metric provenance, source, period, unit, currency/timezone where relevant, and capture time;
- separation of clicks, bookings, confirmed transactions, commissions and paid earnings;
- missing/unverified values must not be reported as zero;
- editorial checks, affiliate disclosure, URL validation and destination review;
- privacy safeguards, least privilege, secret exclusion and retention rules before user-level data.

The README identifies Travelpayouts as the source of truth for provider-side reporting. The playbook treats provider dashboards as authoritative; this repository does not establish a provider API connection.

## Governance and security

The inspected `.github/TRTT-SOVEREIGN-CORE.md` requires feature branches and pull requests, preservation of repository boundaries, no secrets in commits, and required Owner approval for production deployment or live publication. The README reserves final authority to the human Owner and states the assistant does not self-approve, merge, or bypass repository rules.

Root `AGENTS.md` and root `LICENSE` were not found in the inspected paths. Licence and redistribution status remain unresolved; no third-party source or assets are copied by this PR.

## Engine integration contract

- Registry key: `TRTT-VOYAGE/TRTT-VOYAGE-AFFILIATE-COMPASS`
- Integration type: source-backed metadata, contracts, evidence and links only
- Product domain: affiliate operations / TRTT Voyage
- Source documents: `README.md`, `docs/AFFILIATE-OPERATIONS-PLAYBOOK.md`, `.github/TRTT-SOVEREIGN-CORE.md`
- Technical dependency edges: none asserted
- Provider integration: NOT IMPLEMENTED / NOT VERIFIED
- Database, dashboard, import pipeline: NOT VERIFIED
- Credentials or private provider data: never copied or exchanged
- Lifecycle: append-only; preserve source history and retired-link traceability

## Evidence inventory

| Area | Evidence status |
|---|---|
| Repository identity and visibility | Inspected in linked GitHub repository inventory |
| README and product scope | Inspected |
| Affiliate operations playbook | Inspected |
| Sovereign Core | Inspected |
| Spider Web node manifest | Inspected |
| Root AGENTS.md | NOT FOUND |
| Root LICENSE | NOT FOUND; licence unresolved |
| Existing PR search before this Mother PR | No PRs returned |
| Workflow definitions / CI | NOT VERIFIED in this audit |
| Runtime, database, provider API, dashboard | NOT TESTED / NOT VERIFIED |
| Production deployment | NOT VERIFIED |

## Acceptance and next safe steps

1. Confirm licence/provenance and intended distribution status.
2. Keep provider dashboards authoritative until an independently reviewed integration exists.
3. If implementing a database or provider adapter, define least-privilege scopes, data minimization, retention, idempotency, rate limits and fixture-based tests in a separate implementation PR.
4. Require Owner review and relevant CI/security checks before any production or live publishing change.

## Truthful status

- Mother record: proposed in this PR
- Metadata integration: PR-only; not merged
- Automated tests: NOT RUN (documentation/metadata-only)
- CI: NOT VERIFIED until exact-head workflow/status data is inspected
- Runtime integration: NOT IMPLEMENTED
- Owner review: REQUIRED
