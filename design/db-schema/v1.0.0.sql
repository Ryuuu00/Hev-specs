-- =============================================================================
-- Hev Ecosystem — MVP Database Schema (v1.0.0)
-- Target: Supabase PostgreSQL
-- Source of Truth: Hev-specs/business-logic-v1.1.md & db-design-choices.md
--
-- Conventions:
--   * Idempotent: safe to re-run without error.
--   * Server-only `id bigint GENERATED ALWAYS AS IDENTITY` PK (never synced).
--   * Global identity `uuid uuid NOT NULL UNIQUE`.
--   * Relationships use `*_uuid` columns WITHOUT declared REFERENCES (per §3),
--     so out-of-order sync batches and partial client scopes never fail.
--   * Attribution columns: created_by (server-stamped), created_at, updated_at,
--     archived_at (soft delete tombstone).
--   * Privacy by design (RA 10173): coarse zone/barangay only (NO exact GPS),
--     TTL expiry, 7-day reporter unlink, 30-day deleted-account purge,
--     k-anonymity threshold (n >= 5), private guideline-hit enforcement.
--
-- Versioning (see db-design-choices.md §10):
--   * Forward migrations: v1.0.0 -> v1.0.1 -> v1.0.2
--   * Full Supabase snapshots: v1.0.0 -> v1.1.0 -> v1.2.0
-- =============================================================================

BEGIN;

-- -----------------------------------------------------------------------------
-- 0. Closed-vocabulary Enum Types (idempotent)
-- -----------------------------------------------------------------------------
DO $$ BEGIN
  CREATE TYPE public.user_role_code AS ENUM ('A', 'B', 'C', 'D', 'E');
EXCEPTION WHEN duplicate_object THEN NULL;
END $$;

DO $$ BEGIN
  CREATE TYPE public.report_state AS ENUM ('outage', 'degraded', 'restored');
EXCEPTION WHEN duplicate_object THEN NULL;
END $$;

DO $$ BEGIN
  CREATE TYPE public.vote_type AS ENUM ('still_happening', 'resolved');
EXCEPTION WHEN duplicate_object THEN NULL;
END $$;

DO $$ BEGIN
  CREATE TYPE public.flag_reason AS ENUM (
    'inaccurate',
    'duplicate',
    'spam',
    'harassment',
    'pii_exposure',
    'other'
  );
EXCEPTION WHEN duplicate_object THEN NULL;
END $$;

DO $$ BEGIN
  CREATE TYPE public.flag_review_status AS ENUM ('pending', 'upheld', 'dismissed');
EXCEPTION WHEN duplicate_object THEN NULL;
END $$;

DO $$ BEGIN
  CREATE TYPE public.guideline_hit_tier AS ENUM ('warning', 'cooldown_24h', 'suspension_7d');
EXCEPTION WHEN duplicate_object THEN NULL;
END $$;

-- -----------------------------------------------------------------------------
-- 1. Roles (closed vocabulary lookup)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.role (
  id          bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  uuid        uuid NOT NULL UNIQUE,
  code        public.user_role_code NOT NULL UNIQUE,
  name        text NOT NULL,
  description text,
  created_by  uuid,
  created_at  timestamptz NOT NULL DEFAULT now(),
  updated_at  timestamptz NOT NULL DEFAULT now(),
  archived_at timestamptz,
  CONSTRAINT role_pkey PRIMARY KEY (id)
);

-- Seed canonical roles A–E (idempotent)
INSERT INTO public.role (uuid, code, name, description)
VALUES
  ('00000000-0000-4000-8000-000000000001', 'A', 'System Administrator', 'Maintains/overrides system configs, TTL rules, retention jobs, and backups.'),
  ('00000000-0000-4000-8000-000000000002', 'B', 'Administrator', 'Manages settings, zones, categories, moderation rules, and aggregated analytics.'),
  ('00000000-0000-4000-8000-000000000003', 'C', 'Moderator', 'Reviews flagged reports and enforces private guideline-hit actions.'),
  ('00000000-0000-4000-8000-000000000004', 'D', 'Contributor', 'Submits, confirms, resolves, retracts, and flags zone-level reports.'),
  ('00000000-0000-4000-8000-000000000005', 'E', 'Guest', 'Unauthenticated viewer of the public status board.')
