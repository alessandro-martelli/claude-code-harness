# When should a quote come back to my desk?

A worked example of how I turn a rough request into a small, testable feature with an AI coding assistant. The dates and quotes here are fictional. This is a design exercise you can reuse independently of the hooks in this repository.

## 1. Start on paper

“I send quotes by email and forget to follow up. When I open my laptop in the morning, who needs a call?”

I sketch three columns: **Waiting**, **Follow up**, **My decision**. Then I ask the assistant to find a case where that sketch breaks.

## 2. Challenge the assumptions

| Question | Decision |
| --- | --- |
| Seven days since what? | The most recent reminder, or the original quote if there are no reminders. Use local calendar dates. |
| What if the customer never replies? | After the third reminder, wait another seven days. Then ask me what to do. |
| Can the assistant close the quote? | No. Silence is not a rejection. |
| Can it send a reminder? | No. The first version only shows a list. I record each contact myself. |

The third column is the reason to do this before writing code. A single “overdue” flag would keep asking me to call indefinitely.

## 3. Write the brief

**User:** one person managing outgoing quotes.  
**Goal:** open the list each morning and know which quotes need attention.  
**Inputs:** date sent, dated reminders, outcome, today's date.  
**Output:** one status per open quote. Closed quotes leave the active list.  
**Out of scope:** reading email, sending messages, deciding whether to abandon a quote.

## 4. Give the coding assistant one ticket

> Implement a pure function that classifies a quote for a supplied date. Assume validated dates and at most three reminders. Do not read the system clock, change a record or send a message. Write tests for the table below before connecting the function to the page.

Use a quote sent on **1 March**. Each row is an independent example.

| Today | Reminders in March | Outcome | Expected |
| --- | --- | --- | --- |
| 7 March | None | Open | Waiting |
| 8 March | None | Open | Follow up |
| 8 March | 8 | Open | Waiting |
| 15 March | 8 | Open | Follow up |
| 28 March | 8, 15, 22 | Open | Waiting |
| 29 March | 8, 15, 22 | Open | My decision |
| 29 March | 8, 15, 22 | Accepted | Off the active list |

## 5. Review it myself

I ask the assistant for the failing case, the change and the test result. Then I walk through the screen as the person making the call. If I record a reminder by mistake, can I undo it and get the same list back?

That question becomes a separate ticket. The classification function can pass every test above and still leave me with a frustrating product.
