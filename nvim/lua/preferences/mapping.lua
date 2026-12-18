-- ---------------------------------------------------------------------------
--  MAPPING PREFERENCES
-- ---------------------------------------------------------------------------

local treesitter_keymap = require("preferences.treesitter").keymap

local mapping = {}

local fn = vim.fn
local api = vim.api
local keymap = vim.keymap

local get_date_slash_separated_str  = [[<C-R>=strftime("%Y/%m/%d")<CR>]]
local get_date_hyphen_separated_str = [[<C-R>=strftime("%Y-%m%d")<CR>]]
local get_time_coron_separated_str  = [[<C-R>=strftime("%H:%M:%S")<CR>]]
local get_time_no_separated_str     = [[<C-R>=strftime("%H%M%S")<CR>]]

local function get_floating_window_id()
  -- 現在のタブページ内の全ウィンドウIDを取得
  local wins = vim.api.nvim_tabpage_list_wins(0)

  for _, winid in ipairs(wins) do
    local config = vim.api.nvim_win_get_config(winid)
    -- relative が空文字列でない場合はフローティングウィンドウ
    if config.relative ~= "" and config.col ~= nil then
      return winid
    end
  end

  return 0 -- フローティングウィンドウが見つからない場合は0を返す
end

-- diagnosticsを開いているときにキーを押したらdiagnosticsのfloating windowに移動する
local function switch_floating_window()
  local winid = get_floating_window_id()
  if winid ~= 0 then
    vim.api.nvim_set_current_win(winid)
  end
end

local function paste_from_search_register()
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
  vim.api.nvim_put({text}, 'c', true, true)
end

mapping.setup = function()
  -- ---------------------------------------------------------------------------
  -- input (key_mapping)
  keymap.set("n", ";", ":", { noremap = true, silent = true })

  keymap.set("n", "tj", "<C-w>j", { noremap = true, silent = true })
  keymap.set("n", "tk", "<C-w>k", { noremap = true, silent = true })
  keymap.set("n", "th", "<C-w>h", { noremap = true, silent = true })
  keymap.set("n", "tl", "<C-w>l", { noremap = true, silent = true })

  -- tag jump
  keymap.set("n", "<C-j>", "<C-]>", { noremap = true, silent = true })
  keymap.set("t", "<C-j>", "<C-]>", { noremap = true, silent = true })

  -- create new tab
  keymap.set("n", "tn", "<Cmd>tabnew<CR>", { noremap = true, silent = true })

  -- escape from insert mode
  keymap.set("t", "<ESC>", "<C-\\><C-n>", { noremap = true, silent = true })

  -- tabキーでターミナルの補完聞かない問題
  keymap.set({ "i", "c" }, "<C-a>", "<Home>", { noremap = true })
  keymap.set({ "i", "c" }, "<C-e>", "<End>", { noremap = true })

  --  today date and time
  keymap.set({ "i" }, "<F6>", get_date_slash_separated_str,   { noremap = true })
  keymap.set({ "i" }, "<F7>", get_date_hyphen_separated_str,  { noremap = true })
  keymap.set({ "i" }, "<F8>", get_time_coron_separated_str,   { noremap = true })
  keymap.set({ "i" }, "<F9>", get_time_no_separated_str,      { noremap = true })

  keymap.set({ "i" }, "<C-;>",      get_date_slash_separated_str,   { noremap = true })
  keymap.set({ "i" }, "<C-;><C-;>", get_date_hyphen_separated_str,  { noremap = true })
  keymap.set({ "i" }, "<C-:>",      get_time_coron_separated_str,   { noremap = true })
  keymap.set({ "i" }, "<C-:><C-:>", get_time_no_separated_str,      { noremap = true })

  keymap.set({ "i", "c" }, "<S-Tab>", "<C-d>", { noremap = true, buffer = true, silent = true })

  -- paste from yank (clipboard)
  keymap.set({ "i", "c" }, "<C-b>", paste_from_search_register, { noremap = true, buffer = true, silent = true })

  -- switch floating winddow of diagnositcs or hover
  keymap.set({ "n", }, "\\", switch_floating_window, { noremap = true, silent = true })

  --  auto insert semicolon to after last character in current line
  local function isEndSemicolon()
    return fn.getline(".")[fn.col("$") - 2] ~= ";"
  end

  -- keymap.set("i", "<expr>;;", function() return isEndSemicolon() and "<C-O>$;<CR>" or "<C-O>$<CR>" end, { noremap = true, silent = true })

  --  XML / HTML の閉じタグ自動入力
  local target_events = {
    "BufRead",
  }
  local augroup = api.nvim_create_augroup("MyXML", { clear = true })
  vim.api.nvim_create_autocmd(target_events, {
    group = augroup,
    pattern = {
      -- xml
      "*.xml",
      --    ASP.NET
      "*.resx",
      --    WPF, UWP, WinUI3
      "*.xaml",
      --    VisualStudio
      --        c# project
      "*.csproj",
      --        VisualC++ project
      "*.vcproj",
      --    XBRL
      "*.xbrl",

      -- html
      "*.html",
      -- html template
      "*.phtml",
      "*.blade.php",
      "*.ts",
      "*.tsx",
      "*.js",
      "*.jsx",
    },
    callback = function()
      -- do something
      keymap.set("i", "</", "</<C-x><C-o>", { noremap = true, silent = true, buffer = true })
    end,
  })

  local do_quit = function ()
    vim.fn.execute("quit")
  end

  --  qだけでのバッファ終了
  local help_augroup = api.nvim_create_augroup('MapQuit', { clear = true })
  api.nvim_create_autocmd("FileType", {
    group = help_augroup,
    pattern = {
      "qf",       -- quickfix
      "help",     -- help
    },
    callback = function()
      -- quit
      vim.keymap.set("n", "q", do_quit, { noremap = true, silent = true, buffer = true })
    end
  })

  --  閉じかっこの自動入力
  -- inoremap {<Enter> {}<Left><CR><BS><ESC><S-o>
  -- inoremap [<Enter> []<Left><CR><BS><ESC><S-o>
  -- inoremap (<Enter> ()<Left><CR><BS><ESC><S-o>
  treesitter_keymap()
end

return mapping
