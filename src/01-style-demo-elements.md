# Designer's Reference — Layout Elements

This chapter demonstrates every typographic and layout element available in this rulebook
template. Each element is shown in a single-column page layout. Chapter 2 shows the same
elements adapted to two-column mode.

Elements covered here: **heading hierarchy**, **body text styles**, **fluff text**,
**aside boxes** (fluff and rule variants), **lists**, **standard tables**, **roll tables**,
**images**, **stat blocks**, and **decorative breaks**.

::: decorbreak

:::

## Heading Hierarchy

The heading levels use the book hierarchy. An H1 (`#`) becomes a chapter title, styled with
a gold rule above and below the chapter number. The headings below (H2 through H4) appear
within chapter body content.

### H3 — Subsection Heading

Subsection headings organise rules within a section. They share the serif typeface at a
reduced size, with the section number shown in gold. Subsection headings do not carry a
rule beneath them — their weight alone creates the visual break.

#### H4 — Paragraph Heading

The paragraph heading is the smallest named level. It renders in normal body size, **bold
italic**, and is used for individual rules, named abilities, and specific mechanics. It sits
flush with the text column and carries no rule.

::: decorbreak

:::

## Body Text and Inline Styles

Standard paragraph text is set in the main serif face at 10 pt in print (16 px on screen)
with generous line spacing designed to remain readable at arm's length across a game table.

**Bold text** marks mechanical keywords, unit names, and rule terms — any word a player
needs to look up or apply at the table. Use it consistently so players know when a term
has a specific defined meaning in the rules.

*Italic text* marks in-universe titles, the names of fictional works, foreign phrases, and
general emphasis. All text within fluff aside boxes is automatically italicised.

***Bold italic text*** is reserved for critical warnings, unique proper nouns that are also
mechanical keywords, or any term where both emphases genuinely apply at once.

Inline `monospace text` is available for numeric notation, dice codes, or any context
that calls for a typewriter register.

::: decorbreak

:::

## Fluff Text — Inline Vignette

The `flufftext` environment creates an inline quote block for in-universe epigraphs,
vignettes, and brief scene-setters. The text is rendered italic, indented on both sides,
and framed above and below with a thin gold rule.

::: flufftext

*"Three days after the Compact's ratification, General Marek surveyed the ruins of
Ashfall Keep and issued a single order: rebuild it, but put the gates on the other side."*

— *The Compact Chronicles*, Vol. I, Chapter 4

:::

Use `flufftext` for short passages of one to four lines. Longer atmospheric content — a
faction history, a location description, a piece of in-universe fiction — belongs in a
fluff aside box (shown in the next section).

::: decorbreak

:::

## Aside Boxes

Two aside box styles are provided. The **fluff aside** is for atmospheric, in-universe
content set in italics against a warm cream background. The **rule callout** is for
mechanical notes, errata, and designer commentary, marked with a red left-accent bar.

### Fluff Aside

The `fluffbox` environment provides a cream-tinted, gold-bordered box. The first bold
line conventionally serves as a title and renders non-italic in the HTML output.

::: fluffbox

**The Ashfall Compact**

The agreement that gave the game its name was signed in the ruins of a keep, on a door
that had been blown off its hinges and laid flat across two barrels. Neither side was
happy with the terms. Both sides agreed that was probably the right result.

The original document is displayed in the Hall of Accord in the capital. The barrel is in
a museum. The door was turned into a table, which is still in daily use.

:::

### Rule Callout

The `callout` environment carries a three-point red left bar on a white background. It is
used for rules clarifications, designer notes, errata notices, and optional rule variants.

::: callout

**Designer's Note:** The two-round activation delay for reinforcements was added after
playtesting revealed that immediate arrivals made attacker-side scenarios trivially
winnable. The delay creates a window of tension that playtesters consistently rated as
the most memorable moment in each session.

:::

::: decorbreak

:::

## Lists

### Unordered List

Use unordered lists for sets of items where order does not matter — equipment options,
terrain categories, faction traits:

- Open ground — no movement penalty, no cover
- Difficult ground — movement costs double (forest, rubble, shallow water)
- Impassable terrain — cannot enter (sheer cliff, deep water, solid wall)
- Elevated position — grants +1 to all ranged-attack rolls made from the position
- Water feature — impassable unless bridged; difficult ground if wading

### Ordered List

Use ordered lists wherever sequence matters — turn structure, activation steps, setup
procedures:

1. Place terrain according to the scenario map or random terrain roll.
2. Determine deployment zones and roll for first-activation priority.
3. The player who wins the roll deploys their entire force first.
4. The opposing player deploys their entire force second.
5. Begin Round 1 with the priority player activating first.

### Nested List

Equipment categories and their permitted users:

- Infantry Weapons
    - Melee weapons (all infantry)
    - Ranged weapons
        - Bows (light infantry, scouts)
        - Crossbows (heavy infantry, elite guard)
        - Handguns (specialist units only)
- Mounted Weapons
    - Lance (cavalry only; requires a charge move)
    - Pistol (cavalry only; counts as a short-range weapon)

::: decorbreak

:::

## Standard Tables

