# Related work and technology choices

## 3   Literature review

I selected eight studies from our project reading list to answer two questions. What should the group decide for itself? What should the client check even when everyone agrees? I compared the published methods and findings with the decisions in my editor.


| Study | Approach and finding | Limit and decision for my part |
| --- | --- | --- |
| Banerjee et al. [1] | The review distinguishes fairness for travellers from fairness for other tourism stakeholders. | A vote count alone cannot measure fairness. I show the tally and leave the final edit to the group. |
| Rigakis et al. [2] | The authors combine a game model for group preferences with a route search heuristic. | An aggregate preference can hide a specific objection. A member can revise a vote on one stop. |
| Sarkar and Majumder [3] | gTour uses interests, popularity and cost to suggest multiple itineraries, including for users with little history. | A new group has no shared history. I collect interests on the form and check the budget separately. |
| Alatiyyah [4] | The model forms subgroups to handle conflicting preferences during a trip. | Separate routes would need separate cost allocations. I keep one shared route and allow unresolved votes. |
| Hu et al. [5] | The method adjusts an initial route using changing crowd conditions. | I have no comparable local crowd data. I reuse the idea of revising an affected segment when a user replaces a stop. |
| Xie et al. [6] | TravelPlanner tests whether generated plans meet several constraints at once. Models often fail combined checks. | Benchmark results cannot predict our error rate. I test a plausible draft with a missing price and one above the limit. |
| Tang et al. [7] | ItiNera combines language interpretation with spatial optimisation for city walks. | A coherent route can still exceed the budget. I calculate costs from catalogue entries before confirmation. |
| Shin et al. [8] | Experiments examine how travellers respond when they or the assistant narrow the options. | The experiments do not establish what our groups prefer. I keep the original choice visible and allow cancellation. |


## 3.1   Design implication

A popular replacement can still be unaffordable. I therefore keep voting and saving separate. A vote changes the tally. Only confirmation of a checked draft can change the itinerary.

## 4   Comparison of existing systems

I compared three tools a group could use when replacing a stop on a trip. Wanderlog covers most of the planning process [9]. Google Maps lists help a group collect places [10]. Splitwise shows how a group records shared costs [11]. I used the product documentation rather than running a usability test.


| Criterion | Wanderlog [9] | Google Maps lists [10] | Splitwise [11] | My client target |
| --- | --- | --- | --- | --- |
| Planning unit | Trip itinerary | Saved place list | Expense group | Trip day and stop |
| Shared input | Live trip editing | Invited list editors | Members add bills | Owner and editor changes |
| Location view | Itinerary and map | Saved places on map | Unclear | Pass saved day to map |
| Cost record | Budget and expenses | Unclear | Bills and balances | Estimated KZT per cost unit |
| Splitting bills | Supported | Unclear | Supported | Deferred |
| Change or remove a vote | Unclear | Unclear | Unclear | One active vote per item and member |
| Unknown price | Unclear | Unclear | Unclear | Flag incomplete estimate |
| Over-limit replacement | Unclear | Unclear | Unclear | Show excess and keep saved plan |


“Unclear” means the cited page does not establish that exact behaviour. The product may support it through another screen or version.

## 4.1   What I would keep from existing tools

Wanderlog is the closest comparison because a group can already edit a trip and track a budget together. Google Maps lists would be enough if the group only wanted to save ideas. Splitwise becomes useful once somebody has paid. The question I want to answer comes earlier, while the group can still choose a cheaper place.

For example, a ticket may fit the remaining budget for one person and exceed it for three. My comparison focuses on whether the organiser can spot that difference before saving. I would need a hands-on test to claim that our approach works better.

## 5   Technology choices for the client

My starting point is the existing Dart calculation module. The simplest implementation would let a Flutter form send every change to the server and wait for a new total. I compared that approach with a local preview because the organiser may try several alternatives before saving.


