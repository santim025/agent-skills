# Mockups-first — methodology

Reference for the "mockup before code" step in `SKILL.md`. Read this when the user asks for a mockup, wireframe, prototype, UI preview, "how would it look", or before implementing any non-trivial screen/flow. Self-contained: no external skill or asset bundle required.

Goal: produce a **navigable HTML/CSS preview** (plain HTML + CSS, no framework, no build) so the user can see and approve the look and flow before real code is written. One page per screen, all linked, plus a gallery `index.html`.

## Flow: Define → Confirm → Generate → Gallery

### Phase 1 — Define
Establish (ask only on real ambiguity; otherwise assume sensible defaults and state them):

1. **Platform:** web (desktop), mobile, or both. Mobile screens render inside a simple phone frame; web uses an app shell.
2. **Screens:** the list of screens/states to mock (e.g. Login, Dashboard, Detail, Empty state). Derive them from the feature if not given.
3. **Visual direction (required — no generic default):** commit to a specific identity (e.g. "editorial minimal", "warm friendly SaaS", "technical dark") with a display+body font pairing and a palette that fits the domain/mood. State the palette and why it fits. See `color.md` and `typography.md`. If unsure, offer 2-3 options.
4. **Signature moment (required):** the one thing a visitor will remember (a headline text-reveal, a magnetic CTA, a count-up stat, a distinctive empty state). Generic = forgettable.
5. **Project name** for the output folder.

### Phase 2 — Confirm
Present a short spec and **stop for approval** before generating:

```
## Mockup plan
Project: <name>
Platform: <web | mobile | both>
Style direction: <name> (fonts: <display> + <body>)
Palette: <name> — why it fits: <one line>
Signature moment: <the one memorable thing>
Screens: <list, noting any empty/error state>
```

Do not generate until approved.

### Phase 3 — Generate
Output structure:

```
mockups/<name>/
  index.html
  styles.css          (shared design system: tokens + components)
  screens/
    <screen>.html
```

- Put all design tokens in `styles.css` `:root` (color scale, spacing 8px grid, radii, shadows, font families) and build components (buttons, cards, inputs, nav) once there. Every screen links `../styles.css`.
- Build one HTML file per screen using semantic markup (`<header>`, `<nav>`, `<main>`).
- Apply the chosen direction on every screen: display font for headings, accent used with restraint (60-30-10), depth via layered shadows/subtle borders and an interesting background (soft glow / grain / dotted pattern / gradient mesh), and the signature moment.
- Motion is subtle and optional: CSS entrance reveals and hover micro-interactions; respect `prefers-reduced-motion`. Keep JS minimal (a tab toggle at most); prefer plain anchor navigation.
- **Link the screens** so the preview is navigable: nav/sidebar/buttons/mobile tab bar point to other screens with relative `href`s. Every primary action leads somewhere.
- For **mobile**, wrap each screen in a phone frame container so it reads as a device preview.

### Phase 4 — Gallery and open

`index.html` is the single entry point and a design-system showcase, **not** just a list of links. Always build it with this required skeleton (in order):

1. **Hero** — a small pill badge ("Mockup Preview"), a large display `<h1>` with a gradient `.accent` span, and a one-line subtitle describing the redesign/feature.
2. **Design System** — a titled block with **3 token cards**: (a) **Colors** — swatches of the brand tonal scale plus neutrals and semantic colors; (b) **Typography** — display + body font names and the scale used; (c) **Shadows** — sm/md/lg demo boxes.
3. **Mockups grid** — one card **per screen**, each an `<a href="screens/<screen>.html">` containing:
   - a **preview thumbnail**: a faux browser window (top bar with 3 dots) whose body is built from skeleton `div`s (lines/blocks, some tinted with the brand color) that hint at that screen's real layout;
   - an **info panel**: a two-digit number (`01`, `02`…), the screen title, a one-line description, a row of tag pills (highlight the signature feature), and a "Ver mockup →" CTA whose arrow nudges on hover.
4. **Footer** — screen count + a hint to click a card to navigate.

Cross-cutting requirements: design tokens in `:root`; a `fadeSlideUp` keyframe with `.stagger-*` delays (≈80ms apart) applied down the page; a fixed dotted-pattern (or grain/glow) background via `body::before`; cards lift on hover; collapse the token grid and card layout to one column under 768px.

