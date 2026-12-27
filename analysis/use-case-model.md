# Use Case Model

TITLE: Development of a Web-based Crowdsourced Utility and Connectivity Status Board using React for Local Residents and Students
TEAM: Lez

## Diagram

```
# Use case diagram

## Use cases
A. Authenticate user: Sign up, sign in, and sign out with Google
    a. Manage consent preferences
    b. Request account deletion
    c. Show authentication error
B. Manage user accounts
    d. Assign user role
    e. Deactivate account
C. Browse status board
    f. Filter active reports
D. Submit status report
    g. Confirm or resolve report
    h. Retract recent report
    i. Show rate-limit warning
E. Flag status report
F. Moderate flagged reports
    j. Hide violating report
    k. Issue private guideline hit
G. Configure system data
    l. Manage zones and categories
    m. Manage TTL and retention settings
H. View reliability analytics
    n. Export aggregated summary
I. Manage directory sponsorships

## Actors
1. Guest
2. Contributor
3. Moderator
4. Administrator
5. System Administrator
6. Google Identity Service

## Generalizations

## Communications
1 -> C
2 -> {A, C, D, E}
3 -> {A, C, F}
B <- {4, 5}
G <- {4, 5}
H <- {4, 5}
I <- 4
A <- 6

## Relationships
a <- A
b <- A
c <- A
B -> {d, e}
f <- C
g <- D
h <- D
i <- D
F -> {j, k}
G -> {l, m}
n <- H

## Specifications
A:
- pre-condition: The user has an active Google account.
- post-condition: The user session is created or ended safely.
- exception: If Google authentication fails, then show an authentication error on the sign-in page.
B:
- pre-condition: The administrator is authenticated with elevated privileges.
- post-condition: The target account role or active status is updated and audited.
- exception: If the actor lacks administrator rights, then show an access denied message on the admin page.
C:
- pre-condition: The web application is reachable in a modern browser.
- post-condition: Active non-expired status reports are displayed without author identities.
- exception: If no reports match the selected filters, then show an empty-state notice on the status board.
D:
- pre-condition: The contributor is signed in and not under a posting cooldown or suspension.
- post-condition: A zone-level expiring status report is stored with a server-stamped expiry timer.
- exception: If the hourly submission limit is reached, then show a rate-limit warning on the report form.
E:
- pre-condition: The contributor is signed in and views an active status report.
- post-condition: A pending flag entry is queued for moderator review.
- exception: If the contributor already flagged the report, then show a duplicate-flag notice on the report card.
F:
- pre-condition: The moderator is signed in and at least one flag is pending review.
- post-condition: The flag is resolved and any violating report is hidden with a private guideline hit logged.
- exception: If the flag was already resolved by another moderator, then show a refreshed queue state on the moderation page.
G:
- pre-condition: The administrator or system administrator is signed in.
- post-condition: Updated zone, category, TTL, or retention configuration is saved and audited.
- exception: If an invalid TTL or negative threshold is submitted, then show a validation error on the settings form.
H:
- pre-condition: The administrator is signed in and requests analytics for a zone and category.
- post-condition: Aggregated summaries meeting the minimum privacy threshold are displayed without per-user trails.
- exception: If a bucket falls below the minimum aggregation threshold, then show a privacy-threshold notice on the analytics page.
I:
- pre-condition: The administrator is signed in and manages local directory sponsors.
- post-condition: Sponsorship listing changes appear on or are removed from the public board.
- exception: If required sponsorship details are missing, then show a validation error on the sponsorship form.

## Basic flow
A:
1. The user opens the sign-in page. -> The Google Sign-In button loads.
2. The user selects "Sign in with Google". -> The Google Identity Service opens account verification.
3. The user approves sign-in. -> {"The server verifies the Google token.", "The user session is created.", "The status board loads."}
B:
1. The administrator opens the user management page. -> The account list loads.
2. The administrator selects an account and updates its role or status. -> {"The server records the audit entry.", "The updated account list loads."}
C:
1. The user opens the status board. -> Active non-expired zone reports load without author identities.
2. The user selects a zone, category, or state filter. -> The board refreshes with matching reports and expiry countdowns.
D:
1. The contributor opens the submit report form. -> The zone, category, and state selectors load.
2. The contributor chooses a zone, category, state, and optional note, then submits. -> {"The server validates rate limits and computes TTL expiry.", "The new report appears on the status board."}
E:
1. The contributor selects the flag action on a report. -> The flag reason dialog loads.
2. The contributor selects a reason and submits. -> {"The server queues the flag for moderation.", "A confirmation notice appears."}
F:
1. The moderator opens the moderation queue. -> Pending flagged reports load.
2. The moderator reviews a flagged report and chooses uphold or dismiss. -> {"The report is hidden if upheld.", "A private guideline hit is issued when required.", "The action is recorded in the audit log."}
G:
1. The administrator opens the configuration page. -> Zones, categories, and settings load.
2. The administrator edits a value and saves. -> {"The server validates and saves the configuration.", "An audit entry is recorded."}
H:
1. The administrator opens the analytics page. -> Filter controls load.
2. The administrator selects a date range and requests summaries. -> {"The server checks the minimum aggregation threshold.", "Privacy-safe zone reliability summaries load."}
I:
1. The administrator opens the sponsorships page. -> Current local sponsorship listings load.
2. The administrator creates, updates, or archives a listing. -> The public directory sponsorship section updates.
```
````
