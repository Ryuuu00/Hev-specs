# 02 — Project Structure

**Purpose:** Comprehensive tree layout, code placement boundaries, file organization patterns, and semantic naming rules for the Hev ecosystem.

**Confidence note:** verified against workspace baseline (commit 01.0.001 initialization) on 2026-11-17. The code wins (see 16).

---

## Workspace Layout & Annotated Tree

```
Hev-ecosystem/                      # Parent workspace container
├── AGENTS.md                       # Workspace router; directs agents to sub-repo guides
├── handoff.md                      # Senior engineer knowledge transfer specification
│
├── Hev-specs/                      # Canonical Specifications & Guidelines (Repo: SCN)
│   ├── .git/                       # Git metadata for Hev-specs repository
│   ├── AGENTS.md                   # Instructions for agents operating in Hev-specs
│   ├── business-logic-v1.0.md      # User levels, MVP features, security solution layers
│   ├── git-guidelines.md           # Commit format, maturity branching, versioning rules
│   ├── sense-making.md             # Environmental scanning, PESTEL research rules
│   └── skills/                     # Living knowledge base (00 to 16 + INBOX)
│       ├── 00_INDEX.md
│       ├── INBOX.md
│       ├── 01_ARCHITECTURE.md
│       ├── 02_PROJECT_STRUCTURE.md
│       └── ...
│
├── Hev-api/                        # Server & Backend REST API (Repo: BCN)
│   ├── .git/                       # Git metadata for Hev-api repository
│   ├── AGENTS.md                   # Instructions for agents operating in Hev-api
│   ├── src/                        # Planned source root:
│   │   ├── config/                 # Environment variables, database connection setup
│   │   ├── controllers/            # Request handlers; validate inputs, invoke services
│   │   ├── middleware/             # Auth (JWT verification), RBAC guards, logging
│   │   ├── models/                 # ORM entities and database schemas
│   │   ├── routes/                 # Endpoint declarations and path routing
│   │   ├── services/               # Core business logic and privacy aggregations
│   │   └── utils/                  # Cryptography, response envelopers, helpers
│   ├── migrations/                 # Forward-only database migration scripts
│   └── tests/                      # Unit and integration test suites
│
├── Hev-android/                    # Native Android Mobile Application (Repo: ACN)
│   ├── .git/                       # Git metadata for Hev-android repository
│   ├── AGENTS.md                   # Instructions for agents operating in Hev-android
│   ├── app/src/main/
│   │   ├── java/or/kotlin/         # Application code root:
│   │   │   ├── data/               # Repositories, local Room DB, network DTOs
│   │   │   ├── di/                 # Dependency injection modules
│   │   │   ├── ui/                 # Jetpack Compose screens, ViewModels, theme
│   │   │   └── util/               # Security, crypto storage, permission helpers
│   │   ├── res/                    # Drawables, layouts, strings, XML configs
│   │   └── AndroidManifest.xml     # Permissions, app component declarations
│   └── app/src/test/               # JVM unit tests & instrumentation tests
│
└── Hev-web/                        # Web Frontend Application (Repo: WCN)
    ├── .git/                       # Git metadata for Hev-web repository
    ├── AGENTS.md                   # Instructions for agents operating in Hev-web
    ├── src/                        # Planned source root:
    │   ├── assets/                 # Static images, icons, global styles
    │   ├── components/             # Reusable UI widgets (buttons, tables, dialogs)
    │   ├── pages/ or routes/       # Route-level views (Dashboard, Admin, Login)
    │   ├── services/               # API clients, HTTP wrappers, auth token handling
    │   ├── stores/ or context/     # State management (user session, cached data)
    │   └── utils/                  # Formatters, role checkers, accessibility helpers
    └── tests/                      # Web component and E2E test suites
```

---

## Where Code Goes (and Where It MUST NOT Go)

| Item Type | Proper Home | FORBIDDEN Locations | Why It Breaks |
|---|---|---|---|
| **Business Logic & Calculations** | `Hev-api/src/services/` | `Hev-web`, `Hev-android`, `Hev-api/controllers/` | Logic placed on clients can be bypassed or tampered with by hostile actors; logic in controllers prevents reuse and testing. |
| **Direct SQL Queries** | `Hev-api/src/models/` or query services | `Hev-web`, `Hev-android` | Security catastrophe; clients cannot hold direct database credentials. |
| **Specifications & Requirements** | `Hev-specs/` | Readmes inside code repos | Divergent documentation leads to mismatched API contracts between web and mobile. |
| **API Client Wrappers** | `Hev-web/src/services/`, `Hev-android/data/` | Global utility folders without type declarations | Makes contract auditing and endpoint migration tracking impossible. |
| **Secrets & Credentials** | Environment variables (`.env`, gitignored) | Any committed file in any repository | Hardcoded secrets compromise production environments permanently. |

---

## Semantic Naming Conventions

### 1. Repositories & Subsystems
- **Repository Names:** Hyphenated lowercase prefixed by project name: `Hev-specs`, `Hev-api`, `Hev-web`, `Hev-android`.
- **Ecosystem Short Code:** `CN` / `HEV`.
- **Product Release Prefixes:**
  - `SCN`: Specifications
  - `BCN`: Backend / API
  - `WCN`: Web Client
  - `ACN`: Android App

### 2. Git Commit Scopes
Every commit begins with `scope: Imperative summary`. The scope reflects product and subsystem:
- `Hev-specs/<doc-or-feature>:` (e.g., `Hev-specs/auth:`, `Hev-specs/schema:`)
- `Hev-api/<feature>:` (e.g., `Hev-api/auth:`, `Hev-api/sync:`)
- `Hev-web/<feature>:` (e.g., `Hev-web/dashboard:`, `Hev-web/auth:`)
- `Hev-android/<feature>:` (e.g., `Hev-android/login:`, `Hev-android/cache:`)
- Cross-cutting scopes: `Hev-specs:`, `Hev-api:`, `Hev-web:`, `Hev-android:`, `db:`, `config:`, `ci:`.

### 3. File & Component Naming
- **Spec Documents:** Lowercase kebab-case with versioning: `business-logic-v1.0.md`, `git-guidelines.md`.
- **Skills Documents:** Two-digit uppercase with underscore: `NN_TOPIC.md` (e.g. `01_ARCHITECTURE.md`).
- **Backend Services & Controllers:** PascalCase with suffix: `AuthService`, `UserController`, `AuditMiddleware`.
- **Frontend Components:** PascalCase: `UserProfileCard.tsx`, `ReportTable.tsx`.
- **Android ViewModels & Screens:** PascalCase: `LoginViewModel.kt`, `HomeScreen.kt`.

