# Full-screen project blocks with parallax

Give each project block (Exposure, Landfill to Catwalk, Roots) its own full screen so scrolling moves one project at a time and the existing parallax drift has room to read.

## What changes

- Each project block section fills the full viewport height on every device (currently only two-column desktop blocks do; mobile blocks stack at content height).
- The image frame and text column are vertically centred within that screen, so a block always presents as a single self-contained "slide".
- The image frame scales with viewport height rather than a fixed cap, so on tall screens the photo grows instead of leaving dead space.
- Text-only blocks (no image) also occupy their own screen for consistent rhythm.
- Parallax speeds stay as they are; with a full screen of travel per block the offset becomes more visible. Reduced-motion users keep the static layout.
- Existing scroll-snap behaviour (blocks settling at the top of the screen) is unchanged and now aligns naturally with one-block-per-screen.

## Technical notes

In `src/routes/index.tsx`, project block markup:
- Move `min-h-[100svh]` onto the block grid for all breakpoints (not just `md:`), keeping `items-center`.
- Keep `md:grid-cols-2`; mobile remains single column but full height with the image and text stacked and centred.
- Adjust image height to `h-[clamp(240px,45svh,640px)] md:h-[clamp(380px,78svh,1000px)]` so it uses the taller frame without overflowing on short screens.
- Keep vertical padding responsive (`py-[clamp(2rem,5vh,5rem)]`) so content never touches the screen edges.
