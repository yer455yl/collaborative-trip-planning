# AI Use Statement and Log

I used OpenAI ChatGPT/Codex as an AI-assisted development tool for this PA2 work. It helped inspect and summarize the supplied assignment criteria and repository, draft/edit English documentation, propose test cases, implement the new local Dart budget draft/version guard and browser demo, run the requested tools/tests, and prepare the Word report. I reviewed the code, test outputs, source links and document claims against the repository and observed execution results. The tool did not access participant-level survey records or credentials.

The previous DIP-42 budget core and its 34 checks predate this PA2 change and are attributed as prior work. New PA2 code is limited to the `BudgetDraft`/`BudgetDraftSubmission` additions and their added tests; the browser demo is a Dart UI compiled to JavaScript and calls that same module. The text and artifacts remain my responsibility to understand and verify before submission.

## Work log

| Date | Tool and purpose | Work product |
|---|---|---|
| 27 Dec. 2026 | ChatGPT/Codex repository and document analysis | Identified prior DIP-42 core, branch baseline, current criteria, missing patch/report files and existing project artifacts |
| 27 Dec. 2026 | ChatGPT/Codex code assistance | Added local draft state and tests in `src/planning_core/budget.dart` and `tests/planning_core/budget_test.dart` |
| 27 Dec. 2026 | ChatGPT/Codex authoring | Drafted PA2 requirements, architecture/ADRs, plan/risk register, verification record and this report |
| 27 Dec. 2026 | ChatGPT/Codex demo assistance | Added an accessible browser view compiled from the Dart budget module; manually exercised edit, stale, invalid-input and cancel flows |

No supervisor feedback, teammate review or user study is claimed in this log. The original prompts and outputs are in the current Codex conversation; no private response data or secrets are placed in the repository.
