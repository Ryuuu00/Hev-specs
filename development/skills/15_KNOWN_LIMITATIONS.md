# 15 â€” Known Limitations & Technical Debt

**Purpose:** Documented gaps, architectural constraints, deferred features, and ranked redesign candidates across the Hev ecosystem. Ordered by surprise potential.

**Confidence note:** verified against workspace baseline (commit 01.0.001 initialization) on 2026-11-17. The code wins (see 16).

---

## Known Gaps & Constraints (Ordered by Surprise Likelihood)

### 1. Incomplete User Level Matrix in Business Logic (High Surprise Risk)
- **The Gap:** In `Hev-specs/analysis/business-logic-v1.0.md`, User Level C (Moderator) and Level D (Contributor) have empty descriptions and partially defined access rows in the MVP matrix.
- **Why It Surprises:** Engineers implementing RBAC middleware in `Hev-api` or screen routers in `Hev-web`/`Hev-android` will find ambiguity regarding what actions Contributors can perform compared to Guests or Moderators.
- **Current Workaround:** Follow the baseline assumptions in [01_ARCHITECTURE.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/development/skills/01_ARCHITECTURE.md) and [08_API.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/development/skills/08_API.md); treat Level D as authenticated content creators and Level C as content flag reviewers until formally revised.

---

### 2. Aggregation Thresholds Limit Low-Volume Debugging (Medium Surprise Risk)
- **The Gap:** Data Privacy Act compliance enforces a minimum aggregation count ($k \ge 5$) on analytical reporting queries.
- **Why It Surprises:** Developers working on local test databases with few seeded rows will get empty results or validation errors, mistaking it for broken code.
- **Current Workaround:** Always run database seeding scripts (`npm run seed`) before testing reporting features.

---

### 3. Multi-Repository Synchronization Friction (Medium Surprise Risk)
- **The Gap:** Changes to shared types or API schemas require separate commits and PRs across four independent git repositories (`Hev-specs`, `Hev-api`, `Hev-web`, `Hev-android`).
- **Why It Surprises:** PRs cannot be tested in a single atomic commit; staging environments may temporarily experience version mismatch during rollouts.
- **Current Workaround:** Strict adherence to the Lockstep Sets in [04_CHANGE_RULES.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/development/skills/04_CHANGE_RULES.md) and the maturity branching pipeline.

---

### 4. Zero Live Commits in Repository Baselines (Low-Medium Surprise Risk)
- **The Gap:** All four sub-repositories (`Hev-specs`, `Hev-api`, `Hev-web`, `Hev-android`) were newly initialized on branch `main` with untracked files and zero historical commits.
- **Why It Surprises:** Running `git log` or `git describe` currently returns `fatal: your current branch 'main' does not have any commits yet`.
- **Current Workaround:** Initial baseline commits must be staged following [git-guidelines.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/development/git-guidelines.md) without AI agent authorship.

---

## Ranked Redesign Candidates

| Rank | Candidate | Current Friction | Proposed Redesign |
|---|---|---|---|
| **1** | Automated Contract Generation | Manual synchronization of DTOs between `Hev-api`, `Hev-web`, and `Hev-android` is prone to human error (Lockstep 2). | Generate TypeScript types and Kotlin data classes automatically from OpenAPI / JSONSchema definitions in `Hev-specs`. |
| **2** | Dynamic Role-Based Policy Engine | Hardcoded `user_level` checks (`A, B, C, D, E`) lack granular permission overrides for custom team roles. | Transition to a fine-grained RBAC/ABAC model while retaining User Levels as macro tiers. |
| **3** | Unified Cross-Repo Workspace Tooling | Navigating and running tests across 4 separate repo folders requires separate terminal commands. | Provide root PowerShell/bash helper scripts for coordinated status checks, builds, and linting. |

