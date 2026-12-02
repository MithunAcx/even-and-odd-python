# UI Tasks — Odd or Even Number Checker

| | |
|---|---|
| **Project** | AXW — axworks3 |
| **Capability** | AXW-C001 — Features |
| **Unit** | AXW-C001-U001 — odd-or-even-checker |
| **Story** | As a user, I want to enter a whole number and check whether it is odd or even, so that I can quickly identify the type of number without calculating it myself (requirements § 1) |
| **Type** | API + UI — the API side is in api-tasks.md |
| **Repo** | Not recorded — Files name the component only |
| **Depends on units** | None |
| **Built from** | requirements.md (53d2dec) · ui-design.md (v1.0.0, c0bf973) · api-design.md (v1.0.0, 0a93ec6, this unit) |
| **Status** | Approved — F07 blocked by Q-001 |
| **Approved by** | ArunVijay-VS, 2026-12-01 |

## Summary

One screen, the Odd or Even Checker: type an entry, check it, read the result sentence or the refusal message, and clear.
7 development and 2 end-to-end tasks in 5 stages. F07 blocked by Q-001 (accessibility target and design system, Product Owner).
Size: pass — 12 development tasks across both files, 3 error codes, 15 decision-table rows.

> **How to read this.** Work the phases in order. Development tasks are one commit each, with Build and Unit test
> to tick; end-to-end tasks have Write and Run. Tasks in the same stage can run in parallel. Code review and
> Shoulder check are done once, for the whole unit.

## Build order

| Stage | Tasks |
|---|---|
| 1 | F01 · F02 |
| 2 | F03 · F04 |
| 3 | F05 · F06 · E01 |
| 4 | F07 |
| 5 | E02 |

## Error codes

As in api-tasks.md § Error codes.

## Not needed for this unit

- Validation on the screen — none; the entry is sent as typed and the API applies the rule (UI § 4 Fields, D-03).
- Partial Data state — N/A, the result is one sentence (UI § 5).
- No Permission state — N/A, the API is public (UI § 5, D-01).

## 1 · Development

#### F01 Call `POST /odd-even-checks` from the screen
**Depends on:** api-tasks B04
**Covers:** FR-01, FR-02
**Source:** UI § 8 · API § 2–§ 5
**Files:** Odd or Even Checker screen — API client

- [ ] **Build**
  - Sends `POST /odd-even-checks` with `{ "number": <entry exactly as typed> }`, `Content-Type: application/json`, no `Authorization`.
  - `200` → returns `message`.
  - `400` → returns `error.code` and `error.message`.
  - No response, network failure, or any status other than `200`/`400` → returns a failure outcome.
- [ ] **Unit test** — the API client's unit-test file
  - Each outcome in Build → returned as stated.
  - Entry `" +007 "` → sent unchanged.

#### F02 Show the Odd or Even Checker screen
**Depends on:** none
**Covers:** FR-01, FR-02, FR-03
**Source:** UI § 3 · UI § 4 Content and Components · UI § 5 Empty · UI § 5 Edge Cases
**Files:** Odd or Even Checker screen

- [ ] **Build**
  - Opening the Odd or Even Checker shows Screen 1 in its Empty state: empty entry, no result, no message.
  - Number entry: text input labelled "Number", free text of any length; a long entry scrolls horizontally.
  - Check: primary button. Enter in the entry triggers Check.
  - Clear: secondary button, never disabled.
  - Result sentence: text in a polite live region; long text wraps, never truncated.
  - Error message: inline text under the entry, tied to the entry, marked with an icon and text, not colour alone.
- [ ] **Unit test** — the screen's unit-test file
  - Opened → Empty state as stated.
  - Enter in the entry → Check runs.
  - A 40-character result → wraps; no text cut off.

#### F03 Check an entry and show the result
**Depends on:** F01, F02
**Covers:** FR-01, AC-01, BR-02
**Source:** UI § 4 User Actions (Check an entry) · UI § 5 Loading, Success · UI § 5 Edge Cases
**Files:** Odd or Even Checker screen — check action

- [ ] **Build**
  - Check (click or Enter) removes any previous result or message, then sends the entry through F01.
  - Loading: Check disabled with a busy indicator; entry and Clear stay usable; no result or message shown.
  - A second press while loading does nothing.
  - On `200`: `message` shown word for word in the result sentence; entry kept as typed; focus stays where it was.
  - Editing the entry after a result leaves the result until the next Check or Clear.
- [ ] **Unit test** — the check action's unit-test file
  - Each state in Build → shown as stated.
  - Entry `+7` → the API's `message` is shown; the entry still reads `+7`.
  - Two presses during loading → one request sent.

