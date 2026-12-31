-- main.lua loads the ActiveLook widget only while the pilot has it switched on.
--
-- Run from the repository root:
--     lua5.4 bin/activelook_gate/verify_activelook_gate.lua
--
-- Each case is a process of its own that boots the real main.lua with the glasses widget API
-- present: switched on (loaded), switched off and without a settings file (not loaded), and with a
-- settings file that cannot be read (loaded, because the pilot's choice is unknown).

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
local registered = 0
system.registerGlassesWidget = function() registered = registered + 1 end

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
local ok = loaded == CASES[CASE] and (registered > 0) == CASES[CASE]
H.print(string.format("%s  %s: loaded=%s registered=%d", ok and "ok  " or "FAIL", CASE, tostring(loaded), registered))
os.exit(ok and 0 or 1)
