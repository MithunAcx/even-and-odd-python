# Odd or Even Checker – UI Design Specification

| Field | Details |
|---|---|
| **Project** | AXW |
| **Feature** | Odd or Even Checker (`AXW-C001-U001`) |
| **Epic / Ticket** | – |
| **Version** | v1.0.0 |
| **Status** | In Review |
| **UI/UX Designer** | – |
| **Product Owner** | – |
| **Technical Lead** | – |
| **Last Updated** | 2026-12-01 |

---

## 1. Overview

One screen where a user types a whole number, checks it, and reads whether it is Even or Odd as a sentence; an invalid entry gets a message saying why, and the user can clear everything.

**Requirements and goals:** `AXW-C001-U001/requirements.md` (SoR artifact)
**In scope:** Screen 1 – Odd or Even Checker: enter, check (FR-01, FR-02), clear (FR-03).
**Out of scope:** Saving or listing past numbers or results (OUT-01).

## 2. Design Reference

| Item | Details |
|---|---|
| **Figma File** | – |
| **Prototype** | – |
| **Design System / Version** | – |
| **API Documentation** | `AXW-C001-U001/api-design.md` (SoR artifact) |

---

## 3. User Flow

**Entry points:** The user opens the Odd or Even Checker (requirements Setup).
**Exit points:** Success – the result sentence is shown on the same screen. Cancel – Clear returns the screen to its empty starting state.

```text
Open Odd or Even Checker
      │
      ▼
Screen 1 (empty) ──(type entry, Check: AC-01)──► Screen 1 + result sentence
      │                                                │
      ├──(type entry, Check: AC-02)──► Screen 1 + error message
      │                                                │
      ◄──────────────(Clear: AC-03)───────────────────┘
```

---

## 4. Screen Specifications

### Screen 1 – Odd or Even Checker

| Attribute | Details |
|---|---|
| **Purpose** | Check whether an entered whole number is Even or Odd (FR-01), be told why an entry is refused (FR-02), and clear the entry and result (FR-03). |
| **Entry Points** | The user opens the Odd or Even Checker. |
| **Primary Action** | Check |
| **Figma Frame** | – |
| **Linked Requirements** | FR-01, FR-02, FR-03; AC-01, AC-02, AC-03 |

#### Content and Components

| Element | Component | Data Source / Field | Behavior / Notes |
|---|---|---|---|
| Number entry | Text input, labelled "Number" | User input → request `number` | Free text of any length (Q-03). Kept after a check, valid or not (AC-02). |
| Check button | Primary button | – | Sends the entry. Also triggered by Enter in the entry. Disabled while a check is in progress. |
| Clear button | Secondary button | – | Empties the entry and removes any result or message (AC-03). Never disabled. |
| Result sentence | Text in a polite live region | `POST /odd-even-checks` → `message` | Shown word for word, e.g. "7 is an Odd number" (AC-01, BR-02). Long numbers wrap; never truncated (AC-01 Beyond standard integer range). |
| Error message | Inline error text tied to the entry | `POST /odd-even-checks` 400 → `error.message` | Shown under the entry, word for word (AC-02, BR-03). Marked with an icon and text, not colour alone. |

#### User Actions

| Action | Trigger | Result | API Call |
|---|---|---|---|
| Check an entry | Click Check, or press Enter in the entry | Any previous result or message is removed. On 200: the result sentence is shown (AC-01). On 400: the error message is shown, the entry is kept, no result is shown (AC-02). | `POST /odd-even-checks` with `{ "number": <entry as typed> }` |
| Clear | Click Clear | Entry is empty; no result or message is shown; focus moves to the entry (AC-03). A check still in progress is ignored when it returns. | None |

#### Fields and Validation

| Field | Type | Required | Validation Rule | Error Message |
|---|---|---|---|---|
| Number | text | Yes | No check on the screen (D-03): the entry is sent as typed and the API applies the `number` rule in `api-design.md` (trim; empty → OEC-4001; optional sign + digits → accepted; digits with a decimal point → OEC-4003; anything else → OEC-4002). | OEC-4001: "Please enter a number" · OEC-4002: "Please enter a valid number" · OEC-4003: "Please enter a whole number" (AC-02, BR-03) |

---

## 5. UI States and Behavior

