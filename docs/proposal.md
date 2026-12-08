# Project Proposal — UniTracker

## Project Name

UniTracker — University Application Tracker

## Team Members

| Full Name | GitHub Username | Role |
|---|---|---|
| Viktoriia Melnyk | [Brunette0208](https://github.com/Brunette0208) | Product Discovery, Requirements and Documentation |
| Mikhail Bialou | [beluga73](https://github.com/beluga73) | Lead Developer and Technical Implementation |

## Client

| Client | First meeting | Check-ins |
|---|---|---|
| Viktoriia Melnyk — AGH student, prospective master's applicant and internal client representative | Informal discovery conversations; exact dates not recorded | Feedback planned for sprint reviews |

The client representative bases product requirements on feedback from three prospective users.

See [Client Log](client-log.md).

## Problem Statement

Prospective university students applying to multiple institutions struggle to manage different deadlines and document requirements. Information is scattered across university websites, spreadsheets and personal notes. Maintaining these records requires additional effort and creates a risk of missing important deadlines or documents.

See [Problem Statement](problem.md).

## Evidence So Far

| Area | Summary |
|---|---|
| Conversations | Three informal conversations: one prospective bachelor's applicant and two friends. |
| Key findings | D-01: Multiple deadlines; D-02: Reliance on Excel; D-03: Different document requirements. |
| Riskiest assumption | Students would prefer a dedicated application over their existing spreadsheets. |
| Test and stop criterion | Planned usability test with five prospective users. Reconsider the solution if fewer than three prefer it to their current approach. |
| Result and decision | Initial qualitative feedback supports further development. Usability validation remains pending. |
| Still open | Ease of use, willingness to adopt the app and effectiveness of reminders. |

See:
- [Discovery Insights](discovery/insights.md)
- [Assumptions](discovery/assumptions.md)
- [Validation](discovery/validation.md)

## Who Uses, Chooses and Pays

| Role | Who | Primary need |
|---|---|---|
| Uses | Prospective university students | Simple application management |
| Chooses | Students | Convenience and reliability |
| Pays | No paying customer in the current version | Free access |
| Could block | App distribution platforms | Privacy and platform requirements |
| Affected, not paying | People sharing a device with the user | Protection of locally stored information |

## What the App Promises

**For whom:** Students applying to multiple universities.

**Situation:** Managing different deadlines, application statuses and document requirements.

**Action:** Organise applications, checklists and deadlines in one mobile application.

**Promise:** A structured overview of university applications with local data storage and deadline reminders.

**Client feedback (paraphrased):** Managing multiple deadlines, Excel spreadsheets and different document requirements is difficult.

See [Product Card](product.md).

## Decision and Recommendation

| Area | Summary |
|---|---|
| Decision | Select a practical approach for managing university applications within the course scope. |
| Options compared | Existing spreadsheets, general productivity tools and a dedicated mobile application. |
| Recommendation | Develop a dedicated, offline-first Flutter application with SQLite storage. |
| First slice estimate | Retrospective estimate: O = 6 h, M = 10 h, P = 18 h. Expected effort = 10.67 team hours; estimated range = 6.67–14.67 hours. |
| Kill criterion | Reconsider the product if fewer than three of five planned usability test participants prefer it to their existing approach. |

See:
- [Decision](decision.md)
- [Options](options.md)
- [Recommendation](recommendation.md)

## First Slice and What Comes Next

| Slice | User Stories |
|---|---|
| Sprint 2: First slice | US-01: Manage applications; US-02: Navigate and view applications; US-03: Search and filter; US-04: View application details; US-05: Manage document checklists; US-06: View upcoming deadlines. |
| Sprint 3: Next | US-07: Calendar; US-08: Deadline notifications; US-09: Application statistics. |
| Later | Potential cloud synchronisation and data export. |

### Course Requirements

| Course requirement | Story or slice |
|---|---|
| Home screen | US-02, US-06 |
| Universities screen | US-02, US-03 |
| Application details screen | US-04, US-05 |
| API connection | Not implemented; lecturer clarification required. |
| Authentication | Not implemented; proposed local-only architecture requires lecturer approval. |

See:
- [User Stories](stories.md)
- [Sprint Plan](sprints.md)

## Technical Approach

| Layer | Technology / Tool | Justification |
|---|---|---|
| Frontend | Flutter and Dart | Cross-platform development |
| Backend | Local application logic | No remote server required |
| Data Storage | SQLite (sqflite) | Persistent local storage |
| Authentication | None | Proposed single-user architecture |
| External APIs | None currently | Manually entered application data |
| State Management | AppState / ChangeNotifier | Reactive application state |
| Coding Agent | Not confirmed | Instructions maintained in AGENTS.md |
| Test Devices | iPhone 17 simulator | Initial iOS verification; physical device testing pending |

See:
- [Architecture](../ARCHITECTURE.md)
- [Agent Instructions](../AGENTS.md)
- [ADR-0001](decisions/0001-local-storage-no-login.md)

## Data, Rules and Accessibility

Application records, deadlines, tuition fees, scholarship information, statuses and document checklist entries are stored locally on the device. No user account or remote database is currently implemented.

- [x] Personal data — application records may contain personal information.
- [ ] Sensitive data — not intentionally collected.
- [x] Users who may be children — some prospective bachelor's applicants may be under 18.
- [ ] Payments — no payment functionality.
- [x] Product claims — functionality and reliability require testing.
- [x] Accessibility — readable text, contrast, accessible controls and screen reader support should be verified.
- [ ] AI features — no user-facing AI functionality.

See [Data Inventory](data-inventory.md).

## Mock-ups and Usability Test

The main user journey covers the Home screen, Universities screen, application form and application details.

Screen references and usability test results will be documented in [Usability Validation](discovery/validation.md).

A five-participant usability test is planned. No completed usability test results are currently available.

## Risks and Challenges

| Risk | Likelihood | Impact | Mitigation and verification |
|---|---|---|---|
| Low user adoption | M | H | Validate with five prospective users. |
| Loss of local data | M | H | Verify persistence and assess backup options. |
| Notification failures | M | H | Test reminders on physical devices. |
| Platform-specific issues | M | H | Test on Android and iOS devices. |
| Unresolved course requirements | H | H | Obtain lecturer feedback on API and authentication. |
| Incomplete accessibility | M | M | Verify text scaling, contrast and screen reader navigation. |

Document revision: 2026-12-08.
