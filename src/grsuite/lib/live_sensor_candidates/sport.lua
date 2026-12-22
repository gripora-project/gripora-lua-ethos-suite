-- S.Port sensor candidates for lib/live_sensors.lua, in the order they are tried.
-- Loaded on the first lookup on S.Port, so the other protocol's list stays
-- out of the heap.
local candidates = {
  rssi = {
    {appId = 0xF010, subId = 0},
  },
  voltage = {
    {category = CATEGORY_TELEMETRY_SENSOR, appId = 0x0210},
    {category = CATEGORY_TELEMETRY_SENSOR, appId = 0x0211},
    {category = CATEGORY_TELEMETRY_SENSOR, appId = 0x0218},
    {category = CATEGORY_TELEMETRY_SENSOR, appId = 0x021A},
  },
  consumption = {
    {category = CATEGORY_TELEMETRY_SENSOR, appId = 0x5250},
  },
  current = {
    {category = CATEGORY_TELEMETRY_SENSOR, appId = 0x0200},
    {category = CATEGORY_TELEMETRY_SENSOR, appId = 0x0208},
    {category = CATEGORY_TELEMETRY_SENSOR, appId = 0x0201},
  },
  throttle_percent = {
    {category = CATEGORY_TELEMETRY_SENSOR, appId = 0x5440},
    {category = CATEGORY_TELEMETRY_SENSOR, appId = 0x51A4},
    {category = CATEGORY_TELEMETRY_SENSOR, appId = 0x5269},
  },
  rpm = {
    {category = CATEGORY_TELEMETRY_SENSOR, appId = 0x0500},
  },
  motor2speed = {
    {category = CATEGORY_TELEMETRY_SENSOR, appId = 0x0501},
  },
  link = {
    {appId = 0xF101, subId = 0},
    "RSSI",
  },
  vfr = {
    {appId = 0xF010, subId = 0},
  },
  smartfuel = {
    {category = CATEGORY_TELEMETRY_SENSOR, appId = 0x0600},
    {category = CATEGORY_TELEMETRY_SENSOR, appId = 0x5FE1},
  },
  temp_esc = {
    {category = CATEGORY_TELEMETRY_SENSOR, appId = 0x0401},
    {category = CATEGORY_TELEMETRY_SENSOR, appId = 0x0418},
  },
  temp_mcu = {
    {category = CATEGORY_TELEMETRY_SENSOR, appId = 0x0400},
    {category = CATEGORY_TELEMETRY_SENSOR, appId = 0x0401},
  },
  bec_voltage = {
    {category = CATEGORY_TELEMETRY_SENSOR, appId = 0x0901},
    {category = CATEGORY_TELEMETRY_SENSOR, appId = 0x0219},
  },
  altitude = {
    {category = CATEGORY_TELEMETRY_SENSOR, appId = 0x0100},
  },
  drive_status = {
    {category = CATEGORY_TELEMETRY_SENSOR, appId = 0x5125},
  },
  drive_speed = {
    {category = CATEGORY_TELEMETRY_SENSOR, appId = 0x5126},
  },
  -- gripora-firmware smartport.c ATTITUDE (0x0730) packs roll and pitch, which Ethos shows as
  -- sub-ids 0 and 1; the heading is the "Heading" sensor lib/frsky_sensors.lua makes.
  attroll = {
    {category = CATEGORY_TELEMETRY_SENSOR, appId = 0x0730, subId = 0},
  },
  attpitch = {
    {category = CATEGORY_TELEMETRY_SENSOR, appId = 0x0730, subId = 1},
  },
  attyaw = {
    {category = CATEGORY_TELEMETRY_SENSOR, appId = 0x5210},
  },
}

-- The Ethos simulator reports itself as S.Port (tasks/session.lua): its attitude sensors are the
-- ones tasks/sim_sensors.lua makes, at the end of the S.Port lists so real hardware never
-- reaches them.
local version = type(system) == "table" and system.getVersion and system.getVersion()
if type(version) == "table" and version.simulation == true then
  candidates.attroll[#candidates.attroll + 1] = {category = CATEGORY_TELEMETRY_SENSOR, appId = 0x5023}
  candidates.attpitch[#candidates.attpitch + 1] = {category = CATEGORY_TELEMETRY_SENSOR, appId = 0x5024}
  candidates.attyaw[#candidates.attyaw + 1] = {category = CATEGORY_TELEMETRY_SENSOR, appId = 0x5022}
end

return candidates
