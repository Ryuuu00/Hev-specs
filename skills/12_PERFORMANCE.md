# 12 — Performance & Capacity Limits

**Purpose:** Latency limits, hot path optimizations, deliberate inefficiencies preserved for security/privacy, and profiling procedures.

**Confidence note:** verified against workspace baseline (commit 01.0.001 initialization) on 2026-11-17. The code wins (see 16).

---

## Hard Operational Limits

| Dimension | Hard Limit | Enforcement Point | Action on Breach |
|---|---|---|---|
| **API Response Latency (P95)** | $\le 200\text{ ms}$ | `Hev-api` HTTP middleware | Alert via telemetry; optimize query or add Redis cache |
| **Max Request Payload Size** | $5\text{ MB}$ | Express/Fastify/Koa body parser | Terminate with HTTP 413 Payload Too Large |
| **Database Connection Pool** | Max 50 connections | DB pool configuration | Queue requests; reject with 503 if pool exhausted |
| **Client Bundle Size (Web)** | $\le 350\text{ KB}$ (initial gzipped) | Webpack/Vite build limit | Fail CI build if exceeded; enforce code splitting |
| **Android Startup Time (Cold)** | $\le 1.5\text{ seconds}$ | App startup benchmark | Profile Application class and dependency injection tree |

---

## Hot Paths

1. **Authentication Token Verification:**
   - Every incoming authenticated request executes JWT signature and claims checking.
   - *Optimization:* Cache public signing keys and decoded sessions in-memory with short TTLs rather than querying database on every request.
2. **Public Content Retrieval:**
   - Guest (Level E) endpoints receive the majority of unauthenticated traffic.
   - *Optimization:* Cache public listings via HTTP `Cache-Control` and CDN reverse proxies.

---

## Deliberate Inefficiencies (LEAVE ALONE)

Do not "optimize" these patterns without architectural review. They are deliberate:

1. **Password & Token Cryptographic Hashing:**
   - Argon2id or bcrypt computation is intentionally slow and CPU-intensive to resist brute-force cracking. Do NOT reduce work factors/cost parameters to make login faster.
2. **Privacy Aggregation & Spatial Jittering:**
   - Re-running spatial clustering queries and clamping small batches to a minimum threshold takes more compute than returning raw rows. This is mandatory under Data Privacy Act rules.
3. **Database Audit Log Insertion on Every Admin Action:**
   - Writing an append-only row to `audit_logs` adds database roundtrip latency. It cannot be made asynchronous or dropped; audit trails must commit in the same transaction as state changes.

---

## Expensive Operations & Mitigation

- **Batch Data Export / Reports:** Generating administrative analytics across large date ranges consumes significant DB memory.
  - *Mitigation:* Offload report generation to background workers and stream results or deliver asynchronously via downloadable URLs.
- **Database Full-Table Scans:**
  - *Mitigation:* Require `EXPLAIN ANALYZE` review on all new queries touching tables with $> 10,000$ projected rows.

---

## Profiling Techniques

```powershell
# 1. Inspect slow database queries
# Enable log_min_duration_statement = 200 in postgresql.conf

# 2. Profile Web bundle composition
# In Hev-web:
# npx vite-bundle-visualizer or npm run build -- --analyze

# 3. Profile Android memory and CPU traces
# Use Android Studio Profiler connected to running emulator/device
```

