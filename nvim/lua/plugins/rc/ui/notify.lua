-- ---------------------------------------------------------------------------
-- UI NOTIFY PLUGINS
-- ---------------------------------------------------------------------------

return {
  {
    lazy = true,
    event = { "VeryLazy" },
    cond = true,
    "rcarriga/nvim-notify",
    tag = "v3.15.0",
    opts = {
      render = "wrapped-compact",
      max_width = 80,
      background_colour = "#000000",
      opacity = 90,
      fps = 10,
    },
    config = function(_, opts)
      vim.notify = require("notify")
      vim.notify.setup(opts)

      local augroup = vim.api.nvim_create_augroup('VimNotify', { clear = true })
      vim.api.nvim_create_autocmd("FileType", {
        group = augroup,
        pattern = {
          "notify",
        },
        callback = function ()
          -- 通知ウィンドウ終了
          vim.keymap.set("n", "q", "<Cmd>quit<CR>",     { noremap = true, silent = true, buffer = true })
        end
      })
    end,
  },
}