ON CONFLICT (code) DO NOTHING;

-- -----------------------------------------------------------------------------
-- 2. Accounts (identity separated from consent/credentials per §7)
--    Soft-deleted accounts are hard-purged after 30 days by retention job.
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.account (
  id           bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  uuid         uuid NOT NULL UNIQUE,
  google_sub   text NOT NULL,
  email        text NOT NULL,
  display_name text,
  role_code    public.user_role_code NOT NULL DEFAULT 'D',
  created_by   uuid,
  created_at   timestamptz NOT NULL DEFAULT now(),
  updated_at   timestamptz NOT NULL DEFAULT now(),
  archived_at  timestamptz,
  CONSTRAINT account_pkey PRIMARY KEY (id)
);

CREATE UNIQUE INDEX IF NOT EXISTS idx_account_google_sub_live
  ON public.account (google_sub) WHERE archived_at IS NULL;
CREATE UNIQUE INDEX IF NOT EXISTS idx_account_email_live
  ON public.account (lower(email)) WHERE archived_at IS NULL;
CREATE INDEX IF NOT EXISTS idx_account_role_live
  ON public.account (role_code) WHERE archived_at IS NULL;
CREATE INDEX IF NOT EXISTS idx_account_archived_at
  ON public.account (archived_at) WHERE archived_at IS NOT NULL;

-- -----------------------------------------------------------------------------
-- 3. User Consents (Data Privacy Act compliance — separate from account)
--    data_sharing_opt_in defaults to FALSE (unchecked by default).
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.user_consent (
  id                     bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  uuid                   uuid NOT NULL UNIQUE,
  account_uuid           uuid NOT NULL,
  consent_type           text NOT NULL,   -- e.g. 'terms_privacy', 'data_sharing_opt_in'
  policy_version         text NOT NULL,   -- e.g. 'v1.0'
  granted                boolean NOT NULL DEFAULT false,
  granted_at             timestamptz,
  revoked_at             timestamptz,
  created_by             uuid,
  created_at             timestamptz NOT NULL DEFAULT now(),
  updated_at             timestamptz NOT NULL DEFAULT now(),
  archived_at            timestamptz,
  CONSTRAINT user_consent_pkey PRIMARY KEY (id)
);

CREATE UNIQUE INDEX IF NOT EXISTS idx_user_consent_live
  ON public.user_consent (account_uuid, consent_type) WHERE archived_at IS NULL;
CREATE INDEX IF NOT EXISTS idx_user_consent_account
  ON public.user_consent (account_uuid);

-- -----------------------------------------------------------------------------
-- 4. Zones (coarse barangay / campus / area — NO exact GPS coordinates)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.zone (
  id          bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  uuid        uuid NOT NULL UNIQUE,
  slug        text NOT NULL,
  name        text NOT NULL,
  region_name text,
  rank        integer NOT NULL DEFAULT 0,
  is_active   boolean NOT NULL DEFAULT true,
  created_by  uuid,
  created_at  timestamptz NOT NULL DEFAULT now(),
  updated_at  timestamptz NOT NULL DEFAULT now(),
  archived_at timestamptz,
  CONSTRAINT zone_pkey PRIMARY KEY (id)
);

CREATE UNIQUE INDEX IF NOT EXISTS idx_zone_slug_live
  ON public.zone (slug) WHERE archived_at IS NULL;

-- -----------------------------------------------------------------------------
-- 5. Categories (utility / connectivity types)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.category (
  id              bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  uuid            uuid NOT NULL UNIQUE,
  slug            text NOT NULL,
  name            text NOT NULL,
  default_ttl_sec integer NOT NULL DEFAULT 21600, -- 6h default
  rank            integer NOT NULL DEFAULT 0,
  is_active       boolean NOT NULL DEFAULT true,
  created_by      uuid,
  created_at      timestamptz NOT NULL DEFAULT now(),
  updated_at      timestamptz NOT NULL DEFAULT now(),
  archived_at     timestamptz,
  CONSTRAINT category_pkey PRIMARY KEY (id)
);

