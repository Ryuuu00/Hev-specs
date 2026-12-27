# 14 â€” Developer Workflows & Recipes

**Purpose:** Local workstation bootstrap, common development recipes, cross-repo task workflows, and guards against historical failure modes.

**Confidence note:** verified against workspace baseline (commit 01.0.001 initialization) on 2026-11-17. The code wins (see 16).

---

## Local Workstation Setup

Clone and initialize all four ecosystem repositories:

```powershell
# 1. Check out all four repositories into the workspace root
git clone <remote-url>/Hev-specs.git
git clone <remote-url>/Hev-api.git
git clone <remote-url>/Hev-web.git
git clone <remote-url>/Hev-android.git

# 2. Setup backend API environment
cd Hev-api
Copy-Item .env.example .env
npm install
npm run migrate

# 3. Setup web frontend environment
cd ../Hev-web
Copy-Item .env.example .env
npm install

# 4. Open Hev-android in Android Studio
# Sync Gradle project and verify JDK 17+ is configured
```

---

## Recipe 1: Adding a New System Feature or Business Requirement

*Guards against:* Spec drift and cross-platform disagreement (see [01_ARCHITECTURE.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/development/skills/01_ARCHITECTURE.md)).

1. Open `Hev-specs/analysis/business-logic-v1.0.md` and define the feature requirement, target platforms, and user access levels (Aâ€“E).
2. Commit the change in `Hev-specs` using the imperative standard:
   ```bash
   git -C Hev-specs commit -m "Hev-specs/requirements: Define moderation queue access rules"
   ```
3. Update [08_API.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/development/skills/08_API.md) with proposed endpoint signatures.
4. Proceed to implementation in `Hev-api`, followed by `Hev-web` and `Hev-android`.
5. *Add what surprised you to [INBOX.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/development/skills/INBOX.md).*

---

## Recipe 2: Adding an Authenticated API Endpoint

*Guards against:* Incident 1 (Enum deserialization crashes) and Lockstep Set 2 (API Contract Drift).

1. Define request/response DTO schemas in `Hev-specs/development/skills/08_API.md`.
2. In `Hev-api`:
   - Create controller and service methods.
   - Attach route with `authenticateJwt` and `requireUserLevel(["A", "B"])`.
   - Wrap output in `{ "status": "success", "data": ... }`.
   - Run unit test suite: `npm test`.
3. In `Hev-web`:
   - Add TypeScript interface matching the backend schema.
   - Implement API client method in `src/services/api/`.
4. In `Hev-android`:
   - Add Kotlin data class matching the response envelope.
   - Implement Retrofit/Ktor call in repository.
5. Retest with all 5 User Levels (Aâ€“E) to verify 403 enforcement.
6. *Add what surprised you to [INBOX.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/development/skills/INBOX.md).*

---

## Recipe 3: Performing a Database Schema Migration

*Guards against:* Incident 2 (Unaggregated Data Leak) and Lockstep Set 1 (User Roles).

1. In `Hev-api`, generate a new migration file: `migrations/YYYYMMDDHHMMSS_add_field.sql`.
2. Write both `UP` and `DOWN` blocks. Ensure new columns are either nullable or provide non-null defaults.
3. Test locally:
   ```bash
   npm run migrate:up
   npm run test
   npm run migrate:down
   ```
4. If modifying roles or user categories, synchronize `Hev-specs`, `Hev-web`, and `Hev-android` (Lockstep 1).
5. *Add what surprised you to [INBOX.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/development/skills/INBOX.md).*

---

## Recipe 4: Cutting a Weekly Release

*Guards against:* Incident 3 (Mid-Week Release Tag Drift) and Lockstep Set 4 (Release Tagging).

1. Check local clock: **Must be Friday 5:00 PM or later**.
2. Verify all planned code has passed testing on `release` branch.
3. Determine build number `00Z` (incremental weekly counter).
4. Tag each repository on the last commit of the week:
   ```bash
   git -C Hev-specs tag -a SCN.01.0.001 -m "SCN.01.0.001: Weekly specifications release"
   git -C Hev-api tag -a BCN.01.0.001 -m "BCN.01.0.001: Weekly backend release"
   git -C Hev-web tag -a WCN.01.0.001 -m "WCN.01.0.001: Weekly web frontend release"
   git -C Hev-android tag -a ACN.01.0.001 -m "ACN.01.0.001: Weekly Android release"
   ```
5. Update release logs in `Hev-specs/development/git-guidelines.md`.
6. Push tags to remote.
7. *Add what surprised you to [INBOX.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/development/skills/INBOX.md).*

