# Business Logic

> Development of a Web-based Crowdsourced Utility and Connectivity Status Board using React for Local Residents and Students

- Allowed Platforms: Web, Android

## Project Details

- Company/Startup/Team Name: Hev
- Project Code Name: Hev
- Project Short Code: HEV
- Short Description: A community-powered status board where residents and students post and check expiring, zone-level reports on power, water, internet, and mobile signal outages.
- Long Description: Hev is a web-based community platform built with React that lets everyday users share real-time, coarse-location status updates about essential utilities and connectivity in their local area. Instead of relying on slow official advisories, neighbors confirm or mark outages as resolved so anyone can quickly decide where to study, work, commute, or prepare. The platform enforces privacy by design with zone-level location protection, automatic report expiration, strict retention limits, no per-user tracking trails, aggregation thresholds for analytics, and guideline-hit moderation instead of visible reputation scores.

## User Levels

> Note: Modify/rename the list of users based on the actual users that you expect to use the system.

| User Level              | Description |
| ----------------------- | ----------- |
| A. System Administrator | Maintains/overrides system/server configurations, manages database retention jobs, and performs regular backups. |
| B. Administrator        | Manages general platform settings, defines supported zones and utility categories, oversees moderation rules, and generates periodic aggregated analytics and reports. |
| C. Moderator            | Reviews flagged status reports and guideline-hit cases, removes false or abusive posts, and applies temporary posting restrictions when needed. |
| D. Contributor          | Authenticated local resident or student who submits zone-level utility/connectivity reports, confirms ongoing issues, marks issues as resolved, and flags guideline violations. |
| E. Guest                | Users who do not log in, but can view the public status board, filter by zone or utility type, and read active outage summaries. |

## System Requirements

1. The app shall allow the users to authenticate using Google Sign-In integration.
2. The app shall allow contributors to submit a time-limited status report specifying a utility/connectivity category (Power, Water, Internet, Mobile Signal), a coarse zone/barangay, status state (Outage, Degraded, Restored), and an optional brief note.
3. The app shall allow users to browse and filter active, non-expired status reports by zone/barangay, category, and recency.
4. The app shall allow authenticated contributors to confirm an existing report as "Still happening" or mark it as "Resolved" (without offering monetary, credit, or convertible rewards).
5. The app shall automatically expire active reports after a configurable time-to-live (TTL) and enforce retention limits that purge expired personal report metadata.
6. The app shall allow contributors to flag inaccurate or abusive reports so moderators can review and enforce community guidelines via guideline-hit strikes rather than visible user reputation scores.
7. The app shall allow administrators to view aggregated, anonymized outage reliability analytics by zone and category once minimum aggregation thresholds are met.

## Required Solution Layers

1. Security and privacy by design. Data Privacy Act compliance, location protection (zone/barangay-level only, no exact GPS coordinates), retention limits, no per-user trails, aggregation thresholds (minimum sample size before displaying analytics), and explicit consent for any data resale.
2. Community enforcement through private guideline-hit tracking instead of public reputation points, leaderboards, or karma scores.

## MVP Features and Access

> See the User Levels table for reference.

| Feature                                               | Access      |
| ----------------------------------------------------- | ----------- |
| 1. Public Status Board & Zone/Category Filtering      | A,B,C,D,E   |
| 2. Google Sign-In Authentication & Account Profile    | A,B,C,D     |
| 3. Submit, Confirm & Resolve Expiring Outage Reports  | A,B,C,D     |
| 4. Flag Report for Guideline Review                   | A,B,C,D     |
| 5. Moderation Queue & Guideline-Hit Enforcement       | A,B,C       |
| 6. Zone/Category Management & Aggregated Analytics    | A,B         |
| 7. System Config, Retention Purge & Backup Controls   | A           |

## Notes
- No monetary, credit, or convertible rewards are offered for posting or confirming reports.
- Data resale is strictly the least preferred monetization option and always requires explicit opt-in consent.
- Target backend: API service (`Hev-api`) backed by Supabase PostgreSQL, with `Hev-web` (React) as the primary MVP platform.
