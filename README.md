# Iron Compact — Rulebook Pipeline

A document pipeline that converts Markdown source files into PDF, HTML, and plain text using
Pandoc and XeLaTeX. Builds run locally via `make` and automatically via GitHub Actions on
tagged releases.

## Prerequisites

### macOS (MacTeX)

```bash
brew install pandoc
brew install --cask mactex
```

After installing MacTeX, add it to your PATH:

```bash
export PATH="/Library/TeX/texbin:$PATH"
```

### Linux (TeXLive)

```bash
sudo apt-get install pandoc texlive-xetex texlive-fonts-recommended \
  texlive-fonts-extra texlive-latex-extra
```

### Verify

```bash
pandoc --version
xelatex --version
make --version
```

## Local Build

```bash
# Build all three formats
make all

# Build individually
make pdf
make html
make txt

# Remove the build/ directory
make clean
```

Output files are written to `build/`:

| File | Description |
|------|-------------|
| `build/rulebook.pdf` | Print-ready A4 PDF |
| `build/rulebook.html` | Self-contained single-file HTML |
| `build/rulebook.txt` | Plain text |

## Project Structure

```
├── src/                  # Chapter source files (Markdown)
├── templates/
│   ├── rulebook.latex    # XeLaTeX Pandoc template
│   ├── rulebook.html     # HTML5 Pandoc template
│   └── rulebook.css      # Stylesheet (inlined in HTML output)
├── metadata.yaml         # Pandoc metadata and document settings
├── Makefile
└── .github/workflows/
    └── release.yml       # GitHub Actions release workflow
```

## Adding a New Chapter

1. Create a new file in `src/`, e.g. `src/10-campaigns.md`.
2. Name it so it sorts into the correct position (files are concatenated in alphabetical order).
3. Begin the file with a level-1 heading: `# Campaign Rules`.
4. Run `make all` to verify the build.

The Makefile globs `src/*.md` and sorts the results, so the numeric prefix controls chapter
order automatically.

## Using stat blocks and callouts

In Markdown source, wrap content in **fenced divs** using Pandoc syntax:

```markdown
::: statblock

### Unit Name

| MOV | FGT | SHT | DEF | WND | MOR |
|-----|-----|-----|-----|-----|-----|
|  14 |  3  |  2  |  3  |  2  |  3  |

:::
```

```markdown
::: callout

**Designer's Note** — Explanation of a design decision or clarification.

:::
```

Both environments render as styled boxes in the PDF and HTML output.

## Cutting a Release

1. Ensure all changes are committed and pushed.
2. Create and push a version tag:

   ```bash
   git tag v1.1.0
   git push origin v1.1.0
   ```

3. GitHub Actions will build all three formats and attach them to a new release automatically.

## Changing Brand Colours

### PDF (LaTeX)

Edit `templates/rulebook.latex` and locate the colour definitions:

```latex
\definecolor{ruleRed}{HTML}{8B1A1A}
\definecolor{ruleGold}{HTML}{B8860B}
\definecolor{ruleDark}{HTML}{1C1C2E}
```

Replace the hex values with your desired colours and rebuild.

### HTML / Web

Edit `templates/rulebook.css` and locate the CSS custom properties near the top:

```css
:root {
  --rule-red:    #8B1A1A;
  --rule-gold:   #B8860B;
  --rule-dark:   #1C1C2E;
}
```

All colours throughout the stylesheet inherit from these variables, so a single edit
updates every element.
