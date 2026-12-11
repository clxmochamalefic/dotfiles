-- ---------------------------------------------------------------------------
--  TREESITTER PREFERENCES
-- ---------------------------------------------------------------------------

local setup = function()
  vim.o.foldexpr = "v:lua.vim.treesitter.foldexpr()"
  vim.o.foldlevel = 99
  vim.o.foldmethod = "expr"
  vim.o.foldtext = "" -- 任意; 既定の折り畳み表示が嫌いな人用
end

local keymap = function()
  vim.keymap.set("n", "H", "<cmd>foldclose<cr>", { noremap = true, silent = true })
  vim.keymap.set("n", "L", "<cmd>foldopen<cr>",  { noremap = true, silent = true })
end

local M = {
  setup = setup,
  keymap = keymap,
}

return M
