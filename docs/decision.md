# Product Decision — UniTracker

## Decision Statement

Determine which solution best addresses the needs of
students managing multiple university applications,
deadlines and required documents.

## Decision Owners

- Viktoriia Melnyk — Internal Client Representative.
- Mikhail Bialou — Technical Implementation Representative.

## Decision Constraints

- Two-person project team.
- Limited development time within three project sprints.
- No subscription costs for students.
- Simple and intuitive application management.
- Support for university-specific document checklists.
- Persistent application data storage.

## Decision Deadline

Target milestone: Sprint 1
(23–29 November 2026).

Target deadline: 29 November 2026.

## Options Compared

| Criteria | Excel / Google Sheets | General Productivity App | UniTracker |
|---|---|---|---|
| New software development | Not required | Not required | Required |
| Application management | Manual | Configurable | Dedicated |
| Deadline tracking | Manual or configurable | Supported | Integrated |
| Document checklists | Manual | Configurable | University-specific |
| Application status tracking | Manual | Configurable | Integrated |
| Application statistics | Manual configuration | Tool-dependent | Integrated |
| Initial user configuration | Required | Required | Minimal |
| Development effort | None | None | Required |

## Reasons for Rejecting Alternatives

### Option A — Excel / Google Sheets

Does not provide a dedicated university application
workflow without manual configuration.

### Option B — General Productivity App

Requires users to adapt general-purpose features
to university-specific application requirements.

### Option C — UniTracker (Selected)

Provides a dedicated workflow that combines application
management, deadline tracking, document checklists
and application statistics.

## Decision Rationale

The selected solution addresses the three identified
discovery findings:

- D-01: Difficulty managing multiple deadlines.
- D-02: Reliance on spreadsheets.
- D-03: Different document requirements across universities.

## Trade-offs

- Additional development and maintenance effort.
- Limited functionality outside university applications.
- User adoption depends on usability and perceived value.

## Kill Criterion

Proposed validation with five prospective students:

If fewer than three participants prefer UniTracker
over their existing application management method
after completing the main user journey, reconsider
further development of the dedicated application.

This criterion is proposed before the planned
validation test. The test has not yet been conducted.

## Decision Status

The dedicated mobile application has been implemented.
Formal client confirmation and comparative usability
validation remain pending.

## Related Documents

- [Project Proposal](proposal.md)
- [Problem Statement](problem.md)
- [Product Card](product.md)
- [Client Log](client-log.md)
- [Sprint Plan](sprints.md)
- [Technical Architecture](../ARCHITECTURE.md)
- [Architecture Decision](decisions/0001-local-storage-no-login.md)
