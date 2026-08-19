# Snap project blocks beneath the header bar

## What changes
When a project block settles into place on scroll, it currently snaps flush to the very top of the window, so the fixed header bar covers the first sliver of the block. The snap should stop a little lower, leaving the block's top edge visible right under the header.

## Behaviour
- Measure the live height of the sticky header (it condenses on scroll, so the value is read at snap time, not hardcoded).
- Snap so the block's top aligns just under that header, with a few pixels of breathing room.
- When the header is hidden (scrolling down), still reserve the condensed header height so the landing position stays consistent.
- Everything else about the snap stays as-is: same easing/duration, same velocity guards, user input still cancels an in-flight snap.

## Technical details
In `src/routes/index.tsx`:
- Add a ref on the `<header>` element (or query it once) and a small helper `headerOffset()` returning `header.offsetHeight + 8`, falling back to a sane constant if unavailable.
- In `trySnapBlock`, change the target from `window.scrollY + r.top` to `window.scrollY + r.top - headerOffset()`.
- Widen the trigger window slightly (`r.top` between `headerOffset()` and `vh * 0.5`) so a block already resting under the header isn't re-snapped in a loop.
- Hero snap targets are left untouched.
