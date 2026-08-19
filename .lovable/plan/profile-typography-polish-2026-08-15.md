# Profile Typography Polish

Polish the profile page byline footnote so it reads as lowercase and shares a consistent typographic treatment with the rest of the page.

1. Update the footnote text in `src/routes/profile.tsx` from `*A VISUAL ARTIST, WRITER, AND DESIGNER WHO SPEAKS TO INTENT` to `*a visual artist, writer, and designer who speaks to intent`.
2. Re-use the page's shared caption style for the footnote (the same type scale, weight, tracking, and muted color used for the "Interests" caption), but keep it in normal sentence case rather than uppercase so the voice reads as a quiet footnote rather than a label.
3. Verify the final `/profile` render in the preview to confirm the footnote sits comfortably beneath "multihyphenate" and visually matches the caption system elsewhere on the page.
