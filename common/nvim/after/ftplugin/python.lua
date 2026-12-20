-- Example Copied from the neovim documentation --
vim.opt_local.makeprg = "python3 %"

vim.opt_local.errorformat = table.concat({
  -- Syntax errors
  '%A\\ \\ File\\ "%f"\\,\\ line\\ %l',
  "%C%p^",
  "%Z%m",

  -- Runtime tracebacks
  '%A\\ \\ File\\ "%f"\\,\\ line\\ %l%.%#',
  "%C\\ %.%#",
  "%Z%m",
}, ",")
