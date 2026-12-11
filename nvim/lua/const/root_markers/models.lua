-- ---------------------------------------------------------------------------
-- MODELS: ROOT MARKERS CONSTANTS
-- ---------------------------------------------------------------------------

-- tabel util
local tutil = require("utils.table")

local general = {
  '.git',
  '.svn',
  '.vscode',
  '.vs',
  '.editorconfig',
  'mise.toml'
}

-- deno
local denols = {
  "deno.json",
  "deno.jsonc",
  "deps.ts",
  "import_map.json",
}

-- c#
local csharp_ls = {
  '.csproj',
  '.sln',
}

-- php intelephense
local intelephense = {
  "artisan",
  "composer.json",
}

-- lua
local lua_ls = {
  '.luarc.json',
  '.luarc.jsonc',
}

-- typescript/javascript
local ts_ls = {
  'tsconfig.json',
  'jsconfig.json',
  'package.json',
}

local individual = {
  ["*"] = general,
  ["denols"] = denols,
  ["csharp_ls"] = csharp_ls,
  ["intelephense"] = intelephense,
  ["lua_ls"] = lua_ls,
  ["tsserver"] = ts_ls,
}

local ext_mapped = {
  ["cs"]  = csharp_ls,
  ["php"] = intelephense,
  ["lua"] = lua_ls,
  ["ts"]  = tutil.flatten({ denols, ts_ls }),
  ["tsx"] = ts_ls,
}

local flattened = tutil.flatten(individual)

local M = {
  individual = individual,
  flattened = flattened,
  ext_mapped = ext_mapped,
}

return M

