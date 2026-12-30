vim.opt_local.foldmethod = "expr"
vim.opt_local.foldexpr = "v:lua.MarkdownHeadingFold()"
vim.opt_local.foldlevel = 2

function _G.MarkdownHeadingFold()
  local line = vim.fn.getline(vim.v.lnum)
  -- Ignore headings inside fenced code blocks
  local syn = vim.fn.synIDattr(vim.fn.synID(vim.v.lnum, 1, 1), "name")
  if syn:match("Code") or syn:match("Highlight") then
    return "="
  end
  local hashes = line:match("^(#+)%s")
  if hashes then
    return ">" .. (#hashes - 1)
  end
  return "="
end
