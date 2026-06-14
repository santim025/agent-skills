# Iconography — Devicon & UI icon sets

Reference for the Iconography section in `SKILL.md`. Two distinct jobs: **technology/brand logos** (use Devicon) and **UI icons** (use one consistent set).

## Devicon — technology & brand logos

[Devicon](https://devicon.dev) provides logos for ~200 programming languages, frameworks, tools, and platforms (React, Vue, Node.js, Python, Go, Rust, Docker, Kubernetes, Postgres, AWS, GitHub...). Use it whenever you display a stack, integrations grid, "built with" footer, skill bars, or any tech logo — never draw generic shapes or use emoji for these.

### Setup (font/CSS — easiest)

Add once in `<head>`:

```html
<link rel="stylesheet" href="https://cdn.jsdelivr.net/gh/devicons/devicon@latest/devicon.min.css" />
```

Then use `<i>` elements:

```html
<i class="devicon-react-original colored" aria-hidden="true"></i>
<i class="devicon-nodejs-plain colored"></i>
<i class="devicon-postgresql-plain colored"></i>
<i class="devicon-docker-plain colored"></i>
```

- Class shape: `devicon-<name>-<style>` where style is usually `plain`, `original`, `line`, or `wordmark` (varies per icon — check the site).
- Add `colored` for the brand color; omit it to inherit `currentColor` (good for monochrome/footer rows).
- Size and color via CSS: `i[class^="devicon-"] { font-size: 2.5rem; }`.

### SVG option (no extra request, more control)

Pull a single SVG directly when you only need a few:

```
https://cdn.jsdelivr.net/gh/devicons/devicon/icons/react/react-original.svg
```

Inline the SVG (or `<img>` it) when you want to animate it or control fill precisely.

### Usage rules

- Use the **official style** that reads best at your size; keep all logos in a row visually balanced (similar optical size, consistent spacing on the 8px grid).
- For dark backgrounds, prefer `colored` or a light monochrome; verify contrast.
- Decorative logos: `aria-hidden="true"`. Meaningful ones (e.g. a clickable integration): give an accessible name (`aria-label` or visible text).
- Don't mix Devicon with hand-drawn tech icons — be consistent.

## UI icons — one consistent set

For interface icons (arrows, search, close, settings, status), pick **one** family and use it everywhere:

| Set | Style | Install |
|---|---|---|
| [Lucide](https://lucide.dev) | clean line, huge coverage | `lucide-react`, web component, or SVG |
| [Phosphor](https://phosphoricons.com) | line, multiple weights | `@phosphor-icons/react` |
| [Heroicons](https://heroicons.com) | outline + solid, Tailwind-native | `@heroicons/react` |
| [Tabler](https://tabler.io/icons) | line, very large set | `@tabler/icons-react` |

### Rules

- **Never mix sets** in one product — stroke weight and corner style must stay consistent.
- Match icon **stroke weight to the type weight** and size on the grid (16 / 20 / 24px). Keep stroke width uniform (usually 1.5-2px).
- Align icon optical size with adjacent text; nudge with `translateY` if needed, don't resize randomly.
- Icon-only buttons need an accessible label (`aria-label`) and ideally a tooltip.
- Decorative icons: `aria-hidden="true"`. Don't convey meaning with an icon alone where color/shape matters — pair with text.
- **No emoji as product icons.** Emoji render differently per OS and look unprofessional in UI. (Devicon/Lucide/etc. instead.)

## Quick decision

- Showing a **technology or brand** → Devicon.
- Any other **interface** icon → your chosen UI set (Lucide/Phosphor/Heroicons/Tabler).
- Need a custom mark/illustration → bespoke SVG, consistent with the set's weight and corners.