Use this trimmed skeleton as the starting point (fill tokens, screens, and previews to match the chosen direction):

```html
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title><Project> — Mockup Gallery</title>
<!-- link the chosen display + body fonts -->
<style>
:root {
  /* brand tonal scale + neutrals + semantic + surfaces */
  --brand-500:#0A6847; --brand-600:#085A3B; --brand-50:#E8F5EF; --brand-100:#C6E7D3;
  --off-black:#1A1A2E; --text-secondary:#6B7280; --text-tertiary:#9CA3AF;
  --border:rgba(0,0,0,.06); --bg-base:#FAF7F2; --bg-subtle:#F5F1EB; --bg-card:#FFF;
  --shadow-md:0 2px 8px rgba(0,0,0,.04); --shadow-lg:0 4px 16px rgba(0,0,0,.06); --shadow-xl:0 8px 32px rgba(0,0,0,.08);
  --radius-lg:16px; --radius-xl:20px;
  --font-display:'<Display>',sans-serif; --font-body:'<Body>',-apple-system,sans-serif;
}
*,*::before,*::after{box-sizing:border-box;margin:0;padding:0}
body{font-family:var(--font-body);background:var(--bg-base);color:var(--off-black);min-height:100vh;-webkit-font-smoothing:antialiased}
body::before{content:'';position:fixed;inset:0;background-image:radial-gradient(circle,rgba(0,0,0,.03) 1px,transparent 1px);background-size:24px 24px;pointer-events:none;z-index:0}
@keyframes fadeSlideUp{from{opacity:0;transform:translateY(20px)}to{opacity:1;transform:translateY(0)}}
.animate-in{animation:fadeSlideUp .6s cubic-bezier(.16,1,.3,1) both}
.stagger-1{animation-delay:0ms}.stagger-2{animation-delay:80ms}.stagger-3{animation-delay:160ms}
.container{max-width:960px;margin:0 auto;padding:64px 24px;position:relative;z-index:1}
.hero{text-align:center;margin-bottom:64px}
.hero-badge{display:inline-flex;align-items:center;gap:8px;background:var(--brand-50);color:var(--brand-600);padding:6px 16px;border-radius:9999px;font-size:12px;font-weight:600;margin-bottom:24px}
.hero h1{font-family:var(--font-display);font-size:48px;font-weight:800;line-height:1.1;letter-spacing:-.02em}
.hero h1 .accent{background:linear-gradient(135deg,var(--brand-500),#4DB87C);-webkit-background-clip:text;-webkit-text-fill-color:transparent}
.hero p{font-size:16px;color:var(--text-secondary);margin-top:16px;max-width:520px;margin:16px auto 0;line-height:1.6}
.tokens-grid{display:grid;grid-template-columns:repeat(3,1fr);gap:16px;margin-bottom:48px}
.token-card{background:var(--bg-card);border-radius:var(--radius-lg);padding:24px;box-shadow:var(--shadow-md);border:1px solid var(--border)}
.color-swatch{width:32px;height:32px;border-radius:8px;display:inline-block}
.mockups-grid{display:grid;gap:24px}
.mockup-card{display:grid;grid-template-columns:1fr 1fr;background:var(--bg-card);border-radius:var(--radius-xl);box-shadow:var(--shadow-lg);border:1px solid var(--border);overflow:hidden;text-decoration:none;color:inherit;transition:all .3s cubic-bezier(.16,1,.3,1)}
.mockup-card:hover{transform:translateY(-4px);box-shadow:var(--shadow-xl)}
.mockup-preview{background:var(--bg-subtle);padding:24px;display:flex;align-items:center;justify-content:center;min-height:240px}
.mockup-preview-img{width:100%;max-width:360px;border-radius:8px;box-shadow:var(--shadow-lg);background:var(--bg-card);overflow:hidden;border:1px solid var(--border)}
.mockup-preview-bar{height:28px;background:var(--bg-subtle);border-bottom:1px solid var(--border);display:flex;align-items:center;padding:0 10px;gap:5px}
.mockup-preview-dot{width:7px;height:7px;border-radius:50%;background:rgba(0,0,0,.12)}
.mockup-info{padding:32px;display:flex;flex-direction:column;justify-content:center}
.mockup-number{font-family:var(--font-display);font-size:12px;font-weight:700;color:var(--brand-500);margin-bottom:8px}
.mockup-title{font-family:var(--font-display);font-size:22px;font-weight:700;margin-bottom:8px}
.mockup-desc{font-size:14px;color:var(--text-secondary);line-height:1.6;margin-bottom:16px}
.mockup-tag{display:inline-block;font-size:11px;font-weight:500;padding:3px 10px;border-radius:9999px;background:var(--bg-subtle);color:var(--text-secondary);margin:0 6px 6px 0}
.mockup-tag.highlight{background:var(--brand-50);color:var(--brand-600)}
.mockup-cta{font-weight:600;color:var(--brand-500);font-size:14px}
.footer{text-align:center;margin-top:64px;padding-top:32px;border-top:1px solid var(--border);color:var(--text-tertiary);font-size:13px}
@media(max-width:768px){.tokens-grid{grid-template-columns:1fr}.mockup-card{grid-template-columns:1fr}.hero h1{font-size:32px}}
</style>
</head>
<body>
<div class="container">
  <div class="hero">
    <div class="hero-badge">Mockup Preview</div>
    <h1><Project> <span class="accent">V2</span></h1>
    <p><one-line description of the redesign/feature></p>
  </div>

  <!-- DESIGN SYSTEM: 3 token cards (Colors / Typography / Shadows) -->
  <div class="tokens-grid animate-in stagger-1">
    <div class="token-card">/* color swatches: brand scale + neutrals + semantic */</div>
    <div class="token-card">/* display + body font names + scale */</div>
    <div class="token-card">/* sm / md / lg shadow demo boxes */</div>
  </div>

  <!-- MOCKUPS: one card per screen -->
  <div class="mockups-grid">
    <a href="screens/dashboard.html" class="mockup-card animate-in stagger-2">
      <div class="mockup-preview">
        <div class="mockup-preview-img">
          <div class="mockup-preview-bar"><span class="mockup-preview-dot"></span><span class="mockup-preview-dot"></span><span class="mockup-preview-dot"></span></div>
          <div style="padding:12px">/* skeleton lines/blocks hinting this screen's layout */</div>
        </div>
      </div>
      <div class="mockup-info">
        <div class="mockup-number">01</div>
        <div class="mockup-title">Dashboard</div>
        <div class="mockup-desc">One-line description of the screen.</div>
        <div><span class="mockup-tag highlight">Signature</span><span class="mockup-tag">Tag</span></div>
        <div class="mockup-cta">Ver mockup →</div>
      </div>
    </a>
    <!-- repeat per screen, incrementing the number and stagger class -->
  </div>

  <div class="footer animate-in stagger-3"><N> mockups — haz clic en una tarjeta para navegar.</div>
</div>
</body>
</html>
```

- Open it: Windows `Invoke-Item .\mockups\<name>\index.html`; macOS `open ...`; Linux `xdg-open ...`.
- Report the path and the list of generated screens.

## Quality rules (avoid the generic AI look)

- Commit to the chosen identity: 60-30-10 color, off-black/off-white instead of pure #000/#fff, paired fonts with strong size/weight contrast, generous whitespace, clear hierarchy.
- Depth, not flat: layered shadows, glass or subtle borders, a background with interest.
- Realistic content: believable copy, names, numbers, and states — not endless "Lorem ipsum".
- Cover meaningful states, not just the happy path: include at least one empty/error/loading state across the set.
- Break the grid in at least one section (bento / asymmetry), not all equal cards.
- Accessible and semantic: landmarks, labelled inputs, visible focus, sufficient contrast.
- Responsive: holds up on resize; mobile stays inside the phone frame.
- Consistency across screens: same shell, components, and tokens so the set reads as one product.

## What this is NOT
- Not production code and not a component library — throwaway previews to align on look and flow.
- No real data wiring, routing framework, or state management.
- Once approved, implementing the real thing (with tests and architecture) is the regular frontend workflow in `SKILL.md`.
