# Requirements and Prioritised Backlog

## Scope

This individual PA2 slice is the deterministic budget calculation and preview module. The existing requirement baseline remains in [the project SRS](../../requirements-specification.md). The IDs below refine FR-05, FR-06 and NFR-11 for this module and introduce no competing project-wide IDs. Acceptance tests here are local Dart checks, not end-to-end product tests.

## Functional requirements

| ID | Priority | Requirement | Measurable acceptance criterion | Verification |
|---|---|---|---|---|
| FR-PA2-01 | Must | The module shall parse nonnegative KZT inputs into integer minor units without binary floating-point arithmetic or silent rounding. | Inputs with 0–2 decimal places return the exact minor-unit value; negative, malformed, >2-decimal and out-of-range input is rejected. | BUD-01–08 |
| FR-PA2-02 | Must | The module shall calculate known whole-trip, per-day and per-category amounts and remaining budget. | For a fixed fixture of 1,000.00 KZT group meal + 250.00 KZT per-person activity for 2 travelers, total is 1,500.00 KZT; daily/category sums reconcile exactly and remaining is limit minus total. | BUD-09–18, BUD-29 |
| FR-PA2-03 | Must | The module shall distinguish unknown/incomplete prices from explicit free entries and prevent incomplete estimates from receiving a valid-budget verdict. | Null price or missing source/check date yields incomplete; explicit zero with provenance is included as zero; a complete price above the limit is out of budget. | BUD-19–24 |
| FR-PA2-04 | Must | The module shall reject duplicate item IDs and duplicate economic charge keys. | Either duplicate causes a deterministic input rejection before a result is returned. | BUD-25–26 |
| FR-PA2-05 | Must | The module shall preview add/remove/replace edits without mutating the saved input and shall recompute affected totals. | Preview after replacement matches a fresh full calculation; the supplied saved list and line objects retain their original values. | BUD-30, BUD-35–36 |
| FR-PA2-06 | Must | A local draft shall cancel without changing its saved snapshot and shall prepare a save payload only if its expected version matches the current version. | Cancel restores the initial local snapshot and blocks further save; mismatch raises a stale-draft error; a matching complete within-limit draft returns its expected version and immutable lines. | BUD-37–40 |
| FR-PA2-07 | Must | The module shall reject invalid dates, trip parameters, quantities and arithmetic overflow. | Inputs outside inclusive trip dates, reversed dates, non-calendar dates, nonpositive travelers/limit/quantity and overflow are rejected. | BUD-09–12, BUD-27–28, BUD-42 |

## Non-functional requirements

| ID | Priority | Requirement | Measurable acceptance criterion | Verification |
|---|---|---|---|---|
| NFR-PA2-01 | Must | Arithmetic shall be deterministic and exact for supported KZT precision. | All amount operations use integer minor units; analyzer reports no issues; fixed fixture totals match exact expected integers. | BUD-01–18; `dart analyze` |
| NFR-PA2-02 | Must | Draft preview shall be local, side-effect free and independent of network/provider availability. | Unit tests run with no external packages or network; preview and cancel never write saved input. | BUD-30, BUD-35–40 |
| NFR-PA2-03 | Must | The client module shall not be treated as an authorization or persistence boundary. | Save preparation includes expected version; documentation states server must recheck membership, freshness, constraints and version before commit. | Source review; future integration test UAT-03 |
| NFR-PA2-04 | Should | The core shall stay usable by the future Flutter/Dart client without external package dependencies. | Source compiles and analyzes as standalone Dart 3.11.3 without a package manifest. | Analyzer and CLI test run |

## Traceability