CREATE UNIQUE INDEX IF NOT EXISTS idx_category_slug_live
  ON public.category (slug) WHERE archived_at IS NULL;

-- Seed MVP categories (idempotent)
INSERT INTO public.category (uuid, slug, name, default_ttl_sec, rank)
VALUES
  ('00000000-0000-4000-8000-000000000101', 'power',         'Power',         21600, 1), -- 6h
  ('00000000-0000-4000-8000-000000000102', 'water',         'Water',         21600, 2), -- 6h
  ('00000000-0000-4000-8000-000000000103', 'internet',      'Internet',      10800, 3), -- 3h
  ('00000000-0000-4000-8000-000000000104', 'mobile_signal', 'Mobile Signal', 10800, 4)  -- 3h
ON CONFLICT (uuid) DO NOTHING;

-- -----------------------------------------------------------------------------
-- 6. Status Reports (expiring, zone-level, anonymized on public feeds)
--    created_by is stamped by server and nulled out 7 days after expiry.
--    Never stores exact latitude/longitude coordinates.
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.status_report (
  id                   bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  uuid                 uuid NOT NULL UNIQUE,
  zone_uuid            uuid NOT NULL,
  category_uuid        uuid NOT NULL,
  state                public.report_state NOT NULL DEFAULT 'outage',
  note                 text CHECK (char_length(note) <= 280),
  expires_at           timestamptz NOT NULL,
  max_expires_at       timestamptz NOT NULL,    -- capped at created_at + 24h
  confirm_count        integer NOT NULL DEFAULT 0, -- stored aggregate (§8)
  resolve_count        integer NOT NULL DEFAULT 0, -- stored aggregate (§8)
  is_hidden            boolean NOT NULL DEFAULT false,
  retracted_at         timestamptz,             -- author 10-min self-retraction
  reporter_unlinked_at timestamptz,             -- set when created_by purged after 7d
  created_by           uuid,                    -- server-stamped; nullable for 7d unlink
  created_at           timestamptz NOT NULL DEFAULT now(),
  updated_at           timestamptz NOT NULL DEFAULT now(),
  archived_at          timestamptz,
  CONSTRAINT status_report_pkey PRIMARY KEY (id)
);

CREATE INDEX IF NOT EXISTS idx_status_report_zone_cat_active
  ON public.status_report (zone_uuid, category_uuid, expires_at DESC)
  WHERE archived_at IS NULL AND is_hidden = false AND retracted_at IS NULL;
CREATE INDEX IF NOT EXISTS idx_status_report_expires
  ON public.status_report (expires_at) WHERE archived_at IS NULL;
CREATE INDEX IF NOT EXISTS idx_status_report_unlink_due
  ON public.status_report (expires_at)
  WHERE created_by IS NOT NULL AND reporter_unlinked_at IS NULL;
CREATE INDEX IF NOT EXISTS idx_status_report_rate_limit
  ON public.status_report (created_by, created_at DESC)
  WHERE created_by IS NOT NULL;

-- -----------------------------------------------------------------------------
-- 7. Report Votes (1 vote per user per report per state)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.report_vote (
  id          bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  uuid        uuid NOT NULL UNIQUE,
  report_uuid uuid NOT NULL,
  vote        public.vote_type NOT NULL,
  created_by  uuid,                    -- server-stamped voter account uuid
  created_at  timestamptz NOT NULL DEFAULT now(),
  updated_at  timestamptz NOT NULL DEFAULT now(),
  archived_at timestamptz,
  CONSTRAINT report_vote_pkey PRIMARY KEY (id)
);

CREATE UNIQUE INDEX IF NOT EXISTS idx_report_vote_live
  ON public.report_vote (report_uuid, created_by, vote)
  WHERE archived_at IS NULL AND created_by IS NOT NULL;
