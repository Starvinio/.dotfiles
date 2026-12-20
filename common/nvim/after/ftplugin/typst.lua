vim.wo.wrap = true
vim.wo.linebreak = true
vim.wo.breakindent = true
vim.opt_local.makeprg =
  "typst compile --diagnostic-format short % " ..
  vim.fn.expand("~/Documents/render/") .. "%:t:r.pdf"
