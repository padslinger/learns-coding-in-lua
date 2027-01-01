-- Runs the tests in solution_test.lua on the program in solution.lua. A test is a
-- global function whose name starts with test_. It prints PASS or FAIL for each one.

local function show(value)
  if type(value) == "string" then
    return (string.format("%q", value):gsub("\\\n", "\\n"))
  end
  return tostring(value)
end

-- Runs solution.lua as a program and returns everything it printed. The lines of
-- input, when given, are what io.read gets. Functions and variables the program
-- defines without local stay, so a test can call them afterwards.
function run_solution(input)
  local printed, lines = {}, {}
  for line in ((input or "") .. "\n"):gmatch("(.-)\n") do
    lines[#lines + 1] = line
  end
  if input == nil or input == "" then
    lines = {}
  end
  local real_print, real_write, real_read = print, io.write, io.read
  print = function(...)
    local parts = {}
    for i = 1, select("#", ...) do
      parts[i] = tostring((select(i, ...)))
    end
    printed[#printed + 1] = table.concat(parts, "\t") .. "\n"
  end
  io.write = function(...)
    for i = 1, select("#", ...) do
      printed[#printed + 1] = tostring((select(i, ...)))
    end
    return io.stdout
  end
  io.read = function(format)
    local line = table.remove(lines, 1)
    if line and (format == "n" or format == "*n" or format == "*number") then
      return tonumber(line)
    end
    return line
  end
  local program, problem = loadfile("solution.lua")
  local ok = program ~= nil
  if program then
    ok, problem = pcall(program)
  end
  print, io.write, io.read = real_print, real_write, real_read
  if not ok then
    error("solution.lua stopped with an error:\n  " .. tostring(problem), 0)
  end
  return table.concat(printed)
end

function expect_equal(actual, expected, what)
  if actual ~= expected then
    error((what and (what .. "\n") or "") .. "  expected: " .. show(expected) .. "\n  but got:  " .. show(actual), 0)
  end
end

function expect_true(condition, what)
  if not condition then
    error(what or "expected this to be true", 0)
  end
end

local loaded, problem = loadfile("solution_test.lua")
if not loaded then
  io.stdout:write("FAIL: solution_test\n" .. tostring(problem) .. "\n")
  os.exit(1)
end
loaded()

local names = {}
for name, value in pairs(_G) do
  if type(name) == "string" and name:match("^test_") and type(value) == "function" then
    names[#names + 1] = name
  end
end
table.sort(names)

local failed = 0
for _, name in ipairs(names) do
  local ok, why = pcall(_G[name])
  if ok then
    io.stdout:write("PASS: " .. name .. "\n")
  else
    failed = failed + 1
    io.stdout:write("FAIL: " .. name .. "\n" .. tostring(why) .. "\n")
  end
end
io.stdout:write(string.format("\n%d passed, %d failed\n", #names - failed, failed))
if #names == 0 then
  io.stdout:write("no test_ functions in solution_test.lua\n")
  os.exit(1)
end
os.exit(failed == 0 and 0 or 1)
