# Odd or Even Number Checker – Requirements

| Field | Details |
|---|---|
| Unit ID | AXW-C001-U001 |
| Capability | AXW-C001 |
| Source Intent | AXW-C001-U001/intent.md (SoR artifact) |
| Status | success |

## 1. Story

**As a** user, **I want** to enter a whole number and check whether it is odd or even, **so that** I can quickly identify the type of number without calculating it myself.

## 2. Scope

**In:** Check any whole number of any size (positive, negative or zero) and see whether it is Even or Odd. Refuse entries that are empty, not a number, or not a whole number, with a message saying why. Clear the entry and the result.

**Out:** Storing numbers or results.

## 3. Functional Requirements

| ID | Requirement |
|---|---|
| FR-01 | The system shall classify an entered whole number as Even or Odd and show the result as a sentence naming the number. |
| FR-02 | The system shall refuse an entry that is empty, not a number, or not a whole number, and tell the user why. |
| FR-03 | The system shall clear the entry and any result or message. |

## 4. Acceptance Criteria

**Setup**
- The user is on the odd or even checker.

**AC-01 – Classify a whole number (FR-01)**
- Given the user has typed an entry
- When the user checks it
- Then the outcome for each case below

| Case | Entry | Outcome |
|---|---|---|
| Positive even | 8 | "8 is an Even number" |
| Positive odd | 7 | "7 is an Odd number" |
| Zero | 0 | "0 is an Even number" |
| Negative even | -4 | "-4 is an Even number" |
| Negative odd | -3 | "-3 is an Odd number" |
| Negative zero | -0 | "0 is an Even number" |
| Surrounding spaces | " 7 " | "7 is an Odd number" |
| Leading plus | +7 | "7 is an Odd number" |
| Leading zeros | 007 | "7 is an Odd number" |
| Beyond standard integer range | 12345678901234567890123 | "12345678901234567890123 is an Odd number" |

The result shows the number without spaces, plus sign or leading zeros.

**AC-02 – Refuse an invalid entry (FR-02)**
- Given the user has typed an entry
- When the user checks it
- Then the outcome for each case below

| Case | Entry | Outcome |
|---|---|---|
| Empty | "" | "Please enter a number" |
| Letters | abc | "Please enter a valid number" |
| Symbols | # | "Please enter a valid number" |
| Decimal | 4.5 | "Please enter a whole number" |
| Decimal ending in zero | 4.0 | "Please enter a whole number" |

The entry is kept, and no Even or Odd result is shown.

**AC-03 – Clear the entry and result (FR-03)**
- Given the entry is 7 and "7 is an Odd number" is shown
- When the user clears
- Then the entry is empty and no result or message is shown

## Clarifications

| ID | Question | Decision and Reason | Affects | Status |
|---|---|---|---|---|
| Q-01 | Is a number with spaces around it checked or refused? | Checked; the spaces are ignored. Pasted numbers often carry spaces. | AC-01 | Answered |
| Q-02 | Are a leading plus sign and leading zeros accepted, and how is the number shown? | Accepted; the result shows the cleaned-up number (+7 and 007 show as 7). | AC-01 | Answered |
| Q-03 | Is there a size limit? | No limit; a whole number of any length is checked. | FR-01, AC-01 | Answered |
| Q-04 | Is 4.0 a whole number? | No; it is refused as a decimal with "Please enter a whole number". | AC-02 | Answered |
| Q-05 | What does -0 show? | "0 is an Even number". | AC-01 | Answered |
