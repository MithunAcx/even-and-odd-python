# Intent – Odd or Even Number Checker

| Field | Details |
| --- | --- |
| **Unit** | `AXW-C001-U001 – odd-or-even-checker` |
| **Capability** | `AXW-C001` |
| **Lane** | `new-feature` |
| **Type** | `API + UI` |

## User Story

**As a** user, **I want** to enter a whole number and check whether it is odd or even, **so that** I can quickly identify the type of number without calculating it myself.

## Scope

| ID | In Scope |
| --- | --- |
| IN-01 | Enter a whole number (positive, negative or zero) and check whether it is odd or even |
| IN-02 | See the result as a sentence naming the number and whether it is odd or even |
| IN-03 | Be told when the entry is empty, not a number, or not a whole number |
| IN-04 | Clear the entry and the result |

| ID | Out of Scope |
| --- | --- |
| OUT-01 | Storing numbers or results (no database) |

## Business Rules

| ID | Rule | Example |
| --- | --- | --- |
| BR-01 | A whole number is Even if it divides by 2 with no remainder; otherwise it is Odd. Zero and negative numbers follow the same rule. | 8, 0, -4 → Even · 7, -3 → Odd |
| BR-02 | The result reads "\<number> is an Odd number" or "\<number> is an Even number". | "7 is an Odd number" · "8 is an Even number" |
| BR-03 | An invalid entry is rejected with a message, and no result is shown: empty → "Please enter a number"; not a number → "Please enter a valid number"; decimal → "Please enter a whole number". | "" · "abc", "#" · "4.5" |

## Dependencies

None.

## Decisions

None.
