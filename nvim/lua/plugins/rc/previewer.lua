---@diagnostic disable: undefined-global
local utils = require('utils')
local fonts = require('const.font')

local g = vim.g
local fn = vim.fn
local opt = vim.opt
local api = vim.api
local keymap = vim.keymap

local revealjs_path = "~/bin/reveal.js"

--if not file_exists(revealjs_path) then
--  os.execute("mkdir " .. dirname)
--end

return {
  {
    "delphinus/md-render.nvim",
    version = "*",
    ft = { "md", "markdown" },
    cmd = { "MdRender", "MdRenderTab" },
    dependencies = {
      { "nvim-tree/nvim-web-devicons", version = "*" }, -- optional: file type icons in code blocks
      { "delphinus/budoux.lua", version = "*" }, -- optional: CJK phrase-level line breaking
    },
    -- `:MdRender` or `:MdRenderTab`
    config = function()
      vim.api.nvim_create_user_command("Mdr",   "MdRender",     { desc = "alias: MdRender" })
      vim.api.nvim_create_user_command("Mdrt",  "MdRenderTab",  { desc = "alias: MdRenderTab" })
      vim.api.nvim_create_user_command("Mdt",   "MdRenderTab",  { desc = "alias: MdRenderTab" })
    end
  },
  {
    "vinnymeller/swagger-preview.nvim",
    cmd = {
      "SwaggerPreview",
      "SwaggerPreviewStop",
      "SwaggerPreviewToggle",
      "Sp",
      "Sps",
      "Ss",
      "Spt",
    },
    build = "npm install -g swagger-ui-watcher",
    ft = { 'yaml', 'yml', },
    opts = {
      port = 6060,
      host = "localhost",
    },
    config = function(_, opts)
      require("swagger-preview").setup(opts)

      vim.api.nvim_create_user_command("Sp",  "SwaggerPreview",       { desc = "alias: SwaggerPreview" })
      vim.api.nvim_create_user_command("Ss",  "SwaggerPreviewStop",   { desc = "alias: SwaggerPreviewStop" })
      vim.api.nvim_create_user_command("Sps", "SwaggerPreviewStop",   { desc = "alias: SwaggerPreviewStop" })
      vim.api.nvim_create_user_command("Spt", "SwaggerPreviewToggle", { desc = "alias: SwaggerPreviewToggle" })
    end,
  },
  {
    "skanehira/denops-silicon.vim",
    dependencies = {
      "vim-denops/denops.vim",
      'yuki-yano/denops-lazy.nvim'
    },
    lazy = true,
    cmd = { "Silicon" },
    config = function()
      require('denops-lazy').load('denops-silicon.vim')
      vim.g.silicon_options = {
        font = fonts.IntelOneMono,
        no_line_number = false,
        no_round_corner = false,
        no_window_controls = false,
        theme = 'OneHalfDark',
      }
    end,
  },
--  {
--    lazy = true,
--    "blindFS/vim-reveal",
--    cmd = { "Reveal" },
--    build = "git clone https://github.com/hakimel/reveal.js.git " .. revealjs_path .. " && cd " .. revealjs_path .. " && npm install",
--    config = function()
--      g.reveal_root_path = revealjs_path
--      g.reveal_config = {
--        filename = 'reveal',
--        -- key1 = 'value1',
--        -- key2 = 'value2',
--      }
--    end,
--    ft = { 'markdown', 'md' },
--  },
}

