-- Enable signs and virtual_text if desired
vim.diagnostic.config({
  virtual_text = false,
  signs = true,
  underline = true,
  update_in_insert = false,
  float = {
      border = "rounded",
      anchor = "NW",
      source = "always" 
  },
})

-- Show diagnostics in a hover float on CursorHold
-- vim.o.updatetime = 250
-- vim.cmd([[autocmd CursorHold,CursorHoldI * lua vim.diagnostic.open_float(nil, { focus = false })]])
