# Color — deep dive

Reference for the color decisions summarized in `SKILL.md`. Read this when building a palette, defining color tokens, or solving a contrast/dark-mode problem.

## 1. How to pick the anchor color

The brand anchor is the single color the product should "own". Choose it from the brief, not from taste:

- **Industry signal vs differentiation.** Fintech leans blue/green (trust); health leans teal/green (calm); creative tools lean vivid/violet. Decide whether to match the category (familiarity) or break from it (differentiation).
- **Emotion.** Warm hues (red/orange/yellow) = energy, urgency, appetite. Cool hues (blue/green/violet) = trust, calm, focus. Neutrals = premium, serious.
- **Own-ability.** Avoid pure `#0000FF`-style primaries; nudge hue and saturation so the color feels intentional and is hard to confuse with a competitor.

## 2. Harmony structures

Pick one structure and stick to it:

| Structure | Hue relationship | Best for |
|---|---|---|
| Analogous | neighbors (±30°) | B2B, dashboards, calm cohesive UIs |
| Complementary | opposite (180°) | consumer apps, high-energy CTAs |
| Split-complementary | base + two adjacent to its complement | balanced tension, versatile |
| Triadic | three evenly spaced (120°) | playful, illustration-heavy |
| Monochrome | one hue, vary L/S | minimal, premium, content-first |

Limit to **3-4 hues total** (counting neutrals). Every extra hue adds cognitive load and weakens the system.

## 3. Semantic roles

Map colors to jobs, never to "vibes":

- **Primary** — the main action: buttons, links, active states, focus.
- **Neutral** — backgrounds, cards, borders, dividers. Usually a slightly hue-tinted gray (desaturated primary) so neutrals feel part of the brand.
- **Semantic** — success (~`#16a34a`), warning (~`#d97706`), error (~`#dc2626`), info (~`#2563eb`). Keep these distinct from the brand primary to avoid ambiguity.
- **Surface hierarchy** — `bg-base`, `bg-subtle`, `bg-muted`, `bg-emphasis` to layer depth without shadows.

## 4. Tonal scales (50-900)

Every functional color needs a full ramp so tokens can express state and depth:

| Step | Typical use |
|---|---|
| 50-100 | page/section backgrounds, tinted surfaces, highlights |
| 200-400 | borders, dividers, muted fills, disabled backgrounds |
| 500 | the "pure" hue — use sparingly, mostly as an accent |
| 600-700 | interactive states (hover darker, pressed darker still) |
| 800-900 | text and icons on light surfaces |

Build the ramp in a perceptual space (OKLCH/HSL with lightness control) so steps feel evenly spaced. Keep hue roughly constant; vary lightness and adjust saturation slightly (lower at the extremes).

## 5. Contrast and accessibility

- Body text: **4.5:1** minimum (WCAG AA); aim **7:1** (AAA).
- Large text (≥24px or ≥19px bold) and UI components/icons: **3:1** minimum.
- Verify with a contrast tool — never eyeball it.
- **Never rely on color alone** to convey state. Pair with icon, label, shape, or pattern.
- **Grayscale test:** desaturate the whole UI. If hierarchy and state still read, the palette is robust.

## 6. Dark mode

- **Recreate, don't invert.** Inverting produces muddy, wrong colors.
- Backgrounds: very dark, slightly desaturated hues (≈ L 8-15%), not pure `#000` (looks synthetic and increases halation).
- **Reduce accent saturation** — vivid colors vibrate against dark backgrounds.
- Surface hierarchy reverses: `bg-base` is darkest, `bg-emphasis` is lightest. Elevation = lighter, not just a shadow.
- Re-check contrast in dark mode independently; AA in light mode does not guarantee AA in dark.

## 7. Common mistakes

- Picking colors before assigning roles (you end up with pretty colors that don't work as a system).
- Using the brand 500 as body text (usually fails contrast).
- More than 4 hues "to add variety".
- Semantic colors that clash with or duplicate the brand primary.
- Inverting for dark mode and shipping muddy accents.
