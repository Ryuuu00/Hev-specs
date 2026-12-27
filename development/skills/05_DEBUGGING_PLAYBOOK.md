# 05 — Debugging Playbook

**Purpose:** Rapid triage runbook, log locations, symptom-to-cause diagnostic matrices, and essential shell commands for debugging the Hev ecosystem.

**Confidence note:** verified against workspace baseline (commit 01.0.001 initialization) on 2026-11-17. The code wins (see 16).

---

## Log Locations

| Component | Log Mechanism / Location | How to Access |
|---|---|---|
| **Hev-api** (Server) | Standard output / `Hev-api/logs/app.log` | Local: Terminal stdout or `Get-Content Hev-api/logs/app.log -Tail 100 -Wait` |
| **Hev-web** (Browser) | Browser DevTools Console & Network Tab | Press `F12` in Chrome/Firefox → Console for JS runtime errors; Network for API request/response payloads |
| **Hev-android** (Mobile) | Android Logcat (`com.hev.app`) | Run `adb logcat -s HevApp:V AndroidRuntime:E` |
| **Database** (PostgreSQL/MySQL) | DB engine log / query logging | Docker container logs or server log directory |

---

## Symptoms & Triage Matrix

### 1. `ERR_FORBIDDEN_LEVEL: Insufficient privileges for this resource`
- **What happened:** A user was authenticated, but the RBAC middleware blocked access to an endpoint.
- **Causes by frequency:**
  1. *Common (70%):* The user account has Level E (Guest) or Level D (Contributor) access attempting to reach an Administrator-only (`Level A` or `Level B`) route.
  2. *Frequent (25%):* The user's role was recently updated in the database, but their active JWT token still contains the old role claim.
  3. *Rare (5%):* Route definition in `Hev-api` was misconfigured with the wrong permission gate.
- **Diagnostic Shortcut:**
  Decode the JWT payload (e.g. via `jwt.io` or local CLI) and inspect the `level` field. If it does not match the database `users.user_level`, have the user re-authenticate or refresh their token.

---

### 2. `ERR_INVALID_TOKEN: Token signature verification failed`
- **What happened:** The API rejected an incoming Bearer token.
- **Causes by frequency:**
  1. *Common (65%):* `JWT_SECRET` environment variable in `Hev-api` differs between local server restarts or does not match token signer.
  2. *Frequent (30%):* Token has expired (`TokenExpiredError`) and client failed to call the refresh endpoint.
  3. *Rare (5%):* Client sent malformed header (e.g. missing `Bearer ` prefix).
- **Diagnostic Shortcut:**
  Check server timestamp and compare `exp` claim against current epoch:
  `[DateTimeOffset]::UtcNow.ToUnixTimeSeconds()`.

---

### 3. `ERR_CORS_BLOCKED: Cross-Origin Request Blocked`
- **What happened:** The browser blocked `Hev-web` from contacting `Hev-api`.
- **Causes by frequency:**
  1. *Common (80%):* The web dev server origin (e.g. `http://localhost:5173` or `http://localhost:3000`) is missing from `ALLOWED_ORIGINS` in `Hev-api/.env`.
  2. *Frequent (15%):* Preflight `OPTIONS` request threw an unhandled server 500 error before CORS headers could be written.
  3. *Rare (5%):* Missing headers in `Access-Control-Allow-Headers` (such as custom auth headers).
- **Diagnostic Shortcut:**
  Inspect the preflight `OPTIONS` response code in the Browser Network tab. If it is 500, check `Hev-api` terminal logs for an unhandled exception.

---

### 4. `ERR_PRIVACY_THRESHOLD: Aggregation threshold not met`
- **What happened:** A reporting or analytics endpoint returned 422 or empty dataset.
- **Causes by frequency:**
  1. *Common (90%):* Test or staging database has fewer than 5 matching records for the queried dimension. The system enforces Data Privacy Act k-anonymity rules.
  2. *Rare (10%):* Query filters are overly restrictive, resulting in zero records.
- **Diagnostic Shortcut:**
  Seed the test database with at least 10 sample records for that user segment before querying analytics endpoints.

---

### 5. `ERR_NETWORK_DISCONNECTED: Failed to connect to server` (Android)
- **What happened:** `Hev-android` emulator or device fails to communicate with `Hev-api`.
- **Causes by frequency:**
  1. *Common (85%):* In Android emulator, attempting to connect to `http://localhost:port` instead of `http://10.0.2.2:port`.
  2. *Frequent (10%):* Cleartext traffic blocked by Android 9+ default policy; missing `android:usesCleartextTraffic="true"` for local HTTP testing.
  3. *Rare (5%):* `Hev-api` is bound to `127.0.0.1` instead of `0.0.0.0`.
- **Diagnostic Shortcut:**
  Verify backend is bound to `0.0.0.0` and Android emulator uses `10.0.2.2`.

---

## Useful Diagnostic Commands

```powershell
# 1. Test Hev-api health endpoint directly
curl.exe -i http://localhost:8000/v1/health

# 2. Inspect git branch status across all sub-repositories
Get-ChildItem -Directory Hev-* | ForEach-Object { 
    Write-Host "=== $($_.Name) ===" -ForegroundColor Cyan
    git -C $_.FullName status -s 
}

# 3. Check for unauthorized AI author commits
Get-ChildItem -Directory Hev-* | ForEach-Object {
    git -C $_.FullName log --grep="Co-authored-by" --oneline
}

# 4. View active Android logcat errors
adb logcat *:E | Select-String "Hev"
```

