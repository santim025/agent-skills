# Components — patterns & anti-patterns

Reference for common UI component patterns summarized in `SKILL.md`. Read this when designing or reviewing a specific component. Sizes are starting points; adapt to the design system.

## Buttons

- **Hierarchy:** primary (filled, max one per section) > secondary (outline/ghost) > tertiary (text-only) > danger (red, destructive, requires confirm).
- **Sizes:** sm 28-32px height, md 36-40px, lg 44-48px. Padding: 10-12px vertical, 16-24px horizontal.
- **Icon buttons:** square ratio, accessible name via `aria-label`, tooltip on hover/focus.
- **States:** all of default/hover/focus/active/disabled/loading. Loading shows a spinner and disables the button; keep the label width stable to avoid layout shift.
- **Anti-patterns:** multiple primary buttons competing; destructive action without confirmation; icon-only buttons with no accessible name.

## Forms & inputs

- **Label above the field.** Placeholder is not a label (disappears on input, fails a11y).
- **Required indicator:** asterisk with a legend, not color alone.
- **Validation:** message directly **below** the field, red text + icon. Validate on blur/submit, not on every keystroke. Don't hide errors in tooltips.
- **Grouping:** related fields in a `<fieldset>` or card; logical tab order.
- **Submit:** right-aligned in desktop forms; full-width on mobile. Disable + show progress while submitting.
- **Anti-patterns:** placeholder-as-label; error only as red border (no text); resetting the form on a failed submit; auto-advancing focus unexpectedly.

## Navigation

- **Top-level items:** max ~7 (Miller's Law). Group the rest.
- **Active state:** high contrast (background/indicator), not just a font-weight change.
- **Mobile:** bottom nav for 3-5 primary destinations; hamburger/drawer for more (used sparingly).
- **Breadcrumbs** for deep hierarchies; current page is not a link.
- **Anti-patterns:** active state indistinguishable from inactive; nav that reflows/jumps on route change; hiding primary navigation behind a hamburger on desktop without need.

## Cards

- Padding: 16-24px compact, 24-32px comfortable, 32-40px spacious.
- One primary action per card; secondary actions de-emphasized.
- Whole-card click target only if the card has a single destination (and still expose a real link for a11y).
- Maintain consistent card heights in a grid or align content to a baseline.

## Modals & dialogs

- Padding 24-32px; content max-width 480-600px.
- Trap focus inside; return focus to the trigger on close; `Esc` closes (unless destructive/unsaved).
- Dim the background and prevent body scroll.
- Primary action on the right (or platform convention); destructive actions require explicit confirmation.
- **Anti-patterns:** stacking modals; modals for content that should be a page; no focus trap; closing on accidental backdrop click when there are unsaved changes.

## Data tables

- Right-align numbers, left-align text, center icons/status.
- Zebra striping or row hover for scanability.
- Sortable columns show direction (up/down chevron) and current sort.
- Sticky header on scroll; pagination or virtualization beyond ~50 rows.
- Provide empty, loading (skeleton rows), and error states.
- Responsive: collapse to stacked "label: value" cards on small screens, or allow horizontal scroll with a frozen first column.

## Feedback (toasts, alerts, empty states)

- **Toasts:** transient, top/bottom corner, auto-dismiss (≈4-6s) except for errors needing action; never block the UI.
- **Inline alerts:** for contextual, persistent messages tied to a section.
- **Empty states:** explain what goes here and offer the primary action to fill it — never a blank panel.
- **Loading:** skeletons that match final layout (less perceived jank than spinners); never freeze old content silently.

## General component rules

- Design every state before coding: default, hover, focus (visible ring), active, disabled, loading, error, success.
- Compose from tokens (color/space/type/radii/shadow), not magic numbers.
- Keep components single-responsibility; lift shared logic into hooks/utilities.
- Touch targets ≥ 44x44px; keyboard-operable; visible focus.
