# 13 — Dependencies & Third-Party Libraries

**Purpose:** Ecosystem dependency governance, library selection criteria, known upgrade traps, and deliberate package rejections.

**Confidence note:** verified against workspace baseline (commit 01.0.001 initialization) on 2026-11-17. The code wins (see 16).

---

## Dependency Governance Policy

1. **Minimal Surface Area:** Every dependency added is code we must audit, update, and defend against supply-chain attacks. If a utility can be written cleanly in under 50 lines of native code, do not add a library.
2. **License Compatibility:** Only permissive open-source licenses are permitted (MIT, Apache-2.0, BSD-3-Clause). Strictly prohibit copyleft licenses (GPLv3, AGPL) in application packages.
3. **Lockfile Enforcement:** Always commit lockfiles (`package-lock.json`, `pnpm-lock.yaml`, `gradle.lockfile`). CI builds must use deterministic installs (`npm ci` or `pnpm install --frozen-lockfile`).

---

## Core Ecosystem Dependency Inventory

| Repository | Dependency | Primary Reason | Upgrade Trap / Watchpoint |
|---|---|---|---|
| **Hev-api** | `google-auth-library` | Verifies Google Sign-In ID tokens securely against Google certs. | Major version upgrades frequently change certificate caching APIs. |
| **Hev-api** | `jsonwebtoken` / `jose` | Signs and validates ecosystem access and refresh JWTs. | Watch for algorithm confusion vulnerabilities; enforce explicit `algorithms: ["HS256"]` or `["RS256"]`. |
| **Hev-api** | `zod` | Declarative runtime schema validation for incoming HTTP payloads. | Breaking changes in type inference between minor versions. |
| **Hev-web** | `react` / `vue` | Modern reactive UI framework for the administrative portal. | Avoid experimental hooks or concurrent features without cross-browser testing. |
| **Hev-web** | `tailwindcss` | Predictable, utility-first CSS styling without runtime stylesheet bloat. | v3 to v4 configuration syntax differences. |
| **Hev-android** | `androidx.compose` | Modern declarative UI toolkit for native Android screens. | Must maintain exact Kotlin compiler version compatibility matrix. |
| **Hev-android** | `androidx.room` | SQLite abstraction layer providing compile-time query verification. | Room schema migrations must be explicitly tested with migration test rules. |

---

## Deliberate Rejections

| Rejected Tool / Library | Why It Was Rejected | Preferred Alternative |
|---|---|---|
| **Direct SQLite/SQL drivers in web frontend** | Running raw SQL or connecting to server DB directly from browser client completely bypasses auth. | Use REST API calls to `Hev-api`. |
| **Heavy UI component monoliths (e.g. legacy Material)** | Massive bundle sizes exceeding our 350 KB web budget and difficult customization. | Lightweight Tailwind components or headless UI primitives. |
| **Unvetted Third-Party Analytics SDKs** | Many commercial analytics SDKs harvest device identifiers and location trails secretly. | In-house privacy-compliant telemetry adhering to Data Privacy Act rules. |
| **`moment.js`** | Deprecated, mutable date object architecture with large bundle size. | Native `Intl` API, `date-fns`, or Day.js. |

