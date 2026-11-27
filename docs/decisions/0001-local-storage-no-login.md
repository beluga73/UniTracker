# ADR-0001: Local storage, no login

Date: 2026-12-07
Status: proposed

## Context

The first proposal included registration and Firebase. The app is used by one
person on their own phone, and no instructor requirement for accounts is known.

## Decision

Keep all data on the device in SQLite. No accounts and no server.

## Consequences

Less setup and no personal data leaves the phone. Data is not synced and is
lost if the app is removed. Revisit if accounts are required.
