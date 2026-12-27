# Agent Guidelines: Hev-specs

Repository for ecosystem specifications, architecture documentation, business logic, sense making, and project guidelines.

## Responsibilities & Scope
- Maintain and update system specifications, requirements, architecture documents, database schemas, and guidelines.
- Ensure cross-repository alignment across `Hev-api`, `Hev-web`, and `Hev-android`.
- Changes in this repository modify specification documents themselves, not application code.

## Key Reference Files
- [development/skills/00_INDEX.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/development/skills/00_INDEX.md) â€” Engineering skills index and domain guides (00 to 16).
- [business-logic-v1.0.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/analysis/business-logic-v1.0.md) â€” Business requirements, user levels, MVP features.
- [git-guidelines.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/development/git-guidelines.md) â€” Ecosystem commit message format and versioning rules.
- [sense-making.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/planning/sense-making.md) â€” Environmental scanning and research guidelines.

## Commit Guidelines
- Format: `scope: Imperative summary`
- Imperative summary: sentence case, no trailing period, 50 characters or fewer.
- Describe the action taken on the specification itself (e.g., `Define`, `Clarify`, `Revise`, `Deprecate`, `Add`).
- Preferred scopes:
  - `Hev-specs/<feature>:` (e.g., `Hev-specs/auth:`, `Hev-specs/sync:`)
  - Spec-kind scopes: `Hev-specs/requirements:`, `Hev-specs/design:`, `Hev-specs/schema:`, `Hev-specs/contracts:`
  - General spec scope: `Hev-specs:`
- Rule: Do NOT credit AI agents as author or co-author of commits, tags, releases, or PRs.

## Versioning & Branching
- Branching workflow: `main` (development) -> `beta` (QA / review) -> `release` (candidate testing) -> production.
- Release tag format: `SLZ.0X.Y.00Z` (where `0X` = major, `Y` = maintenance/minor, `00Z` = weekly build increment).

