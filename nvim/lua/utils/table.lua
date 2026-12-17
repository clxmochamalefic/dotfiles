-- ---------------------------------------------------------------------------
-- TABLE UTILITIES
-- ---------------------------------------------------------------------------

---
--- テーブル内に指定したキーが存在するかチェックする
---
--- @param t table 挿入先のテーブル
--- @param key string 挿入するキー
---
--- @return boolean true: 存在する / false: 存在しない
---
local function is_key_exists(t, key)
	for k, _ in ipairs(t) do
		if k == key then
			return true
		end
	end
	return false
end

--- テーブル内に指定した値が存在するかチェックする
---
--- @param t table 挿入先のテーブル
--- @param value string 挿入するキー
---
--- @return boolean true: 存在する / false: 存在しない
---
local function is_value_exists(t, value)
	for _, v in ipairs(t) do
		if v == value then
			return true
		end
	end
	return false
end


---
--- conditionで指定した条件を満たすときに、 `key` と `value` をテーブルtに挿入する
---
--- @param t table 挿入先のテーブル
--- @param key string 挿入するキー
--- @param value table 挿入する値(テーブル)
--- @param condition boolean|function 挿入する条件を判定する関数
---
--- @return boolean true: 挿入された / false: 挿入されなかった
---
local function insert_when(t, key, value, condition)
  if type(condition) == "function" then
    -- 関数の場合に関数をコールして条件を評価
    if condition() then
      t[key] = value
      return true
    end
  end

  -- boolの場合に関数をコールして条件を評価
  if condition then
    t[key] = value
    return true
  end

	return false
end

---
--- 二次元配列テーブルを一次元配列に変換する
--- 二次元配列に存在したkeyは破棄される
---
--- @param t table 挿入先のテーブル
--- @param result table|nil 挿入する条件を判定する関数
---
--- @return table 変換後の一次元配列テーブル
---
local function flatten(t, result)
  result = result or {}
  for _, v in ipairs(t) do
    if type(v) == "table" then
      flatten(v, result)
    else
      result[#result + 1] = v
    end
  end
  return result
end



---
--- 配列をディープコピーする
---
--- @param orig table 挿入先のテーブル
--- @param result table|nil 挿入する条件を判定する関数
---
--- @return table 変換後の一次元配列テーブル
---
local function deepcopy(orig, seen)
  seen = seen or {}

  if type(orig) ~= "table" then
    return orig
  end

  if seen[orig] then
    return seen[orig]
  end

  local copy = {}
  seen[orig] = copy

  for k, v in next, orig, nil do
    copy[deepcopy(k, seen)] = deepcopy(v, seen)
  end

  local mt = getmetatable(orig)
  if mt then
    setmetatable(copy, deepcopy(mt, seen))
  end

  return copy
end

local M = {
  is_key_exists   = is_key_exists,
  is_value_exists = is_value_exists,
  is_exists_key   = is_key_exists,
  is_exists_value = is_value_exists,
  insert_when     = insert_when,
  flatten         = flatten,

  copy_deep       = deepcopy,
  deep_copy       = deepcopy,
  deepcopy        = deepcopy,
}

return M
