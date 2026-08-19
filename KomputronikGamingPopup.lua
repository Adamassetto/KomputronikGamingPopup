-- Komputronik Gaming Popup
-- Euvic Drift Team
-- CSP Server Script

local SHOW_TIME = 8.0
local FADE_TIME = 1.0

local elapsed = 0
local visible = true

local function clamp(v, a, b)
  return math.max(a, math.min(b, v))
end

function script.update(dt)
  elapsed = elapsed + dt

  if elapsed >= SHOW_TIME then
    visible = false
    return
  end

  if not visible then
    return
  end

  local screen = ui.windowSize()

  local w = math.min(760, screen.x * 0.72)
  local h = 230

  local x = (screen.x - w) * 0.5
  local y = screen.y * 0.12

  local alpha = 1.0

  if elapsed > SHOW_TIME - FADE_TIME then
    alpha = clamp(
      (SHOW_TIME - elapsed) / FADE_TIME,
      0,
      1
    )
  end

  -- Tło
  ui.drawRectFilled(
    vec2(x, y),
    vec2(x + w, y + h),
    rgbm(0.025, 0.025, 0.035, 0.94 * alpha),
    18
  )

  -- Obramowanie
  ui.drawRect(
    vec2(x, y),
    vec2(x + w, y + h),
    rgbm(1, 1, 1, 0.18 * alpha),
    18,
    ui.CornerFlags.All,
    2
  )

  -- Górny pasek
  ui.drawRectFilled(
    vec2(x, y),
    vec2(x + w, y + 6),
    rgbm(0.95, 0.65, 0.05, alpha),
    3
  )

  -- KOMPUTRONIK GAMING
  ui.setCursor(vec2(x, y + 35))

  ui.dwriteTextAligned(
    "KOMPUTRONIK GAMING",
    34,
    ui.Alignment.Center,
    ui.Alignment.Center,
    vec2(w, 45),
    false,
    rgbm(1, 1, 1, alpha)
  )

  -- EUVIC DRIFT TEAM
  ui.setCursor(vec2(x, y + 88))

  ui.dwriteTextAligned(
    "EUVIC DRIFT TEAM",
    22,
    ui.Alignment.Center,
    ui.Alignment.Center,
    vec2(w, 32),
    false,
    rgbm(1.0, 0.72, 0.15, alpha)
  )

  -- Wiadomość
  ui.setCursor(vec2(x, y + 132))

  ui.dwriteTextAligned(
    "Witamy na serwerze!",
    24,
    ui.Alignment.Center,
    ui.Alignment.Center,
    vec2(w, 32),
    false,
    rgbm(1, 1, 1, alpha)
  )

  ui.setCursor(vec2(x, y + 170))

  ui.dwriteTextAligned(
    "Zapraszamy do wspólnej jazdy!",
    18,
    ui.Alignment.Center,
    ui.Alignment.Center,
    vec2(w, 28),
    false,
    rgbm(0.8, 0.8, 0.85, alpha)
  )
end
