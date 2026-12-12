# Data Inventory — UniTracker

## Data Inventory

| Data | Purpose | Storage | Personal Data |
|---|---|---|---|
| University and programme | Identify applications | Local SQLite | Potentially |
| Application deadlines | Deadline tracking | Local SQLite | Potentially |
| Tuition fees and scholarship information | Financial planning | Local SQLite | Potentially |
| Application status | Progress tracking | Local SQLite | Potentially |
| Document checklist | Track required documents | Local SQLite | Potentially |
| Reminder schedule | Deadline notifications | Device notification system | Potentially |

## Data Collection and Processing

- Application information is entered by the user.
- Application records are stored locally on the device.
- Deadline reminders are processed locally.
- Document checklists track requirements and completion
  status rather than storing actual document files.

## Data Retention and Deletion

- Application records are retained until deleted
  by the user.
- Deleting an application also removes its associated
  document checklist.
- Removing the application may result in the loss
  of locally stored data.

## Privacy and Data Minimisation

- Only information necessary for university application
  management should be collected.
- Users should avoid entering unnecessary sensitive
  personal information.
- Real personal data should not be included in test
  datasets or public repository screenshots.

## Privacy Risks

- Loss of locally stored data.
- Access to application information by other people
  using the same device.
- Potential exposure of application information
  through notification previews.

## Related Documents

- [Architecture](../ARCHITECTURE.md)
- [Product Card](product.md)
- [User Stories](stories.md)
- [Architecture Decision](decisions/0001-local-storage-no-login.md)
