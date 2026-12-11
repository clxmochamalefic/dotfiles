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
    lazy = true,
    'iamcco/markdown-preview.nvim',
    dependencies = {
      "zhaozg/vim-diagram",
      "aklt/plantuml-syntax",
    },
    cmd = {
      "MarkdownPreview",
      "MarkdownPreviewStop",
      "MarkdownPreviewToggle",
      "Mdpt",
    },
    build = "cd app && yarn install",
    config = function()
      g.mkdp_filetypes = { "markdown" }
      vim.api.nvim_create_user_command("Mdp", "MarkdownPreview",        { desc = "alias: MarkdownPreview" })
      vim.api.nvim_create_user_command("Mdps", "MarkdownPreviewStop",   { desc = "alias: MarkdownPreviewStop" })
      vim.api.nvim_create_user_command("Mdpt", "MarkdownPreviewToggle", { desc = "alias: MarkdownPreviewToggle" })
    end,
    ft = { 'markdown', 'pandoc.markdown', 'rmd', 'md' },
  },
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
  },
--  {
--    lazy = true,
--    'shuntaka9576/preview-swagger.nvim',
--    cmd = { "SwaggerPreview" },
--    build = 'yarn install',
--    ft = { 'yaml', 'yml', },
--    config = function()
--      -- set to node path
--      g.pswag_node_path = g.node_host_prog
--
--      -- set to lunch port
--      g.pswag_lunch_port='6060'
--
--      -- set to lunch address
--      g.pswag_lunch_ip='localhost'
--    end,
--  },
  {
    "vinnymeller/swagger-preview.nvim",
    cmd = {
      "SwaggerPreview",
      "SwaggerPreviewStop",
      "SwaggerPreviewToggle",
    },
    build = "npm install -g swagger-ui-watcher",
    ft = { 'yaml', 'yml', },
    config = function()
      require("swagger-preview").setup({
        -- The port to run the preview server on
        port = 6060,
        -- The host to run the preview server on
        host = "localhost",
      })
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
--    "vinnymeller/swagger-preview.nvim",
--    build = "npm install -g swagger-ui-watcher",
--    config = function()
--      require("swagger-preview").setup({
--        port = 6060,
--        host = "localhost",
--      })
--    end,
--    ft = { 'yaml', 'yml' },
--  },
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
--  {
--    lazy = true,
--    'shuntaka9576/preview-swagger.nvim',
--    cmd = "SwaggerPreview",
--    run = "yarn install",
--    build = "yarn install",
--    config = function()
--      g.pswag_node_path = g.node_host_prog
--      g.pswag_lunch_port = 6060
--    end,
--    ft = { 'yaml', 'yml' },
--  },
--  {
----    lazy = true,
--    'xavierchow/vim-swagger-preview',
--    cmd = { "GenerateDiagram" },
--    build = "yarn install",
--    --init = function()
--    --  g.node_path = vim.cmd([[!gcm node | Select-Object Source]]),
--
--    --  g.pswag_node_path = g.node_path,
--    --  g.pswag_lunch_port = 6060
--    --end,
--    config = function()
--      --g.node_path = vim.cmd([[!gcm node | Select-Object Source]]),
--
--      g.pswag_node_path = g.node_host_prog
--      g.pswag_lunch_port = 6060
--    end,
--    --opts = {
--    --  pswag_node_path = g.node_path,
--    --  pswag_lunch_port = 6060
--    --},
--    ft = { 'yaml', 'yml' },
--  },
}

