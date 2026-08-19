# Update UWEZO project detail

## Goal
Refresh the `/projects/uwezo` project page using the provided design sheet (UWEZO.ds.pdf) as the source of copy and visual placeholders, so it accurately reflects the UWEZO Creative Hub identity work.

## What we will do

1. **Extract key design-sheet images** from the PDF as CDN assets:
   - Finalised combination mark / logo (page 11)
   - Logomark / visual motif (page 6)
   - Construction / primitives grid (page 5)
   - Colour palette (page 10)
   - Wordmark / typography specimen (page 8)
   - Convert each extracted image to WebP and upload via `lovable-assets`, keeping only `.asset.json` pointers in the repo.

2. **Rewrite the UWEZO project data** in `src/data/projects.ts`:
   - **Description:** Replace placeholder with the PDF introduction about UWEZO — a women-founded co-creative community in Jinja focused on peer-to-peer learning, technical training, and community networks for youth creatives.
   - **Scope:** Keep as "Visual Identity Design" or refine to "Brand Identity Design".
   - **Date:** Keep "2026".
   - **Hero background:** Update the gradient to use the brand colours from the PDF (teal `#49C4C1`, blue `#0077B6`, dark blue `#3C4F76`, with yellow `#E8B647` as an accent) so it feels native to the UWEZO brand.
   - **Images:** Replace the two `null` placeholders with the uploaded assets, plus any additional images you upload later today.
   - **Featured image:** Set to the final combination mark so it anchors the hero frame.

3. **Verify the project page** renders correctly in `ProjectLayout` (single centred frame, auto-cycling, thumbnail strip, sound toggle for video — none of the structure changes, but the layout will now have real assets instead of grey placeholders).

4. **SEO metadata:** Keep the route title/description tied to the updated project data so `/projects/uwezo` has a useful `head()`.

## Out of scope
- No new page structure or routes.
- No interaction changes beyond the existing project gallery behaviour.
- Re-ordering the landing/home archive (UWEZO stays in the archive as previously set).

## After the plan
Once you upload the final images later today, I can replace the PDF placeholders with those in the same `src/data/projects.ts` image list.