#### F04 Lay out the screen for mobile, tablet and desktop
**Depends on:** F02
**Covers:** FR-01, FR-02, FR-03
**Source:** UI § 6
**Files:** Odd or Even Checker screen — layout

- [ ] **Build**
  - Below 600px: single column — entry, then Check and Clear full width and stacked, then result or message.
  - 600–1023px: single column; Check and Clear side by side under the entry.
  - 1024px and wider: as 600–1023px, centred with a limited content width.
- [ ] **Unit test** — the layout's unit-test file
  - At 599, 600, 1023 and 1024px → the layout for that width, as stated.

#### F05 Show refusals and failures under the entry
**Depends on:** F03
**Covers:** FR-02, AC-02, BR-03, `OEC-4001`, `OEC-4002`, `OEC-4003`
**Source:** UI § 4 Fields and Validation · UI § 5 Error, Offline / Timeout · UI § 8 UI Handling on Failure
**Files:** Odd or Even Checker screen — error handling

- [ ] **Build**
  - On `OEC-4001`, `OEC-4002` or `OEC-4003`: `error.message` under the entry, word for word; entry marked invalid; focus to the entry.
  - On a failure outcome from F01: "Something went wrong. Please try again." under the entry; focus to the entry; Check enabled again (D-05).
  - In every case the entry is kept and no result is shown.
- [ ] **Unit test** — the error handling's unit-test file
  - Each code and the failure outcome → shown as stated.
  - Network failure, then Check again → the request is sent.

#### F06 Clear the entry and result
**Depends on:** F03
**Covers:** FR-03, AC-03
**Source:** UI § 4 User Actions (Clear) · UI § 5 Empty · UI § 5 Edge Cases
**Files:** Odd or Even Checker screen — clear action

- [ ] **Build**
  - Clear empties the entry and removes any result or message, and the invalid mark; focus moves to the entry.
  - Clear makes no API call.
  - Clear while a check is in progress: the late response is ignored; the screen stays empty.
- [ ] **Unit test** — the clear action's unit-test file
  - Clear in the Error state → message and invalid mark removed.
  - Clear, then the pending response arrives → nothing is shown.

#### F07 Make the screen accessible
**Depends on:** F03, F05, F06
**Covers:** FR-01, FR-02, FR-03
**Source:** UI § 7
**Files:** Odd or Even Checker screen — accessibility
**Blocked by:** Q-001 (Product Owner) — accessibility target and design system; contrast and touch-target size wait on it. Every item below can be built now.

- [ ] **Build**
  - Entry, Check and Clear are reachable and usable by keyboard alone.
  - Focus order is logical and the focus indicator is visible.
  - The entry has the visible label "Number"; the error message is linked to the entry and announced.
  - The result sentence is announced through the polite live region.
  - Check, Clear and the busy state have screen-reader labels.
  - The error icon is marked decorative.
  - Status is never shown by colour alone.
  - The busy indicator has no motion when reduced motion is set.
- [ ] **Unit test** — the accessibility unit-test file
  - Error shown → the entry references the message; the icon is hidden from screen readers.
  - Reduced motion set → the busy indicator does not animate.

## 2 · Unit test

- [ ] The full unit-test suite passes in one run.

## 3 · Code review

| # | Check | Source | ✓ |
|---|---|---|---|
| 1 | Screen 1 shows the "Number" entry, Check, Clear, result sentence and error message as listed | UI § 4 | [ ] |
| 2 | Every message is the API's `error.message` or `message` word for word; D-05's failure text matches exactly | UI § 4 Fields · Error codes · UI § 5 | [ ] |
| 3 | The Loading, Empty, Error, Success and Offline / Timeout states are built | UI § 5 | [ ] |
| 4 | The screen calls `POST /odd-even-checks` with `{ "number": <entry as typed> }` and does no validation of its own | UI § 8 · API § 2 · D-03 | [ ] |
| 5 | Every ticked accessibility item is met | UI § 7 | [ ] |
| 6 | Nothing out of scope is built: no saving or listing of past numbers or results | requirements § 2 Out · OUT-01 | [ ] |
| 7 | Every Development task has its unit tests in the same commit | § 1 | [ ] |

**Reviewed by:** — · **Date:** —

## 4 · UI end-to-end

#### E01 End-to-end fixtures
**Depends on:** F03
**Covers:** AC-01–AC-03
**Source:** requirements § 4 Setup
**Files:** the end-to-end fixture file

- [ ] **Write**

  | Fixture | State | Used by |
  |---|---|---|
  | On the checker | The user is on the odd or even checker, Empty state, with the API running | AC-01, AC-02 |
  | Result shown | The entry is 7 and "7 is an Odd number" is shown | AC-03 |

- [ ] **Run** — every end-to-end test starts from exactly these facts.

