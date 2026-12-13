# User Stories — UniTracker

## Sprint 2: Managing Applications
30 November – 6 December 2026

### US-01 — Application Management

As a university applicant, I want to add, edit and
delete applications so that I can keep my records up to date.

Source: D-02.

Acceptance criteria:
- Given a valid university name and programme,
  when I save an application,
  then the application is stored.
- Given a missing university name or programme,
  when I attempt to save,
  then a "Required" message is displayed and nothing is saved.
- Given a scholarship above 100%,
  when I attempt to save,
  then the value is rejected.
- Given an existing application,
  when I edit or delete it,
  then the stored records are updated.

### US-02 — Navigation and Overview

As a university applicant, I want to navigate between
the Home and application list screens so that I can
easily access my applications.

Source: D-02.

Acceptance criteria:
- Given the application is open,
  when I navigate to the university list,
  then my stored applications are displayed.

### US-03 — Search and Status Filtering

As a university applicant, I want to search and filter
applications so that I can find relevant records.

Source: D-02.

Acceptance criteria:
- Given multiple applications,
  when I search for a university,
  then matching applications are displayed.
- Given applications with different statuses,
  when I select a status filter,
  then only applications with that status are displayed.

### US-04 — Application Details

As a university applicant, I want to view application
details and update the status so that I can monitor
my progress.

Source: D-02.

Acceptance criteria:
- Given an existing application,
  when I select it,
  then its details are displayed.
- Given an existing application,
  when I change its status,
  then the updated status is saved.

### US-05 — Document Checklist

As a university applicant, I want an individual
document checklist for each application so that
I can track required documents.

Source: D-03.

Acceptance criteria:
- Given an application with a document checklist,
  when I mark a document as completed,
  then the ready count is updated.
- Given a completed document,
  when I restart the application,
  then its completion status is preserved.

### US-06 — Upcoming Deadlines

As a university applicant, I want to see upcoming
deadlines so that I can prioritise my applications.

Source: D-01.

Acceptance criteria:
- Given unsent applications with future deadlines,
  when I open the Home screen,
  then their deadlines are displayed in chronological order.

## Sprint 3: Deadlines and Overview
7–13 December 2026

### US-07 — Calendar

As a university applicant, I want to view deadlines
in a calendar so that I can plan my applications.

Source: D-01.

Acceptance criteria:
- Given applications with deadlines,
  when I open the calendar,
  then the corresponding dates are marked.

### US-08 — Deadline Reminders

As a university applicant, I want deadline reminders
so that I do not miss submission dates.

Source: D-01.

Acceptance criteria:
- Given an unsent application with a deadline,
  when reminders are scheduled,
  then notifications are scheduled for 09:00,
  7, 3 and 1 days before the deadline.
- Given an application with scheduled reminders,
  when I mark it as sent or delete it,
  then its reminders are removed.

### US-09 — Application Statistics

As a university applicant, I want to view application
statistics so that I can monitor my overall progress.

Source: D-02.

Acceptance criteria:
- Given applications with different statuses,
  when I open the statistics screen,
  then an overview of applications by status is displayed.

## Related Documents

- [Acceptance Criteria](../ACCEPTANCE.md)
- [Sprint Plan](sprints.md)
- [Discovery Insights](discovery/insights.md)
- [Product Card](product.md)
