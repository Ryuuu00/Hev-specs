# 07 — Database

**Purpose:** Primary key strategy, schema integrity invariants, table maps, deletion policies, migration strategies, and dangerous operations for the Hev ecosystem database.

**Confidence note:** verified against workspace baseline (commit 01.0.001 initialization) on 2026-11-17. The code wins (see 16).

---

## Identity Strategy

- **Format:** UUIDv4 (or ULID).
- **Reasoning:** Auto-incrementing sequential integers (`1, 2, 3`) expose total entity volume to external users, allow enumeration attacks on endpoints (`/users/42`), and complicate future multi-region or sharded replication.
- **Rules:**
  - All public-facing entities (`users`, `reports`, `audit_logs`) must use UUIDv4 primary keys.
  - Foreign keys must strictly match parent ID types.

---

## Deletions & Retention Limits (Data Privacy Act Compliance)

1. **Soft Deletes by Default:**
   - Entities use a `deleted_at TIMESTAMP WITH TIME ZONE NULL` column.
   - Active queries must include `WHERE deleted_at IS NULL`.
2. **Hard Deletion on Retention Expiry:**
   - Under Data Privacy Act compliance, personal data cannot be retained indefinitely.
   - An automated background purge job physically removes records where `deleted_at < NOW() - INTERVAL '30 DAYS'`.
3. **Audit Immutability:**
   - The `audit_logs` table has NO `deleted_at` column and NO `UPDATE` or `DELETE` permissions granted to the application database user. It is append-only.

---

## Canonical Table Map

```
+--------------------+       +----------------------+
|       users        |       |      user_roles      |
+--------------------+       +----------------------+
| id (UUID, PK)      |<----->| id (UUID, PK)        |
| email (VARCHAR, UQ)|       | role_code (VARCHAR)  | # A, B, C, D, E
| name (VARCHAR)     |       | description (TEXT)   |
| google_sub (UQ)    |       +----------------------+
| role_id (FK)       |
| created_at (TZ)    |       +----------------------+
| deleted_at (TZ)    |       |      audit_logs      |
+--------------------+       +----------------------+
          |                  | id (UUID, PK)        |
          |                  | actor_id (UUID, FK)  |
          v                  | action (VARCHAR)     |
+--------------------+       | entity_type (VARCHAR)|
|    user_consents   |       | details (JSONB)      |
+--------------------+       | created_at (TZ)      |
| id (UUID, PK)      |       +----------------------+
| user_id (UUID, FK) |
| consent_type (STR) |
| granted (BOOLEAN)  |
| updated_at (TZ)    |
+--------------------+
```

---

## Migration Strategy

1. **Forward-Only Migrations:**
   - Every migration must have a versioned filename: `YYYYMMDDHHMMSS_description.sql`.
   - Never edit an existing migration that has already run in `beta` or `release`. Add a new migration to make corrections.
2. **Backward-Compatible Rollouts (Expand & Contract):**
   - **Phase 1 (Expand):** Add new column as nullable. Deploy new API version that writes to both old and new columns.
   - **Phase 2 (Migrate):** Backfill historical data from old column to new column.
   - **Phase 3 (Contract):** Update API to read only from new column. Drop old column in a subsequent release.

---

## Dangerous Operations & Invariants

| Dangerous Operation | Consequence | Safe Alternative |
|---|---|---|
| `DROP TABLE` or `DROP COLUMN` | Irreversible loss of production data and immediate API 500 errors if deployed clients still query it. | Soft deprecation across releases; back up snapshot before schema change. |
| `ALTER TABLE ... ADD COLUMN ... NOT NULL` without default | Table lock and failure on existing non-empty tables. | Add as nullable first, backfill default values, then alter column to `NOT NULL`. |
| Running raw queries without `WHERE deleted_at IS NULL` | Exposes soft-deleted data to active users, violating privacy requirements. | Use global ORM scopes or verified repository methods. |
| Cascading delete on `users` | Unintended bulk deletion of related records and historical audits. | Use `ON DELETE RESTRICT` or soft delete. |

---

## Indexing Guidelines

- Always index foreign key columns (`role_id`, `actor_id`).
- Always index `deleted_at` on tables with high volume to keep soft-delete filtering performant.
- Create composite indexes tailored to hot query paths: e.g., `CREATE INDEX idx_users_role_deleted ON users (role_id, deleted_at)`.

