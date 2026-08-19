# Blocks snap flush to the top of the screen

Right now each project block settles just *beneath* the header bar (header height + 8px gap). The request is for the block to reach the very top of the screen when it snaps.

## Change

In `src/routes/index.tsx`, inside `trySnapBlock`:

- Drop the `headerOffset` from the snap target so the block's top edge lands at `window.scrollY + r.top` (viewport top, y = 0).
- Adjust the trigger window accordingly: snap when `r.top > 4 && r.top < vh * 0.5`, keeping the existing velocity guards (only on downward, non-flick scroll).
- Remove the now-unused `headerOffset` computation; keep `headerRef` if it's used elsewhere, otherwise remove that too.

Everything else — hero snap, tween easing, and user-input cancellation — stays as is.
