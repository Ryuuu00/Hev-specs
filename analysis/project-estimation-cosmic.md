# Project Estimation (COSMIC)

TITLE: Development of a Web-based Crowdsourced Utility and Connectivity Status Board using React for Local Residents and Students
TEAM: Lez

## Estimate

```
# Project Estimation (COSMIC)
Hev

## Data List
Data Group
Accounts
User Consents
Zones and Categories
Status Reports
Report Votes
Report Flags
Guideline Hits
System Settings
Audit Logs
Directory Sponsorships
Google Identity Accounts

## Process List
Process,Functional Process,Layer,Trigger,User
Authenticate user,Sign in with Google,Back-end,User submits Google token,Contributor
Authenticate user: Manage consent preferences,Update consent toggles,Back-end,User saves consent choice,Contributor
Authenticate user: Request account deletion,Soft-delete account,Back-end,User requests deletion,Contributor
Authenticate user: Show authentication error,Display auth error,Front-end (Web),Token verification fails,Contributor
Manage user accounts,List accounts,Back-end,Admin opens user list,Administrator
Manage user accounts: Assign user role,Update account role,Back-end,Admin changes role,Administrator
Manage user accounts: Deactivate account,Archive account,Back-end,Admin deactivates account,Administrator
Browse status board,Load active reports,Back-end,User opens status board,Guest
Browse status board: Filter active reports,Query filtered reports,Back-end,User applies filters,Guest
Submit status report,Create status report,Back-end,Contributor submits form,Contributor
Submit status report: Confirm or resolve report,Record report vote,Back-end,Contributor taps confirm or resolve,Contributor
Submit status report: Retract recent report,Retract own report,Back-end,Author retracts within grace window,Contributor
Submit status report: Show rate-limit warning,Notify rate limit reached,Front-end (Web),Hourly cap exceeded,Contributor
Flag status report,Submit guideline flag,Back-end,Contributor flags report,Contributor
Moderate flagged reports,Review flag queue,Back-end,Moderator opens queue,Moderator
Moderate flagged reports: Hide violating report,Hide flagged report,Back-end,Moderator upholds flag,Moderator
Moderate flagged reports: Issue private guideline hit,Record private hit,Back-end,Moderator issues strike,Moderator
Configure system data,Load configuration,Back-end,Admin opens config page,Administrator
Configure system data: Manage zones and categories,Save zone or category,Back-end,Admin saves item,Administrator
Configure system data: Manage TTL and retention settings,Save system settings,Back-end,System Admin updates rule,System Administrator
View reliability analytics,Compute aggregated summaries,Back-end,Admin requests analytics,Administrator
View reliability analytics: Export aggregated summary,Export threshold-safe report,Back-end,Admin triggers export,Administrator
Manage directory sponsorships,Save sponsorship listing,Back-end,Admin updates sponsor listing,Administrator

## Movement List
Process,Functional Process,Movement,Data Group
Authenticate user,Sign in with Google,Entry,Google Identity Accounts
Authenticate user,Sign in with Google,Read,Google Identity Accounts
Authenticate user,Sign in with Google,Read,Accounts
Authenticate user,Sign in with Google,Write,Accounts
Authenticate user,Sign in with Google,Exit,Accounts
Authenticate user: Manage consent preferences,Update consent toggles,Entry,User Consents
Authenticate user: Manage consent preferences,Update consent toggles,Read,User Consents
Authenticate user: Manage consent preferences,Update consent toggles,Write,User Consents
Authenticate user: Manage consent preferences,Update consent toggles,Exit,User Consents
Authenticate user: Request account deletion,Soft-delete account,Entry,Accounts
Authenticate user: Request account deletion,Soft-delete account,Write,Accounts
Authenticate user: Request account deletion,Soft-delete account,Write,Audit Logs
Authenticate user: Request account deletion,Soft-delete account,Exit,Accounts
Authenticate user: Show authentication error,Display auth error,Entry,Google Identity Accounts
Authenticate user: Show authentication error,Display auth error,Exit,Google Identity Accounts
Manage user accounts,List accounts,Entry,Accounts
Manage user accounts,List accounts,Read,Accounts
Manage user accounts,List accounts,Exit,Accounts
Manage user accounts: Assign user role,Update account role,Entry,Accounts
Manage user accounts: Assign user role,Update account role,Write,Accounts
Manage user accounts: Assign user role,Update account role,Write,Audit Logs
Manage user accounts: Assign user role,Update account role,Exit,Accounts
Manage user accounts: Deactivate account,Archive account,Entry,Accounts
Manage user accounts: Deactivate account,Archive account,Write,Accounts
Manage user accounts: Deactivate account,Archive account,Write,Audit Logs
Manage user accounts: Deactivate account,Archive account,Exit,Accounts
Browse status board,Load active reports,Entry,Status Reports
Browse status board,Load active reports,Read,Status Reports
Browse status board,Load active reports,Read,Zones and Categories
Browse status board,Load active reports,Exit,Status Reports
Browse status board: Filter active reports,Query filtered reports,Entry,Status Reports
Browse status board: Filter active reports,Query filtered reports,Read,Status Reports
Browse status board: Filter active reports,Query filtered reports,Read,Zones and Categories
Browse status board: Filter active reports,Query filtered reports,Exit,Status Reports
Submit status report,Create status report,Entry,Status Reports
Submit status report,Create status report,Read,System Settings
Submit status report,Create status report,Read,Status Reports
Submit status report,Create status report,Write,Status Reports
Submit status report,Create status report,Exit,Status Reports
Submit status report: Confirm or resolve report,Record report vote,Entry,Report Votes
Submit status report: Confirm or resolve report,Record report vote,Read,Report Votes
Submit status report: Confirm or resolve report,Record report vote,Write,Report Votes
Submit status report: Confirm or resolve report,Record report vote,Write,Status Reports
Submit status report: Confirm or resolve report,Record report vote,Exit,Status Reports
Submit status report: Retract recent report,Retract own report,Entry,Status Reports
Submit status report: Retract recent report,Retract own report,Read,Status Reports
Submit status report: Retract recent report,Retract own report,Write,Status Reports
Submit status report: Retract recent report,Retract own report,Exit,Status Reports
Submit status report: Show rate-limit warning,Notify rate limit reached,Entry,System Settings
Submit status report: Show rate-limit warning,Notify rate-limit reached,Exit,System Settings
Flag status report,Submit guideline flag,Entry,Report Flags
Flag status report,Submit guideline flag,Read,Report Flags
Flag status report,Submit guideline flag,Write,Report Flags
Flag status report,Submit guideline flag,Exit,Report Flags
Moderate flagged reports,Review flag queue,Entry,Report Flags
Moderate flagged reports,Review flag queue,Read,Report Flags
Moderate flagged reports,Review flag queue,Read,Status Reports
Moderate flagged reports,Review flag queue,Exit,Report Flags
Moderate flagged reports: Hide violating report,Hide flagged report,Entry,Report Flags
Moderate flagged reports: Hide violating report,Hide flagged report,Write,Status Reports
Moderate flagged reports: Hide violating report,Hide flagged report,Write,Report Flags
Moderate flagged reports: Hide violating report,Hide flagged report,Write,Audit Logs
Moderate flagged reports: Hide violating report,Hide flagged report,Exit,Status Reports
Moderate flagged reports: Issue private guideline hit,Record private hit,Entry,Guideline Hits
Moderate flagged reports: Issue private guideline hit,Record private hit,Read,Guideline Hits
Moderate flagged reports: Issue private guideline hit,Record private hit,Write,Guideline Hits
Moderate flagged reports: Issue private guideline hit,Record private hit,Write,Audit Logs
Moderate flagged reports: Issue private guideline hit,Record private hit,Exit,Guideline Hits
Configure system data,Load configuration,Entry,System Settings
Configure system data,Load configuration,Read,Zones and Categories
Configure system data,Load configuration,Read,System Settings
Configure system data,Load configuration,Exit,System Settings
Configure system data: Manage zones and categories,Save zone or category,Entry,Zones and Categories
Configure system data: Manage zones and categories,Save zone or category,Write,Zones and Categories
Configure system data: Manage zones and categories,Save zone or category,Write,Audit Logs
Configure system data: Manage zones and categories,Save zone or category,Exit,Zones and Categories
Configure system data: Manage TTL and retention settings,Save system settings,Entry,System Settings
Configure system data: Manage TTL and retention settings,Save system settings,Write,System Settings
Configure system data: Manage TTL and retention settings,Save system settings,Write,Audit Logs
Configure system data: Manage TTL and retention settings,Save system settings,Exit,System Settings
View reliability analytics,Compute aggregated summaries,Entry,Status Reports
View reliability analytics,Compute aggregated summaries,Read,Status Reports
View reliability analytics,Compute aggregated summaries,Read,System Settings
View reliability analytics,Compute aggregated summaries,Exit,Status Reports
View reliability analytics: Export aggregated summary,Export threshold-safe report,Entry,Status Reports
View reliability analytics: Export aggregated summary,Export threshold-safe report,Read,Status Reports
View reliability analytics: Export aggregated summary,Export threshold-safe report,Read,System Settings
View reliability analytics: Export aggregated summary,Export threshold-safe report,Exit,Status Reports
Manage directory sponsorships,Save sponsorship listing,Entry,Directory Sponsorships
Manage directory sponsorships,Save sponsorship listing,Write,Directory Sponsorships
Manage directory sponsorships,Save sponsorship listing,Write,Audit Logs
Manage directory sponsorships,Save sponsorship listing,Exit,Directory Sponsorships
```
