# Eased transition between the featured trio and the photography blocks

Right now the assisted, eased glide only takes over after the pinned hero (v+ DfX, The garden, out.x.about) has fully scrolled away. Until then the hero release is a plain native scroll plus a separate settle, so the handoff into Exposure feels different from the block-to-block motion below it.

## What changes

- The hero trio section becomes the first stop in the same glide sequence as the photography blocks. Scrolling down from the trio eases in one continuous motion to Exposure; scrolling up from Exposure eases back to the trio.
- One wheel notch, one drag, or one arrow/page key press moves one section, same gesture lock as the blocks, so the trio no longer half-releases and hangs.
- The hero's existing fade/release progress animation still plays through the glide, so the trio dissolves as the first photography block arrives — it just runs on the eased tween instead of raw scroll.
- Reduced-motion users continue to jump directly to the target section with no animation.
- No visual/layout changes: the sticky hero pin, the overlap of the block stack, and the block content stay as they are.

## Technical notes

In `src/routes/index.tsx`, scroll-assist effect:
- Build the glide stop list as `[heroTop, heroReleaseY, ...blockTops]` where `heroReleaseY` is the scroll position at which the hero wrapper's bottom meets the viewport bottom (its current fully-released point).
- Drop the `inBlockRegion()` gate from `onWheel` / `onTouchEnd` / `onKeyDown` so the assist is active while the hero is pinned too; keep letting native scroll through only above the hero top.
- Have `glideDirection` pick the next/previous stop from that combined list, so hero-to-first-block is a single eased step using the existing distance-aware easeOutQuint tween.
- Fold `trySnapHero` into the same stop list so the settle-after-scroll path and the gesture path agree on targets instead of competing.
