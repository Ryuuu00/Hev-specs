# 00 — Skills Index

**Purpose:** Master directory, reading order by engineering task, document verification tracking, contribution guidelines, and changelog for the Hev ecosystem.

**Confidence note:** verified against workspace baseline (commit 01.0.001 initialization) on 2026-11-17. The code wins (see 16).

---

## Reading Order by Task

Find your immediate task below and read the listed documents in order before writing code or modifying specifications:

| Task | Read Order | Why |
|---|---|---|
| **New Engineer Onboarding** | [01_ARCHITECTURE](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/skills/01_ARCHITECTURE.md) → [02_PROJECT_STRUCTURE](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/skills/02_PROJECT_STRUCTURE.md) → [03_CODE_STYLE](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/skills/03_CODE_STYLE.md) → [14_DEVELOPER_WORKFLOWS](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/skills/14_DEVELOPER_WORKFLOWS.md) | Understand system boundaries, repository layouts, standards, and day-to-day commands. |
| **Adding or Changing an API Endpoint** | [08_API](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/skills/08_API.md) → [04_CHANGE_RULES](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/skills/04_CHANGE_RULES.md) (Lockstep 2) → [09_SECURITY](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/skills/09_SECURITY.md) → [11_TESTING](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/skills/11_TESTING.md) | Prevents breaking contract drift with web and mobile clients. |
| **Database Schema Change or Migration** | [07_DATABASE](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/skills/07_DATABASE.md) → [04_CHANGE_RULES](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/skills/04_CHANGE_RULES.md) → [09_SECURITY](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/skills/09_SECURITY.md) (Privacy) | Prevents dangerous destructive operations and privacy violations. |
| **Triaging an Incident / Production Bug** | [05_DEBUGGING_PLAYBOOK](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/skills/05_DEBUGGING_PLAYBOOK.md) → [06_FAILURE_STORIES](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/skills/06_FAILURE_STORIES.md) → [15_KNOWN_LIMITATIONS](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/skills/15_KNOWN_LIMITATIONS.md) | Rapid symptom lookup, past failure parallels, and known architectural gaps. |
| **Cutting a Release / Managing Branches** | [10_DEPLOYMENT](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/skills/10_DEPLOYMENT.md) → [04_CHANGE_RULES](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/skills/04_CHANGE_RULES.md) (Lockstep 4) → [git-guidelines.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/git-guidelines.md) | Adheres to strict Friday cutoffs, tagging prefixes (`WCN`, `BCN`, `ACN`, `SCN`), and gate promotions. |
| **Writing Tests or Auditing Quality** | [11_TESTING](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/skills/11_TESTING.md) → [09_SECURITY](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/skills/09_SECURITY.md) → [12_PERFORMANCE](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/skills/12_PERFORMANCE.md) | Focuses tests on failure-prone dimensions rather than superficial coverage. |

---

## Document Inventory & Verification Tracking

| Doc # | Topic | File | Purpose | Last Verified |
|---|---|---|---|---|
| 00 | Index | [00_INDEX.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/skills/00_INDEX.md) | Map of the skills library and verification register | 2026-11-17 |
| — | Inbox | [INBOX.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/skills/INBOX.md) | Staging area for contributor notes, tips, and incidents | 2026-11-17 |
| 01 | Architecture | [01_ARCHITECTURE.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/skills/01_ARCHITECTURE.md) | End-to-end model, ownership, boundaries, debt register | 2026-11-17 |
| 02 | Project Structure | [02_PROJECT_STRUCTURE.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/skills/02_PROJECT_STRUCTURE.md) | Tree layout, code placement boundaries, naming semantics | 2026-11-17 |
| 03 | Code Style | [03_CODE_STYLE.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/skills/03_CODE_STYLE.md) | Comment philosophy (the why), linters, anti-patterns, commits | 2026-11-17 |
| 04 | Change Rules | [04_CHANGE_RULES.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/skills/04_CHANGE_RULES.md) | Lockstep sets, *Miss →* hazards, retest requirements | 2026-11-17 |
| 05 | Debugging Playbook | [05_DEBUGGING_PLAYBOOK.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/skills/05_DEBUGGING_PLAYBOOK.md) | Symptom-to-cause triage, log locations, diagnostic shortcuts | 2026-11-17 |
| 06 | Failure Stories | [06_FAILURE_STORIES.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/skills/06_FAILURE_STORIES.md) | Reconstructed incidents, root causes, permanent fixes | 2026-11-17 |
| 07 | Database | [07_DATABASE.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/skills/07_DATABASE.md) | Primary key strategy, constraints, privacy limits, migration gates | 2026-11-17 |
| 08 | API | [08_API.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/skills/08_API.md) | Response envelope, route contracts, role gates, common bugs | 2026-11-17 |
| 09 | Security | [09_SECURITY.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/skills/09_SECURITY.md) | Threat model, Data Privacy Act compliance, auth, secrets | 2026-11-17 |
| 10 | Deployment | [10_DEPLOYMENT.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/skills/10_DEPLOYMENT.md) | Pipeline stages (`main` → `beta` → `release`), release cut rules | 2026-11-17 |
| 11 | Testing | [11_TESTING.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/skills/11_TESTING.md) | Test gates, critical paths, mocking boundaries, break points | 2026-11-17 |
| 12 | Performance | [12_PERFORMANCE.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/skills/12_PERFORMANCE.md) | Hard latency limits, hot paths, deliberate inefficiencies | 2026-11-17 |
| 13 | Dependencies | [13_DEPENDENCIES.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/skills/13_DEPENDENCIES.md) | Dependency vetting rules, upgrade traps, rejected tools | 2026-11-17 |
| 14 | Developer Workflows | [14_DEVELOPER_WORKFLOWS.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/skills/14_DEVELOPER_WORKFLOWS.md) | Multi-repo daily commands, setup steps, task recipes | 2026-11-17 |
| 15 | Known Limitations | [15_KNOWN_LIMITATIONS.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/skills/15_KNOWN_LIMITATIONS.md) | Architectural constraints, deferred requirements, redesign items | 2026-11-17 |
| 16 | Engineering Principles | [16_ENGINEERING_PRINCIPLES.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/skills/16_ENGINEERING_PRINCIPLES.md) | Immutable axioms, reasoning, and "The code wins" rule | 2026-11-17 |

---

## How to Contribute Knowledge

1. When you solve a tricky bug, notice an undocumented coupling, or discover an architectural friction point, add a short note to [INBOX.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/skills/INBOX.md).
2. During the regular document refresh cycle, inbox items are audited, formatted, merged into their permanent home document, and credited to the author.
3. If an existing rule contradicts actual working code, update the rule or log an inbox entry immediately. **The code wins.**

---

## Changelog

- **2026-11-17**: Initial establishment of the Hev ecosystem engineering skills documentation suite (files 00–16 + INBOX) based on `business-logic-v1.0.md`, `git-guidelines.md`, and multi-repository architecture baseline.

