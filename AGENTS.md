# Rules for coding agents

- Architecture: `ARCHITECTURE.md`. Decisions: `docs/decisions/`.
  Notes and work log: `NOTES.md`. Criteria: `ACCEPTANCE.md`.
- Screens change data only through `AppState`.
- Do not add dependencies without asking.
- Do not delete or weaken tests.
- Run `flutter analyze` and `flutter test` before saying a change works.
- State agent use in the pull request.
