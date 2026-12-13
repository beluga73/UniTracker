# Project Proposal — UniTracker

## Project Name

UniTracker — University Application Tracker

## Team Members

| Full Name | GitHub Username | Role |
|---|---|---|
| Viktoriia Melnyk | Brunette0208 | Product Discovery, Requirements and Documentation |
| Mikhail Bialou | beluga73 | Lead Developer and Technical Implementation |

## Client

Viktoriia Melnyk — AGH student, prospective master's
applicant and internal client representative.

Discovery is based on informal conversations with
three potential users. Exact meeting dates were not
recorded. Feedback is planned for sprint reviews. The internal client representative bases product
feedback on the documented interview findings.

[Client Log](client-log.md)

## Problem Statement

Prospective university students applying to multiple
institutions struggle to manage different deadlines,
admission requirements and documents. Information is
scattered across websites, spreadsheets and personal
notes, increasing administrative effort and the risk
of missing important deadlines.

[Problem Statement](problem.md)

## Evidence So Far

| Area | Summary | Evidence |
|---|---|---|
| Conversations | Three potential users: one prospective bachelor's applicant and two friends. | [Insights](discovery/insights.md) |
| Key findings | D-01: Deadlines; D-02: Fragmented information; D-03: Document requirements. | [Insights](discovery/insights.md) |
| Riskiest assumption | Students prefer a dedicated application over their current methods. | [Assumptions](discovery/assumptions.md) |
| Test and stop criterion | Planned test with five users; reconsider if fewer than three prefer UniTracker. | [Validation Plan](discovery/assumptions.md) |
| Result and decision | Continue development; usability validation pending. | [Recommendation](recommendation.md) |
| Still open | User adoption, usability and reminder effectiveness. | [Assumptions](discovery/assumptions.md) |

## Who Uses, Chooses and Pays

| Role | Who | Primary Need |
|---|---|---|
| Uses | Prospective university students | Application organisation |
| Chooses | Students | Convenience and reliability |
| Pays | No paying customer | Free access |
| Could block | App distribution platforms | Platform and privacy requirements |
| Affected, not paying | People sharing a device | Data privacy |

## What the App Promises

**For whom:** Prospective bachelor's and master's
degree students applying to multiple universities.

**Situation:** Managing multiple application deadlines,
admission requirements and documents across different
sources.

**Action:** Organise applications, track deadlines,
manage document checklists and monitor application
progress in one mobile application.

**Promise:** A clear overview of university applications
and their requirements, reducing the risk of missing
important deadlines.

**Quote:** No verbatim client quotation was recorded.

[Product Card](product.md)

## Decision and Recommendation

| Area | Summary |
|---|---|
| Decision | Select an application management approach within the course scope. Decision owner: Viktoriia Melnyk. Target deadline: 29 November 2026. |
| Options | Spreadsheets, general productivity applications and UniTracker. |
| Recommendation | Develop a dedicated mobile application with local storage. Client confirmation pending. |
| First slice estimate | O = 8 h, M = 16 h, P = 26 h. |
| Expected effort | E = (8 + 4 × 16 + 26) / 6 = 16.33 team hours. |
| Expected range | 10.33–22.33 team hours. |
| Kill criterion | Reconsider if fewer than three out of five test participants prefer UniTracker. |

The effort figures are planning estimates, not
recorded working hours.

[Decision and Options](decision.md) |
[Recommendation](recommendation.md)

## First Slice and What Comes Next

| Slice | User Stories |
|---|---|
| Sprint 2: First slice | US-01: Application management; US-02: Navigation; US-03: Search and filtering; US-04: Application details; US-05: Document checklist; US-06: Upcoming deadlines. |
| Sprint 3: Next | US-07: Calendar; US-08: Deadline reminders; US-09: Application statistics. |
| Later | Potential data export and synchronisation. |

### Course Requirements

| Requirement | Story or Slice |
|---|---|
| Home screen | US-02, US-06 |
| Universities screen | US-02, US-03 |
| Application details screen | US-04, US-05 |
| API connection | Not implemented |
| Authentication | Not implemented |

[User Stories](stories.md) |
[Sprint Plan](sprints.md)

## Technical Approach

| Layer | Technology / Tool | Justification |
|---|---|---|
| Frontend | Flutter and Dart | Cross-platform development |
| Backend | Local application logic | Offline operation |
| Data Storage | SQLite (sqflite) | Persistent local storage |
| Authentication | None | Single-user architecture |
| External APIs | None | User-entered application data |
| State Management | AppState / ChangeNotifier | Reactive application state |
| Coding Agent | Not confirmed | Rules documented in AGENTS.md |
| Test Devices | iPhone 17 simulator | Initial iOS verification; physical device testing pending |

[Architecture](../ARCHITECTURE.md) |
[Agent Instructions](../AGENTS.md) |
[Architecture Decision](decisions/0001-local-storage-no-login.md)

## Data, Rules and Accessibility

Application records, deadlines, tuition fees,
scholarship information, statuses and document
checklists are stored locally.

- [x] Personal data — application records may contain
  personal information.
- [ ] Sensitive data — not intentionally collected.
- [x] Users who may be children — some applicants
  may be under 18.
- [ ] Payments — no payment functionality.
- [x] Product claims — functionality requires testing.
- [x] Accessibility — readable text, sufficient contrast
  and accessible controls should be verified.
- [ ] AI features — no user-facing AI functionality.

Accessibility verification will focus on text scaling,
colour contrast, screen reader labels and sufficiently
large touch targets.

[Data Inventory](data-inventory.md)

## Mock-ups and Usability Test

### Implemented UI Screenshots

The following screenshots demonstrate the implemented
UniTracker interface running on an iOS simulator
with sample application data.

| Home | Universities | Add Application |
|:---:|:---:|:---:|
| <img src="screenshots/home.png" width="220"> | <img src="screenshots/universities.png" width="220"> | <img src="screenshots/add-application.png" width="220"> |
| US-02, US-06 | US-02, US-03 | US-01 |

| Application Details | Calendar | Statistics |
|:---:|:---:|:---:|
| <img src="screenshots/application-details.png" width="220"> | <img src="screenshots/calendar.png" width="220"> | <img src="screenshots/statistics.png" width="220"> |
| US-04, US-05 | US-07 | US-09 |

### Main User Flow

Home → Universities → Add Application →
Application Details.

### Usability Test

- Participants: five prospective university students.
- Tasks: create an application, set a deadline,
  update its status and complete a document checklist.
- Success criterion: at least three out of five
  participants prefer UniTracker over their existing
  application management method.
- Status: pending.

[Validation Plan](discovery/assumptions.md)

## Risks and Challenges

| Risk | Likelihood | Impact | Mitigation and Verification |
|---|---|---|---|
| Low user adoption | M | H | Validate with five prospective users. |
| Loss of local data | M | H | Verify data persistence after restarting the app. |
| Notification failures | M | H | Test scheduled reminders on physical devices. |
| Platform-specific issues | M | H | Test on Android and iOS. |
| Incomplete accessibility | M | M | Verify text scaling, contrast and screen reader support. |
| First slice exceeds estimated effort | M | M | Compare actual effort with the PERT estimate and prioritise core stories. |
| Incomplete course requirements | H | H | Obtain lecturer feedback. |

Document revision: 2026-12-13.
