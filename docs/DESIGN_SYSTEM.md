# Design System Guidelines (`docs/DESIGN_SYSTEM.md`)

All UI screens and feature widgets must consume theme tokens via `Theme.of(context)` or project `ThemeExtension` tokens instead of hardcoding colors, spacing, or typography.

- **Palette & Contrast:** Enforce WCAG 2.1 AA contrast (`>= 4.5:1`) for primary and secondary text in both light and dark modes.
- **Touch Targets:** Minimum `48dp` interactive control height on compact mobile viewports.
- **Responsive Breakpoints:**
  - `compact`: `< 600px`
  - `medium`: `600px .. 1023px`
  - `expanded`: `>= 1024px`
- **Reduced Motion:** Respect `MediaQuery.disableAnimationsOf(context)`.
