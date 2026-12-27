# PA2 Individual Project Plan Requirements and Design

**Student:** Kabysheva Zukhra Yerzhankyzy
**Group:** SE-2409
**Project:** Development of a Mobile Application for Collaborative Trip Planning
**Supervisor:** Aigerim Kydyrbekova

This package records my PA2 design and plan for the budget calculation and preview module. The existing deterministic Dart budget core is prior DIP-42 work. The new PA2 code adds a local versioned draft lifecycle around that core; it does not implement the Flutter screens, server save, voting service, trip creation or the rest of the application.

## Package contents

- [Requirements and prioritised backlog](requirements-and-backlog.md)
- [Architecture, diagrams and decisions](architecture-and-decisions.md)
- [Ten-week plan, estimates and risk register](plan-and-risks.md)
- [Verification protocol and observed results](verification.md)
- [AI use log](ai-log.md)
- [Editable and rendered diagrams](diagrams/)
- Existing UX references: [budget view](../../ux/S15-budget.png), [edit preview](../../ux/S16-edit-preview.png)

## Current evidence boundary

The repository has a dependency-free Dart arithmetic core from DIP-42. PA2 adds local draft snapshots, recalculation after edits, cancel behavior, version mismatch detection and a version-guarded save payload. The latest test run and commands are recorded in `verification.md`. There is no Flutter package manifest or complete app in this repository, and no server integration is claimed.

The requested `PA2_Zukhra.patch` and `PA2_Kabysheva_Zukhra_SE-2409.docx` were not present in Downloads or the searched user files. The criteria document was present and was used as the assessment checklist. No course LMS upload was made.
