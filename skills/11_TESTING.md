# 11 — Testing & Quality Verification

**Purpose:** Testing standards, coverage philosophy, critical path verification, mocking boundaries, and failure dimensions across the Hev ecosystem.

**Confidence note:** verified against workspace baseline (commit 01.0.001 initialization) on 2026-11-17. The code wins (see 16).

---

## Honest Coverage Philosophy

1. **Confidence Over Percentages:** High line coverage with trivial assertions provides false security. We prioritize testing state transitions, boundary conditions, and cross-repo contracts over achieving 100% cosmetic coverage.
2. **Where Tests Live by Maturity Stage:**
   - **`main`:** Fast developer unit tests and contract validation (< 3 minutes total run).
   - **`beta`:** End-to-end integration tests, database migration tests, security role audits.
   - **`release`:** Full staging bundle validation, cross-device testing on Android, cross-browser on Web.

---

## What MUST Be Tested

Every pull request touching the following areas must include automated test coverage:

| Feature Area | Mandatory Test Case | Failure Risk If Missed |
|---|---|---|
| **Authentication & OAuth** | Valid token acceptance; expired token rejection; forged signature rejection. | Unauthorized system access. |
| **Role-Based Access (A–E)** | Matrix test: ensure lower roles (D, E) receive 403 on restricted endpoints (A, B). | Privilege escalation. |
| **Privacy Aggregation** | Verify query with sample size $n < 5$ returns empty or redacted dataset. | Statutory Data Privacy Act violation. |
| **Database Migrations** | Migrate Up → Seed Data → Verify Integrity → Rollback (Down). | Production deployment outage. |
| **API Response Envelopes** | Verify response body contains `{ "status": ..., "data": ... }`. | Client-side crashes. |

---

## Mocking Boundaries

1. **Mock at External I/O Boundaries:**
   - Mock Google OAuth token verification endpoints in unit tests using known dummy certificates.
   - Mock external email/SMS providers or notification gateways.
2. **DO NOT Mock the Database in Integration Tests:**
   - Integration tests must run against a real, transient test database (e.g. Dockerized PostgreSQL/MySQL). Mocking ORM queries hides SQL syntax errors and constraint failures.
3. **DO NOT Mock Client Storage on Android:**
   - Android data layer tests should use in-memory Room database instances rather than mock repository interfaces.

---

## Manual Drills & Sanity Verification

Before final release candidate sign-off, execute these manual drills:

1. **The Guest Walkthrough:** Browse `Hev-web` and `Hev-android` without logging in. Verify only Level E content is visible and all protected actions prompt Google Sign-In.
2. **The Role Downgrade Drill:** Log in as Administrator (Level B), verify admin controls exist, downgrade the user in database to Contributor (Level D), refresh client, and confirm administrative actions immediately fail with HTTP 403.
3. **The Offline Resilience Drill (Android):** Open `Hev-android`, fetch cached data, switch device to airplane mode, navigate app, and verify no crash occurs and clear offline indicators are displayed.

---

## The Dimensions That Break

Watch these four dimensions closely during test execution:
- **Timezone & Epoch Skew:** Ensure token expiry comparisons and `deleted_at` filters operate strictly in UTC (`TIMESTAMPTZ`).
- **Nullability Mismatches:** Differences between SQL schema nullability and TypeScript/Kotlin strict non-null types.
- **Android Device Fragmentation:** Screen size responsiveness, system font scaling, and background process killing in low-memory states.
- **Network Latency & Timeout Handling:** Slow API responses (> 2s) causing duplicate button clicks or unhandled race conditions on clients.
