---
name: bosco-app-design-review
description: Review an app's UI, color scheme, typography, layout and visual design, and publish the findings and recommendations as a Claude artifact report. Use for design reviews, palette feedback, and polish or redesign direction; deep journey audits with competitor research use bosco-ux-ui-consultant.
---

# App Design Review

Use this when Adam asks for a design review, UI critique, color/palette feedback, "does this look good", "make this feel more polished", or a redesign direction for one of his apps (Bean Counter, Prep Talk, Shelf Help, Cat Scan, Pour Decisions, Priors, Hindsight, Lexicon, Elsewhere, or anything new).

**The deliverable is a published Claude artifact: a visual design-review report** with findings and recommendations. The chat reply is only a short verdict plus the artifact card. Be direct and specific: if something looks dated, cluttered or inconsistent, say so, and give fixes he can paste in.

## 1. Gather the material

Work from the most concrete source available, in this order:

1. **The running app.** If a URL or local dev server is available, open it in the browser and capture screenshots at desktop (1440px) and phone (390px) widths, in light and dark mode. Click through the 3–5 most-used screens. Save screenshots to the working directory: they go into the report.
2. **Screenshots** he attached.
3. **Source code.** Read the theme layer first: `tailwind.config.*`, `globals.css` / CSS custom properties, any `theme.ts`, shadcn `components.json`; for iOS, `Assets.xcassets` color sets, any `Color+Theme.swift` / token file, custom `ViewModifier`s. Then skim 2–3 representative screens/components.

If only code is available, say in the report that the review is code-based and flag what should be verified visually.

Before critiquing, write a one-line read of **what the app is for and what feeling it should have** (e.g., Cat Scan → clinical, trustworthy, data-dense; Pour Decisions → warm, evening, tactile; Hindsight → calm, private, low-stimulation). Judge everything against that intent. If an established aesthetic exists (like Cat Scan's clinical EMR look), refine within it unless asked to change direction.

## 2. Extract the current system

Inventory before judging:

- **Palette:** every distinct color actually in use (hex), grouped as background / surface / border / text (primary, secondary, muted) / accent / semantic. Note hardcoded one-offs that bypass tokens.
- **Type:** families, sizes actually used, weights, line heights.
- **Spacing & shape:** spacing values, border radii, shadows.
- **Components:** buttons, inputs, cards, lists, nav, empty states: count visual variants of each.

Inconsistency (7 grays, 5 radii, 3 button styles) is often the biggest reason an app looks "off", so count them.

## 3. Evaluate

Record each finding with a location (file:line or screen + element) and a severity: **High / Medium / Low**, and a category: **Accessibility, Consistency, Hierarchy, Platform fit, Polish**.

**Color**
- Contrast: compute WCAG ratios with a short script (don't eyeball) for body, secondary, placeholder and accent-button text, and icons. Targets: 4.5:1 normal text, 3:1 large text and UI components.
- One clear accent used sparingly for primary actions?
- Neutrals tinted consistently (all cool or all warm)?
- Semantic colors distinct from the accent and each other, never color-only.
- Dark mode: a real dark palette, elevation by lightness, accent adjusted so it doesn't vibrate, no pure #FFF on #000 for long reading.
- Data viz: colorblind-safe, consistent meaning across screens.

**Typography**: a 5–7 step scale with visible jumps; body 16px+ (web) or Dynamic Type (iOS); 50–75 character lines on reading screens; weight used for hierarchy; tabular figures for compared numbers.

**Layout & spacing**: 4/8-based scale; related items grouped tighter than unrelated; grid alignment; density fits purpose; phone layout designed not squeezed; tap targets ≥44pt.

**Components & interaction**: one primary button per screen; clear primary/secondary/tertiary; visible focus, hover/pressed and disabled states; intentional loading/empty/error states (especially for multi-second LLM calls); one icon family at consistent size/stroke.

**Platform fit**: Web: doesn't read as an untouched shadcn/Tailwind template (slate everywhere, uniform rounded-lg cards, blue-500 accent). iOS: Human Interface Guidelines: system or deliberate fonts, semantic colors, SF Symbols, native navigation, safe areas, Dynamic Type, Reduce Motion.

**Cross-app consistency** (when reviewing several apps or the Homescreen shell): where a shared foundation would help while each app keeps its own accent.

## 4. Build the proposed palette

When color is in scope, produce a full token set for light and dark: background, surface, surface-raised, border, text-primary, text-secondary, text-muted, accent, accent-foreground, success, warning, danger. Compute the contrast ratio of every text/background pair. Optionally 2–3 alternative directions, each with a one-line mood. Prepare paste-ready code: CSS custom properties + Tailwind config, or an Asset Catalog / `Color` extension for SwiftUI.

## 5. Publish the artifact report

If the tool has no Artifact publishing, write the same report as a local HTML file and give its path.

Load the `artifact-design` skill first, then build one self-contained HTML page and publish it with the Artifact tool (icon: `palette`). Title: "<App> Design Review". Screenshots go in as supporting files or uploaded assets.

Report sections, in order:

1. **Header**: app name, date, what was reviewed (live app / screenshots / code), and the intended-feel line.
2. **Verdict**: 2–3 sentences plus an at-a-glance scorecard (Color, Typography, Layout, Components, Accessibility, Platform fit), each rated Strong / OK / Needs work.
3. **Current system**: rendered swatches of the colors actually in use (with hex and usage count), the type scale rendered as live text, and the variant counts. Flag one-off colors visually.
4. **Findings**: a filterable list (by severity and category), highest impact first. Each card: the issue, where it is, why it matters, a screenshot crop or rendered example when it helps, and the exact fix as a copyable code block.
5. **Contrast audit**: table of every text/background pair: rendered sample, ratio, pass/fail for AA, and the suggested replacement with its new ratio.
6. **Proposed palette**: side-by-side light/dark swatch sheets with ratios, a live mini-preview of a representative screen (card, list, buttons, input) in the new palette with a light/dark toggle, and a copy button for the token code. Alternatives shown as tabs if offered.
7. **Before / after**: for 1–2 key screens, the current screenshot next to an HTML recreation of the recommended version.
8. **Quick wins**: changes under ~10 minutes each, as a checklist.
9. **Bigger moves**: optional redesign ideas, clearly marked optional.
10. **Resources**: linked fonts, tools or references recommended.

The report itself should be well designed: a design review that looks sloppy undermines itself. Make it work at phone width and in dark mode.

If reviewing an app reviewed before, update that existing artifact (find it with the Artifact list action) and add a "Changes since last review" section, rather than creating a new one.

## 6. Chat reply

After publishing, reply in 2–4 sentences: the verdict and the top one or two fixes. Don't repeat the report or paste the link: the artifact card carries it. Offer to apply the changes.

## 7. Applying changes (only if asked)

- Centralize first: move hardcoded colors into tokens before changing values.
- Change one layer at a time (tokens → type scale → components → screens), re-screenshotting after each.
- Re-run the contrast check on the final palette, then update the artifact's before/after section with the real result.

## Principles

- Specific beats general: "`text-gray-400` on `bg-white` in RecipeCard is 2.5:1, so use `#6B6B6B` (5.3:1)", not "improve contrast".
- Fit the app's purpose over trends.
- Fewer, more consistent choices beat more options.
- Accessibility issues always appear in findings, even when only aesthetics were asked about.
- When recommending a tool, font or resource, include a link to it.