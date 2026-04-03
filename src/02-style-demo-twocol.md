# Designer's Reference — Two-Column Layouts

Two-column layout is available for **PDF output only**. In HTML output all content renders
as a standard single column regardless of `twocol` markers. In plain-text output column
markup is ignored entirely.

Wrap any block of content in a `twocol` fenced div. Place H1/H2 headings
**outside** the div so they span the full page, or — as this chapter demonstrates —
wrap them in a `fullwidth` div to make them span both columns from *within* a running
two-column block:

```markdown
::: twocol

::: fullwidth
## Full-Width Heading inside a two-column block
:::

Body text flows in two columns here. The fullwidth div exits and re-enters
the multicols environment so the heading occupies the whole page width.

:::
```

The remainder of this chapter is itself set in two-column layout in the PDF,
with every section heading spanning the full page width via `fullwidth`. This
is the recommended pattern for a chapter that is *entirely* two-column.

::: decorbreak
:::

::: twocol

::: fullwidth
## Mixed Single and Two-Column on One Page
:::

A two-column chapter begins the moment the `twocol` div opens. The opening
paragraphs above (explaining the concept) are outside the div and therefore
single-column. Everything below that first decorbreak is inside this `twocol`
block and flows in two columns.

To return to single-column mid-chapter, close the `twocol` div, write the
single-column content, then open a new `twocol` div. No page break is
inserted at either transition — the text simply reflows.

::: decorbreak
:::

::: fullwidth
## Heading Hierarchy in Two-Column Context
:::

Section headings (H2) wrapped in `fullwidth` span the full page width — the
gold rule and section number extend across both columns. Subsection (H3) and
paragraph (H4) headings placed without `fullwidth` render at column width,
with identical styling: only their measure changes.

### H3 — Subsection (Column Width)

This subsection heading appears at column width inside the two-column block.
The gold section number and bold serif face are identical to the single-column
version. The heading anchors its column content just as it would on a
full-width page.

#### H4 — Paragraph Heading (Column Width)

The paragraph heading renders at column width in bold italic at normal body
size. Both heading levels are visually consistent regardless of column mode.

::: decorbreak
:::

::: fullwidth
## Body Text and Inline Elements
:::

Standard paragraph text flows naturally across both columns. **Bold text** and
*italic text* work identically here. ***Bold italic*** is equally available.
Inline `monospace text` wraps within the column as expected.

The `flufftext` div renders its gold-ruled, italic vignette at column width.
The indented format works well even in the narrower column:

::: flufftext

*"The narrower the column, the sharper the prose."*

— Attributed to no one in particular

:::

Body text resumes immediately below the vignette, continuing in the same
column flow as before.

::: decorbreak
:::

::: fullwidth
## Aside Boxes
:::

Both aside-box styles render at column width. The `breakable` option is active
on all boxes, so a box taller than the remaining column space breaks across the
column boundary automatically.

::: fluffbox

**The Column and the Page**

*When the Compact's scribes first adopted two-column printing for their field
manuals, they found that shorter line lengths demanded tighter writing. Some
historians argue this is why Compact military orders are unusually precise.*

:::

::: callout

**Layout Note:** Boxes in two-column mode fill one column. If a box is taller
than the remaining column space it breaks across the boundary. The `breakable`
option handles this — no manual intervention is needed.

:::

::: decorbreak
:::

::: fullwidth
## Lists
:::

Ordered and unordered lists render correctly at column width. Limit nested
lists to two levels in two-column mode — deeper nesting becomes very tight.

### Unordered

- Open ground
- Difficult ground
- Impassable terrain
- Elevated position
- Water feature

### Ordered

1. Deploy terrain
2. Roll for priority
3. Deploy forces
4. Begin Round 1
5. Alternate activations
6. End-of-round phase

::: decorbreak
:::

::: fullwidth
## Roll Tables
:::

Roll tables at column width suit short-result tables especially well. Two
related tables can sit side by side — one per column — using back-to-back
`rolltable` divs inside the `twocol` block.

::: rolltable

| d6 | Terrain Event |
|:--:|--------------|
| 1  | Fire — difficult terrain |
| 2  | Collapse — impassable |
| 3  | Flooding — slow ground |
| 4  | Rubble — counts as cover |
| 5  | Stable — no change |
| 6  | High Ground — elevated |

:::

::: rolltable