#### E02 End-to-end — Odd or Even Checker
**Depends on:** F04, F05, F06, F07, E01
**Covers:** FR-01, FR-02, FR-03, AC-01, AC-02, AC-03
**Source:** UI § 4 Screen 1 · UI § 7 · requirements § 4 AC-01–AC-03
**Files:** the Odd or Even Checker end-to-end test file

- [ ] **Write** — **Given** On the checker, **when** the user types the Entry and presses Check (AC-01) → the result sentence shows:

  | Entry | Shown | Covers |
  |---|---|---|
  | 8 | "8 is an Even number" | AC-01/Positive even, BR-02 |
  | 7 | "7 is an Odd number" | AC-01/Positive odd |
  | 0 | "0 is an Even number" | AC-01/Zero |
  | -4 | "-4 is an Even number" | AC-01/Negative even |
  | -3 | "-3 is an Odd number" | AC-01/Negative odd |
  | -0 | "0 is an Even number" | AC-01/Negative zero |
  | " 7 " | "7 is an Odd number" | AC-01/Surrounding spaces |
  | +7 | "7 is an Odd number" | AC-01/Leading plus |
  | 007 | "7 is an Odd number" | AC-01/Leading zeros |
  | 12345678901234567890123 | "12345678901234567890123 is an Odd number", whole | AC-01/Beyond standard integer range |

  **Refused** (AC-02) — each shows its code's message under the entry; the entry is kept; no result is shown.

  | Entry | Code | Covers |
  |---|---|---|
  | "" | `OEC-4001` | AC-02/Empty, BR-03 |
  | abc | `OEC-4002` | AC-02/Letters |
  | # | `OEC-4002` | AC-02/Symbols |
  | 4.5 | `OEC-4003` | AC-02/Decimal |
  | 4.0 | `OEC-4003` | AC-02/Decimal ending in zero |

  | Case | Given | When | Then | Covers |
  |---|---|---|---|---|
  | Clear | Result shown | The user clears | Entry empty; no result or message shown | AC-03, FR-03 |
  | Keyboard only | On the checker | Type 7, press Enter; then Tab to Clear and press it | "7 is an Odd number" shown; then the screen is empty | AC-01, AC-03 |
  | Error announced | On the checker | Type abc, press Check | The `OEC-4002` message is linked to the entry and announced; focus on the entry | AC-02/Letters |
  | Result announced | On the checker | Type 8, press Check | "8 is an Even number" is announced through the live region | AC-01/Positive even |

- [ ] **Run** — all pass.

## 5 · Shoulder check (manual)

| AC / screen | Show | Expect | ✓ |
|---|---|---|---|
| AC-01 Classify a whole number | Type each entry — 8, 7, 0, -4, -3, -0, " 7 ", +7, 007, 12345678901234567890123 — and press Check | The row's Outcome as the result sentence (e.g. +7 → "7 is an Odd number"); the long number shown whole | [ ] |
| AC-02 Refuse an invalid entry | Type "", abc, #, 4.5, 4.0 and press Check | Message of `OEC-4001`; `OEC-4002`; `OEC-4002`; `OEC-4003`; `OEC-4003` — entry kept, no result | [ ] |
| AC-03 Clear the entry and result | With 7 and "7 is an Odd number" shown, press Clear | Entry empty; no result or message | [ ] |
| Odd or Even Checker — states | Loading · Empty · Error · Success · Offline / Timeout | As UI § 5 | [ ] |

**Checked by:** — · **With developer:** — · **Date:** —

## Coverage

| Requirement | Built by | Unit tested by | End-to-end | Shoulder check |
|---|---|---|---|---|
| FR-01 Classify a whole number | F01, F02, F03, F04, F07 | F01, F03 | E02 | — |
| FR-02 Refuse an invalid entry | F01, F02, F04, F05, F07 | F01, F05 | E02 | — |
| FR-03 Clear the entry and result | F02, F04, F06, F07 | F06 | E02 | — |
| AC-01 Classify a whole number (10 rows) | F03 | F03 | E02 | ✓ |
| AC-02 Refuse an invalid entry (5 rows) | F05 | F05 | E02 | ✓ |
| AC-03 Clear the entry and result | F06 | F06 | E02 | ✓ |
| BR-02 Result sentence | F03 | F03 | E02 | — |
| BR-03 Invalid entry refused | F05 | F05 | E02 | — |
| `OEC-4001` | F05 | F05 | E02 | — |
| `OEC-4002` | F05 | F05 | E02 | — |
| `OEC-4003` | F05 | F05 | E02 | — |

All requirements built and proved ✓

## Change log

| Date | Change | By |
|---|---|---|
| 2026-12-01 | v1 — initial tasks | ArunVijay-VS |
