# 16 â€” Engineering Principles

**Purpose:** Canonical engineering axioms, proven operational laws, decision frameworks, and source stories for the Hev ecosystem.

**Confidence note:** verified against workspace baseline (commit 01.0.001 initialization) on 2026-11-17. The code wins.

---

## The Principles

### 1. Every Rule Has a Reason, and Every Reason Names What Breaks
- **Axiom:** *"No reason, no rule."*
- **Reasoning:** Rules without explicit justification decay into dogma or get removed during refactors because nobody remembers why they existed. When a newcomer asks why a rule exists, the documentation must name the exact outage, bug, or regulatory penalty that created it.
- **Evidence & Source:** [handoff.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/handoff.md) Line 20; [06_FAILURE_STORIES.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/development/skills/06_FAILURE_STORIES.md).

---

### 2. Privacy and Security Are Architectural Constraints, Not Post-Processing Filters
- **Axiom:** *"Never send raw sensitive data down the pipe hoping the client will remember to hide it."*
- **Reasoning:** Leaking raw coordinates or individual user history violates the Data Privacy Act. Client-side redaction is easily bypassed by inspecting network traffic or running modified client builds. Aggregations, spatial jittering, and permission checks must be enforced at the database and API query boundaries.
- **Evidence & Source:** Section 38 of [business-logic-v1.0.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/analysis/business-logic-v1.0.md); Incident 2 in [06_FAILURE_STORIES.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/development/skills/06_FAILURE_STORIES.md).

---

### 3. Fail-Closed on Unknown Authorization States
- **Axiom:** *"If you don't know who they are or what their role means, they are a Guest with zero privileges."*
- **Reasoning:** If a client or backend receives a corrupted, missing, or unrecognized user level (e.g. during a partial deployment), failing open or throwing an unhandled exception causes security breaches or UI crashes. The system must immediately default to `User Level E (Guest)`.
- **Evidence & Source:** Incident 1 in [06_FAILURE_STORIES.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/development/skills/06_FAILURE_STORIES.md); [04_CHANGE_RULES.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/development/skills/04_CHANGE_RULES.md).

---

### 4. Spec the Contract Before Writing the Implementation
- **Axiom:** *"An undocumented API endpoint is an accidental breaking change waiting to happen."*
- **Reasoning:** With independent repositories for Web (`Hev-web`) and Android (`Hev-android`), building backend endpoints without documented contracts in `Hev-specs` inevitably causes field name discrepancies, nullability mismatches, and duplicated effort.
- **Evidence & Source:** Decision Record in [01_ARCHITECTURE.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/development/skills/01_ARCHITECTURE.md); [08_API.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/development/skills/08_API.md).

---

### 5. Commits and Tags Reflect Reality, Not Intentions
- **Axiom:** *"A commit message explains why; a release tag marks a finished week."*
- **Reasoning:** Commit messages are the permanent historical record for engineers debugging an issue years later. Vague summaries (`"fix stuff"`) waste hours of triage time. Release tags must follow ISO week boundaries and never be cut prematurely mid-week.
- **Evidence & Source:** Part 1 & 2 of [git-guidelines.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/development/git-guidelines.md); Incident 3 in [06_FAILURE_STORIES.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/development/skills/06_FAILURE_STORIES.md).

---

### 6. Exclusion of AI Agent Authorship
- **Axiom:** *"Human engineers hold accountability for repository history."*
- **Reasoning:** Organizational policy dictates that commit authors, release tags, and pull request authors represent accountable human contributors. AI agents assist in drafting and refining code and documentation, but must never be attributed as author or co-author in git history.
- **Evidence & Source:** Section 255 of [git-guidelines.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/development/git-guidelines.md#exclusion-of-ai-agent).

---

### 7. Lockstep Sets Require Simultaneous Atomic Verification
- **Axiom:** *"Updating one side of a network contract is half a deployment."*
- **Reasoning:** Enums, DTOs, and OAuth client credentials mirror across multiple repositories. Committing a change in `Hev-api` without immediate corresponding updates in `Hev-web` and `Hev-android` breaks staging environments.
- **Evidence & Source:** Lockstep Sets 1â€“4 in [04_CHANGE_RULES.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/development/skills/04_CHANGE_RULES.md).

---

## The Meta-Principle

> **Trust the code over any document, including this one.**
>
> Documentation can get outdated, forgotten, or drift from reality. If this document contradicts the actual, running, tested code in the repository, the document is buggy. Fix the document, or file an entry in [INBOX.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/development/skills/INBOX.md) immediately. The code wins.

---

*(Subsequent principles are appended below after verification)*

