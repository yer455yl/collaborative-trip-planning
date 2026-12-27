# Verification Plan and Recorded Results

## Scope and baseline

The baseline before PA2 is the standalone Dart budget core under DIP-42, which already implemented exact KZT parsing, totals, completeness checks and pure edit preview. Its prior 34 deterministic checks are not new PA2 implementation. The PA2 change adds a local draft snapshot, explicit cancel behavior, expected-version comparison and guarded immutable submission preparation. The project does not currently have a `pubspec.yaml` or complete Flutter application, so no Flutter, device, backend, RLS, provider or end-to-end result is claimed.

Target conditions for this repeatable module check: macOS arm64; Dart 3.11.3; Node.js test runner; repository checkout at the PA2 branch; no network dependency. The browser proof of concept is compiled from the same Dart budget module and served locally. Its data is a synthetic fixture (two travelers; 20,000 KZT limit; 10,000 KZT group accommodation plus a 2,500 KZT per-person activity). It is not a real price quote.

## Verification cases and baseline metrics

| Metric / case | Baseline | Acceptance target | Condition and evidence |
|---|---|---|---|
| Analyzer | No earlier report is treated as a new result | Zero analyzer issues in changed budget/test/demo sources | `dart analyze …` |
| Deterministic budget tests | DIP-42 had 34 checks | All 42 current checks pass; identify the new draft cases separately | `dart run tests/planning_core/budget_test.dart` |
| Trusted-snapshot helper regression | Existing helper had 27 checks (team-owned helper; not my new PA2 code) | 27 pass after budget change | `node --test tests/server/planning-guard.test.mjs` |
| Calculation fixture | Prior CLI example: 7,500 KZT / 2,500 KZT remaining | Preserve exact baseline | `dart run examples/budget_preview.dart` |
| Browser edit | No prior browser proof is claimed | Change 2,500.00 to 3,500.25 KZT/person for two travelers: total 17,000.50 and remaining 2,999.50 | Local Dart-to-JavaScript demo; observed in Chrome |
| Stale draft | No prior local version guard | Version 4 draft against current version 5 is blocked | Demo “Simulate stale version” then “Prepare versioned save”; observed error |
| Invalid precision | No prior browser interaction result is claimed | `1.001` is rejected; working preview stays unchanged | Browser demo input; observed `FormatException` |
| Cancel and valid save preparation | No server persistence baseline | Cancel blocks draft; matching version 4 can prepare payload; no save is represented as persisted | Unit tests and manual browser demo |
| Product quality | No Flutter app or production baseline | Establish only after app and approved test environment exist | UAT/performance/SUS cases remain Not run |

## Recorded execution results

Executed on 27 December 2026 in the local repository:

- `dart analyze src/planning_core tests/planning_core examples/budget_preview.dart web/budget_preview.dart` — **No issues found!**
- `dart run tests/planning_core/budget_test.dart` — **42/42 deterministic budget checks passed.** This includes the prior 34 calculator checks plus 8 new draft/version cases: edit isolation, per-person recalculation, cancel, stale rejection, immutable guarded submission, incomplete/over-limit rejection, invalid edit preservation and negative version rejection.
- `dart run examples/budget_preview.dart` — **Estimated total: 7500.0 KZT; Remaining: 2500.0 KZT; Within estimated budget: true.** This is the synthetic original example.
- `node --test tests/server/planning-guard.test.mjs` — **27 passed, 0 failed.** This is a regression check of the pre-existing helper owned outside my module; it does not test Supabase, RLS, HTTP or database execution.
- Browser check at `http://127.0.0.1:8765/budget_preview.html`: initial 15,000.00/5,000.00 KZT; editing activity price to 3,500.25 KZT/person showed 17,000.50 total and 2,999.50 remaining; stale version rejected with “Draft is stale; reload the latest trip before saving”; malformed 1.001 input rejected. The demo runs the compiled Dart core, not a second JavaScript calculator.
- Additional browser checks: at matching version 4, the original complete fixture prepared an immutable payload and explicitly stated that nothing was persisted; cancelling a changed draft returned the preview to the original 15,000.00 KZT and blocked save preparation; 6,000 KZT/person produced 22,000.00 total and -2,000.00 remaining. These are local fixture results, not integration results.

## Demonstration and later evaluation protocol

From the repository root, compile and serve the demo:

```sh
dart compile js web/budget_preview.dart -o web/budget_preview.js
python3 -m http.server 8765 --directory web
```

Open `http://127.0.0.1:8765/budget_preview.html`. Preview an edit, simulate a stale version, prepare a matching-version payload, and cancel. The process only runs locally and makes no write to a backend. Stop the server with Ctrl+C.

For the later client evaluation, record commit, exact device/browser/OS, build, viewport, party size, fixture, network and version for each case; reset state between attempts; retain failures and defects; compare outputs with hand-calculated integer-minor-unit fixtures. For performance, use a separately approved live integration protocol. Do not infer system latency, savings or usability from this local demo. The team evaluation plan sets future generation, peer-update, manual-baseline and SUS protocols; they are not executed here.
