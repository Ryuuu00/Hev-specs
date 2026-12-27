# 01 â€” Architecture

**Purpose:** Definitive architectural blueprint, component responsibilities, end-to-end data flows, boundary constraints, and decision records for the Hev ecosystem. Read first before designing features.

**Confidence note:** verified against workspace baseline (commit 01.0.001 initialization) on 2026-11-17. The code wins (see 16).

---

## The One-Paragraph Model

The Hev ecosystem is a multi-tier, security-first platform connecting native Android mobile clients (`Hev-android`) and modern web portals (`Hev-web`) to a centralized backend application service (`Hev-api`), with all system contracts, user permissions, and deployment lifecycles strictly governed by the canonical specification repository (`Hev-specs`). Security and privacy by design (under the Data Privacy Act) are first-class architectural constraints: client layers interact exclusively through authenticated REST/JSON or WebSocket interfaces, while backend persistence isolates sensitive records through role-based access control (User Levels Aâ€“E), geographic privacy redactions, and aggregate-only reporting thresholds.

---

## Component Ownership & Responsibilities

```
+-------------------------------------------------------------+
|                          Hev-specs                          |
|   Canonical Specs, Business Logic, Git Standards, Skills    |
+------------------------------+------------------------------+
                               | Governs
                               v
+-------------------------------------------------------------+
|                           Hev-api                           |
|   Auth (OAuth/JWT), Business Logic, RBAC, DB Persistence    |
+--------------------+-------------------+--------------------+
                     ^                   ^
          HTTPS/JSON |                   | HTTPS/JSON
                     |                   |
+--------------------+---+           +---+--------------------+
|        Hev-web         |           |      Hev-android       |
| Web Portal, Admin UI   |           | Native Mobile App,     |
| WCAG, Responsive Web   |           | Local Cache, Telemetry |
+------------------------+           +------------------------+
```

| Component | Repository | Primary Ownership | What It MUST NOT Own |
|---|---|---|---|
| **Ecosystem Specifications** | `Hev-specs` | Business requirements, user access matrices, schema documentation, git guidelines, architectural skills. | Application code, test binaries, executable build artifacts, secrets. |
| **Backend & Application API** | `Hev-api` | Auth flows (Google OAuth/JWT), RBAC authorization, core business operations, DB migrations, data aggregation, audit logging. | Presentation HTML, device-specific UI rendering, native mobile sensors. |
| **Web Client Portal** | `Hev-web` | Desktop and mobile browser views, admin dashboards, analytical reports, client-side route guards. | Direct database connections, raw secret keys, cross-tenant data unredacted by API. |
| **Android Client App** | `Hev-android` | Native mobile interfaces, Android Jetpack Compose views, local caching, background sync, location protection. | Direct database access, business logic bypasses, raw PII storage without encryption. |

---

## End-to-End Data Flows

### 1. Authentication Flow (Google Sign-In & Token Issuance)
1. User clicks "Sign in with Google" on `Hev-web` or `Hev-android`.
2. Client completes OAuth handshake via Google Play Services / Google Identity SDK and receives an ID token.
3. Client POSTs token to `Hev-api` at `/v1/auth/google`.
4. `Hev-api` validates the ID token against Google OAuth public certs, retrieves/provisions the user record, assigns User Level (Aâ€“E), and returns a short-lived JWT access token and HTTP-only refresh token.
5. All subsequent requests send `Authorization: Bearer <token>`.

### 2. Protected Resource Request & RBAC Filtering
1. Client initiates GET request to `/v1/reports` or `/v1/admin/settings`.
2. `Hev-api` authentication middleware decodes and verifies the JWT.
3. RBAC middleware checks `user.level` against route gate:
   - System Admin (`Level A`): Full access, config overrides.
   - Administrator (`Level B`): General settings, aggregate analytics.
   - Moderator (`Level C`), Contributor (`Level D`), Guest (`Level E`): Evaluated per endpoint spec.
