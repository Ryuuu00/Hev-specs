# Business Requirements

TITLE: Development of a Web-based Crowdsourced Utility and Connectivity Status Board using React for Local Residents and Students
TEAM: Lez

## Requirements

```
# Requirements Determination

## User Requirements
1. The users can sign up, sign in, and sign out securely using Google Sign-In.
1.1. The users can manage their privacy consent preferences and request account deletion.
2. Administrators will be able to manage user accounts and their assigned roles.
3. The users can browse and filter active utility and connectivity status reports by zone, category, state, and recency.
4. The users can submit expiring zone-level status reports for power, water, internet, and mobile signal outages.
4.1. The users can confirm an active report as still happening, mark it as resolved, or retract their own recent report.
5. The users can flag inaccurate or abusive status reports for moderator review.
6. Moderators will be able to review flagged reports and apply private guideline-hit enforcement actions.
7. Administrators will be able to manage supported zones, utility categories, TTL settings, and retention rules.
8. Administrators will be able to view aggregated zone and category reliability analytics once minimum privacy thresholds are met.
9. Administrators will be able to manage local service-directory sponsorship listings displayed on the public board.
---
-1. The website will maintain a responsive and consistent layout across desktop and mobile browsers.
-2. The app will respond quickly to public board reads and enforce server-side rate limiting on report submissions.
-3. The system will support offline-first Android synchronization in a future mobile release.
-4. The system will send push notifications or SMS alerts for watched zones in a future release.
-5. The system will integrate official utility and ISP advisory feeds when provider APIs become available.

## Functional Requirements
1. Google Authentication: The system shall allow the users to sign up, sign in, and sign out with their Google accounts.
1.1. Consent Preferences: The system shall allow the users to acknowledge the privacy notice and toggle optional anonymized data-sharing consent without pre-ticked boxes.
1.1. Account Deletion Request: The system shall allow the users to request soft deletion of their own account and purge of personal data after the retention window.
2. User Role Management: The system shall allow the users with administrator roles to view, deactivate, and assign roles to registered accounts.
3. Public Status Board: The system shall allow the users to browse active non-expired reports with live expiry countdowns and without showing author identities.
3. Status Filtering: The system shall allow the users to filter active status reports by coarse zone, utility category, status state, and recency.
4. Expiring Report Submission: The system shall allow the users with contributor accounts to submit zone-level reports with category, state, and an optional brief note subject to rate limits.
4.1. Report Confirmation and Resolution: The system shall allow the users with contributor accounts to confirm an active report as still happening or mark it as resolved once per report state.
4.1. Report Retraction: The system shall allow the users who authored an unflagged report to retract it within the grace period after posting.
5. Report Flagging: The system shall allow the users with contributor accounts to flag inaccurate or abusive reports with a selected reason and optional details.
6. Moderation Queue: The system shall allow the users with moderator or administrator roles to review pending flags and hide violating reports.
6. Private Guideline-Hit Actions: The system shall allow the users with moderator or administrator roles to issue private tiered guideline hits with automatic decay and cooldown periods.
7. Zone and Category Configuration: The system shall allow the users with administrator roles to add, edit, activate, or archive supported zones and utility categories.
7. System Settings and Retention: The system shall allow the users with system administrator roles to update default TTL values, rate limits, aggregation thresholds, and retention purge jobs.
8. Aggregated Reliability Analytics: The system shall allow the users with administrator roles to view and export zone and category outage summaries that meet the minimum aggregation threshold without exposing per-user trails.
9. Directory Sponsorship Management: The system shall allow the users with administrator roles to create, schedule, and archive local service-directory sponsorship listings shown alongside the public board.
```
