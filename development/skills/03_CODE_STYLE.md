# 03 â€” Code Style

**Purpose:** Coding guidelines, comment philosophy, error handling rules, logging standards, banned anti-patterns, and commit conventions across the Hev ecosystem.

**Confidence note:** verified against workspace baseline (commit 01.0.001 initialization) on 2026-11-17. The code wins (see 16).

---

## Comment Philosophy: The "Why", At The Line

A newcomer can read syntax. What they cannot read from syntax is the incident, regulatory rule, or legacy constraint that forced an unusual design:

1. **Explain the Why, Not the Mechanics:**
   - âœ— Bad: `// Check if user is null or not admin`
   - âœ“ Good: `// Required by DPA Section 12: non-admin access to raw telemetry must throw 403`
2. **Comment Invariants and Non-Obvious Constraints:**
   - Always place the reason directly above the guard or check.
   - If a workaround is temporary, cite the issue/ticket and the condition that allows its removal.
3. **No Dead or Commented-Out Code:**
   - Never commit commented-out code. Version control (`git`) is our archive; commented blocks breed confusion.

---

## Tooling & Linters

| Stack | Language / Framework | Formatter / Linter | Configuration Rules |
|---|---|---|---|
| **Hev-api** | TypeScript / Node.js or Python | ESLint + Prettier (or Ruff / Black) | Strict type checking (`noImplicitAny: true`), 100 char line limit, trailing commas. |
| **Hev-web** | TypeScript / React or Vue | ESLint + Prettier | Strict JSX accessibility (`eslint-plugin-jsx-a11y`), no inline styles for spacing. |
| **Hev-android** | Kotlin | ktlint / Android Lint | Kotlin style guide, Compose compiler metrics, zero unused imports. |
| **Hev-specs** | Markdown | markdownlint | Prettier markdown, GitHub Flavored Markdown alerts, valid links. |

---

## Error Handling Standards

1. **Typed Errors with Machine-Readable Codes:**
   - Every API error must provide a canonical error code (e.g. `ERR_UNAUTHORIZED`, `ERR_INVALID_ROLE`, `ERR_NOT_FOUND`).
   - Standard envelope: `{ "status": "error", "error": { "code": "ERR_...", "message": "Human readable" } }`.
2. **Never Swallow Errors Silently:**
   - âœ— Bad: `try { ... } catch (e) { /* do nothing */ }`
   - âœ“ Good: Catch, log contextually, and rethrow or return a user-friendly error envelope.
   - *Miss â†’ Silent failures mask data corruption and make debugging impossible.*
3. **Never Leak Stack Traces to Clients:**
   - Internal exceptions and database stack traces must be caught by global exception filters and stripped before returning response to web or Android clients.

---

## Logging Standards

1. **Structured JSON Output:** All server-side logs must use structured key-value pairs (level, timestamp, traceId, message, context).
2. **ZERO PII or Secrets in Logs:**
   - Never log passwords, tokens, full Google ID tokens, phone numbers, or exact raw geographic coordinates.
   - Mask emails (`j***@example.com`) and truncate tokens (`Bearer eyJ...[redacted]`).
3. **Appropriate Log Levels:**
   - `DEBUG`: Verbose execution info; gated in production environments.
   - `INFO`: Normal lifecycle events (service startup, user login, batch job completion).
   - `WARN`: Recoverable degradation (retry attempts, fallback cache hits).
   - `ERROR`: Unhandled exceptions, failed database transactions, auth signature failures.

---

## Preferred Patterns

- **Dependency Injection:** Inject repositories and third-party clients into services to facilitate clean unit testing.
- **Fail-Fast Input Validation:** Validate requests at the controller boundary using schemas (e.g., Zod, Joi, or Pydantic) before executing business logic.
- **Repository Pattern:** Abstract database access behind repository interfaces to keep ORM details out of domain logic.

---

## Banned Anti-Patterns and What Banned Them

| Anti-Pattern | Why It Was Banned | Real Cost / Incident |
|---|---|---|
| **Direct SQL concatenation** | Allows SQL injection regardless of user level. | Catastrophic data breach risk; strictly banned in favor of parameterized queries or ORMs. |
| **Implicit User Role Defaults** | Defaulting an unrecognized user to elevated privileges or failing open. | Unauthorized privilege escalation; all unknown or null roles must strictly fail-closed as `Guest (Level E)`. |
| **Hardcoding Environment Variables** | `const API_URL = "http://localhost:3000"` baked into client binaries. | Web and Android builds failed upon deployment to staging/production; required manual hotfix rebuilds. |
| **Floating Action Without Audit Log** | Modifying user role or system settings without inserting an audit record. | Inability to comply with Data Privacy Act compliance audits. |
| **Commits with AI Author attribution** | Committing with AI agent metadata or author flags. | Violates organizational policy defined in [git-guidelines.md](file:///c:/Users/leeze/OneDrive/Desktop/Hev-ecosystem/Hev-specs/development/git-guidelines.md#exclusion-of-ai-agent). |

---

## Commit Message Conventions

Every commit across all repositories **must** adhere to the standard in `git-guidelines.md`:

```
scope: Imperative summary (<= 50 chars)

Optional body wrapped at 72 chars explaining why the change was
necessary. Focus on reasoning, not diff mechanics.

Fixes #NNN â€” ticket description
```

- **Imperative mood:** "Add", "Fix", "Refactor", "Update", "Define" (never "Added", "Fixing", "Updated").
- **Sentence case:** Capitalize first letter only. No trailing period.
- **Scope rule:** Always specify repository and feature (e.g. `Hev-api/auth:`, `Hev-web/reports:`).

