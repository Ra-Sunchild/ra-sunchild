# Retract UWEZO images + import v+ DfX and The garden context

## 1. Retract UWEZO images

In `src/data/projects.ts`:
- Replace the six UWEZO gallery entries with empty placeholder slots (`src: null`), matching how the other pending projects are set up.
- Remove the six `@/assets/uwezo/*.webp.asset.json` imports and delete those pointer files, plus the `featuredImage: 0` line.
- Keep the UWEZO title, scope, date, description and brand-colour hero gradient exactly as they are — only the imagery is retracted.

## 2. Import context for v+ DfX and The garden

Text only for now; image slots stay empty until you upload finals.

### v+ DfX
- Date: "2025 to DATE" (replacing "ONGOING")
- Description: the full linear take-make-waste framing — clothes idling, discarded, or prematurely landfilled; financial losses, missed re-use opportunities, and Kampala's waste crisis; value add (v+) as a mobile-first platform built on sharing-economy, repair-economy and sustainable business models, offering SWAP, SELL/BUY, RENT and DONATE plus onboarded tailors and artisans; outcomes for people, artisans, shelters/charities and the environment; selection for the 2025/2026 Jim Leech Mastercard Foundation Fellowship on Entrepreneurship.
- Links shown on the page: Figma prototype and the YouTube pitch. Course/drive folder links are left out as requested.

### The garden.
- Description: herbalism as a domestic practice of care, and the perception gap where interest in herbal teas coexists with preference for foreign products due to poor presentation and perceived lack of credibility in local alternatives; The Garden's response as a branding and packaging strategy grounded in honesty, restraint and locality, presenting single-origin herbs with an aesthetic of care instead of the visual language of imported commodities.
- No external links for this project.

## Technical notes
- `Project` in `src/data/projects.ts` has no links field, so add an optional `links?: { label: string; href: string }[]` and render it in `src/components/ProjectLayout.tsx` beneath the description, using the existing line-art text style (no pill frames), opening in a new tab with `rel="noopener noreferrer"`.
- Both projects keep `featured: true` and their existing hero gradients and empty image slots.