Standard tables use booktabs-style horizontal rules. Column headers are dark-background
with white small-caps text. Alternate rows carry a light grey tint.

| Weapon         | Range | Str | AP | Special          |
|----------------|------:|----:|---:|------------------|
| Shortsword     | —     |   3 |  0 | Parry            |
| Spear          | —     |   3 |  0 | Reach, Formation |
| Paired Blades  | —     |   3 |  0 | Re-roll 1 miss   |
| Crossbow       | 24"   |   4 |  1 | Slow Reload      |
| Longbow        | 30"   |   3 |  0 | Volley Fire      |
| Handgun        | 12"   |   5 |  2 | Unreliable       |
| Cannon         | 36"   |   7 |  4 | Crew-Served      |

*AP = Armour Piercing; — = melee only*

::: decorbreak

:::

## Roll Tables

Roll tables are wrapped in the `rolltable` environment, giving them a warm-tinted
background and a gold border to distinguish them from standard reference tables. The die
result column uses centred layout.

### Single d6 Table

::: rolltable

| d6 | Random Event |
|:--:|--------------|
| 1  | **Ammunition Shortage** — all ranged units suffer −1 Strength this round. |
| 2  | **Sudden Fog** — line of sight is limited to 12" until end of round. |
| 3  | **Broken Ground** — all movement costs +1" this round. |
| 4  | **Rally Point** — one friendly unit within 6" of terrain may remove one Shaken token. |
| 5  | **Fortune Favours** — re-roll one failed saving throw this round (once per side). |
| 6  | **Inspired Advance** — one friendly unit moves an additional 3" before its activation. |

:::

### 2d6 Table

::: rolltable

| 2d6  | Reinforcement Timing |
|:----:|----------------------|
| 2    | No reinforcements arrive this game. |
| 3–5  | Reinforcements arrive at the end of Round 4. |
| 6–8  | Reinforcements arrive at the end of Round 3. |
| 9–11 | Reinforcements arrive at the end of Round 2. |
| 12   | Reinforcements arrive at the start of Round 2, fully activated. |

:::

::: decorbreak

:::

## Images

Standard images are included with the Markdown image syntax. A captioned image appears
as a figure with caption text below. Images scale automatically to fit the column width.

![A standard portrait image slot (400 × 300). Caption text describes the artwork and provides context for players who cannot see it clearly across the table.](media/placeholder.png)

A wide image spans the full text width and suits maps, panoramic illustrations, and
scenario-overview diagrams:

![A full-width image slot (760 × 200). This format suits maps, banners, and landscape-format battle artwork.](media/placeholder-wide.png)

For images placed within two-column sections, omit the caption (leave the alt-text empty
or use no caption) to avoid placing the image inside a float environment, which is
incompatible with the two-column layout engine. See Chapter 2 for a worked example.

::: decorbreak

:::

## Stat Blocks

The `statblock` environment provides a compact grey box for unit profiles. It supports
nested tables for stat lines and works in both single and two-column layout.

::: statblock

### Line Infantry

*Steadfast soldiers of the Compact, experienced in volley fire and disciplined advance.
Their strength lies in the formation, not the individual.*

| M  | WS | BS | S | T | W | A | Ld |
|:--:|:--:|:--:|:-:|:-:|:-:|:-:|:--:|
| 5" | 3+ | 4+ | 3 | 3 | 1 | 1 | 7  |

**Equipment:** Spear, Light Shield, Short Bow

**Special Rules:** Steady Aim, Formed Unit

:::

::: statblock

### Ashfall Rangers

*Elite scouts who know the terrain like the backs of their hands — and who have reason
to prefer it to the alternative.*

| M  | WS | BS | S | T | W | A | Ld |
|:--:|:--:|:--:|:-:|:-:|:-:|:-:|:--:|
| 6" | 4+ | 3+ | 3 | 3 | 1 | 2 | 8  |

**Equipment:** Longbow, Hunting Knife

**Special Rules:** Skirmish, Terrain Expert, Swift Move

:::

::: decorbreak

:::

## Page Decorations

Page decorations are part of the page template and appear automatically on every page.
They are configured in the LaTeX template (`templates/rulebook.latex`) and the CSS
(`templates/rulebook.css`), not in the Markdown source.

**Running header (PDF):** The game title appears at the top-left; the current chapter
name appears at the top-right. These are separated from the body text by a continuous
gold rule. The chapter-opening page uses the `plain` style — the header is suppressed
and only the footer is shown.

**Footer (PDF):** A centred page number is flanked left and right by short gold rules,
creating a balanced decoration at the base of every page. Both the standard and
chapter-opening page styles share this footer.

**Chapter title (PDF):** Each chapter title is framed by two gold rules — a thin rule
above the chapter label and a thicker rule beneath the title. This framing makes chapter
breaks visually prominent in printed and on-screen PDF views.

**Decorative break:** The `decorbreak` environment (shown throughout this chapter as
a centred ornamental rule in the PDF, and "—  ✦  —" in HTML) provides a typographic
pause. Use it between major subsections or anywhere a topic change would aid readability
without warranting a new heading level. The ornament is rendered by the template
automatically — the div body is empty:

```markdown
::: decorbreak

:::
```
