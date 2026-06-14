# Typography — deep dive

Reference for the typography decisions summarized in `SKILL.md`. Read this when pairing fonts, building a type scale, or fixing readability/hierarchy.

## 1. Pairing strategy

- **Display + Body.** The display face carries personality (headlines, hero); the body face carries content (paragraphs, UI). They should *contrast* in structure, not just size.
- **Reliable pairings:**
  - Serif display + sans body → timeless, editorial, trustworthy.
  - Variable/geometric sans display + mono body → technical, developer-facing.
  - Geometric sans display + humanist sans body → clean, versatile product UI.
- **Avoid** pairing two faces from the same category (two geometric sans) unless you have a strong reason — they fight instead of contrast.
- **One-font systems** are valid: create hierarchy with weight and size instead of a second family.

## 2. Type scale

Use a **modular scale** (each step = previous × ratio) so sizes feel related:

| Ratio | Name | Feel | Use for |
|---|---|---|---|
| 1.200 | Minor Third | very compact | dense data tables |
| 1.250 | Major Third | compact | dashboards, data-heavy apps |
| 1.333 | Perfect Fourth | balanced | most product UIs |
| 1.500 | Perfect Fifth | spacious | editorial, marketing |
| 1.618 | Golden | premium | landing pages, brand sites |

Base body size **16px**. Apply the ratio upward (and slightly downward for captions).

Example (1.333, 16px base):

| Role | Size | Weight | Line-height |
|---|---|---|---|
| xs | 12px | 400 | 1.5 |
| sm | 14px | 400 | 1.5 |
| base | 16px | 400 | 1.6 |
| lg | 21px | 400-500 | 1.4 |
| xl | 28px | 500-600 | 1.3 |
| 2xl | 37px | 600-700 | 1.2 |
| 3xl | 50px | 700 | 1.1 |

## 3. Critical rules

- **Line length (measure):** 60-75 characters for body text. Constrain with `max-width: 65ch`. Never let paragraphs span a full wide viewport.
- **Line height:** inversely related to size. Headlines 1.1-1.2; body 1.5-1.7; dense UI labels ~1.4.
- **Weight contrast:** minimum 400 body / 700 headline when using a single family. Avoid relying on 100-300 weights for body (poor legibility).
- **Tracking (letter-spacing):** slight positive (`+0.01em` to `+0.05em`) on uppercase labels; slight negative (`-0.01em` to `-0.02em`) on large display text. Body text: leave at 0.
- **Optical kerning** on for headlines.
- **Squint/hierarchy test:** blur or squint — you should instantly recognize H1 vs body vs caption. If not, increase size/weight/space contrast.

## 4. Responsive type

- Prefer fluid type with `clamp(min, preferred-vw, max)` for display sizes; keep body fixed (≈16px) for readability.
- Reduce display sizes and tighten the scale ratio on small screens (a 1.5 ratio at desktop may drop to 1.25 on mobile).
- Keep the measure constraint on every breakpoint.

## 5. Web font performance

- Subset fonts to the characters/weights you use; prefer variable fonts to ship fewer files.
- `font-display: swap` (or `optional`) to avoid invisible text; preload the critical face.
- Provide a metrics-matched fallback (`size-adjust`, `ascent-override`) to minimize layout shift (CLS) when the web font loads.
- Self-host or use a performant CDN; avoid blocking render on font CSS.

## 6. Common mistakes

- Two fonts of the same category that visually clash.
- Body text below 14px or above ~18px.
- Full-viewport line length (unreadable measure).
- Uniform line-height across all sizes (headlines look loose, body looks cramped).
- Faux bold/italic instead of loading the real weight/style.
- No fallback metrics → visible layout shift on font load.