| Decision | Alternatives considered | Choice and trade-off |
| --- | --- | --- |
| Form validation | Check only after submission, or use Flutter form validators followed by server checks. | I use field validators for dates and positive values. The server checks submitted values again. Shared test cases help keep the two sets of rules consistent. |
| Money representation | Use floating-point amounts, fixed integer units or a decimal library. | I use integer units with an explicit scale for KZT. The existing Dart checks can catch overflow and duplicate charges. All inputs must use the same scale. |
| Preview and save | Calculate on the server for each edit, save immediately, or keep a local draft until confirmation. | I keep a separate Dart draft. Cancel discards it. A save includes the expected version. The extra state is justified because a failed change must leave the saved trip intact. |
| Refreshing votes | Poll periodically, rely on live events alone, or combine events with a fresh read. | I use Supabase change notifications [12] to trigger a read. After reconnecting I reload the saved state. Extra reads are acceptable for a small group and protect against missed events. |
| Test coverage | Manual checks only, full app tests only, or a mix of Dart, widget and integration tests [13]. | I use Dart tests for totals, widget tests for messages and integration tests for two accounts. A passing unit test cannot show whether both people see the same vote. |


## 5.1   Integration risk

If the save operation is still under development, I can use a fake response to check how the screen handles a conflict. I will label this as a widget test. I will count the integration case as passed only after two signed-in clients read the same stored version.

## 10   References

[1]	A. Banerjee, P. Banik, and W. Wörndl, “A review on individual and multistakeholder fairness in tourism recommender systems,” Front. Big Data, vol. 6, Art. no. 1168692, 2023. doi: 10.3389/fdata.2023.1168692

[2]	M. Rigakis, D. Trachanatzi, M. Marinaki, and Y. Marinakis, “Tourist group itinerary design: When the firefly algorithm meets the n-person Battle of Sexes,” Knowl.-Based Syst., vol. 228, Art. no. 107257, 2021. doi: 10.1016/j.knosys.2021.107257

[3]	J. L. Sarkar and A. Majumder, “gTour: Multiple itinerary recommendation engine for group of tourists,” Expert Syst. Appl., vol. 191, Art. no. 116190, 2022. doi: 10.1016/j.eswa.2021.116190

[4]	M. Alatiyyah, “A novel group tour trip recommender model for personalized travel systems,” PeerJ Comput. Sci., vol. 11, Art. no. e2589, 2025. doi: 10.7717/peerj-cs.2589

[5]	Y. Hu, Z. Fang, X. Zou, H. Zhong, and L. Wang, “Two-stage tour route recommendation approach by integrating crowd dynamics derived from mobile tracking data,” Appl. Sci., vol. 13, no. 1, Art. no. 596, 2023. doi: 10.3390/app13010596

[6]	J. Xie et al., “TravelPlanner: A benchmark for real-world planning with language agents,” in Proc. 41st Int. Conf. Mach. Learn., vol. 235, 2024, pp. 54590–54613. [Online]. Available: https://proceedings.mlr.press/v235/xie24j.html

[7]	Y. Tang et al., “ItiNera: Integrating spatial optimization with large language models for open-domain urban itinerary planning,” in Proc. EMNLP Industry Track, 2024, pp. 1413–1432. [Online]. Available: https://aclanthology.org/2024.emnlp-industry.104/

[8]	S. Shin, J. Kim, E. Lee, Y. Yhee, and C. Koo, “ChatGPT for trip planning: The effect of narrowing down options,” J. Travel Res., vol. 64, no. 2, pp. 247–266, 2025. doi: 10.1177/00472875231214196

[9]	Wanderlog, “Wanderlog travel planner.” [Online]. Available: https://wanderlog.com/ (accessed Dec. 18, 2026).

[10]	Google Maps Help, “Create a list of places.” [Online]. Available: https://support.google.com/maps/answer/7280933?hl=en-UM (accessed Dec. 18, 2026).

[11]	Splitwise, “How do I use Splitwise?” [Online]. Available: https://kb.splitwise.com/getting-started/how-do-i-use-splitwise (accessed Dec. 18, 2026).

[12]	Supabase, “Realtime.” [Online]. Available: https://supabase.com/docs/guides/realtime (accessed Dec. 18, 2026).

[13]	Flutter, “Testing Flutter apps.” [Online]. Available: https://docs.flutter.dev/testing/overview (accessed Dec. 18, 2026).
