-- =====================================================================
--  VideoDodge for macOS v0.1 (Hammerspoon)
--  Moves Cubase's Video Player window out of the way when the mouse
--  gets close. Hold CMD to keep it in place so you can grab it.
-- =====================================================================

local M = {}

-- ---------------- SETTINGS ----------------
local cfg = {
  margin       = 40,     -- px: how close the mouse can get before the window moves
  edgePad      = 10,     -- px: distance from the screen edges after moving
  interval     = 0.04,   -- seconds between mouse checks
  cooldown     = 0.35,   -- minimum seconds between two moves (avoids jitter)
  holdKey      = "cmd",  -- key that keeps the window in place: "cmd", "alt", "ctrl" or "shift"
  titlePattern = "^Video Player$",        -- exact title of the video window (Lua pattern)
  appNames     = { "Cubase", "Nuendo" }, -- app name must contain one of these
  toggleMods   = { "ctrl", "alt", "cmd" }, toggleKey = "D", -- turn VideoDodge on/off
}
-- ------------------------------------------

local enabled    = true
local target     = nil
local lastMove   = 0
local lastSearch = 0

hs.window.animationDuration = 0

local function isCubaseApp(app)
  if not app then return false end
  local name = app:name() or ""
  for _, n in ipairs(cfg.appNames) do
    if string.find(name, n, 1, true) then return true end
  end
  return false
end

local function findVideoWindow()
  for _, app in ipairs(hs.application.runningApplications()) do
    if isCubaseApp(app) then
      for _, win in ipairs(app:allWindows()) do
        local t = win:title() or ""
        if string.find(t, cfg.titlePattern) then return win end
      end
    end
  end
  return nil
end

local function inRect(px, py, f, m)
  return px >= f.x - m and px <= f.x + f.w + m and py >= f.y - m and py <= f.y + f.h + m
end

local function targetValid()
  if not target then return false end
  local ok, res = pcall(function() return target:isVisible() end)
  return ok and res
end

-- Without Accessibility permission Hammerspoon can't see or move windows:
-- warn the user once and open the right settings page.
local axWarned = false
local function hasAccessibility()
  if hs.accessibilityState() then
    axWarned = false
    return true
  end
  if not axWarned then
    axWarned = true
    hs.alert.show("VideoDodge needs Accessibility permission.\nTurn ON Hammerspoon in the settings that just opened,\nthen click the Hammerspoon icon → Reload Config.", 10)
    hs.urlevent.openURL("x-apple.systempreferences:com.apple.preference.security?Privacy_Accessibility")
  end
  return false
end

local function check()
  if not enabled then return end
  if not hasAccessibility() then return end
  if hs.eventtap.checkKeyboardModifiers()[cfg.holdKey] then return end

  local now = hs.timer.secondsSinceEpoch()

  -- look up the current Video Player window once per second:
  -- Cubase can recreate it (new project, video reloaded, window reopened),
  -- so we never trust an old window reference for long
  if now - lastSearch >= 1 then
    lastSearch = now
    target = findVideoWindow()
  elseif not targetValid() then
    target = nil
  end
  if not target then return end

  -- if the video window is focused (you clicked it) or minimized, do nothing
  local focused = hs.window.focusedWindow()
  if focused and focused:id() == target:id() then return end
  if target:isMinimized() then return end
  if now - lastMove < cfg.cooldown then return end

  local mouse = hs.mouse.absolutePosition()
  local f = target:frame()
  if not inRect(mouse.x, mouse.y, f, cfg.margin) then return end

  -- pick the screen corner farthest from the mouse
  local s = target:screen():frame()
  local p = cfg.edgePad
  local corners = {
    { x = s.x + p,               y = s.y + p },
    { x = s.x + s.w - f.w - p,   y = s.y + p },
    { x = s.x + p,               y = s.y + s.h - f.h - p },
    { x = s.x + s.w - f.w - p,   y = s.y + s.h - f.h - p },
  }
  local best, bestDist = nil, -1
  for _, c in ipairs(corners) do
    local candidate = { x = c.x, y = c.y, w = f.w, h = f.h }
    if not inRect(mouse.x, mouse.y, candidate, cfg.margin) then
      local cx, cy = c.x + f.w / 2, c.y + f.h / 2
      local d = (cx - mouse.x) ^ 2 + (cy - mouse.y) ^ 2
      if d > bestDist then best, bestDist = c, d end
    end
  end

  if best then
    target:setTopLeft(best)
    lastMove = now
  end
end

-- Debug helper: in the Hammerspoon Console type  require("VideoDodge").status()
function M.status()
  print("VideoDodge enabled: " .. tostring(enabled))
  print("Accessibility: " .. tostring(hs.accessibilityState()))
  print("Timer running: " .. tostring(M.timer and M.timer:running()))
  local w = findVideoWindow()
  print("Video Player window: " .. (w and ("id=" .. w:id()) or "not found"))
  print("Remembered window: " .. (target and ("id=" .. tostring(pcall(function() return target:id() end) and target:id())) or "none"))
end

function M.start()
  M.timer = hs.timer.doEvery(cfg.interval, check)

  hs.hotkey.bind(cfg.toggleMods, cfg.toggleKey, function()
    enabled = not enabled
    target, lastSearch, lastMove = nil, 0, 0  -- start fresh
    hs.alert.show(enabled and "VideoDodge ON" or "VideoDodge OFF")
  end)

  hs.alert.show("VideoDodge is running")
end

M.start()
return M