CREATE INDEX IF NOT EXISTS idx_report_vote_report
  ON public.report_vote (report_uuid);

-- -----------------------------------------------------------------------------
-- 8. Report Flags (guideline review queue)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.report_flag (
  id            bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  uuid          uuid NOT NULL UNIQUE,
  report_uuid   uuid NOT NULL,
  reason        public.flag_reason NOT NULL,
  details       text CHECK (char_length(details) <= 500),
  review_status public.flag_review_status NOT NULL DEFAULT 'pending',
  reviewed_by   uuid,                  -- server-stamped moderator/admin uuid (§4)
  reviewed_at   timestamptz,
  created_by    uuid,                  -- server-stamped reporter uuid
  created_at    timestamptz NOT NULL DEFAULT now(),
  updated_at    timestamptz NOT NULL DEFAULT now(),
  archived_at   timestamptz,
  CONSTRAINT report_flag_pkey PRIMARY KEY (id)
);

CREATE UNIQUE INDEX IF NOT EXISTS idx_report_flag_live
  ON public.report_flag (report_uuid, created_by)
  WHERE archived_at IS NULL AND created_by IS NOT NULL;
CREATE INDEX IF NOT EXISTS idx_report_flag_queue
  ON public.report_flag (review_status, created_at ASC)
  WHERE archived_at IS NULL;

-- -----------------------------------------------------------------------------
-- 9. Guideline Hits (strictly private 3-tier enforcement; never public score)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.guideline_hit (
  id           bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  uuid         uuid NOT NULL UNIQUE,
  account_uuid uuid NOT NULL,
  report_uuid  uuid,
  flag_uuid    uuid,
  tier         public.guideline_hit_tier NOT NULL,
  notes        text,
  issued_by    uuid NOT NULL,          -- server-stamped moderator/admin uuid (§4)
  expires_at   timestamptz,            -- cooldown/suspension end
  decays_at    timestamptz NOT NULL,   -- default: now() + 90 days
  created_by   uuid,
  created_at   timestamptz NOT NULL DEFAULT now(),
  updated_at   timestamptz NOT NULL DEFAULT now(),
  archived_at  timestamptz,
  CONSTRAINT guideline_hit_pkey PRIMARY KEY (id)
);

CREATE INDEX IF NOT EXISTS idx_guideline_hit_account_active
  ON public.guideline_hit (account_uuid, decays_at DESC)
  WHERE archived_at IS NULL;

-- -----------------------------------------------------------------------------
-- 10. Settings (rows, not columns — per §7)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.setting (
  id          bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  uuid        uuid NOT NULL UNIQUE,
  feature     text NOT NULL,
  name        text NOT NULL,
  value       text NOT NULL,
  description text,
  created_by  uuid,
  created_at  timestamptz NOT NULL DEFAULT now(),
  updated_at  timestamptz NOT NULL DEFAULT now(),
  archived_at timestamptz,
  CONSTRAINT setting_pkey PRIMARY KEY (id)
);

CREATE UNIQUE INDEX IF NOT EXISTS idx_setting_live
  ON public.setting (feature, name) WHERE archived_at IS NULL;

-- Seed MVP settings (idempotent)
INSERT INTO public.setting (uuid, feature, name, value, description)
VALUES
  ('00000000-0000-4000-8000-000000000201', 'ttl',        'restored_ttl_sec',         '7200',  'Default TTL (2h) for restored status reports.'),
  ('00000000-0000-4000-8000-000000000202', 'ttl',        'max_active_lifespan_sec',  '86400', 'Maximum active report lifespan cap (24h) even with reconfirmations.'),
  ('00000000-0000-4000-8000-000000000203', 'retention',  'reporter_unlink_days',     '7',     'Days after expiry before created_by is nulled on status_report.'),
  ('00000000-0000-4000-8000-000000000204', 'retention',  'account_purge_days',       '30',    'Days after soft-delete before account is hard-purged.'),
  ('00000000-0000-4000-8000-000000000205', 'privacy',    'min_aggregation_k',        '5',     'Minimum distinct records required before showing analytics bucket.'),
  ('00000000-0000-4000-8000-000000000206', 'rate_limit', 'max_reports_per_hour',     '3',     'Max new reports allowed per contributor per hour.'),
  ('00000000-0000-4000-8000-000000000207', 'report',     'retract_grace_sec',        '600',   'Seconds (10 min) an author may retract an unflagged report.'),
  ('00000000-0000-4000-8000-000000000208', 'moderation', 'guideline_hit_decay_days', '90',    'Days before a private guideline hit decays.')
