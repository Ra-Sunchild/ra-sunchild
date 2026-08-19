Plan: Make the selected project block fill the space beneath the fixed header on desktop

1. **Expose header height** in `src/routes/index.tsx`: read the existing `headerRef` and set a CSS custom property `--header-height` on the document root, updating it on mount, resize, and whenever the header condenses/expands.
2. **Clear the header** on the project-block grid: add `md:pt-[var(--header-height)]` to the grid so the block content starts below the fixed header instead of sliding underneath it.
3. **Grow the image frame** inside that block: change the desktop image height from `md:h-[clamp(340px,72svh,820px)]` to `md:h-[clamp(420px,85svh,1000px)]` so the image fills the visible viewport area below the header.
4. **Leave mobile unchanged** (`h-[clamp(260px,52svh,560px)]`).
5. **Verify in the preview** by scrolling to the first project block (Exposure) and confirming the frame now fills the desktop space beneath the header bar without being cut off.
