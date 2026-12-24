-- ---------------------------------------------------------------------------
-- TELESCOPE PLUGINS (fuzzy finder / fzf)
-- ---------------------------------------------------------------------------

local debug = require("utils.debug")
local tu = require("plugins.rc.ui.fzf._util")
local default_opts = require("plugins.rc.ui.fzf.opts")

local builtin = nil

--
-- Telescope: builtin lsp doc symbols
--
local function get_symlist()
  if (builtin == nil) then
    builtin = require("telescope.builtin")
  end
  builtin.lsp_document_symbols()
end
local paste_reg_to_prompt = function()
  local text = vim.fn.getreg('+')
  vim.api.nvim_paste(text, false, -1)
end
local paste_search_to_prompt = function()
  local text = vim.fn.getreg('/')
  local len = string.len(text)

  if text:startswith("\\<") then
    text = string.sub(text, 3, len-2)
    len = len - 2
  end
  if text:endswith("\\>") then
    text = string.sub(text, 1, len-2)
    len = len - 2
  end

  vim.api.nvim_paste(text, false, -1)
end

local function get_mappings(actions)
  if actions == nil then
    return {}
  end
  vim.fn.getreg("/")

  return {
    i = {
      --["<esc>"] = actions.close,
      ["<C-v>"] = paste_reg_to_prompt,
      ["<C-b>"] = paste_search_to_prompt,
    },
    n = {
      -- page scroll
      ["<C-f>"] = actions.results_scrolling_down,
      ["<C-b>"] = actions.results_scrolling_up,

      ["p"] = paste_reg_to_prompt,
      ["P"] = paste_search_to_prompt,

      -- vertical split show
      ["["] = actions.select_vertical,
      ["v"] = actions.select_vertical,
      -- horizontal split show
      ["]"] = actions.select_horizontal,
      ["s"] = actions.select_horizontal,

      ["<Tab>"] = actions.select_tab,
      ["t"] = actions.select_tab,

      ["<CR>"] = actions.select_default,
    },
  }
end

--telescope.nvim: config start94516.5604644 [+0] (+0)
--telescope.nvim: done `nvim_create_autocmd`94516.5605167 [+0] (+5.2300005336292e-05)
--telescope.nvim: done `get_mappings()`94516.5605354 [+0] (+7.1000002208166e-05)
--telescope.nvim: done `get_themes()`94516.5605562 [+0] (+9.180000051856e-05)
--telescope.nvim: done `setup()`94516.5616961 [+0] (+0.0012317000073381)


local function get_themes(themes)
  if themes == nil then
    return {}
  end
  return {
    themes.get_dropdown({
      -- even more opts
    }),
    layout_config = {
      width = 0.4,
      height = 16,
    },

    -- pseudo code / specification for writing custom displays, like the one
    -- for "codeactions"
    -- specific_opts = {
    --   [kind] = {
    --     make_indexed = function(items) -> indexed_items, width,
    --     make_displayer = function(widths) -> displayer
    --     make_display = function(displayer) -> function(e)
    --     make_ordinal = function(e) -> string
    --   },
    --   -- for example to disable the custom builtin "codeactions" display
    --      do the following
    --   codeactions = false,
    -- }
  }
end

return {
  {
    lazy = true,
    "nvim-telescope/telescope.nvim",
    --tag = "*",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-telescope/telescope-fzf-native.nvim",
      --"nvim-telescope/telescope-frecency.nvim",
      "nvim-telescope/telescope-live-grep-args.nvim",
      "pbogut/fzf-mru.vim",
      "nvim-telescope/telescope-ui-select.nvim",

      "xiyaowong/telescope-emoji.nvim",

      "delphinus/telescope-memo.nvim",

      -- NOTE: Lua のリストは 1 始まりなので [0] だと nil になり依存に入らない
      require("plugins.rc.ui.notify")[1],
    },
    cmd = {
      "Telescope",
      "Telescope buffers",

      "Telescope oldfiles",
      "Telescope find_files",

      "Telescope live_grep",

      "Telescope git_status",
      "Telescope git_commits",

      "Telescope resume",

      "Telescope notify",
    },
    keys = {
      -- buffer
      { "zz",         tu.CallBuiltinBuffer,    { mode = "n", desc = "Telescope: buffers" } },
      -- find file
      { "<leader>f",  tu.CallBuiltinFindFiles, { mode = "n", desc = "Telescope: Find files (from current buffer path)" } },
      -- find file from project root
      { "<leader>F",  tu.CallBuiltinFindFilesFromProjectRoot, { mode = "n", desc = "Telescope: Find files (from project root)" } },
      -- find help
      { "<F1>",       tu.CallBuiltinHelpTags,  { mode = "n", desc = "Telescope: help tags" } },

      -- freecency in project root
      --{
      --  "<leader>b",
      --  tu.CallFrecencyCurrentDir,
      --  { mode = "n", desc = "Telescope: frecency workspace={project_root}" },
      --},
      -- live grep
      { "<leader>g", tu.CallBuiltinLiveGrep,  { mode = "n", desc = "Telescope: live grep" } },

      -- symbol list
      { "<leader>s", get_symlist,             { mode = "n", desc = "Telescope: builtin lsp doc symbols" } },
      { "<leader>r", tu.CallBuiltinResume,    { mode = "n", desc = "Telescope: resume" } },

      { "<leader>n", "<cmd>Telescope notify<cr>",  { mode = "n", desc = "Telescope: notify" } },
    },
    opts = default_opts,
    init = function()
      -- vim.api.nvim_create_autocmd("FileType", {
      --   pattern = "TelescopeResults",
      --   callback = function(ctx)
      --     vim.api.nvim_buf_call(ctx.buf, function()
      --       vim.fn.matchadd("TelescopeParent", "\t\t.*$")
      --       vim.api.nvim_set_hl(0, "TelescopeParent", { link = "Comment" })
      --     end)
      --   end,
      -- })
    end,
    config = function(_, opts)
      debug.show_now_ms("telescope.nvim: config start")
      vim.api.nvim_create_autocmd("FileType", {
        pattern = "TelescopeResults",
        callback = function(ctx)
          vim.api.nvim_buf_call(ctx.buf, function()
            vim.fn.matchadd("TelescopeParent", "\t\t.*$")
            vim.api.nvim_set_hl(0, "TelescopeParent", { link = "Comment" })
          end)
        end,
      })
      debug.show_now_ms("telescope.nvim: done `nvim_create_autocmd`")

      local act = require("telescope.actions")
      local map = get_mappings(act)
      opts.defaults.mappings = map
      debug.show_now_ms("telescope.nvim: done `get_mappings()`")

      local thm = require("telescope.themes")
      opts.defaults["ui-select"] = get_themes(thm)
      debug.show_now_ms("telescope.nvim: done `get_themes()`")

      local t = require("telescope")
      t.setup(opts)
      debug.show_now_ms("telescope.nvim: done `setup()`")

      -- fzf-native (Cソーター) が使えるなら有効化する
      -- これがないと Lua 製ソーターになり大量エントリで極端に遅くなる
      pcall(t.load_extension, "fzf")
      debug.show_now_ms("telescope.nvim: done `load_extension(fzf)`")

      builtin = t.builtin
    end,
  },
}
