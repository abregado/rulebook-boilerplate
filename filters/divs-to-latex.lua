-- filters/divs-to-latex.lua
--
-- Two responsibilities for LaTeX/PDF output:
--
-- 1. Fenced div → LaTeX environment
--    Most divs become \begin{class}...\end{class}.
--    fullwidth and colbreak are emitted as raw commands because they must
--    exit/re-enter the multicols group and cannot live inside a LaTeX
--    environment group without causing a group-nesting error.
--
-- 2. Table → tabular
--    Pandoc generates \begin{longtable} for all tables; longtable is
--    forbidden inside multicols (the twocol environment uses multicols).
--    This filter replaces ALL tables with booktabs-styled \begin{tabular}
--    so they work in both single-column and two-column contexts.
--    Trade-off: tables no longer break across pages, which is acceptable
--    for rulebook-style content where tables are always short.

-- ── helpers ──────────────────────────────────────────────────────────────────

local function align_char(align)
  if     align == pandoc.AlignRight  then return 'r'
  elseif align == pandoc.AlignCenter then return 'c'
  else                                    return 'l'
  end
end

-- Render a list of Pandoc blocks to a LaTeX string (single line, trimmed).
local function blocks_to_latex(blocks)
  local doc = pandoc.Pandoc(blocks)
  local s = pandoc.write(doc, 'latex')
  -- Collapse newlines / leading-trailing whitespace that pandoc.write adds
  s = s:gsub('\n', ' '):gsub('%s+', ' '):match('^%s*(.-)%s*$')
  return s
end

-- Render one table row to a LaTeX row string ending with \\.
local function row_to_latex(row)
  local cells = {}
  for _, cell in ipairs(row.cells) do
    cells[#cells + 1] = blocks_to_latex(cell.contents)
  end
  return table.concat(cells, ' & ') .. ' \\\\'
end

-- ── Table filter ─────────────────────────────────────────────────────────────

function Table(tbl)
  if not FORMAT:match('latex') then return nil end

  -- Build column-spec string, e.g. @{}lrrcl@{}
  local spec = '@{}'
  for _, cs in ipairs(tbl.colspecs) do
    spec = spec .. align_char(cs[1])
  end
  spec = spec .. '@{}'

  local lines = {}
  lines[#lines + 1] = '\\begin{tabular}{' .. spec .. '}'
  lines[#lines + 1] = '\\toprule'

  -- Header
  if tbl.head and tbl.head.rows and #tbl.head.rows > 0 then
    for _, row in ipairs(tbl.head.rows) do
      lines[#lines + 1] = row_to_latex(row)
    end
    lines[#lines + 1] = '\\midrule'
  end

  -- Body
  for _, body in ipairs(tbl.bodies) do
    for _, row in ipairs(body.body) do
      lines[#lines + 1] = row_to_latex(row)
    end
  end

  lines[#lines + 1] = '\\bottomrule'
  lines[#lines + 1] = '\\end{tabular}'

  -- Wrap in a centering group so it sits centred on the page/column
  local latex = '{\n\\centering\n' .. table.concat(lines, '\n') .. '\n}'
  return pandoc.RawBlock('latex', latex)
end

-- ── Div filter ────────────────────────────────────────────────────────────────

local function wrap_environment(class, content)
  local blocks = pandoc.Blocks({})
  blocks:insert(pandoc.RawBlock('latex', '\\begin{' .. class .. '}'))
  for _, block in ipairs(content) do
    blocks:insert(block)
  end
  blocks:insert(pandoc.RawBlock('latex', '\\end{' .. class .. '}'))
  return blocks
end

-- Divs that must NOT be wrapped as LaTeX environments
local raw_handlers = {
  fullwidth = function(content)
    local blocks = pandoc.Blocks({})
    blocks:insert(pandoc.RawBlock('latex', '\\end{multicols}'))
    for _, block in ipairs(content) do
      blocks:insert(block)
    end
    blocks:insert(pandoc.RawBlock('latex', '\\begin{multicols}{2}'))
    return blocks
  end,

  colbreak = function(_)
    return pandoc.Blocks({ pandoc.RawBlock('latex', '\\par\\columnbreak\\par') })
  end,
}

function Div(div)
  if not FORMAT:match('latex') then return nil end

  local class = div.classes[1]
  if not class then return nil end

  if raw_handlers[class] then
    return raw_handlers[class](div.content)
  end

  return wrap_environment(class, div.content)
end
