# 09 — Security & Privacy Architecture

**Purpose:** Comprehensive threat modeling, Data Privacy Act compliance constraints, authorization layers, secrets management, and security change controls.

**Confidence note:** verified against workspace baseline (commit 01.0.001 initialization) on 2026-11-17. The code wins (see 16).

---

## Threat Model & High-Risk Vectors

1. **Privilege Escalation:** A Contributor (Level D) or Guest (Level E) tampering with tokens or API payloads to execute Administrative (Level A/B) actions.
2. **PII & Geolocation Exfiltration:** Unauthorized access or leakage of individual user movement trails, violating statutory Data Privacy Act protections.
3. **Broken Object-Level Authorization (BOLA/IDOR):** An authenticated user accessing another user's private data by manipulating UUID parameters (`/users/:id`).
4. **Credential & Secret Leakage:** Storing API keys, Google OAuth secrets, or JWT private keys in public repositories or client-side bundles.

---

## Data Privacy Act (DPA) Compliance Rules

Under Section 38 of `business-logic-v1.0.md`, the platform mandates **Security and privacy by design**:

- **Location Protection:** Raw latitude and longitude coordinates must never be stored permanently alongside identifiable user keys. Coordinates must be generalized or jittered before persistence.
- **No Per-User Trails:** Sequential location history logs for individual users are prohibited.
- **Aggregation Thresholds (k-Anonymity):** Analytical queries must aggregate records across at least $k = 5$ distinct entities. If fewer than 5 records exist for a segment, the API must redact the output or return an aggregation warning.
- **Retention Limits:** Personal data must not be kept indefinitely. Records marked `deleted_at` must be permanently purged after 30 days.
- **Consent Management:** Consent flags for any external processing or resale must be explicitly recorded in `user_consents` and verifiable before data export.

---

## Authentication & Authorization Layers

```
Incoming Request
       │
       ▼
[ Layer 1: Transport Security ]  --> TLS 1.3 only; HSTS enabled
       │
       ▼
[ Layer 2: Rate Limiting ]       --> Prevent brute force & DDoS
       │
       ▼
[ Layer 3: JWT Authentication ]  --> Validate signature, issuer, expiration
       │                             (Fail -> 401 Unauthorized)
       ▼
[ Layer 4: RBAC Gatekeeper ]     --> Verify user_level matches route requirement
       │                             (Fail -> 403 Forbidden)
       ▼
[ Layer 5: Resource Ownership ]  --> Ensure user owns entity or has override (Level A)
       │                             (Fail -> 403 Forbidden)
       ▼
[ Layer 6: Privacy Aggregation ] --> Apply k-anonymity & coordinate jitter
       │
       ▼
Controller & Service Execution
```

---

## Secrets Handling & Environment Isolation

1. **Never Commit Secrets:**
   - `.env`, `.env.local`, and credential JSON files must be listed in `.gitignore` across all repositories.
   - Any secret accidentally committed must be considered compromised immediately and rotated.
2. **No Secrets in Client Bundles:**
   - Web application bundles (`Hev-web`) and Android APKs (`Hev-android`) are publicly decompilable. Never embed server API secrets, database passwords, or private signing keys in client code.
   - Only public Client IDs (such as Google OAuth Web Client ID) are permitted in client configuration.

---

## Injection Surfaces & Defense In Depth

- **SQL Injection:** Prohibit raw SQL string concatenation. Use parameterized queries or ORM query builders exclusively.
- **Cross-Site Scripting (XSS):** Web client must sanitize user-generated markdown or HTML before rendering; API sets `Content-Security-Policy`.
- **Cross-Site Request Forgery (CSRF):** Use `SameSite=Lax` or `Strict` on cookies; authenticate API requests with Bearer tokens in `Authorization` header.

---

## Debug Gates & Accepted Gaps

- **Debug Gates:** Diagnostic endpoints (e.g. `/v1/debug/*`, test seeds) must be strictly gated by `NODE_ENV !== "production"` and inaccessible in public builds.
- **Accepted Gaps:** Public content endpoints (`/v1/content/public`, `/v1/health`) are open to Level E (Guests) without authentication, but are aggressively rate-limited (max 60 req/min per IP).

---

## Security Change Checklist

Before merging any change to `Hev-api`, `Hev-web`, or `Hev-android`:
- [ ] Are all new endpoints protected by authentication and explicit `requireUserLevel` checks?
- [ ] Does the change verify resource ownership (no BOLA/IDOR)?
- [ ] Are all database queries parameterized?
- [ ] Does the change adhere to Data Privacy Act rules (no raw GPS, aggregation threshold enforced)?
- [ ] Are logs free of tokens, credentials, and identifiable PII?
- [ ] Have all secrets been kept out of version control?

