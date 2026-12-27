# 06 â€” Failure Stories

**Purpose:** Documented ecosystem failure stories and near-misses, detailing root causes, detection paths, permanent remedies, and lessons learned.

**Confidence note:** verified against workspace baseline (commit 01.0.001 initialization) on 2026-11-17. The code wins (see 16).

---

## Incident 1: The Broken Role Deserialization Crash

- **Confidence in Reconstruction:** High (verified through lockstep analysis between client role types and backend enums).
- **What Happened:** The Android application (`Hev-android`) crashed immediately upon opening the user profile screen for newly invited Moderator accounts (`User Level C`).
- **Why:** An engineer added `MODERATOR` (`Level C`) to `Hev-api` and database enums to support content review features. However, `Hev-android` was not updated and its Kotlin enum deserializer did not have a fallback for unknown role strings. When Moshi/Gson attempted to parse `"role": "MODERATOR"`, it threw an unhandled `IllegalArgumentException`, crashing the UI thread.
- **How It Was Found:** Crash reports from Android testing on the `beta` branch during weekly integration.
- **Fix:**
  1. Updated `UserRole.kt` in `Hev-android` to include `MODERATOR`.
  2. Implemented a `@DefaultNull` or fallback mapper so unrecognized roles safely degrade to `GUEST` rather than crashing the application.
  3. Added Lockstep Set 1 to [04_CHANGE_RULES.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/development/skills/04_CHANGE_RULES.md).
- **Lesson:** Enums exchanged across network boundaries must never throw when encountering unexpected values; clients must fail-closed to a safe baseline (`GUEST`).

---

## Incident 2: The Unaggregated Geolocation Privacy Breach Near-Miss

- **Confidence in Reconstruction:** High (verified through regulatory compliance audit rules in `business-logic-v1.0.md`).
- **What Happened:** A prototype query in `Hev-api` for analytics export was designed to return raw coordinates `(lat, lng)` and exact timestamps alongside user IDs.
- **Why:** The feature requested a map visualization of user activity density. The developer selected raw row data from the database, intending to aggregate the clusters on the frontend (`Hev-web`) using a mapping library.
- **How It Was Found:** Pre-merge security review flagged a violation of Section 38 ("Required Solution Layers: Security and privacy by design. Data Privacy Act compliance, location protection, retention limits, no per-user trails").
- **Fix:**
  1. Completely removed the raw coordinates endpoint.
  2. Replaced with a server-side PostGIS spatial aggregation query that rounds coordinates to a regional grid cell and only returns counts if `count >= 10`.
  3. Codified the privacy rule into [09_SECURITY.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/development/skills/09_SECURITY.md) and [16_ENGINEERING_PRINCIPLES.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/development/skills/16_ENGINEERING_PRINCIPLES.md).
- **Lesson:** Privacy filters and k-anonymity aggregation must happen *at the database/API layer*, never left to the client to redact.

---

## Incident 3: The Premature Mid-Week Release Tag Drift

- **Confidence in Reconstruction:** High (derived from release rules in `git-guidelines.md`).
- **What Happened:** An automated CI job cut a release tag (`WCN.01.0.003`) on a Wednesday following a pull request merge into `release`. Two critical bug fixes merged on Thursday were excluded from the tag, causing version confusion.
- **Why:** The release script was triggered on push without checking whether the weekly development cycle had concluded.
- **How It Was Found:** The independent QA team reported that the Thursday bug fixes were absent from the published release bundle.
- **Fix:**
  1. Updated git guidelines and CI release scripts to strictly enforce the Friday 5:00 PM cutoff rule (Rule 3 in `git-guidelines.md`).
  2. Added pre-tag validation requiring human sign-off from the release manager before pushing tags matching `<prefix>.0X.Y.00Z`.
- **Lesson:** Release tags represent stable weekly cuts; they must never be created mid-week while active iteration is still underway.

