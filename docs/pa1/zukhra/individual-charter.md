# Individual charter — Kabysheva Zukhra, SE-2409

## 1   Individual project proposal

Three friends agree on a museum visit and then find a more expensive alternative. The organiser needs to know whether the new ticket price applies once or three times. The others need to see which visit they are voting on and whether the replacement has already been saved.

My part of the Flutter application covers this decision. I want a group planning a trip to Astana to see the cost of an edit before accepting it and to keep the last agreed itinerary if the edit fails.

## 1.1   Users and responsibilities

The main users are friends and families. The trip owner sets the group budget. Invited editors can suggest changes and vote. My supervisor and teammates need a reproducible example to check how the client handles a failed change.


| Team member | Work and handover |
| --- | --- |
| Kabysheva Zukhra SE-2409 | I validate trip inputs, calculate cost previews, build the editor and voting controls, and test the client. |
| Aman Yerassyl SE-2401 | Provides the authorised save and vote operations, version checks and stored trip data that my screens use. |
| Shauzat Sayakhat Anarbekuly SE-2431 | Provides the Flutter shell, generated draft, day view and map. We share the selected day and itinerary version. |


## 1.2   Objectives for Week 10

I will deliver a form that rejects invalid trips, match all reference totals in the budget tests and demonstrate that two clients recover the same saved plan after a conflict. The acceptance cases in Section 6 define how I will check each objective.

## 6   Scope and success criteria

The team MVP covers trip creation, a generated itinerary, an estimated budget, a map and collaborative editing with votes. My work starts with the trip form and continues when the draft arrives. I pass the saved day to the map. Generation, map rendering and database permissions belong to the other modules.

I exclude payments, debt settlement, live price guarantees, subgroup routes, chat and automatic changes based on the winning vote. The first version uses Astana and KZT.

## 6.1   Worked budget example

For a two-day trip, three people set a limit of 40,000 KZT. One room costs 18,000 KZT for one night. Day one has three tickets at 2,000 KZT each. Day two has a group transfer for 5,000 KZT. These are test values.


| Action | Calculation in KZT | Expected preview |
| --- | --- | --- |
| Open saved plan | 18,000 + 6,000 + 5,000 | 29,000 total, 11,000 left |
| Replace tickets at 6,000 each | 18,000 + 18,000 + 5,000 | 41,000 total, 1,000 over. Save blocked. |
| Choose unpriced tickets | 23,000 known subtotal | Ticket cost missing. No valid total. |
| Cancel the edit | Restore previous tickets | 29,000 saved total |


## 6.2   Acceptance tests for Week 10


| Requirement | Pass condition and evidence to retain |
| --- | --- |
| FR-02   Trip form | Reject reversed dates, zero or fractional group size and a zero budget. One valid submission creates one trip. Retain all five results. |
| FR-05/06   Editor | Add, remove, replace and reorder each produce the expected preview. All four examples above must match. A total exactly at the limit is allowed when all other checks pass. |
| FR-09   Voting | Upvote, retry, change to downvote and withdraw. Both clients must show one, one, one and zero active votes for that member. |
| Conflict recovery | Two editors start at the same version. Reject the second stale save and reload the first change. Keep both client logs. |
| Layout and access | At 390 × 844 and 1280 × 800, show all primary actions without clipping. Complete the web form by keyboard. |

