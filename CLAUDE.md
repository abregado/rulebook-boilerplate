Project Brief: Miniature Combat Game Rulebook Pipeline
Overview
Set up a document pipeline that converts Markdown source files into three output formats — PDF, HTML, and plain text — using Pandoc and XeLaTeX. The pipeline must run locally via a Makefile and automatically via GitHub Actions on tagged releases. No subscriptions or external services.

Repository Structure to Create
rulebook/
├── .github/
│   └── workflows/
│       └── release.yml
├── src/
│   ├── 00-preamble.md
│   ├── 01-introduction.md
│   ├── 02-core-rules.md
│   ├── 03-units-and-profiles.md
│   ├── 04-turn-sequence.md
│   ├── 05-terrain-and-movement.md
│   ├── 06-combat.md
│   ├── 07-special-rules.md
│   ├── 08-scenarios.md
│   └── 09-appendix.md
├── templates/
│   ├── rulebook.latex
│   ├── rulebook.html
│   └── rulebook.css
├── metadata.yaml
├── Makefile
└── README.md

Task List
1. metadata.yaml
   Create the Pandoc metadata file. Include: title, subtitle, author, version, date, language (en-GB), TOC enabled to depth 3, numbered sections, A4 paper, margins (top 25mm, bottom 30mm, left/right 20mm), font size 10pt. Fonts should use TeX Gyre Pagella (serif body), TeX Gyre Heros (sans headings), TeX Gyre Cursor (mono). These ship with texlive-fonts-extra and require no external downloads.
2. templates/rulebook.latex
   Create a full working Pandoc-compatible LaTeX template. Requirements:

Use geometry for page size and margins pulled from metadata
Use fontspec for XeLaTeX font loading
Use titlesec to style chapter, section, and subsection headings — clean serif styling, a decorative horizontal rule beneath chapter titles
Use fancyhdr for headers (game title left, chapter name right) and footers (page number centred)
Use tcolorbox to define two reusable custom environments:

statblock — for unit stat blocks; light grey background, thin border, compact font
callout — for special rules and designer notes; left accent bar, slightly indented


Use booktabs for table styling
Use xcolor with a small named palette: ruleRed, ruleGold, ruleDark — placeholder hex values the author can change
Must be a valid Pandoc template (includes $body$, $if(toc)$, $title$ variables etc.)
Must compile without errors against an empty body

3. templates/rulebook.html and templates/rulebook.css
   Create a Pandoc HTML template and accompanying stylesheet. Requirements:

Self-contained output (Pandoc --self-contained flag will inline the CSS)
Responsive single-column layout, max-width 780px, centred
TOC styled as a fixed sidebar on wide viewports, inline block on narrow
Heading styles consistent in feel with the LaTeX template (serif body font via Google Fonts — TeX Gyre Pagella is available as "TeX Gyre Pagella" via CSS @import from fontsource or fall back to Georgia)
statblock divs styled as grey-background bordered boxes
callout divs styled with a left coloured border
Print stylesheet included (@media print) that hides the sidebar TOC and reflows to full width
Valid Pandoc HTML5 template with all required Pandoc variables

4. Makefile
   Create a Makefile that mirrors the CI pipeline for local development. Targets: all, pdf, html, txt, clean. Source files are globbed from src/*.md and sorted, then concatenated into build/rulebook-combined.md before each build. The build/ directory should be created automatically. Each format target should depend on the combined source file so incremental builds work correctly.
5. .github/workflows/release.yml
   Create the GitHub Actions workflow. Requirements:

Trigger only on tags matching v*
Runner: ubuntu-latest
Install: pandoc, texlive-xetex, texlive-fonts-recommended, texlive-fonts-extra, texlive-latex-extra via apt
Build steps in order: concatenate sources, build PDF, build HTML, build TXT
Use softprops/action-gh-release@v2 to create the release and attach all three files
Release body should include a simple format description table in Markdown
Use GITHUB_TOKEN from secrets — no additional secrets needed

6. src/ — Sample chapter content
   Populate each src/*.md file with placeholder content sufficient to test the full pipeline. Each file needs enough content to verify that the relevant features render correctly:

00-preamble.md — title page content, credits block, version number
01-introduction.md — normal prose paragraphs, a bulleted list
02-core-rules.md — numbered list, a simple Markdown table using booktabs style
03-units-and-profiles.md — at least two statblock fenced divs with a stats table inside each
04-turn-sequence.md — a numbered sequence with nested sub-steps
06-combat.md — a callout fenced div demonstrating the special rule environment
Remaining files — brief placeholder prose, one paragraph each

7. README.md
   Write a clear README covering: prerequisites (pandoc, texlive, make), local build instructions, how to add a new chapter, how to cut a release (git tag + push), and how to change brand colours.

Constraints

No npm, no Python dependencies, no Ruby gems, no subscriptions
All fonts must be available within standard texlive-fonts-extra — no font downloads at build time
The HTML output must be a single self-contained file (no external asset references)
The Makefile must work on macOS (with MacTeX installed) and Linux without modification
LaTeX template must compile cleanly with XeLaTeX — test this, do not leave it unverified
The statblock and callout environments must be usable in Markdown source via Pandoc fenced divs (::: statblock ... :::) and must pass through the LaTeX and HTML templates correctly


Definition of Done

make all runs without errors and produces build/rulebook.pdf, build/rulebook.html, build/rulebook.txt
The PDF renders with styled headings, a working TOC with page numbers, at least one visible stat block and one callout box
The HTML is a single file that opens in a browser with a working TOC
The TXT is readable plain text with structure intact
Pushing a v* tag to GitHub triggers the workflow and attaches all three files to a release


Notes for the Agent

Verify the LaTeX template compiles before moving on to other tasks — a broken template will silently fail or produce cryptic errors later
The Pandoc fenced div passthrough to LaTeX requires --from markdown+fenced_divs in the Pandoc call — ensure this flag is present in both the Makefile and the workflow
Pandoc's --self-contained flag is deprecated in newer versions in favour of --embed-resources --standalone — check the installed Pandoc version and use the correct flag
If XeLaTeX compilation fails on the CI runner due to font issues, the fallback is to replace TeX Gyre Pagella with Latin Modern Roman which is guaranteed present in any TeXLive install