| State | Trigger | What the User Sees | Applies to Screen(s) |
|---|---|---|---|
| **Loading** | Check request in progress | Check disabled with a busy indicator; entry and Clear stay usable; no result or message shown. | Screen 1 |
| **Empty** | Screen opened, or Clear pressed (AC-03) | Empty entry, no result, no message. | Screen 1 |
| **Error** | 400 response (AC-02) | The `error.message` for OEC-4001, OEC-4002 or OEC-4003 under the entry; entry kept and marked invalid; no result; focus on the entry. | Screen 1 |
| **Success** | 200 response (AC-01) | The result sentence from `message`; entry kept; focus stays where it was. | Screen 1 |
| **Partial Data** | N/A – because the response is a single sentence; it is shown whole or not at all. | – | – |
| **No Permission** | N/A – because the API is public and no AC refuses any actor (D-01). | – | – |
| **Offline / Timeout** | No response, network failure, or any status other than 200/400 | "Something went wrong. Please try again." under the entry; entry kept; no result; focus on the entry; Check enabled again (D-05). | Screen 1 |

### Edge Cases

| Case | Expected Behavior |
|---|---|
| Very long number, e.g. 12345678901234567890123 (AC-01, Q-03) | Entry scrolls horizontally; result sentence wraps across lines; never truncated. |
| Entry with spaces, `+` or leading zeros (AC-01) | Shown as the API's cleaned number, e.g. "+7" → "7 is an Odd number"; the entry itself is left as typed. |
| Check pressed twice quickly | Second press does nothing: Check is disabled while loading. |
| Clear pressed while a check is in progress | The late response is ignored; the screen stays empty (AC-03). |
| Entry edited after a result is shown | The old result stays until the next Check or Clear. |

---

## 6. Responsive Behavior

| Breakpoint | Width | Layout Changes |
|---|---|---|
| Mobile | < 600px | Single column: entry, then Check and Clear full width stacked, then result/message. |
| Tablet | 600–1023px | Single column; Check and Clear side by side under the entry. |
| Desktop | ≥ 1024px | Same as Tablet, centred with a limited content width. |

---

## 7. Accessibility

Target standard: – (not confirmed; see Q-001)

- [ ] Color contrast meets the target ratio for text and controls
- [x] All actions are reachable and usable by keyboard alone
- [x] Focus order is logical and the focus indicator is visible
- [x] Interactive elements and status changes have screen-reader labels
- [x] Images and icons have alt text or are marked decorative
- [x] Status is never conveyed by color alone
- [ ] Touch targets meet the minimum size
- [x] Animations respect reduced-motion settings

Notes: the entry has a visible label "Number"; the error message is linked to the entry and announced; the result is announced through a polite live region; the error icon is decorative; the busy indicator has no motion when reduced motion is set. Contrast and touch-target size wait on the design system and target (Q-001).

## 8. API Dependencies

| Method | Endpoint | Used by Screen | Purpose | UI Handling on Failure |
|---|---|---|---|---|
| `POST` | `/odd-even-checks` | Screen 1 | Check one entry (FR-01, FR-02) | **OEC-4001:** "Please enter a number", focus to entry. **OEC-4002:** "Please enter a valid number", focus to entry. **OEC-4003:** "Please enter a whole number", focus to entry. **No response / other status:** "Something went wrong. Please try again.", focus to entry. Entry kept and no result in every case. |

---

## 9. Assumptions, Decisions and Open Questions

### Assumptions

None.

### Decisions

| ID | Decision | Rationale | Decided By | Date |
|---|---|---|---|---|
| D-01 | Public API, no authentication; no No-Permission state. | Nothing is stored (OUT-01); no AC refuses an actor. | User | 2026-12-01 |
| D-02 | Strict entry rule (see `api-design.md`, `number`). | Covers entries the ACs don't list without new messages. | User | 2026-12-01 |
| D-03 | Validation in the API only; the screen shows the API's message. | One rule in one place; rejected: checking on the screen too (two copies drift). | User | 2026-12-01 |
| D-04 | REST/JSON, synchronous; error prefix `OEC`. | Simplest fit for one stateless check. | User | 2026-12-01 |
| D-05 | Failure message "Something went wrong. Please try again." when the API can't be reached. | No AC covers it; entry is kept so the user can retry. | User | 2026-12-01 |
| D-06 | Breakpoints 600px / 1024px. | No design system recorded. | Architect | 2026-12-01 |

### Open Questions

| ID | Question | Owner | Due Date | Status |
|---|---|---|---|---|
| Q-001 | Which accessibility target and design system apply (WCAG 2.2 AA proposed)? Decides contrast and touch-target sizes. | Product Owner | – | Open |
