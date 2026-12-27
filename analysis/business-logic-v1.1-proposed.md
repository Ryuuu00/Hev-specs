# Business Logic (v1.1 Proposed)

> Development of a Web-based Crowdsourced Utility and Connectivity Status Board using React for Local Residents and Students

- **Status:** Proposal generated from [business-logic-v1.0.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/analysis/business-logic-v1.0.md) â€” review and select which revisions to merge into `business-logic-v1.1.md`.
- Allowed Platforms: Web, Android *(Primary MVP: Web using React)*

---

## Summary of Identified Gaps in v1.0

1. **No duplicate-report / spam prevention rule:** Without a rule preventing rapid duplicate posts or multiple confirmations per user per incident, a single outage creates noisy duplicates and skewed counts.
2. **No explicit TTL and retention numbers:** "Configurable TTL" and "retention limits" are stated without MVP default values, leaving database cleanup and UI countdown logic ambiguous.
3. **No explicit k-anonymity threshold:** "Minimum aggregation thresholds" lacks a concrete MVP minimum (e.g., `k >= 5` distinct reporters or reports) for analytics visibility.
4. **No explicit guideline-hit escalation lifecycle:** v1.0 mentions guideline-hit strikes but does not define what happens at each strike (e.g., warning â†’ cooldown â†’ suspension) or confirm that strikes remain private to the user/moderators.
5. **No clear privacy/consent workflow for accounts:** Account deletion, consent capture (Privacy Policy / optional anonymized analytics consent), and strict separation of report identity from public display are not listed as explicit MVP requirements.
6. **Platform positioning & revenue clarity missing:** A concise value proposition, non-goals (to avoid over-engineering), and sustainable non-resale revenue direction strengthen product positioning.
7. **Report editing/withdrawal edge case:** Contributors have no way to retract an accidental report posted within a brief window.

---

## Proposed Additions & Revisions

### 1. Product Positioning & MVP Boundaries *(New Subsection)*
- **Value Proposition:** Know whether power, water, internet, or signal is down in your zone in under 10 secondsâ€”powered by neighbors, not slow advisories.
- **Revenue Direction (Non-Predatory):** Core status board stays free. Optional future sustainability prioritizes (1) local service-directory sponsorships (e.g., backup internet hubs, water stations, repair shops), (2) opt-in B2B aggregated reliability summaries, with data resale strictly prohibited without explicit opt-in consent and treated as the least preferred option.
- **Explicit Non-Goals (Out of Scope for MVP):**
  - Exact GPS pin dropping or live user location tracking.
  - Real-time chat/comment threads on reports (keeps moderation simple and prevents toxicity).
  - Push notifications / SMS blasts (defer to post-MVP).
  - Public leaderboards, badges, or convertible reward points.
  - Official utility provider API integrations.

### 2. Concrete Privacy, TTL & Retention Defaults *(Strengthens Req #5 & Solution Layer #1)*
- **Default Report TTL:**
  - `Power` / `Water`: 6 hours (auto-expires if not reconfirmed).
  - `Internet` / `Mobile Signal`: 3 hours.
  - `Restored` updates: 2 hours.
- **Reconfirmation Extension:** Each unique contributor "Still happening" confirmation resets the expiry timer once per cooldown window, capped at a maximum active lifespan of 24 hours.
- **Data Retention Limit:**
  - Expired report content is removed from public feeds immediately upon expiry.
  - Reporter linkage (`user_uuid`) on expired reports is detached/purged after 7 days; only non-identifiable zone/category aggregates remain.
  - Deleted user accounts are soft-deleted immediately and hard-purged after 30 days (matching [07_DATABASE.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/development/skills/07_DATABASE.md)).
- **Aggregation Threshold:** Public and admin analytics tables only display metrics for zone/category buckets containing at least **5 distinct records** (`n >= 5`).
- **No Per-User Trails:** The API never exposes a user's historical submission timeline across zones to other users or public views.

### 3. Anti-Spam & Report Integrity Rules *(New Requirements â€” No Over-Engineering)*
- **One Vote Per User Per Report:** A contributor may confirm or mark a report resolved once per state (prevents count inflation).
- **Rate Limiting:** Limit contributors to a maximum of 3 new reports per hour (prevents spam floods without adding complex ML moderation).
- **Grace-Period Retraction:** Allow a contributor to delete their own accidental report within 10 minutes of posting (if not already flagged).
- **Author Anonymity on Public Feed:** Reports display category, zone, timestamp, expiry countdown, and confirm/resolve countsâ€”never the contributor's real name or email.

### 4. Guideline-Hit Enforcement Policy *(Clarifies Req #6 & Solution Layer #2)*
- Strikes are **strictly private** (visible only to the affected user and Moderators/Admins â€” never displayed as public reputation).
- Simple 3-tier MVP escalation:
  - **Hit 1:** Private warning notice + violating report hidden.
  - **Hit 2:** 24-hour posting cooldown.
  - **Hit 3:** 7-day posting suspension (reviewable by Administrator).
- **Expiry:** Guideline hits decay/reset after 90 days with no new violations.

### 5. Consent & Account Controls *(New Requirement)*
- On first Google Sign-In, require explicit acknowledgment of the **Terms of Use & Privacy Notice** (Data Privacy Act compliance).
- Include a separate, optional **unchecked-by-default** toggle for any future anonymized data-sharing/resale consent.
- Allow authenticated contributors to view their active consent preferences and request account deletion.

### 6. Updated MVP Features and Access Matrix *(Refined)*

| Feature | Access | Notes |
| --- | --- | --- |
| 1. Public Status Board, Zone/Category Filter & Expiry Countdown | A,B,C,D,E | No author PII shown |
| 2. Google Sign-In, Consent Notice & Account Deletion | A,B,C,D | Separate opt-in consent toggle |
| 3. Submit, Confirm, Resolve & 10-Min Retract Report | A,B,C,D | Rate-limited (3/hr); 1 vote/report |
| 4. Flag Report for Guideline Review | A,B,C,D | Private flag reason dropdown |
| 5. Moderation Queue & Private Guideline-Hit Actions | A,B,C | 3-tier escalation; audit logged |
| 6. Zone/Category Config & Aggregated Analytics (`n >= 5`) | A,B | No per-user trails |
| 7. System Config, TTL Rules, Retention Purge & Backups | A | Server-level overrides |

---

## Decision Needed from Your Team

Reply with which sections you want to **keep / modify / drop** before I merge them into `Hev-specs/analysis/business-logic-v1.1.md`:
1. **Keep all 6 proposed revisions?** (Or specify numbers to drop/change, e.g., adjust TTL hours, strike durations, or rate limits.)
