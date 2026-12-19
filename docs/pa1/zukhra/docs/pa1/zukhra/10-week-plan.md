# Individual implementation plan

## 7   My work plan for ten weeks

I have allocated eight hours each week to my own project tasks. This gives me 80 hours across the ten weeks. The estimate covers my contribution within the 150-hour course. It excludes work already recorded in October.


| Week | Tasks and hours | Result I will check |
| --- | --- | --- |
| 1 | Review DIP-5 and DIP-42 (2 h). Define the client scope (3 h). Agree on draft and vote fields with the team (3 h). | Charter and sample trip with cost units, member role and version. |
| 2 | Compare papers and products (3 h). Map survey findings to requirements (3 h). Check PA1 files and links (2 h). | Individual report, survey-to-requirement mapping and PA1 snapshot for review. Record missing evidence. |
| 3 | Build trip fields (4 h). Add input validation (2 h). Write form tests (2 h). | Four invalid cases stay on the form. One valid case sends a single request. |
| 4 | Connect the Dart calculator (3 h). Add daily totals and balance (3 h). Test missing data and limits (2 h). | Run the original 34 checks again and record results for the new boundary cases. |
| 5 | Build add, remove, replace and reorder actions (4 h). Show cost differences (2 h). Test cancellation (2 h). | Each action updates the draft. Cancelling restores the saved 29,000 KZT example. |
| 6 | Connect versioned saves with Yerassyl (3 h). Handle rejected saves (3 h). Test two editors (2 h). | One save succeeds. The stale client reloads without overwriting it. |
| 7 | Build vote controls (3 h). Handle retries and withdrawal (3 h). Compare totals on two accounts (2 h). | Record the vote sequence in Section 6 and confirm no duplicate vote. |
| 8 | Connect Sayakhat’s draft and day view (3 h). Refresh after reconnect (3 h). Test unavailable data (2 h). | Day and version agree across views. Missing prices remain visible. |
| 9 | Run the full client scenario (3 h). Check both layouts and keyboard input (2 h). Fix the highest priority defects (3 h). | Test log with build, expected result, observed result and remaining defects. |
| 10 | Repeat failed tests (3 h). Review a teammate’s change (2 h). Prepare the demo and evidence links (3 h). | Reproducible demonstration, review link and final results with outstanding issues listed. |


## 7.1   If integration takes longer

I will keep the form, cost preview and vote tests in the schedule. I can postpone visual refinements to free time for the two-client checks. Any scenario still using a test double will remain open in the integration log.
