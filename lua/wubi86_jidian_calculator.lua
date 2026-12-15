--- 二元计算器：编码以 coco 开头，例如 coco56*34、coco24/1024
local function format_result(value)
  if value == math.floor(value) and math.abs(value) < 1e15 then
    return string.format("%.0f", value)
  end
  return tostring(value)
end

function wubi86_jidian_calculator(input, seg)
  local a, operation, b = input:match("^coco(%d+%.?%d*)([%+%-%*/])(%d+%.?%d*)$")
  if not a then
    return
  end
  a = tonumber(a)
  b = tonumber(b)
  if not a or not b then
    return
  end

  local result
  if operation == "+" then
    result = a + b
  elseif operation == "-" then
    result = a - b
  elseif operation == "*" then
    result = a * b
  elseif operation == "/" then
    if b == 0 then
      return
    end
    result = a / b
  else
    return
  end

  yield(Candidate("coco", seg.start, seg._end, format_result(result), "计算器"))
end

return wubi86_jidian_calculator
