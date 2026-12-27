# Pitch Deck Content — Hev

> **Title:** Development of a Web-based Crowdsourced Utility and Connectivity Status Board using React for Local Residents and Students  
> **Company / Team:** Lez (`LZ`)  
> **Source Policy:** Strictly grounded in approved artifacts in `Hev-specs/`. Missing evidence is flagged explicitly rather than invented.

---

## Design & Typography Recommendations

- **Primary Font (Sans-Serif):** **Inter** *(fallback: Arial / Segoe UI)* — crisp legibility for large status callouts, headings, and UI mockups.
- **Secondary Font (Sans / Serif):** **DM Sans** *(or Source Serif 4 for quote/citation accents)*.
- **Sizing Guide (per LE3 baseline):**
  - Slide Title: **32–40 pt, Bold**
  - Tagline: **18–24 pt**
  - Section Headings: **24–32 pt**
  - Body / Key Points: **18–24 pt (minimum 18 pt)**
  - Footnotes / Source Citations: **10–12 pt**
- **Visual Direction:** Use high-contrast cards, icons (`Power`, `Water`, `Internet`, `Mobile Signal`), coarse barangay/zone map graphics, and UI mockups instead of paragraphs.

---

## Slide 1 — Project Name, Tagline, and Team Contact

- **Title (36 pt bold):** **Hev**
- **Tagline (22 pt):** *Know if power, water, internet, or signal is down in your zone — in under 10 seconds.*
- **Subtitle (18 pt):** Community-powered status board by **Lez**
- **Visual:** Clean hero mockup placeholder showing the zone-filtered status board with 4 icon pills (`Power`, `Water`, `Internet`, `Mobile Signal`). *(Replace with actual React app screenshot before presenting.)*
- **Contact:** `[Insert official team email address — flagged missing in approved artifacts]` · GitHub: `github.com/Ryuuu00/Hev-specs`
- **Supporting Artifacts:** `analysis/business-logic-v1.1.md`

---

## Slide 2 — Problem

- **Heading (28 pt):** Slow advisories leave communities in the dark.
- **Key Points (20 pt, max 4):**
  - **\$82B/yr** lost in sales & **\$64B/yr** spent on backup power across developing countries *(World Bank, 2019)*.
  - Extreme weather drives **compounding power, water & telecom outages** *(IPCC, 2022; ADB, 2025)*.
  - Typhoon Odette showed prolonged internet blackouts **disrupt daily coordination & resilience** *(Suson et al., 2023)*.
  - Students & residents rely on scattered social posts while lacking **privacy-safe, time-limited local status**.
- **Visual:** 3-stat callout strip (`\$82B`, `\$64B`, `4 utilities`) + storm/outage timeline graphic.
- **Supporting Artifacts:** `planning/sense-making.md` (Economic, Environmental, Social findings).

---

## Slide 3 — Solution

- **Heading (28 pt):** Expiring, zone-level reports — powered by neighbors.
- **Core MVP Features (20 pt, icon grid):**
  - **Instant Public Board:** Filter `Power`, `Water`, `Internet`, `Mobile Signal` by zone & recency *(no login needed)*.
  - **Expiring Reports:** Auto-TTL (`6h` power/water · `3h` internet/signal · `2h` restored · `24h` max cap).
  - **Confirm & Resolve:** 1 vote per user per state — zero cash or credit bait.
  - **Privacy by Design:** Coarse zones only (no GPS), 7-day reporter unlink, 30-day account purge, `n >= 5` analytics threshold.
  - **Private Moderation:** 3-tier guideline hits (90-day decay), never public karma scores.
- **Visual:** Flow diagram (`Submit → Confirm/Resolve → Auto-Expire → Purge`). *(Add UI mockups manually.)*
- **Supporting Artifacts:** `analysis/business-logic-v1.1.md`, `analysis/business-requirements.md`, `analysis/use-case-model.md`, `design/db-schema/v1.0.0.sql`.

---

## Slide 4 — Market Opportunity

- **Heading (28 pt):** Built for everyday local residents and students.
- **Target Segment:** Local residents, students, and daily commuters experiencing recurring utility & connectivity interruptions in Philippine towns and campus communities.
- **Evidence-Backed Drivers (20 pt):**
  - Philippine broadband reliability remains constrained by weak competition and underinvestment *(World Bank, 2024)*.
  - Climate shocks continue to threaten local power and water systems *(World Bank CCDR, 2022)*.
  - **FLAGGED MISSING EVIDENCE:** *Exact SOM/SAM/TAM headcount, target municipality population, and validated active-user survey figures are not yet documented in `Hev-specs/`. Supply verified PSA/campus figures before pitching.*