ON CONFLICT (uuid) DO NOTHING;

-- -----------------------------------------------------------------------------
-- 11. Audit Log (append-only, immutable — NO archived_at column)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.audit_log (
  id          bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  uuid        uuid NOT NULL UNIQUE,
  actor_uuid  uuid,                    -- server-stamped actor account uuid
  action      text NOT NULL,           -- e.g. 'flag.upheld', 'setting.updated'
  entity_type text NOT NULL,
  entity_uuid uuid,
  details     jsonb,                   -- MUST NOT contain PII, tokens, or raw GPS
  created_at  timestamptz NOT NULL DEFAULT now(),
  CONSTRAINT audit_log_pkey PRIMARY KEY (id)
);

CREATE INDEX IF NOT EXISTS idx_audit_log_entity
  ON public.audit_log (entity_type, entity_uuid, created_at DESC);
CREATE INDEX IF NOT EXISTS idx_audit_log_actor
  ON public.audit_log (actor_uuid, created_at DESC);

-- -----------------------------------------------------------------------------
-- 12. Privacy-Safe Aggregated Analytics View (k-anonymity: n >= 5)
--     Exposes NO author identities, NO per-user trails, NO individual notes.
-- -----------------------------------------------------------------------------
CREATE OR REPLACE VIEW public.v_zone_category_analytics AS
SELECT
  sr.zone_uuid,
  z.name AS zone_name,
  sr.category_uuid,
  c.name AS category_name,
  sr.state,
  COUNT(*) AS report_count,
  MIN(sr.created_at) AS earliest_report_at,
  MAX(sr.created_at) AS latest_report_at
FROM public.status_report sr
JOIN public.zone z     ON z.uuid = sr.zone_uuid     AND z.archived_at IS NULL
JOIN public.category c ON c.uuid = sr.category_uuid AND c.archived_at IS NULL
WHERE sr.archived_at IS NULL
  AND sr.is_hidden = false
  AND sr.retracted_at IS NULL
GROUP BY sr.zone_uuid, z.name, sr.category_uuid, c.name, sr.state
HAVING COUNT(*) >= 5;

-- -----------------------------------------------------------------------------
-- 13. Enable Row Level Security (Supabase best practice: deny by default;
--     Hev-api service role enforces RBAC for Levels A–E).
-- -----------------------------------------------------------------------------
ALTER TABLE public.role          ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.account       ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.user_consent  ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.zone          ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.category      ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.status_report ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.report_vote   ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.report_flag   ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.guideline_hit ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.setting       ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.audit_log     ENABLE ROW LEVEL SECURITY;

COMMIT;

-- =============================================================================
-- Retention Job Reference (run daily via Supabase pg_cron or Hev-api worker):
--
-- 1. Unlink reporter identity 7 days after report expiry:
--    UPDATE public.status_report
--    SET created_by = NULL, reporter_unlinked_at = now(), updated_at = now()
--    WHERE created_by IS NOT NULL
--      AND reporter_unlinked_at IS NULL
--      AND expires_at < now() - INTERVAL '7 days';
--
-- 2. Hard-purge soft-deleted accounts after 30 days:
--    DELETE FROM public.user_consent
--    WHERE account_uuid IN (
--      SELECT uuid FROM public.account WHERE archived_at < now() - INTERVAL '30 days'
--    );
--    DELETE FROM public.account
--    WHERE archived_at < now() - INTERVAL '30 days';
-- =============================================================================