| d6 | Weather |
|:--:|---------|
| 1  | Blizzard — −2 to ranged |
| 2  | Heavy Rain — −1 to ranged |
| 3  | Fog — 12" sight limit |
| 4  | Overcast — no effect |
| 5  | Clear — no effect |
| 6  | Bright Sun — +1 max range |

:::

::: decorbreak
:::

::: fullwidth
## Stat Blocks
:::

Two stat blocks sit side by side at column width, doubling the number of unit
profiles per page without reducing the type size.

::: statblock

### Compact Veteran

*Seasoned soldiers who have seen three campaigns and returned for more.*

| M  | WS | BS | S | T | W | A | Ld |
|:--:|:--:|:--:|:-:|:-:|:-:|:-:|:--:|
| 5" | 3+ | 3+ | 4 | 4 | 1 | 2 | 8  |

**Equipment:** Sword, Heavy Shield

**Special Rules:** Veteran, Stubborn

:::

::: statblock

### Coalition Raider

*Fast-moving shock troops built for the flank — not the grind.*

| M  | WS | BS | S | T | W | A | Ld |
|:--:|:--:|:--:|:-:|:-:|:-:|:-:|:--:|
| 7" | 4+ | 4+ | 3 | 3 | 1 | 2 | 6  |

**Equipment:** Paired Blades

**Special Rules:** Swift Move, Flanker, Reckless

:::

::: decorbreak
:::

::: fullwidth
## Images
:::

Images **without captions** (inline images — no caption text after the alt
text) can be included inside `twocol` blocks; they scale to column width.
Images **with captions** produce a figure float which must sit outside a
`twocol` block. The full-width captioned example is shown after this block.

![](media/placeholder.png)

This body text sits in the right column after the inline image above. The
image scales to `\columnwidth` in the PDF and to the container width in HTML.

::: decorbreak
:::

::: fullwidth
## Full-Width Elements Within Two-Column Sections

The `fullwidth` environment temporarily exits two-column mode, renders the
enclosed element at full page width, then resumes two-column flow. Used above
for every H2 heading in this chapter; also useful for wide tables and maps.
:::

This paragraph is inside the `twocol` block, below the `fullwidth` heading.
The wide faction table below uses `fullwidth` to span both columns:

::: fullwidth

| Faction      | Strength            | Weakness          | Signature Unit  | Playstyle        |
|--------------|---------------------|-------------------|-----------------|------------------|
| Compact      | High Toughness      | Low Mobility      | Line Infantry   | Defensive Hold   |
| Coalition    | High Mobility       | Low Armour        | Mounted Raiders | Flanking Assault |
| Thornwall    | Ranged Superiority  | Close Combat      | Crossbow Corps  | Attrition        |
| Free Cities  | Flexible Roster     | Inconsistent      | Mercenary Band  | Opportunistic    |

:::

Text resumes in two-column mode immediately after the `fullwidth` table. The
column flow restarts from the top of the available space below the table.

::: decorbreak
:::

::: fullwidth
## Forcing a Column Break
:::

The `colbreak` environment forces subsequent content into the next column at a
specific point. It has no effect outside a `twocol` block and produces nothing
visible in HTML or plain text. Use it sparingly — forced breaks create fragile
layouts that break when text is edited.

The paragraph below is in the left column. The `colbreak` div forces the
following paragraph into the right column regardless of remaining space.

::: colbreak
:::

This paragraph begins in the right column due to the `colbreak` above. Use
this to anchor a key heading, stat block, or table to the top of the right
column when natural balancing does not produce the desired result.

::: decorbreak
:::

::: fullwidth
## Image Placeholder Command (LaTeX Only)
:::

For draft layouts where final artwork is not yet available, the template
provides the `\imgplaceholder` command. It renders a labelled grey box at the
specified size — no image file required.

Usage inside any two-column block (width defaults to `\linewidth` = column width):

```
\imgplaceholder{4cm}{Artwork: cavalry charge at dawn. 380 × 280}
```

In HTML output, raw LaTeX blocks are silently dropped. Provide a parallel
`{=html}` raw block, or use a real image file, when HTML also needs a visual.

:::

Captioned images — which produce figure floats — must sit outside the `twocol`
block so they can span both columns:

![A full-width captioned image placed outside the two-column block. It spans the full page width because it lives outside the `twocol` div.](media/placeholder-wide.png)
