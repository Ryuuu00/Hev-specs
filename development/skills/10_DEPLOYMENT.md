# 10 — Deployment & Release Management

**Purpose:** Component release order, artifact packaging, maturity branching rules, tag construction standards, and release cut checklists.

**Confidence note:** verified against workspace baseline (commit 01.0.001 initialization) on 2026-11-17. The code wins (see 16).

---

## Maturity Branching Pipeline

The ecosystem enforces a maturity-based pipeline across all repositories:

```
[ main ] ----> [ beta ] ----> [ release ] ----> [ Production ]
Feature Dev    QA / System     Independent       Designated Final
& Unit Tests     Testing       Candidate Tests      Approval
```

1. **`main` (Development):** Active development branch. Daily commits and developer unit testing. Not eligible for independent release testing.
2. **`beta` (QA / System Testing):** Code promoted here is subjected to system testing against major product claims and defect stabilization.
3. **`release` (Release Testing):** Controlled branch for published release bundles evaluated by independent integration testers. Candidates are tagged here.
4. **Production:** Deployed only after final release candidate passes without blocking defects and receives designated final approval.

---

## Release Order Across Components

When deploying a coordinated ecosystem release, follow this strict sequential order:

```
Step 1: Hev-specs   --> Specifications reviewed, tagged, and published as baseline.
        │
        ▼
Step 2: Hev-api     --> Deploy backend, execute backward-compatible DB migrations,
        │               verify health endpoints.
        ▼
Step 3: Hev-web     --> Deploy front-end web portal, purge CDN caches.
        │
        ▼
Step 4: Hev-android --> Publish signed release candidate APK/AAB to internal testing track.
```

- **Invariant:** Never deploy a front-end client (`Hev-web` or `Hev-android`) that relies on a new API feature before `Hev-api` is successfully deployed and running migrations in that environment.

---

## Tag Construction & Versioning Format

Tags follow the ecosystem standard defined in `git-guidelines.md`:

$$\text{Format: } \langle\text{prefix}\rangle.0X.Y.00Z$$

- **Prefixes:**
  - `SCN`: `Hev-specs`
  - `BCN`: `Hev-api`
  - `WCN`: `Hev-web`
  - `ACN`: `Hev-android`
- **$0X$ (Major):** Increments only on approved breaking architectural cycles. Starts at `01`.
- **$Y$ (Minor / Maintenance):** Dedicated maintenance lifecycle branch. Starts at `0`.
- **$00Z$ (Patch / Weekly Build):** Increments weekly for weeks containing at least one commit. Starts at `001`.
- **Pre-release candidates:** Appended to $00Z$ during release candidate iterations: `a` (alpha), `b` (beta), `rc` (release candidate), `rc2`, etc.

### Friday Cutoff Rule
- **Never tag an ongoing week:** Do not create a tag for the current ISO week until it is **Friday 5:00 PM or later on local clock**.
- Each tag points to the **last commit of its ISO week**.
- Weeks without commits receive NO tag and do not consume a build number.

---

## Pre-Release Deployment Checklist

Complete every check before promoting code from `release` to production:

- [ ] All database migrations are backward-compatible and tested on staging.
- [ ] Automated integration test suite passed 100% on `release` branch.
- [ ] No commit author or co-author contains an AI agent identifier.
- [ ] Release tag adheres strictly to `<prefix>.0X.Y.00Z` format and Friday cutoff.
- [ ] Pre-release candidate (`rc`) verified by independent QA team with zero blocking defects.
- [ ] `Hev-api` environment variables and secrets verified in target production vault.
- [ ] Rollback strategy verified (database rollback script and prior image tag identified).

