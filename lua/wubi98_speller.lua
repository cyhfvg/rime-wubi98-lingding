-- 五笔四码行为，同时放行 z 反查、coco 计算器和 month/datetime。
--
-- 全局 max_code_length 若设为 4，zhang 和 coco56*34 都打不完；
-- auto_clear 又会在 zhon 这种中间态把编码清掉。
-- 因此拼写器只保留一个较长的上限，四码逻辑放在这里。

local KEYWORDS = { "month", "datetime" }

local COCO_CHAR = {
  ["0"] = "0", ["1"] = "1", ["2"] = "2", ["3"] = "3", ["4"] = "4",
  ["5"] = "5", ["6"] = "6", ["7"] = "7", ["8"] = "8", ["9"] = "9",
  ["minus"] = "-", ["period"] = ".", ["slash"] = "/",
  ["plus"] = "+", ["asterisk"] = "*",
  ["Shift+equal"] = "+", ["Shift+8"] = "*", ["Shift+asterisk"] = "*",
  ["KP_0"] = "0", ["KP_1"] = "1", ["KP_2"] = "2", ["KP_3"] = "3",
  ["KP_4"] = "4", ["KP_5"] = "5", ["KP_6"] = "6", ["KP_7"] = "7",
  ["KP_8"] = "8", ["KP_9"] = "9",
  ["KP_Add"] = "+", ["KP_Subtract"] = "-", ["KP_Multiply"] = "*",
  ["KP_Divide"] = "/", ["KP_Decimal"] = ".",
}

local function is_keyword_prefix(input)
  for _, word in ipairs(KEYWORDS) do
    if #input < #word and word:sub(1, #input) == input then
      return true
    end
  end
  return false
end

local function continues_keyword(input, letter)
  local next_input = input .. letter
  for _, word in ipairs(KEYWORDS) do
    if #next_input <= #word and word:sub(1, #next_input) == next_input then
      return true
    end
  end
  return false
end

local function skip_length_rule(input)
  return input:sub(1, 4) == "coco" or is_keyword_prefix(input)
end

-- candidate_count() 在菜单尚未 prepare 时会是 0，先把候选取出来再数。
-- 只区分 0、1、多于 1。
local function candidate_count(context)
  if context.composition:empty() then
    return 0
  end
  local menu = context.composition:back().menu
  if not menu then
    return 0
  end
  local count = 0
  while count < 2 do
    if not menu:get_candidate_at(count) then
      break
    end
    count = count + 1
  end
  return count
end

local function apply_four_code(context)
  local input = context.input
  if not input or not input:match("^[a-y][a-y][a-y][a-y]$") then
    return
  end
  if skip_length_rule(input) then
    return
  end
  local count = candidate_count(context)
  if count == 0 then
    context:clear()
  elseif count == 1 then
    context:commit()
  end
end

local function init(env)
  env.busy = false
  local context = env.engine.context
  env.update_conn = context.update_notifier:connect(function(ctx)
    if env.busy then
      return
    end
    env.busy = true
    apply_four_code(ctx)
    env.busy = false
  end)
end

local function fini(env)
  if env.update_conn then
    env.update_conn:disconnect()
    env.update_conn = nil
  end
end

local function processor(key, env)
  if key:release() then
    return 2
  end

  local context = env.engine.context
  local input = context.input or ""
  local repr = key:repr()

  if input:sub(1, 4) == "coco" then
    local ch = COCO_CHAR[repr]
    if ch then
      context:push_input(ch)
      return 1
    end
    -- 算式结束后的字母不再续进编码，顶出结果，这个字母另起。
    if repr:match("^[a-y]$") then
      env.busy = true
      if candidate_count(context) == 0 then
        context:clear()
      else
        context:commit()
        if context.input ~= "" then
          context:clear()
        end
      end
      env.busy = false
      return 2
    end
  end

  -- 满四码后的下一个 a-y：顶出当前首选。month / datetime 还没拼完时继续追加。
  if input:match("^[a-y]+$") and #input >= 4 and repr:match("^[a-y]$") then
    if continues_keyword(input, repr) then
      return 2
    end
    env.busy = true
    if candidate_count(context) == 0 then
      context:clear()
    else
      context:commit()
      if context.input ~= "" then
        context:clear()
      end
    end
    env.busy = false
    return 2
  end

  return 2
end

return { init = init, func = processor, fini = fini }
