# Visual Gate Protocol

Load this reference when a ticket declares `REQUIRED VISUAL ASSET: <filename>.png` (anything other than `None`).

## 1. Asset Verification Check

Before writing or editing any UI component, layout, or styling file:

1. Check whether `<filename>.png` is attached in the current chat message.
2. Check whether `docs/designs/<filename>.png` exists on disk.

## 2. `STOP-AND-ASK` Gate (When Asset Is Missing)

If the PNG is neither attached nor saved in `docs/designs/`, **halt immediately** without guessing UI layout or writing placeholder styling, and prompt the student:

> **Visual Gate Hold:** This ticket requires `<filename>.png` before I build the UI.
> Please drag-and-drop `<filename>.png` into this chat or save it at `docs/designs/<filename>.png`, then reply to continue.

If the student attaches the image in chat without saving it to disk, note its location and proceed using the attached reference (optionally remind them they can keep a copy in `docs/designs/<filename>.png`).

## 3. Visual Fidelity Checklist (Once Provided)

Match the reference PNG intentionally rather than inventing generic layouts:
- **Layout & Hierarchy:** Match section grid, spacing rhythm, and primary/secondary emphasis.
- **Tokens & Surfaces:** Reuse project theme tokens from `docs/context/ui-context.md`.
- **Interactive States:** Handle loading, empty, and error states cleanly without breaking the layout.
