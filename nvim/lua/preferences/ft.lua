local ft = {}

ft.setup = function()
  -- TODO: おそらく `ft` に対するものと `ft` を補正するものに分けたほうがいい
  ft.tabstop()
  ft.filetype()
end

ft.tabstop = function()
  -- define tabstop by filetype
  local augroup = vim.api.nvim_create_augroup('FileTypeIndent', { clear = true })
  vim.api.nvim_create_autocmd({ 'BufNewFile', 'BufRead' }, {
    group = augroup,
    pattern = {
      --"*.html",
      --"*.phtml",
      --"*.js",
      --"*.jsx",
      --"*.ts",
      --"*.tsx",
      --"*.css",
      --"*.sass",
      --"*.scss",
      --"*.prisma",
      --"*.vim",
      --"*.yaml",
      --"*.yml",
      "*.toml",
      "*.tml",
      "*.lua",
      --"*.blade.php"
    },
    callback = function ()
      -- do something
      vim.opt.tabstop = 2
    end
  })
  vim.api.nvim_create_autocmd("FileType", {
    group = augroup,
    pattern = {
      "blade",
      "gitcommit",  -- for Neogit
    },
    callback = function ()
      -- do something
      vim.opt.tabstop = 4
    end
  })
end

ft.filetype = function()
  --local ag_json_ft_pref = vim.api.nvim_create_augroup('JsonFtPreference', { clear = true })
  --vim.api.nvim_create_autocmd('FileType', {
  --  group = ag_json_ft_pref,
  --  pattern = {
  --    "json",
  --    "jsonc",
  --  },
  --  callback = function ()
  --    vim.api.nvim_create_user_command("JqFullPath", "!j+ '%:p'", {})
  --    vim.api.nvim_create_user_command("JqRelative", "!j+ '.'", {})
  --  end
  --})

  vim.filetype.add({
    pattern = {
      -- php
      [".*%.blade%.php"] = "blade",
      -- cmake
      [".*CMakeLists%.txt"] = "cmake",
    },
  })
end

return ft

