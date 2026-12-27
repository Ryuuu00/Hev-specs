# 08 â€” API Design & Routes

**Purpose:** API response envelopes, canonical endpoint inventory, route authorization matrix, versioning policies, and endpoint authoring workflows for `Hev-api`.

**Confidence note:** verified against workspace baseline (commit 01.0.001 initialization) on 2026-11-17. The code wins (see 16).

---

## Response Envelope Standard

Every HTTP response from `Hev-api` must adhere to the standard envelope format:

### Success Response (`200 OK`, `201 Created`)
```json
{
  "status": "success",
  "data": { ... },
  "meta": {
    "page": 1,
    "limit": 20,
    "total": 142
  }
}
```

### Error Response (`400`, `401`, `403`, `404`, `422`, `500`)
```json
{
  "status": "error",
  "error": {
    "code": "ERR_FORBIDDEN_LEVEL",
    "message": "User level insufficient for this action.",
    "details": null
  }
}
```

- **Invariant:** Clients must inspect the top-level `"status"` field or HTTP status code. Never return raw arrays or plain strings at root level.

---

## Canonical Route Inventory & Authorization Matrix

All endpoints are prefixed with `/v1`. User levels correspond to `business-logic-v1.0.md`:
- `Level A`: System Administrator
- `Level B`: Administrator
- `Level C`: Moderator
- `Level D`: Contributor
- `Level E`: Guest (Unauthenticated / Public)

| Method | Endpoint | Allowed User Levels | Description |
|---|---|---|---|
| `GET` | `/v1/health` | A, B, C, D, E | Health check & service ping |
| `POST` | `/v1/auth/google` | A, B, C, D, E | Exchange Google OAuth ID token for JWT |
| `POST` | `/v1/auth/refresh` | A, B, C, D | Refresh expired access token |
| `GET` | `/v1/users/me` | A, B, C, D | Get current authenticated user profile |
| `GET` | `/v1/content/public` | A, B, C, D, E | View public guest content |
| `POST` | `/v1/content` | A, B, C, D | Create content contribution |
| `GET` | `/v1/moderation/queue`| A, B, C | Inspect pending flagged items |
| `POST` | `/v1/moderation/review`| A, B, C | Approve or reject flagged submissions |
| `GET` | `/v1/admin/analytics` | A, B | Aggregated privacy-compliant system reports |
| `GET` | `/v1/admin/settings` | A, B | Retrieve system configuration |
| `PUT` | `/v1/admin/settings` | A | Override system/server configuration |
| `POST` | `/v1/admin/backup` | A | Trigger manual database/system backup |

---

## How to Add a New Endpoint

Follow these steps in strict sequence to avoid contract drift:

1. **Spec First:** Document the path, query parameters, request schema, response schema, and allowed User Levels in `Hev-specs`.
2. **Define Validation Schema:** Create the input validator (e.g. Zod or Joi schema) in `Hev-api/src/schemas/`.
3. **Implement Controller & Service:**
   - Write unit tests for service business logic.
   - Attach controller method with input validation middleware.
4. **Attach Auth & RBAC Middleware:**
   ```typescript
   router.post(
     "/admin/backup",
     authenticateJwt,
     requireUserLevel(["A"]), // Level A only
     validate(backupSchema),
     adminController.triggerBackup
   );
   ```
5. **Update Client DTOs:** Update corresponding service calls and interfaces in `Hev-web` and `Hev-android` (see [04_CHANGE_RULES.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/development/skills/04_CHANGE_RULES.md) Lockstep 2).

---

## API Versioning Strategy

- **URL Path Versioning:** `/v1/...` is embedded in the URL.
- **Breaking Changes:** Increment major version in URL path (`/v2/...`). Existing `/v1` endpoints must remain functional throughout a formal deprecation period before removal.
- Commits introducing breaking changes must include `!` and `BREAKING CHANGE:` header per `git-guidelines.md`.

---

## Common API Mistakes

1. **Omitting the Response Envelope:** Returning bare objects (`res.json(user)`) breaks client deserializers expecting `{ status, data }`.
2. **Missing Level Check on Sensitive Actions:** Relying only on `authenticateJwt` without checking `requireUserLevel` allows any logged-in user (even Contributor Level D) to perform administrative actions.
3. **Hardcoding HTTP 200 on Errors:** Returning `{ "status": "error" }` with HTTP 200 confuses HTTP clients, caching layers, and monitoring agents. Always send appropriate HTTP 4xx/5xx status codes.

