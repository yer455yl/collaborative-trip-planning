# Ten Week Individual Plan and Risk Register

## Effort estimate

This is my individual plan for the remaining course work. The estimate is 8 hours per week × 10 weeks = 80 hours. It excludes October research and the prior DIP-42 budget core. A work item marked “done in this branch” is backed by code or files here; the rest is scheduled work, not completed evidence. Week numbers are relative to the agreed PA2 work start because no course calendar dates were supplied with the criteria.

| Week | Sprint / milestone | Individual tasks | Effort | Dependency / checkable result |
|---:|---|---|---:|---|
| 1 | Requirements baseline | Refine budget/editor requirements and acceptance tests; review exact cost-unit interface | 8 h | SRS and teammate agreement; FR-PA2 IDs traced to tests |
| 2 | Architecture and risk baseline | Record architecture views/ADRs, Kazakhstan applicability questions and risk estimates | 8 h | Team architecture and supervisor applicability discussion; editable sources checked |
| 3 | Budget core PA2 slice | Add local draft snapshot, edit/cancel and stale version guard | 8 h | Existing Dart core; unit tests pass. **Done in this branch** |
| 4 | Reproducible verification | Add boundary tests, run analyzer/core/example, capture actual output | 8 h | Dart SDK; **code/tests run in this branch** |
| 5 | Trip input integration | Implement form validation and typed mapping from form inputs to TripBudget | 8 h | Flutter shell and team API contract; planned |
| 6 | Editor integration | Connect add/remove/replace preview to editor UI and show errors/differences | 8 h | Flutter editor and selected mockups; planned |
| 7 | Versioned save integration | Send expected version; display server conflict and reload without overwriting latest state | 8 h | Yerassyl’s command contract; planned, server side remains teammate-owned |
| 8 | Collaborative controls | Add voting controls and retry-safe client actions; verify own UI boundary | 8 h | Membership/vote API, owned by backend teammate; planned |
| 9 | Client test pass | Run client tests on agreed Android/iOS/web targets, capture viewport/keyboard checks and defects | 8 h | Runnable Flutter package/build matrix; planned |
| 10 | Review and demonstration | Fix highest-priority owned defects; regenerate report and prepare reproducible demo | 8 h | Reviewer feedback and stable integrated build; planned |

### Major task estimate

| Work package | Hours | State |
|---|---:|---|
| Requirements/backlog and traceability | 8 | PA2 package drafted; review still due |
| Architecture, diagrams, two ADRs | 8 | PA2 package drafted; diagram export review still due |
| Dart local draft lifecycle and tests | 8 | Implemented in this branch |
| UI/form/editor integration | 16 | Planned |
| Versioned server-save client integration and conflict UX | 8 | Planned; server command is a dependency, not my backend task |
| Voting controls | 8 | Planned |
| Client/platform verification and fixes | 16 | Planned |
| Demo and final evidence/report | 8 | Planned |
| **Total** | **80** | **10 weeks × 8 hours** |

## Sprint plan and dependencies

Sprint A (weeks 1–2) establishes requirements, architecture, standards applicability and risks. Sprint B (weeks 3–4) proves local budget arithmetic and draft state; this branch completes that limited slice. Sprint C (weeks 5–7) integrates the form/editor and versioned save boundary after the Flutter and backend interfaces are available. Sprint D (weeks 8–10) covers voting UI, client verification, defect repair and demonstration. Key cross-owner dependencies are the Flutter shell from Sayakhat and the authoritative versioned save/permission contract from Yerassyl. I do not take ownership of backend, Supabase/RLS, AI generation or maps.

## Risk method

Probability and impact are planning estimates, not observed frequencies. Qualitative score is Probability × Severity, each from 1 to 5. Estimated cost is a contingency planning value in KZT, not an approved budget or actual expenditure. For engineering effort exposure, the model uses an explicit planning rate of 4,000 KZT/hour solely to translate likely rework hours; expected exposure is probability × cost. Provider risk is expressed as a capped test allowance. No user payment is authorized or predicted.

| ID | Risk and trigger | Prob. | Severity | Score | Estimated cost (KZT) | Owner | Mitigation / response |
|---|---|---:|---:|---:|---:|---|---|
| R-PA2-01 | Flutter/backend interfaces arrive late, blocking integration | 4/5 (0.80) | 4/5 | 16/25 | 64,000 (16 h × 4,000) | Zukhra for client boundary; interface owner for API | Freeze a small typed payload early; keep local PoC independent; escalate unresolved contract at week 5; record stubbed checks as not integrated |
| R-PA2-02 | Unknown, stale or wrongly normalized prices make an estimate falsely appear complete | 3/5 (0.60) | 5/5 | 15/25 | 32,000 (8 h × 4,000) | Zukhra for client tests; catalog/backend owners for sources | Require source/check date/currency/unit; keep null distinct from zero; test duplicates, missing categories and per-person normalization; server revalidates |
| R-PA2-03 | Concurrent editor changes are lost if save API is not atomic/versioned | 3/5 (0.60) | 5/5 | 15/25 | 32,000 (8 h × 4,000) | Backend owner for authoritative command; Zukhra for client handling | Carry expected version; no client-only claim of safety; conflict test with two clients before acceptance; preserve/reload latest server state |
| R-PA2-04 | No runnable Flutter package/build matrix is available by client verification week | 4/5 (0.80) | 4/5 | 16/25 | 64,000 (16 h × 4,000) | Zukhra for own integration/tests; shell owner for app build | Maintain pure Dart tests; agree the shell milestone; use remaining time on testable adapters; report UI/platform verification Not run if blocked |
| R-PA2-05 | Provider usage creates unplanned test expenditure | 2/5 (0.40) | 3/5 | 6/25 | 10,000 capped test allowance | Provider owner; Zukhra records client test conditions | Prefer deterministic fixtures for module tests; record live usage separately; require team-set quota before live experiments |
| R-PA2-06 | Scope expands to backend or other members’ modules and reduces time for owned work | 3/5 (0.60) | 4/5 | 12/25 | 48,000 (12 h × 4,000) | Zukhra and team coordinator | Keep task boundaries in backlog; raise dependencies instead of implementing foreign modules; defer visual polish before core test coverage |

The most urgent risks are interface availability, data completeness and stale concurrent saves. This local PoC reduces arithmetic and cancel-flow uncertainty but does not reduce backend authorization or concurrency risk until integration tests run.

## Responsibility boundary

My planned ownership: trip input and field validation; budget calculation and constraints; itinerary editing and recalculation; collaborative planning/voting controls in my client; client tests; requirements and documentation. PA2 implementation currently covers only budget calculation and preview. Supabase, backend, RLS, AI generation and map implementation remain outside this individual slice.
