# Business Logic

> Development of a Web-based Crowdsourced Utility and Connectivity Status Board using React for Local Residents and Students

- Version: `v1.1` (integrated from [business-logic-v1.0.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/analysis/business-logic-v1.0.md) and [business-logic-v1.1-proposed.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/analysis/business-logic-v1.1-proposed.md))
- Allowed Platforms: Web, Android *(Primary MVP: Web using React)*

## Project Details

- Company/Startup/Team Name: Lez
- Project Code Name: Hev
- Project Short Code: LZ
- Short Description: A community-powered status board where residents and students post and check expiring, zone-level reports on power, water, internet, and mobile signal outages.
- Long Description: Hev is a web-based community platform built with React that lets everyday users share real-time, coarse-location status updates about essential utilities and connectivity in their local area. Instead of relying on slow official advisories, neighbors confirm or mark outages as resolved so anyone can quickly decide where to study, work, commute, or prepare. The platform enforces privacy by design with zone-level location protection, automatic report expiration, strict retention limits, no per-user tracking trails, aggregation thresholds for analytics, and private guideline-hit moderation instead of visible reputation scores.

## Product Positioning & MVP Boundaries

- **Value Proposition:** Know whether power, water, internet, or mobile signal is down in your zone in under 10 secondsâ€”powered by neighbors, not slow advisories.
- **Revenue Direction (Non-Predatory):** The core status board remains free. Future sustainability prioritizes: (1) local service-directory sponsorships (e.g., backup internet hubs, water stations, repair shops), and (2) opt-in B2B aggregated reliability summaries. Data resale is strictly prohibited without explicit opt-in consent and treated as the least preferred option.
- **Explicit Non-Goals (Out of Scope for MVP):**
  - Exact GPS pin dropping or live user location tracking.
  - Real-time chat or comment threads on reports (reduces moderation burden and toxicity).
  - Push notifications or SMS blasts (deferred to post-MVP).
  - Public leaderboards, badges, karma, or convertible reward points.
  - Official utility or ISP provider API integrations.

## User Levels

| User Level              | Description |
| ----------------------- | ----------- |
| A. System Administrator | Maintains/overrides system/server configurations, manages TTL defaults and retention purge jobs, and performs regular backups. |
| B. Administrator        | Manages general platform settings, defines supported zones and utility categories, oversees moderation rules, reviews escalated suspensions, and generates periodic aggregated analytics and reports. |
| C. Moderator            | Reviews flagged status reports and private guideline-hit cases, removes false or abusive posts, and issues warnings or temporary posting cooldowns. |
| D. Contributor          | Authenticated local resident or student who submits zone-level utility/connectivity reports, confirms ongoing issues, marks issues as resolved, retracts accidental posts within 10 minutes, and flags guideline violations. |
| E. Guest                | Users who do not log in, but can view the public status board, filter by zone or utility category, and read active outage summaries without seeing author PII. |

## System Requirements

1. **Authentication & Consent:** The app shall allow users to authenticate using Google Sign-In, require acknowledgment of the Terms of Use and Privacy Notice on first sign-in, provide a separate unchecked-by-default opt-in toggle for any future anonymized data-sharing consent, and allow users to view consent preferences or request account deletion.
2. **Expiring Zone-Level Reports:** The app shall allow contributors to submit a time-limited status report specifying a utility/connectivity category (`Power`, `Water`, `Internet`, `Mobile Signal`), a coarse zone/barangay (no exact GPS coordinates), a status state (`Outage`, `Degraded`, `Restored`), and an optional brief note. Author names and emails shall never be displayed on the public feed.
3. **Browsing & Filtering:** The app shall allow all users (including Guests) to browse and filter active, non-expired status reports by zone/barangay, category, status state, and recency, showing a live expiry countdown and confirm/resolve counts.
4. **Community Confirmation, Resolution & Retraction:** The app shall allow authenticated contributors to confirm an active report as "Still happening" or mark it as "Resolved" (limited to one vote per user per report per state, with no monetary, credit, or convertible rewards), and allow authors to retract their own accidental report within 10 minutes of posting if not flagged.
5. **Anti-Spam Rate Limiting:** The app shall limit contributors to a maximum of 3 new reports per hour to prevent spam floods without introducing complex ML moderation.
6. **Automatic TTL Expiry & Retention Limits:** The app shall automatically expire active reports using default TTL values (`Power` / `Water`: 6 hours; `Internet` / `Mobile Signal`: 3 hours; `Restored`: 2 hours), allow unique reconfirmations to extend active lifespan up to a 24-hour maximum cap, immediately remove expired reports from public feeds, detach/purge reporter linkage (`user_uuid`) on expired reports after 7 days, and hard-purge soft-deleted user accounts after 30 days.
7. **Flagging & Private Guideline-Hit Enforcement:** The app shall allow contributors to flag inaccurate or abusive reports with a reason for moderator review. Enforcement shall use **strictly private** guideline-hit strikes (never public reputation scores) with a 3-tier escalation: Hit 1 = private warning + report hidden; Hit 2 = 24-hour posting cooldown; Hit 3 = 7-day posting suspension (reviewable by Administrator). Hits decay after 90 days without new violations.
8. **Aggregated Privacy-Safe Analytics:** The app shall allow administrators to view aggregated, anonymized outage reliability analytics by zone and category only when a bucket meets the minimum k-anonymity threshold (`n >= 5` distinct records), with no per-user tracking trails exposed by the API.

## Required Solution Layers

1. **Security and Privacy by Design:** Data Privacy Act compliance, coarse zone/barangay-level location protection (no exact GPS coordinates), explicit TTL and retention limits (7-day reporter unlink, 30-day deleted-account purge), zero per-user activity trails, aggregation thresholds (`n >= 5`), and explicit unchecked-by-default opt-in consent for any data resale.
2. **Community Enforcement:** Private 3-tier guideline-hit tracking with 90-day decay instead of visible reputation points, leaderboards, or karma scores.

## MVP Features and Access

> See the User Levels table for reference.

| Feature | Access | Notes |
| --- | --- | --- |
| 1. Public Status Board, Zone/Category Filter & Expiry Countdown | A,B,C,D,E | No author PII displayed |
| 2. Google Sign-In, Consent Notice & Account Deletion | A,B,C,D | Separate opt-in consent toggle |
| 3. Submit, Confirm, Resolve & 10-Min Retract Report | A,B,C,D | Rate-limited (3/hr); 1 vote/report |
| 4. Flag Report for Guideline Review | A,B,C,D | Private flag reason dropdown |
| 5. Moderation Queue & Private Guideline-Hit Actions | A,B,C | 3-tier escalation; audit logged |
| 6. Zone/Category Config & Aggregated Analytics (`n >= 5`) | A,B | No per-user trails |
| 7. System Config, TTL Rules, Retention Purge & Backups | A | Server-level overrides |

## Notes
- No monetary, credit, or convertible rewards are offered for posting, confirming, or resolving reports.
- Data resale is strictly the least preferred monetization option and always requires explicit opt-in consent.
- Target backend: API service (`Hev-api`) backed by Supabase PostgreSQL, with `Hev-web` (React) as the primary MVP platform.
