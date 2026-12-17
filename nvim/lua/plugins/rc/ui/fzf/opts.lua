-- ---------------------------------------------------------------------------
-- TELESCOPE DEFAULT OPTIONS (OPTS)
-- ---------------------------------------------------------------------------

return {
  pickers = {
    buffers = {
      path_display = { "truncate=3" },
    },
    find_files = {
      path_display = { "truncate=3" },
      -- 取り込み中のプレビュー再読込がメインループを塞いで
      -- 入力の反映が遅れるため、find_files ではプレビューを使わない
      previewer = false,
      -- 除外は Lua パターン(file_ignore_patterns)ではなく fd 側で行う
      -- Lua パターンは Windows のパスセパレータ(`\`)にマッチしない上に
      -- 全エントリ×全パターンの照合コストがかかる
      find_command = {
        "fd",
        "--type", "f",
        "--color", "never",
        -- 巨大ツリー(ホームディレクトリ直下等)で ,f したときの暴走ガード
        -- 上限に達した場合は一覧が不完全になる点に注意
        "--max-results", "30000",
        "--exclude", ".git",
        "--exclude", ".cache",
        "--exclude", ".claude",
        "--exclude", ".vs",
        "--exclude", ".vscode",
        "--exclude", "node_modules",
        "--exclude", "vendor",
        "--exclude", "framework",
        "--exclude", "build",
        "--exclude", "dist",
        "--exclude", ".dll",
        "--exclude", ".lib",
        "--exclude", ".so",
        "--exclude", ".exe",
        "--exclude", ".o",
        "--exclude", ".a",
      },
    },
    live_grep = {
      path_display = { "truncate=3" },
    },
    --frecency = {
      --  path_display = "truncate=3",
      --},
  },
  defaults = {
      path_display = { "truncate=3" },
    layout_config = {
      height = 0.7,
      anchor = "N",
    },
    -- 検索から除外するものを指定
    -- NOTE: ここは Lua パターンで全エントリと照合されるため最小限にする
    --       (パスは Windows では `\` 区切りなので `[/\\]` で両対応させる)
    --       find_files / live_grep の除外は fd / rg 側のオプションで行う
    file_ignore_patterns = {
      "%.git[/\\]",
      "node_modules[/\\]",
      "vendor[/\\]",
      "%-lock%.json$",
      "%.dll$",
      "%.lib$",
      "%.so$",
      "%.exe$",
      "%.o$",
      "%.a$",
    },
    vimgrep_arguments = {
      -- ripgrepコマンドのオプション
      -- NOTE: `-uu`(ignore 無視 + 隠しファイル)は vendor / node_modules
      --       まで全走査して極端に遅くなるので使わない
      "rg",
      "--color=never",
      "--no-heading",
      "--with-filename",
      "--line-number",
      "--column",
      "--smart-case",
      "--hidden",
      "--glob=!.git/",
      "--glob=!node_modules/",
      "--glob=!vendor/",
      "--glob=!framework/",
      "--glob=!build/",
      "--glob=!dist/",
      "--glob=!bin/",
      "--glob=!out/",
    },
  },
  extensions = {
    -- ソート性能を大幅に向上させるfzfを使う
    fzf = {
      fuzzy = true,
      override_generic_sorter = true,
      override_file_sorter = true,
      case_mode = "smart_case",
    },
    --frecency = {
    --  db_root = myutils.env.join_path(myutils.env.getHome(), ".cache", "frecency"),
    --  show_scores = false,
    --  show_unindexed = true,
    --  ignore_patterns = { "*.git/*", "*/tmp/*" },
    --  disable_devicons = false,
    --  workspaces = {
    --    ["conf"] = myutils.env.join_path(myutils.env.getHome(), ".cache"),
    --    ["data"] = myutils.env.join_path(myutils.env.getHome(), ".local", "share"),
    --    ["project"] = myutils.env.join_path(myutils.env.getHome(), "repos"),
    --    --              ["wiki"]    = env.join_path(env.getHome(), "wiki"),
    --    --              ["conf"]    = "/home/my_username/.config",
    --    --              ["data"]    = "/home/my_username/.local/share",
    --    --              ["project"] = "/home/my_username/projects",
    --    --              ["wiki"]    = "/home/my_username/wiki"
    --  },
    --},
  },
}
