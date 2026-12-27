# Architecture and Design Decisions

## Scope and rationale

The project retains a Flutter/Dart client, Supabase/PostgreSQL backend and provider adapters as the team design. This PA2 contribution is only the client-side deterministic budget calculation and edit-preview boundary. It is a small pure Dart module that can be imported by the future client. It accepts explicit prices, units, quantities, dates and provenance; it does not fetch prices, invoke AI, call maps, authorize users or persist data.

The module converts decimal KZT strings to integer minor units, validates trip inputs, normalizes group and per-person costs, checks duplicates and required categories, and calculates whole-trip/day/category totals and remaining budget. `BudgetDraft` keeps an immutable local snapshot and expected itinerary version. Its save preparation returns a payload only for a complete within-limit preview at the same local version. The backend must still independently validate access, source freshness, policy and current version before committing.

## Architecture views

The system context view is [system-context.drawio](../../diagrams/system-context.drawio) with PNG [system-context.png](../../diagrams/system-context.png). It identifies travelers, the collaborative planner and external identity, AI, map and curated-place dependencies. The use-case view is [use-case.drawio](../../diagrams/use-case.drawio) with PNG [use-case.png](../../diagrams/use-case.png); the budget slice is inspect preview, edit and confirm, with cancel and stale-save failure paths. The component view is [overall-components.drawio](../../diagrams/overall-components.drawio) with PNG [overall-components.png](../../diagrams/overall-components.png); it locates the Dart budget core in the client and separates server-authoritative save from local calculation. Existing sources are shared project artifacts and do not imply that all components are implemented.

This package adds the budget draft state view [budget-draft-state.drawio](diagrams/budget-draft-state.drawio) and [budget-draft-state.png](diagrams/budget-draft-state.png). It shows: Saved snapshot → Local editing → Preview/validation → (a) Cancel returns without writing, (b) matching version and complete within-budget data creates a guarded save request, (c) version mismatch blocks submission and requires reload, and (d) invalid/incomplete/out-of-budget data remains an unsaved draft. It does not show a successful persisted save because no backend is integrated.

Relevant existing UX artifacts are the [budget screen](../../ux/S15-budget.png) and [edit preview screen](../../ux/S16-edit-preview.png). They are static design references. They do not represent a running Flutter UI. The demonstration artifact is the Dart CLI preview and automated tests; no separate JavaScript implementation is included.

## Architecture Decision Records

### ADR PA2-01: Store supported KZT amounts as integer minor units

**Status:** Accepted for the standalone budget core.
**Context:** Decimal arithmetic must remain exact across Dart VM and web. A KZT estimate can have two fractional digits in existing database design.
**Decision:** Parse decimal strings into integer minor units and reject values with more than two decimal places or outside the supported `numeric(12,2)` bound. Normalize per-person amounts by traveler count and explicit quantity; do not infer room/night quantities.
**Alternatives:** Binary floating point is concise but can introduce rounding drift. Decimal packages add a dependency and package setup. Storing only integer whole KZT loses supported fractional precision.
**Trade-offs:** Integer operations are exact and dependency-free, while adapters must respect scale and never multiply already-normalized whole-party database values twice. The current approach is limited to two fractional places and KZT; other currencies need an explicit conversion and rounding policy.

### ADR PA2-02: Keep edits in an immutable local draft with optimistic version check

**Status:** Accepted for local preview; backend protocol remains an integration dependency.
**Context:** An invalid or cancelled edit must not alter the shared plan, and two editors may work from different itinerary versions.
**Decision:** `BudgetDraft` stores an immutable saved snapshot and expected version, builds a separate immutable working list, recalculates after edits, and blocks local submission preparation if the supplied current version differs. A cancelled draft cannot be prepared for saving. The payload carries the expected version.
**Alternatives:** Mutate the saved list in place and attempt rollback; save each edit immediately; or rely on last-write-wins. Rollback is error-prone, immediate saves expose partial work, and last-write-wins can lose edits.
**Trade-offs:** Local state stays isolated and conflict intent is explicit. The client guard cannot prevent a race after local comparison; the server must enforce the expected version atomically and return authoritative state on conflict. Network, authorization and server conflict behavior remain unimplemented and untested.

## Proof of concept

The PoC is the existing Dart calculator plus the new `BudgetDraft` in `src/planning_core/budget.dart`. The original calculator is prior DIP-42 work. The PA2 change is limited to local draft lifecycle/version guarding and its tests. It can be run with Dart 3.11.3 and has no package dependencies. Its scope is a pure module, not a runnable mobile application or production service.

## Standards applicability

The architecture views are organized around the actor/system boundary, budget preview use case, component responsibilities and draft state transitions. This maps the design to ISO/IEC/IEEE 42010:2022 architecture description concepts and stakeholder concerns without claiming full conformance. The requirement IDs and traceability matrix follow the applicable intent of ISO/IEC/IEEE 29148:2018. Links and Kazakhstan applicability discussion are in [requirements and backlog](requirements-and-backlog.md).
