-- main.lua loads the ActiveLook widget only while the pilot has it switched on.
--
-- Run from the repository root:
--     lua5.4 bin/activelook_gate/verify_activelook_gate.lua
--
-- Each case is a process of its own that boots the real main.lua with the glasses widget API
-- present: switched on (loaded), switched off and without a settings file (not loaded), and with a
-- settings file that cannot be read (loaded, because the pilot's choice is unknown).
-- Not loaded, a stub with the real widget's key must be registered instead, or Ethos reports the
-- widget missing on every model that has it on a glasses screen.

local function scriptDir()
  local src = debug.getinfo(1, "S").source
  local path = src:sub(1, 1) == "@" and src:sub(2) or src
  return (path:match("^(.*)[/\\][^/\\]*$")) or "."
end

local CASES = {on = true, off = false, missing = false, unreadable = true}
local CASE = arg and arg[1]

if not CASE then
  local low = 0
  while arg[low - 1] do low = low - 1 end
  local failed = 0
  for _, name in ipairs({"on", "off", "missing", "unreadable"}) do
    local command = string.format('"%s" "%s" %s', arg[low], arg[0], name)
    if package.config:sub(1, 1) == "\\" then command = '"' .. command .. '"' end
    if not os.execute(command) then failed = failed + 1 end
  end
  print(string.format("4 cases, %d failed", failed))
  os.exit(failed == 0 and 0 or 1)
end

local H = dofile(scriptDir() .. "/../perf/instruction_harness.lua")
local defs = {}
system.registerGlassesWidget = function(def) defs[#defs + 1] = def end

-- Only the settings file is replaced; every other open goes where the harness sends it.
local realOpen = io.open
io.open = function(path, mode)
  if type(path) ~= "string" or not path:find("grsuite.user/settings.ini", 1, true) then return realOpen(path, mode) end
  if CASE == "missing" then return nil, "settings.ini: No such file or directory", 2 end
  if CASE == "unreadable" then return nil, "settings.ini: Input/output error", 5 end
  local lines = {"[general]\n", "enabled=1\n", "[activelook]\n", "enabled=" .. tostring(CASE == "on") .. "\n"}
  return {
    read = function() return table.remove(lines, 1) end,
    close = function() return true end,
  }
end

local main = assert(loadfile("main.lua"))()
main.init()
main.init() -- Ethos may call it again: the decision is kept
local loaded = package.loaded["grsuite.widgets.activelook"] ~= nil
local registered = #defs
local ok = loaded == CASES[CASE] and registered == 2
if ok and not loaded then
  -- The stub stands in for the real widget: same key and name, and every callback is callable.
  local stub = defs[1]
  assert(loadfile("widgets/activelook.lua"))().init()
  local real = defs[#defs]
  ok = real ~= stub and stub.key == real.key and stub.name == real.name
  for name, value in pairs(real) do ok = ok and type(stub[name]) == type(value) end
  -- It draws nothing: any use of the drawing APIs is an error.
  local noDrawing = setmetatable({}, {__index = function(_, name) error("the stub used the drawing function " .. name) end})
  glasses, lcd = noDrawing, noDrawing
  local widget = ok and stub.create()
  ok = type(widget) == "table"
  if ok then
    stub.build(widget)
    stub.wakeup(widget)
    stub.close(widget)
  end
end
H.print(string.format("%s  %s: loaded=%s registered=%d", ok and "ok  " or "FAIL", CASE, tostring(loaded), registered))
os.exit(ok and 0 or 1)