| Requirement | Project baseline | Scenario/component | Test evidence |
|---|---|---|---|
| FR-PA2-01, NFR-PA2-01 | FR-06, NFR-11 | Parse and normalize money | BUD-01–08 |
| FR-PA2-02 | FR-06 | Budget calculator | BUD-13–18, BUD-29 |
| FR-PA2-03 | FR-04, FR-06, NFR-11 | Completeness and provenance | BUD-19–24 |
| FR-PA2-04 | FR-05 | Charge identity validation | BUD-25–26 |
| FR-PA2-05 | FR-05, FR-06 | Preview edit | BUD-30, BUD-35–36 |
| FR-PA2-06, NFR-PA2-02/03 | FR-05, NFR-04/10 | Local draft and save boundary | BUD-37–40; server conflict handling is planned, not tested |
| FR-PA2-07 | FR-02, FR-04, FR-06 | Input and arithmetic guards | BUD-09–12, BUD-27–28, BUD-42 |

## Prioritised backlog

| Rank | Item | Priority | Estimate | Dependency | State at this PA2 slice |
|---:|---|---|---:|---|---|
| 1 | Exact KZT calculation, provenance, completeness and totals (DIP-42 baseline) | Must | 16 h prior work | Cost-unit contract | Already implemented before PA2; retested, not claimed as new |
| 2 | Local edit session, cancel, stale version guard and immutable submission | Must | 8 h PA2 | Existing calculator | Implemented in this branch |
| 3 | Typed adapter from Flutter editor to budget core | Must | 8 h | Flutter module contract | Planned |
| 4 | Server-side membership/version/cost revalidation and atomic save | Must | 8 h (Zukhra client integration; backend owner implements server) | Backend command/API agreed by Yerassyl | Planned, shared dependency |
| 5 | Trip creation form validation and visible budget feedback | Must | 8 h | Flutter shell and form ownership | Planned |
| 6 | Client tests on agreed Android/iOS/web targets | Must | 8 h | Runnable Flutter package | Planned; no build matrix exists here |
| 7 | Collaborative voting controls and retry behavior | Must | 8 h | Membership and vote command contract | Planned |
| 8 | Accessibility, layout polish and demo evidence | Should | 8 h | UI components | Planned |

The ranking is an individual backlog view; it does not replace team-wide tasks or assign backend work to me. Planned entries are not reported as complete.

## Standards and Kazakhstan applicability

ISO/IEC/IEEE 29148:2018 is used as requirements-engineering guidance: unique IDs, testable statements, priorities, traceability and verification criteria. This small individual subset does not claim formal conformance to the full standard. ISO/IEC/IEEE 42010:2022 is used to name stakeholder concerns and keep the context, use-case, component and draft-state views consistent; the package does not claim a complete conformant architecture description.

For a Kazakhstan-facing service, the design must account for the Law of the Republic of Kazakhstan “On Personal Data and Their Protection” (No. 94-V, 21 May 2013, updated text) when user/account/trip data is collected; the design flags consent, purpose limitation, access control, confidentiality and Kazakhstan-hosted storage as matters for the team/operator to verify before deployment. The app does not yet process production personal data and this student design is not legal advice. The Digital Code of the Republic of Kazakhstan (No. 255-VIII, 9 January 2026) should be checked for applicable electronic-document and digital-service provisions; the former standalone Electronic Document and Electronic Digital Signature law is marked repealed by that Code in Adilet. A supervisor/operator applicability review remains open.

## References

1. ISO, “ISO/IEC/IEEE 29148:2018, Systems and software engineering — Life cycle processes — Requirements engineering,” https://www.iso.org/standard/72089.html (accessed 27 Dec. 2026).
2. ISO, “ISO/IEC/IEEE 42010:2022, Software, systems and enterprise — Architecture description,” https://www.iso.org/standard/74393.html (accessed 27 Dec. 2026).
3. Republic of Kazakhstan, “On Personal Data and Their Protection,” Law No. 94-V (21 May 2013), Adilet, https://old.adilet.zan.kz/eng/docs/Z1300000094 (accessed 27 Dec. 2026).
4. Republic of Kazakhstan, “Digital Code of the Republic of Kazakhstan,” Code No. 255-VIII (9 Jan. 2026), Adilet, https://old.adilet.zan.kz/eng/docs/K2600000255 (accessed 27 Dec. 2026).
