# 04 â€” Change Rules

**Purpose:** Comprehensive inventory of cross-repository lockstep sets, hidden couplings, high-risk change zones, and mandatory retest matrices.

**Confidence note:** verified against workspace baseline (commit 01.0.001 initialization) on 2026-11-17. The code wins (see 16).

---

## Lockstep Sets

A lockstep set is a group of files or constants across repositories that must be updated in tandem. Missing any member breaks the ecosystem:

### Lockstep Set 1: User Roles and Permission Levels (Aâ€“E)
When adding, modifying, or renaming user roles or permissions:
1. `Hev-specs/analysis/business-logic-v1.0.md` (canonical definition)
2. `Hev-specs/development/skills/01_ARCHITECTURE.md` (RBAC matrix)
3. `Hev-api/src/constants/roles.ts` (backend enum & middleware gates)
4. `Hev-web/src/types/auth.ts` (web client role types & route guards)
5. `Hev-android/app/src/main/java/.../UserRole.kt` (Android app role models)
*Miss â†’* If `Hev-api` introduces a new role or modifies permissions without updating `Hev-web` or `Hev-android`, client route guards will reject valid sessions or crash during JSON deserialization. If `Hev-specs` is not updated first, teams build diverging authorization models.

---

### Lockstep Set 2: API Contract & Response DTOs
When an API endpoint path, request body, query parameter, or response schema changes:
1. `Hev-specs/development/skills/08_API.md` (endpoint specification)
2. `Hev-api/src/routes/` & `Hev-api/src/controllers/` (implementation & validation schemas)
3. `Hev-web/src/services/api/` (web frontend API client & TypeScript interfaces)
4. `Hev-android/app/src/main/java/.../data/api/` (Android Retrofit/Ktor DTO data classes)
*Miss â†’* If an API response field is renamed or made non-nullable on `Hev-api` without synchronized client updates, web and Android applications fail with unhandled null pointer or deserialization errors in production.

---

### Lockstep Set 3: Google Sign-In & Authentication Configuration
When changing OAuth scopes, token audience, or authentication claims:
1. `Hev-specs/analysis/business-logic-v1.0.md` (auth requirement 1)
2. `Hev-api/src/config/auth.ts` (Google client ID validation)
3. `Hev-web/src/config/auth.ts` (Web Google OAuth Client ID)
4. `Hev-android/app/src/main/res/values/strings.xml` or `google-services.json` (Android Client ID & SHA-1 fingerprint)
*Miss â†’* Mismatched OAuth Client IDs or audiences cause Google token validation on `Hev-api` to reject legitimate client logins with HTTP 401 Unauthorized (`ERR_INVALID_TOKEN_AUDIENCE`).

---

### Lockstep Set 4: Release Versioning and Tagging
When cutting a weekly release across the ecosystem:
1. `Hev-specs/development/git-guidelines.md` (log release tags in tables)
2. `Hev-api` tag: `BCN.0X.Y.00Z`
3. `Hev-web` tag: `WCN.0X.Y.00Z`
4. `Hev-android` tag: `ACN.0X.Y.00Z`
5. `Hev-specs` tag: `SCN.0X.Y.00Z`
*Miss â†’* Untagged or out-of-order tags destroy traceability across microservices and make it impossible to identify which web/mobile client version was validated against which API release cut.

---

## Hidden Dependencies

1. **System Admin Bootstrapping:** `Hev-api` expects at least one System Administrator (`Level A`) in database seeds. If initial DB migration runs without the seed, the web admin portal cannot log in or manage settings.
2. **Data Privacy Act Aggregation Threshold:** Aggregated reporting endpoints in `Hev-api` enforce a minimum group threshold (e.g. `n >= 5`). If a test database has fewer records, queries return empty sets or privacy warnings rather than actual data.
3. **CORS Configuration on API:** Adding new domains or testing environments for `Hev-web` requires explicitly whitelisting origins in `Hev-api/src/config/cors.ts`.

---

## High-Risk Areas

| Area | Location | Why It Is Dangerous |
|---|---|---|
| **Role-Based Access Middleware** | `Hev-api/src/middleware/rbac.ts` | A single flawed logic check can expose Level A/B administrative overrides to public guests. |
| **Location & Identity Privacy Redaction** | `Hev-api/src/services/privacy/` | Leaking raw coordinates or individual user trails violates statutory Data Privacy Act compliance. |
| **Database Migrations** | `Hev-api/migrations/` | Dropping columns, modifying foreign keys, or altering non-null columns can lock live tables or permanently destroy data. |
| **Token Refresh & Expiry Handling** | `Hev-api/src/services/token.ts` | Race conditions during concurrent token refresh calls can invalidate active user sessions. |

---

## Mandatory Retest Matrix

Whenever touching the high-risk areas above, execute the following retest suites before promotion:

| Area Modified | Mandatory Retests |
|---|---|
| Any Auth or RBAC change | 1. Test all 5 roles (Levels Aâ€“E) against protected endpoints.<br>2. Test expired token rejection.<br>3. Verify 401 / 403 response envelopes. |
| Any Database migration | 1. Run migration up on a clean snapshot.<br>2. Run migration rollback (down).<br>3. Verify foreign key constraints and index performance. |
| Any Privacy/Reporting service | 1. Verify aggregation threshold blocks requests when sample size < 5.<br>2. Confirm GPS coordinates are rounded/jittered and never exposed raw.<br>3. Verify no per-user trail exists in output payloads. |
| Client API DTO updates | 1. Test against mock API matching `Hev-specs` schema.<br>2. Verify graceful UI error handling when API returns 500 or timeout. |

