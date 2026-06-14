# Motion — premium animation playbook

Reference for the Motion section in `SKILL.md`. Read when adding animation to a UI. Goal: motion that feels intentional and premium, never decorative noise. A few deliberate moments beat everything moving.

## Principles

- **Animate `transform` and `opacity` only.** They are GPU-composited and don't trigger layout/paint. Never animate `width`, `height`, `top`, `left`, `margin` for movement — use `transform: translate/scale` instead.
- **Duration & easing.** UI micro-interactions 120-200ms; entrances/transitions 250-400ms; ambient/loops longer. Use eased curves, never `linear` for UI: ease-out for entrances, ease-in-out for toggles. A good default: `cubic-bezier(0.22, 1, 0.36, 1)` (smooth "out-back-ish").
- **Stagger** siblings by 50-80ms so groups feel orchestrated, not simultaneous.
- **Reveal once.** Entrance reveals should not replay every time the element re-enters the viewport.
- **Respect users.** Wrap all non-essential motion in `@media (prefers-reduced-motion: no-preference)`, or disable inside `prefers-reduced-motion: reduce`.

```css
@media (prefers-reduced-motion: reduce) {
  *, *::before, *::after {
    animation-duration: 0.01ms !important;
    animation-iteration-count: 1 !important;
    transition-duration: 0.01ms !important;
    scroll-behavior: auto !important;
  }
}
```

## Scroll reveal (staggered entrance)

```css
.reveal { opacity: 0; transform: translateY(16px); transition: opacity .6s, transform .6s; transition-timing-function: cubic-bezier(.22,1,.36,1); }
.reveal.is-visible { opacity: 1; transform: none; }
.reveal[data-d="1"]{transition-delay:.05s} .reveal[data-d="2"]{transition-delay:.13s}
.reveal[data-d="3"]{transition-delay:.21s} .reveal[data-d="4"]{transition-delay:.29s}
```

```js
const io = new IntersectionObserver((entries) => {
  for (const e of entries) if (e.isIntersecting) { e.target.classList.add('is-visible'); io.unobserve(e.target); }
}, { threshold: 0.15 });
document.querySelectorAll('.reveal').forEach(el => io.observe(el));
```

## Text reveal (hero headline)

Mask/clip the headline so lines wipe up into view — a strong, cheap signature moment.

```css
.text-reveal { overflow: hidden; }
.text-reveal > span { display: inline-block; transform: translateY(100%); animation: lineUp .8s cubic-bezier(.22,1,.36,1) forwards; }
@keyframes lineUp { to { transform: translateY(0); } }
```

## Hover utilities

```css
.lift { transition: transform .25s, box-shadow .25s; }
.lift:hover { transform: translateY(-4px); box-shadow: 0 12px 30px rgba(0,0,0,.18); }

.underline-grow { background-image: linear-gradient(currentColor,currentColor); background-size: 0% 2px; background-position: 0 100%; background-repeat: no-repeat; transition: background-size .3s; }
.underline-grow:hover { background-size: 100% 2px; }

.zoom-media { overflow: hidden; }
.zoom-media img { transition: transform .5s cubic-bezier(.22,1,.36,1); }
.zoom-media:hover img { transform: scale(1.06); }

.arrow-link:hover .arrow { transform: translateX(4px); transition: transform .2s; }
```

## Magnetic button (cursor follow)

```js
document.querySelectorAll('.magnetic').forEach(btn => {
  btn.addEventListener('pointermove', e => {
    const r = btn.getBoundingClientRect();
    const x = e.clientX - r.left - r.width / 2;
    const y = e.clientY - r.top - r.height / 2;
    btn.style.transform = `translate(${x * 0.25}px, ${y * 0.25}px)`;
  });
  btn.addEventListener('pointerleave', () => { btn.style.transform = 'translate(0,0)'; });
});
```

## Count-up stats

```js
function countUp(el, to, ms = 1200) {
  const start = performance.now();
  const tick = (t) => {
    const p = Math.min((t - start) / ms, 1);
    const eased = 1 - Math.pow(1 - p, 3);
    el.textContent = Math.round(to * eased).toLocaleString();
    if (p < 1) requestAnimationFrame(tick);
  };
  requestAnimationFrame(tick);
}
// trigger with IntersectionObserver when the stat scrolls into view
```

## Condensing / blur-on-scroll sticky header

```js
const header = document.querySelector('.site-header');
addEventListener('scroll', () => header.classList.toggle('is-condensed', scrollY > 24), { passive: true });
```
```css
.site-header { transition: padding .3s, background .3s, backdrop-filter .3s; }
.site-header.is-condensed { padding-block: .5rem; background: color-mix(in srgb, var(--bg-base) 80%, transparent); backdrop-filter: blur(10px); }
```

## Scroll progress bar

```js
const bar = document.querySelector('.scroll-progress');
addEventListener('scroll', () => {
  const h = document.documentElement;
  bar.style.transform = `scaleX(${h.scrollTop / (h.scrollHeight - h.clientHeight)})`;
}, { passive: true });
```
```css
.scroll-progress { position: fixed; inset: 0 0 auto 0; height: 3px; background: var(--color-action-primary-500); transform: scaleX(0); transform-origin: 0 50%; z-index: 50; }
```

## Tilt (3D card)

```js
el.addEventListener('pointermove', e => {
  const r = el.getBoundingClientRect();
  const rx = ((e.clientY - r.top) / r.height - .5) * -8;
  const ry = ((e.clientX - r.left) / r.width - .5) * 8;
  el.style.transform = `perspective(800px) rotateX(${rx}deg) rotateY(${ry}deg)`;
});
el.addEventListener('pointerleave', () => el.style.transform = '');
```

## Cursor glow (ambient)

A radial gradient that follows the pointer over a hero/section — subtle, low opacity.

```js
section.addEventListener('pointermove', e => {
  const r = section.getBoundingClientRect();
  section.style.setProperty('--mx', `${e.clientX - r.left}px`);
  section.style.setProperty('--my', `${e.clientY - r.top}px`);
});
```
```css
.glow-section { position: relative; }
.glow-section::before { content:""; position:absolute; inset:0; pointer-events:none;
  background: radial-gradient(240px circle at var(--mx) var(--my), color-mix(in srgb, var(--color-action-primary-500) 25%, transparent), transparent 60%); }
```

## When to use what (don't overdo it)

| Pattern | Use for | Avoid when |
|---|---|---|
| Scroll reveal | landing/marketing sections, feature grids | dense dashboards, data tables |
| Text reveal | hero headline (one per page) | body text, repeated everywhere |
| Magnetic / tilt | primary CTA, a few feature cards | every button, long lists |
| Count-up | key metrics/stats section | live-updating numbers |
| Condensing header | long scroll pages | short pages, app shells |
| Cursor glow | hero / dark sections | content-heavy reading areas |

Pick 2-4 signature moments per page. More than that reads as a demo, not a product.
