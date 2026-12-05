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

local function check()
  if not enabled then return end
  if hs.eventtap.checkKeyboardModifiers()[cfg.holdKey] then return end

  local now = hs.timer.secondsSinceEpoch()

  -- find the video window if we don't have it (at most once per second)
  if not targetValid() then
    target = nil
    if now - lastSearch < 1 then return end
    lastSearch = now
    target = findVideoWindow()
    if not target then return end
  end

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

function M.start()
  M.timer = hs.timer.doEvery(cfg.interval, check)

  hs.hotkey.bind(cfg.toggleMods, cfg.toggleKey, function()
    enabled = not enabled
    hs.alert.show(enabled and "VideoDodge ON" or "VideoDodge OFF")
  end)

  hs.alert.show("VideoDodge is running")
end

M.start()
return M