4. If unauthorized, middleware terminates with `403 Forbidden` (`ERR_FORBIDDEN_LEVEL`).
5. Controller delegates to service layer; service applies spatial aggregation / privacy filtering to meet Data Privacy Act requirements.
6. Service returns standardized response envelope: `{ "status": "success", "data": ... }`.

---

## Hard Boundaries

1. **Zero Direct Database Access from Clients:** Neither `Hev-web` nor `Hev-android` may ever access SQL/NoSQL storage directly. Every interaction must flow through `Hev-api`.
2. **Specs Repository Has No Runtime Code:** `Hev-specs` is strictly documentation, definitions, schema snapshots, and skills. Executable dependencies or build steps do not belong here.
3. **No Unaggregated PII / Location Trails:** The API must refuse requests for individualized geolocation tracking or unredacted user movement logs to guarantee Data Privacy Act compliance.
4. **Isolated Client Authentication State:** Neither client stores long-term credentials or service secrets in code or local unencrypted storage.

---

## Decision Records

### Decision: Dedicated Multi-Repository Ecosystem (2026-11-17, Senior Architect)
- **Status:** Accepted
- **Context:** The system comprises four distinct domains: specifications/governance, backend services, web portal, and Android client.
- **Choice:** Maintain four discrete git repositories (`Hev-specs`, `Hev-api`, `Hev-web`, `Hev-android`) under a parent workspace.
- **Alternatives:** Monorepo with unified tooling; monolithic application package.
- **Consequences:** Provides clean permission isolation, autonomous CI/CD, and explicit interface versioning, but requires strict cross-repo lockstep governance (see [04_CHANGE_RULES.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/development/skills/04_CHANGE_RULES.md)).

### Decision: Centralized Specification Repository as Source of Truth (2026-11-17, Senior Architect)
- **Status:** Accepted
- **Context:** API contracts and feature scopes frequently diverge when documented inside application repositories.
- **Choice:** Place all system specifications, business logic, user levels, and skills in `Hev-specs`.
- **Alternatives:** Spread markdown specifications inside `Hev-api` and individual client repos.
- **Consequences:** Single source of truth across all platforms; prevents conflicting definitions between web and Android clients.

### Decision: Maturity-Based Branching Pipeline (2026-11-17, Release Manager)
- **Status:** Accepted
- **Context:** Need predictable quality gates across multi-platform releases before public deployment.
- **Choice:** Enforce `main` (developer unit testing) â†’ `beta` (QA / system testing) â†’ `release` (independent integration candidate testing) â†’ production.
- **Alternatives:** GitHub Flow (direct to main); GitFlow (complex release branches).
- **Consequences:** Clear gatekeeper checkpoints; releases only cut on Friday afternoons per [git-guidelines.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/development/git-guidelines.md).

---

## Inherited Tradeoffs

- **Cross-Repo Coordination Overhead:** Changes affecting contracts require deliberate updates across `Hev-specs`, `Hev-api`, and the consumer repos.
- **Strict Friday Release Cadence:** Weekly release tags (`00Z`) require developers to integrate before Friday 5:00 PM; late merges wait for the subsequent cycle.

---

## Ranked Debt Register

| Rank | Item | Location | Risk | Impact |
|---|---|---|---|---|
| **1** | User Level C (Moderator) & D (Contributor) undefined in business logic | `Hev-specs/analysis/business-logic-v1.0.md` | High | Prevents complete RBAC middleware implementation in `Hev-api`. |
| **2** | Stale/Empty baseline implementations in client repositories | `Hev-android`, `Hev-web`, `Hev-api` | Medium | Initial project scaffolding must be established without violating specs. |
| **3** | Placeholder MVP feature matrix rows | `Hev-specs/analysis/business-logic-v1.0.md` | Medium | Feature scopes 2â€“7 require full specification before client engineering begins. |