- **Supporting Artifacts:** `planning/sense-making.md`, `analysis/business-logic-v1.1.md`.

---

## Slide 5 — Business Model

- **Heading (28 pt):** Free for the community. Sustainable without selling out users.
- **Planned Inflows (from Feasibility Analysis, PHP):**
  - **Local Service-Directory Sponsorships:** `8` local partners (backup internet hubs, water stations, repair shops) × `PHP 1,500/mo` = **`PHP 144,000/yr`** (Yr 1, 5% growth).
  - **Opt-In Aggregated Reliability Summaries:** `2` local B2B clients × `PHP 5,000/mo` = **`PHP 120,000/yr`** (Yr 2, 5% growth; `n >= 5` k-anonymized only).
- **Lean Financial Snapshot (Conservative, 10% discount, Default full salaries Yr 4–10):**
  - Year 0 upfront investment: **`PHP 98,500`** *(ICT gear, registration, RA 10173 legal review, domain)*.
  - First positive cash-flow year: **Year 3** (`+PHP 9,270` during honoraria stopgap).
  - Honest 10-year NPV under full founder salaries (Yr 4–10): **`PHP -4,836,204`** — highlights need to scale sponsorship/B2B adoption beyond one locality.
- **Visual:** Simple bar chart comparing Yr 0–3 inflows vs outflows and revenue split pie.
- **Data Policy Footnote (11 pt):** *Data resale is strictly the least preferred option and requires unchecked opt-in consent (NPC Circular No. 2023-04).*
- **Supporting Artifacts:** `planning/feasibility-analysis.md`, `analysis/business-logic-v1.1.md`, `planning/sense-making.md`.

---

## Slide 6 — Team

- **Heading (28 pt):** Lean founding team built for MVP delivery.
- **Documented Roles (from approved artifacts):**
  - **Business Lead** — Product strategy, local sponsorship partnerships, feasibility & requirements.
  - **Technical Lead** — React web app (`Hev-web`), backend API (`Hev-api`), Supabase PostgreSQL (`design/db-schema/v1.0.0.sql`).
  - **Documented Member:** Polo (`Ryuuu00`, Company: Lez).
- **FLAGGED MISSING EVIDENCE:** *Full names, individual role assignments, and qualifications/credentials of all team members are not yet listed in `Hev-specs/`. Add approved team bios manually.*
- **Supporting Artifacts:** `planning/feasibility-analysis.md` (Staff roles), `analysis/business-logic-v1.1.md`.

---

## Slide 7 — Call to Action

- **Heading (32 pt bold):** Help keep your zone informed.
- **Action Steps (22 pt):**
  - **For Students & Residents:** Open Hev, check your zone, share one quick outage report.
  - **For Local Businesses:** Partner as a backup hub or water-station directory sponsor.
  - **For Evaluators:** Review our open specs & architecture at `github.com/Ryuuu00/Hev-specs`.
- **Visual:** Clean QR-code placeholder pointing to the deployed `Hev-web` demo or `Hev-specs` repository.
- **Supporting Artifacts:** `analysis/business-logic-v1.1.md`, `development/git-guidelines.md`.

---

## Artifact Traceability Summary

| Slide | Supporting Artifact(s) | Missing / To Supply Manually |
|---|---|---|
| 1. Title & Contact | `analysis/business-logic-v1.1.md` | Official email address, hero screenshot |
| 2. Problem | `planning/sense-making.md` | Infographics |
| 3. Solution | `business-logic-v1.1.md`, `business-requirements.md`, `use-case-model.md`, `design/db-schema/v1.0.0.sql` | React UI mockups |
| 4. Market Opportunity | `planning/sense-making.md`, `analysis/business-logic-v1.1.md` | Exact SOM/TAM population numbers |
| 5. Business Model | `planning/feasibility-analysis.md`, `planning/sense-making.md` | Chart graphic from CSV |
| 6. Team | `planning/feasibility-analysis.md` | Full member names, roles & bios |
| 7. Call to Action | `analysis/business-logic-v1.1.md`, `development/git-guidelines.md` | QR code & live demo URL |
