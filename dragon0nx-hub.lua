-- Onyx hub  |  v8.33  |  press J to open / close
local HUB_VER = "v8.33"
local LOADOK, LOADERR = xpcall(function()
STAGE = "boot start"
UIS = game:GetService("UserInputService")
B = {}
Players = game:GetService("Players")
RunService = game:GetService("RunService")
LP = Players.LocalPlayer
B.HS = game:GetService("HttpService")
Camera = workspace.CurrentCamera
B.Lighting = game:GetService("Lighting")

if game.CoreGui:FindFirstChild("dragon0nxHub") then
    game.CoreGui.dragon0nxHub:Destroy()
end
if _G.dragon0nxKeyConn then
    pcall(function() _G.dragon0nxKeyConn:Disconnect() end)
end
if _G.dragon0nxHotkeyConn then
    pcall(function() _G.dragon0nxHotkeyConn:Disconnect() end)
end
if _G.dragon0nxFlingScan then
    pcall(function() _G.dragon0nxFlingScan:Disconnect() end)
end
_G.dragon0nxFlingScan = nil
if _G.dragon0nxFlingPlate then
    pcall(function() _G.dragon0nxFlingPlate:Destroy() end)
end
_G.dragon0nxFlingPlate = nil
if _G.dragon0nxHexThread then
    pcall(function() task.cancel(_G.dragon0nxHexThread) end)
end
if _G.dragon0nxHexThread then
    pcall(function() task.cancel(_G.dragon0nxHexThread) end)
end
if workspace:FindFirstChild("dragon0nxAirPad") then
    workspace.dragon0nxAirPad:Destroy()
end
if game.CoreGui:FindFirstChild("dragon0nxProfile") then
    game.CoreGui.dragon0nxProfile:Destroy()
end
if game.CoreGui:FindFirstChild("dragon0nxToast") then
    game.CoreGui.dragon0nxToast:Destroy()
end
if game.CoreGui:FindFirstChild("dragon0nxClones") then
    game.CoreGui.dragon0nxClones:Destroy()
end
for _, d in ipairs(workspace:GetChildren()) do
    if d.Name == "dragon0nxClone" then pcall(function() d:Destroy() end) end
end
if _G.dragon0nxCloneConn then
    pcall(function() _G.dragon0nxCloneConn:Disconnect() end)
    _G.dragon0nxCloneConn = nil
end

CLR = {
    bg = Color3.fromRGB(9, 9, 12),
    sidebg = Color3.fromRGB(12, 12, 16),
    panel = Color3.fromRGB(15, 15, 20),
    card = Color3.fromRGB(23, 22, 30),
    line = Color3.fromRGB(47, 43, 58),
    pink = Color3.fromRGB(240, 140, 208),
    pinkDim = Color3.fromRGB(58, 30, 54),
    txt = Color3.fromRGB(245, 242, 250),
    muted = Color3.fromRGB(180, 174, 198),
    hexline = Color3.fromRGB(255, 46, 72),
    green = Color3.fromRGB(126, 220, 158),
    red = Color3.fromRGB(240, 118, 118),
}
S = {}
U = {}
local heading
local stopShadow, buildPad, shadowPaint, openProfile

B.HEX = "data:image/jpeg;base64,/9j/4AAQSkZJRgABAQAAAQABAAD/2wBDABMNDhEODBMRDxEVFBMXHTAfHRoaHToqLCMwRT1JR0Q9Q0FMVm1dTFFoUkFDX4JgaHF1e3x7SlyGkIV3j214e3b/2wBDARQVFR0ZHTgfHzh2T0NPdnZ2dnZ2dnZ2dnZ2dnZ2dnZ2dnZ2dnZ2dnZ2dnZ2dnZ2dnZ2dnZ2dnZ2dnZ2dnZ2dnb/wAARCAC+AL4DASIAAhEBAxEB/8QAGAABAQEBAQAAAAAAAAAAAAAAAAECAwb/xAAnEAEBAAEEAgICAgIDAAAAAAAAARECITFRQWEScSKBMqEDkRNisf/EABYBAQEBAAAAAAAAAAAAAAAAAAABAv/EAB0RAQEBAAMAAwEAAAAAAAAAAAABEQIhMRJBUWH/2gAMAwEAAhEDEQA/APGgAAQFTyoAB6AhcigkDgzAKE7UDONOPN5QvoyLokUEQVACqgH6MgARf0AIpzQD0Ya06cy45gsmoinAgEhgEkUgCeVLMmIDWizTfleZx9spxVF3rEoqYEAwTeAIqAC4TgFQqwDHsip5BTg/ROQN+z7UwAJKt44BPOy79mFA1Yztx4Qu1P0Lbt1Lwb9xrb4+6gWYz9qtiSiCedi0A3IqUAE5BTjYIBknakAL2qXfYFzO052itaJLqxdpfIsm3EFsstl5gIzNtqq2GPQtS6bLvyNarm583lCHL3pEalxqmOUwH0unTmW+IyXjYC3pE9NJzuIIuE9AJVKBgip3gFJdzcnAGPtZAzgFOIfR5mQaurOMzNkw1oumap8pt3nhkTGpzu6urTdOqy+Ea135aNPc2+4x+XUIcpJei73E8GPZp49qrLPF+1NXCb9f2Bdkk2LzMqDNmwqeQEvLTMA/acXdpLAMqhAU4qpOwXJN7npUu1yDRZmBep5AlzFm5NlFmAXsC+9s38bnxT5RZvc/6URnm+orUmZe5uyLZiWZjOdlvrkxgRLSTZbwkBEu1aZ5oByqX0ASNXVLpx8NP3ugt6WW6eLZ9JL3yHkNrSXfY37Jtb2IuJ0WY3iluICiSXHJc4BrRqs3lxlbqt5uUExr5XzTGJOhqbf478t5eIxc9/0ReU8rWm/H8uuPtf8X/l1+v9RzlucVTN9Jz5cZnGmq3VvWVZmcKzbvdVnndbnAImEnSpeQVLcG55BTTjfNx+k54AW+tycBxQUvZmE3v0C5vRzZLsFmZ7BoSbwt29i4S4tmMxc+ibQEa138seJtGWrc6c+YzmdpGufupq4z0s352+0szd+BUNWnjeWekLxsZC/wZzjZbUEMpO1TigqWZVKBSBAUnaYWApxfsM7zyClqY+zi5BoRQJcqzje3gx7oLzfRskuyg6fz/AMf/AG0f+OZNV03OnlMe0jXK7n6W4+0xs1+Px3/l2yqWYWIrPIipzT9kAwl2aS0E+2kJQVPJkgLv6J5C9gqyZ27ZyZ3CN658dVmm5k800avjqzZPTIi73sUTPg+UVC/y2M3r+yKCTm5VLtuZgFSW4LvsAXIICpeTJOwM+k8ql9AoigE6DkFPKYJtsCl7C0FM7Jgs6BZsIATpU5piAc1Um2wBQtTAKkMAAJzQVKqALjBpuLnAKm/aicCKVMrOwDyqUFGfkZzsCw3UAnAmcJ8gWm/onagnkKZAFktlx4mUAScKbfsEMhyD/9k="

B.ACCENTS = {
    { "pink",   Color3.fromRGB(233, 137, 206), Color3.fromRGB(74, 38, 70),  Color3.fromRGB(74, 44, 74),  Color3.fromRGB(30, 22, 32) },
    { "blue",   Color3.fromRGB(116, 182, 255), Color3.fromRGB(28, 50, 78),  Color3.fromRGB(36, 54, 82),  Color3.fromRGB(18, 26, 38) },
    { "green",  Color3.fromRGB(126, 220, 158), Color3.fromRGB(26, 64, 42),  Color3.fromRGB(34, 66, 50),  Color3.fromRGB(17, 30, 24) },
    { "amber",  Color3.fromRGB(240, 168, 98),  Color3.fromRGB(76, 48, 22),  Color3.fromRGB(74, 54, 34),  Color3.fromRGB(32, 25, 18) },
    { "violet", Color3.fromRGB(196, 148, 255), Color3.fromRGB(54, 32, 80),  Color3.fromRGB(54, 42, 80),  Color3.fromRGB(26, 21, 38) },
    { "red",    Color3.fromRGB(255, 104, 122), Color3.fromRGB(78, 26, 36),  Color3.fromRGB(74, 38, 44),  Color3.fromRGB(32, 19, 24) },
}

B.ARROW = "  >  "
B.PAD = Instance.new("UIPadding")
B.WARNED = false
S.hoverCards = {}
S.tints = {}
S.friends = {}
S.friendName = {}
S.friendDisp = {}
S.presenceById = {}

print("[dnx] step 1 (line 84)")
function warn300()
    if B.WARNED then return end
    B.WARNED = true
    warn("dragon0nx hub: for the background image to work, Potassium settings > Editor > RichText/image must be ON")
end

function corner(parent, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius)
    c.Parent = parent
    return c
end

function stroke(parent, col, thick)
    local s = Instance.new("UIStroke")
    s.Color = col or CLR.line
    s.Thickness = thick or 1
    -- always outline the box, never the letters: in the default Contextual
    -- mode a stroke on a TextButton traces every glyph, which is what made
    -- the button words look furry and hard to read
    s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    -- draw the line inside the frame: an outline drawn outside gets sliced
    -- off wherever a scrolling parent clips at its edge
    pcall(function() s.BorderStrokePosition = Enum.BorderStrokePosition.Inner end)
    s.Parent = parent
    return s
end

function list(parent, gap, horizontal)
    local l = Instance.new("UIListLayout")
    l.Padding = UDim.new(0, gap or 6)
    if horizontal then
        l.FillDirection = Enum.FillDirection.Horizontal
    end
    l.Parent = parent
    return l
end

function pad(obj, l, t, r, b)
    local p = Instance.new("UIPadding")
    p.PaddingLeft = UDim.new(0, l or 0)
    p.PaddingTop = UDim.new(0, t or 0)
    p.PaddingRight = UDim.new(0, r or 0)
    p.PaddingBottom = UDim.new(0, b or 0)
    p.Parent = obj
    return p
end

-- sha256 (only used to spot friends in the public server list: the
-- servers endpoint hands back sha256 hashes of player ids) -------------
function sha256hex(msg)
    local M = 4294967295
    local K = {
        0x428a2f98, 0x71374491, 0xb5c0fbcf, 0xe9b5dba5, 0x3956c25b, 0x59f111f1, 0x923f82a4, 0xab1c5ed5,
        0xd807aa98, 0x12835b01, 0x243185be, 0x550c7dc3, 0x72be5d74, 0x80deb1fe, 0x9bdc06a7, 0xc19bf174,
        0xe49b69c1, 0xefbe4786, 0x0fc19dc6, 0x240ca1cc, 0x2de92c6f, 0x4a7484aa, 0x5cb0a9dc, 0x76f988da,
        0x983e5152, 0xa831c66d, 0xb00327c8, 0xbf597fc7, 0xc6e00bf3, 0xd5a79147, 0x06ca6351, 0x14292967,
        0x27b70a85, 0x2e1b2138, 0x4d2c6dfc, 0x53380d13, 0x650a7354, 0x766a0abb, 0x81c2c92e, 0x92722c85,
        0xa2bfe8a1, 0xa81a664b, 0xc24b8b70, 0xc76c51a3, 0xd192e819, 0xd6990624, 0xf40e3585, 0x106aa070,
        0x19a4c116, 0x1e376c08, 0x2748774c, 0x34b0bcb5, 0x391c0cb3, 0x4ed8aa4a, 0x5b9cca4f, 0x682e6ff3,
        0x748f82ee, 0x78a5636f, 0x84c87814, 0x8cc70208, 0x90befffa, 0xa4506ceb, 0xbef9a3f7, 0xc67178f2,
    }
    local H = {
        0x6a09e667, 0xbb67ae85, 0x3c6ef372, 0xa54ff53a,
        0x510e527f, 0x9b05688c, 0x1f83d9ab, 0x5be0cd19,
    }
    local data = {}
    for i = 1, #msg do data[i] = string.byte(msg, i) end
    local bits = #msg * 8
    table.insert(data, 0x80)
    while #data % 64 ~= 56 do table.insert(data, 0) end
    for i = 7, 0, -1 do
        table.insert(data, math.floor(bits / 2 ^ (i * 8)) % 256)
    end

    local function rr(x, n)
        return bit32.bor(bit32.rshift(x, n), bit32.lshift(x, 32 - n))
    end

    for off = 0, #data - 1, 64 do
        local w = {}
        for i = 0, 15 do
            local j = off + i * 4 + 1
            w[i] = bit32.bor(
                bit32.lshift(data[j] or 0, 24),
                bit32.lshift(data[j + 1] or 0, 16),
                bit32.lshift(data[j + 2] or 0, 8),
                data[j + 3] or 0
            )
        end
        for i = 16, 63 do
            local x = w[i - 15]
            local y = w[i - 2]
            local s0 = bit32.bxor(rr(x, 7), rr(x, 18), bit32.rshift(x, 3))
            local s1 = bit32.bxor(rr(y, 17), rr(y, 19), bit32.rshift(y, 10))
            w[i] = bit32.band(w[i - 16] + s0 + w[i - 7] + s1, M)
        end
        local a, b, c, d, e, f, g, h = H[1], H[2], H[3], H[4], H[5], H[6], H[7], H[8]
        for i = 0, 63 do
            local s1 = bit32.bxor(rr(e, 6), rr(e, 11), rr(e, 25))
            local ch = bit32.bxor(bit32.band(e, f), bit32.band(bit32.bnot(e), g))
            local t1 = bit32.band(h + s1 + ch + K[i + 1] + w[i], M)
            local s0 = bit32.bxor(rr(a, 2), rr(a, 13), rr(a, 22))
            local mj = bit32.bxor(bit32.band(a, b), bit32.band(a, c), bit32.band(b, c))
            local t2 = bit32.band(s0 + mj, M)
            h = g
            g = f
            f = e
            e = bit32.band(d + t1, M)
            d = c
            c = b
            b = a
            a = bit32.band(t1 + t2, M)
        end
        H[1] = bit32.band(H[1] + a, M)
        H[2] = bit32.band(H[2] + b, M)
        H[3] = bit32.band(H[3] + c, M)
        H[4] = bit32.band(H[4] + d, M)
        H[5] = bit32.band(H[5] + e, M)
        H[6] = bit32.band(H[6] + f, M)
        H[7] = bit32.band(H[7] + g, M)
        H[8] = bit32.band(H[8] + h, M)
    end

    local out = {}
    for i = 1, 8 do out[i] = string.format("%08x", H[i]) end
    return table.concat(out)
end

S.hashCache = {}
function hashOf(id)
    local h = S.hashCache[id]
    if not h then
        h = sha256hex(tostring(id))
        S.hashCache[id] = h
    end
    return h
end

-- two-button switch row, used by the players tab and the server list ---
function tabBtn(parent, text)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0, 0, 1, 0)
    b.AutomaticSize = Enum.AutomaticSize.X
    b.BackgroundColor3 = CLR.card
    b.BorderSizePixel = 0
    b.AutoButtonColor = false
    b.Font = Enum.Font.GothamBold
    b.TextSize = 14
    b.TextColor3 = Color3.fromRGB(224, 218, 240)
    b.Text = text
    b.Parent = parent
    corner(b, 7)
    pad(b, 12, 0, 12, 0)
    return b
end

function paintTabs(tbl, current)
    for k, btn in pairs(tbl) do
        if k == current then
            btn.BackgroundColor3 = CLR.pinkDim
            btn.TextColor3 = CLR.txt
        else
            btn.BackgroundColor3 = CLR.card
            btn.TextColor3 = Color3.fromRGB(226, 220, 242)
        end
    end
end

-- root ---------------------------------------------------------------
B.gui = Instance.new("ScreenGui")
B.gui.Name = "dragon0nxHub"
B.gui.ResetOnSpawn = false
B.gui.IgnoreGuiInset = true
B.gui.DisplayOrder = 999
B.gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
B.gui.Parent = game.CoreGui
STAGE = "gui parented"

B.glow = Instance.new("ImageLabel")
B.glow.Name = "Glow"
B.glow.Size = UDim2.new(0, 120, 0, 120)
B.glow.Position = UDim2.new(0, -30, 0, -30)
B.glow.BackgroundTransparency = 1
B.glow.Image = B.HEX
B.glow.ImageTransparency = 1
B.glow.Parent = B.gui

U.win = Instance.new("Frame")
U.win.Visible = true
U.win.Name = "Window"
U.win.Size = UDim2.fromOffset(560, 560)
U.win.Position = UDim2.fromOffset(70, 70)
U.win.BackgroundColor3 = CLR.bg
U.win.BackgroundTransparency = 0
U.win.BorderSizePixel = 0
U.win.Active = true
U.win.ClipsDescendants = true
U.win.Parent = B.gui
corner(U.win, 12)

B.shadow = Instance.new("Frame")
B.shadow.Size = UDim2.new(1, 0, 1, 0)
B.shadow.BackgroundColor3 = CLR.bg
B.shadow.BackgroundTransparency = 0
B.shadow.BorderSizePixel = 0
B.shadow.Parent = U.win
corner(B.shadow, 12)
B.shadowStroke = stroke(B.shadow, Color3.fromRGB(0, 0, 0), 1)
B.shadowStroke.Transparency = 0.55

B.grad = Instance.new("Frame")
B.grad.Name = "Veil"
B.grad.Size = UDim2.new(1, 0, 1, 0)
B.grad.BackgroundColor3 = Color3.fromRGB(4, 4, 6)
B.grad.BackgroundTransparency = 0.42
B.grad.BorderSizePixel = 0
B.grad.Parent = U.win
corner(B.grad, 12)

-- honeycomb background ----------------------------------------------
B.hexLayer = Instance.new("Frame")
B.hexLayer.Name = "Background"
B.hexLayer.Size = UDim2.new(1, 0, 1, 0)
B.hexLayer.BackgroundTransparency = 1
B.hexLayer.BorderSizePixel = 0
B.hexLayer.ClipsDescendants = true
B.hexLayer.ZIndex = 1
B.hexLayer.Parent = U.win
corner(B.hexLayer, 12)

S.hexBars = {}
S.hexMain = { bars = {}, z = 1 }
S.hexProf = { bars = {}, z = 40 }
S.hexClone = { bars = {}, z = 40 }
S.hexSides = { 0, 1, 5 }
S.themed = {}
S.themedLines = {}
S.shadeStrokes = {}

-- soft outer fade -----------------------------------------------------
-- every window carries a stack of border strokes in the window
-- background colour around its outside edge: solid and thin right at the
-- edge, wider and fainter further out, so the edge melts into the game
-- instead of stopping at a hard line. all of them are repainted whenever
-- the background colour slider moves, so the fade always matches it.
S.fades = {}

function paintFades()
    local keep = {}
    for _, e in ipairs(S.fades or {}) do
        if e.obj and e.obj.Parent then
            for _, s in ipairs(e.strokes) do
                if s.Parent then s.Color = CLR.bg end
            end
            table.insert(keep, e)
        end
    end
    S.fades = keep
end

function addFade(obj, reach, layers, strength)
    if not obj then return end
    reach = reach or 22
    strength = strength or 0.9
    -- one layer per pixel of reach (never fewer than 14), so the bands sit
    -- under a pixel apart and the edge reads as one smooth gradient
    layers = layers or math.max(14, math.ceil(reach))
    local keep = {}
    for _, e in ipairs(S.fades or {}) do
        if e.obj ~= obj and e.obj and e.obj.Parent then table.insert(keep, e) end
    end
    S.fades = keep
    for _, d in ipairs(obj:GetChildren()) do
        if d:IsA("UIStroke") and d:GetAttribute("dnxFade") then d:Destroy() end
    end
    local e = { obj = obj, strokes = {} }
    -- each layer is worked out backwards from the outside in. the fade
    -- follows a smoothstep curve: it leaves the solid window colour with
    -- no kink at the edge, eases down, and melts to nothing at the far end
    -- with no kink there either, so no hard outline or band shows anywhere
    local prevP = 1
    for i = layers, 1, -1 do
        local k = (layers - i + 1) / layers
        local ease = k * k * (3 - 2 * k)
        local P = 1 - strength * ease
        local s = Instance.new("UIStroke")
        s.Name = "dnxFade"
        s:SetAttribute("dnxFade", true)
        s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        s.LineJoinMode = Enum.LineJoinMode.Round
        s.Thickness = reach * (i / layers)
        s.Transparency = P / prevP
        s.Color = CLR.bg
        s.Parent = obj
        prevP = P
        table.insert(e.strokes, s)
    end
    table.insert(S.fades, e)
    paintFades()
end

-- honeycomb background ------------------------------------------------
-- one tidy lattice: pointy-top hexes on their exact grid (1.73205 is
-- sqrt(3), the column step that makes hexes interlock), and every side
-- is drawn once -- a cell only draws the three sides it shares with the
-- cell to its right and the two below it -- so the lines meet perfectly
-- and the wall reads as one clean honeycomb with no gaps or stray edges
function hexEdge(cx, cy, len, deg, host, band)
    local b = Instance.new("Frame")
    b.Size = UDim2.fromOffset(len + 1.5, 1)
    b.AnchorPoint = Vector2.new(0.5, 0.5)
    b.Position = UDim2.fromOffset(cx, cy)
    b.Rotation = deg
    b.BackgroundColor3 = CLR.hexline
    b.BorderSizePixel = 0
    b.BackgroundTransparency = 0.86
    b.ZIndex = band.z or 1
    b.Parent = host
    table.insert(S.hexBars, b)
    table.insert(band.bars, { b = b, x = cx, y = cy })
end

print("[dnx] step 2 (line 405)")
function hexCell(cx, cy, r, host, band)
    for k = 1, 3 do
        local i = S.hexSides[k]
        local a = math.rad(30 + 60 * i)
        local bb = math.rad(90 + 60 * i)
        local x1, y1 = cx + r * math.cos(a), cy + r * math.sin(a)
        local x2, y2 = cx + r * math.cos(bb), cy + r * math.sin(bb)
        hexEdge((x1 + x2) / 2, (y1 + y2) / 2, r, (150 + 60 * i) % 180, host, band)
    end
end

function hexBandSetup(band, w, h, r)
    band.bars = band.bars or {}
    band.cx, band.cy = w * 0.5, h * 0.5
    band.rx, band.ry = w * 0.42, h * 0.42
    band.r1 = math.max(r * 7.2, 44)
    band.r2 = math.max(r * 4.6, 28)
end

function buildHexes(host, w, h, r, band)
    band = band or S.hexMain
    band.bars = {}
    hexBandSetup(band, w, h, r)
    local stepX, stepY = r * 1.7320508075688772, r * 1.5
    local row = -1
    local y = -stepY
    while y < h + stepY do
        -- every other row shifts half a step across so the hexes lock
        -- together instead of lining up in columns
        local x = -stepX + (row % 2 == 1 and stepX / 2 or 0)
        while x < w + stepX do
            hexCell(x, y, r, host, band)
            x = x + stepX
        end
        y = y + stepY
        row = row + 1
    end
end
buildHexes(B.hexLayer, 620, 620, 38, S.hexMain)

B.TAU = math.pi * 2
S.hexClock = 0

function recolourHex(col)
    CLR.hexline = col
    for _, b in ipairs(S.hexBars) do
        if b.Parent then b.BackgroundColor3 = col end
    end
    -- repaint straight away so the slider feels instant
    if S.hexClock then
        pcall(function()
            if U.win and U.win.Visible then paintHexBand(S.hexMain, S.hexClock) end
            if S.hexProf and S.hexProf.bars and S.hexProf.bars[1] then paintHexBand(S.hexProf, S.hexClock) end
            if S.hexClone and S.hexClone.bars and S.hexClone.bars[1] then paintHexBand(S.hexClone, S.hexClock) end
        end)
    end
end

-- smooth light field ---------------------------------------------------
-- instead of one straight wave sweeping the wall, two soft lights drift
-- around the panel on slow looping paths, so the glow rolls across the
-- honeycomb in gentle patches and never jumps or travels in a straight
-- band, and the whole grid breathes in and out a touch so the dim areas
-- are never frozen. every edge eases between dim and bright with a
-- smooth falloff (no hard edge or step anywhere on the wall)
function paintHexBand(band, t)
    if not band or not band.bars[1] then return end
    local c = CLR.hexline
    local dr, dg, db = c.R * 0.36, c.G * 0.36, c.B * 0.36
    local hr = c.R + (1 - c.R) * 0.66
    local hg = c.G + (1 - c.G) * 0.66
    local hb = c.B + (1 - c.B) * 0.66
    local a1 = t * 0.55
    local a2 = t * 0.41 + 2.4
    local l1x = band.cx + math.sin(a1) * band.rx * 0.92
    local l1y = band.cy + math.sin(a1 * 1.37 + 1.2) * band.ry * 0.78
    local l2x = band.cx + math.sin(a2 * 1.21 + 0.7) * band.rx
    local l2y = band.cy + math.sin(a2) * band.ry * 0.85
    local inv1, inv2 = 1 / band.r1, 1 / band.r2
    local breath = 0.5 + 0.5 * math.sin(t * 0.52)
    local base = 0.16 + 0.10 * breath
    for i = 1, #band.bars do
        local e = band.bars[i]
        local bar = e.b
        if bar.Parent then
            local dx, dy = e.x - l1x, e.y - l1y
            local f = 1 - math.sqrt(dx * dx + dy * dy) * inv1
            if f < 0 then f = 0 else f = f * f * (3 - 2 * f) end
            dx, dy = e.x - l2x, e.y - l2y
            local g = 1 - math.sqrt(dx * dx + dy * dy) * inv2
            if g < 0 then g = 0 else g = g * g * (3 - 2 * g) end
            local v = base + f * 0.66 + g * 0.34
            if v > 1 then v = 1 end
            bar.BackgroundColor3 = Color3.new(dr + (hr - dr) * v, dg + (hg - dg) * v, db + (hb - db) * v)
            bar.BackgroundTransparency = 0.90 - 0.60 * v
        end
    end
end

_G.dragon0nxHexThread = task.spawn(function()
    local acc = 0
    while B.gui.Parent do
        local dt = RunService.Heartbeat:Wait()
        acc = acc + dt
        S.hexClock = S.hexClock + dt
        if acc > 0.033 then
            acc = 0
            local t = S.hexClock
            if U.win and U.win.Visible and paintHexBand then paintHexBand(S.hexMain, t) end
            local pg = game.CoreGui:FindFirstChild("dragon0nxProfile")
            if pg and pg.Enabled then paintHexBand(S.hexProf, t) end
            local cg = game.CoreGui:FindFirstChild("dragon0nxClones")
            if cg and cg.Enabled then paintHexBand(S.hexClone, t) end
        end
    end
end)

addFade(U.win, 22, 20, 0.9)

-- theme border on its own sheet above the fade, so the fade layers can
-- never dim it: a crisp line that follows the theme colour
B.winBorder = Instance.new("Frame")
B.winBorder.Name = "Border"
B.winBorder.Position = UDim2.fromOffset(1, 1)
B.winBorder.Size = UDim2.new(1, -2, 1, -2)
B.winBorder.BackgroundTransparency = 1
B.winBorder.BorderSizePixel = 0
B.winBorder.Active = false
B.winBorder.ZIndex = 60
B.winBorder.Parent = U.win
corner(B.winBorder, 11)
B.winStroke = stroke(B.winBorder, CLR.pink, 1.5)

-- U.header -------------------------------------------------------------
U.header = Instance.new("Frame")
U.header.Name = "Header"
U.header.Size = UDim2.new(1, 0, 0, 62)
U.header.BackgroundTransparency = 1
U.header.Parent = U.win

B.logo = Instance.new("Frame")
B.logo.Size = UDim2.fromOffset(24, 24)
B.logo.Position = UDim2.fromOffset(16, 10)
B.logo.BackgroundColor3 = CLR.pink
B.logo.BackgroundTransparency = 0.82
B.logo.BorderSizePixel = 0
B.logo.Parent = U.header
B.logo.ZIndex = 5
corner(B.logo, 7)
B.logoStroke = stroke(B.logo, CLR.pink, 1)

B.logoText = Instance.new("TextLabel")
B.logoText.Size = UDim2.new(1, 0, 1, 0)
B.logoText.BackgroundTransparency = 1
B.logoText.Font = Enum.Font.GothamBold
B.logoText.TextSize = 12
B.logoText.TextColor3 = CLR.pink
B.logoText.Text = "o"
B.logoText.Parent = B.logo
B.logoText.ZIndex = 6

B.brand = Instance.new("TextLabel")
B.brand.Size = UDim2.new(0, 180, 0, 16)
B.brand.Position = UDim2.fromOffset(50, 8)
B.brand.BackgroundTransparency = 1
B.brand.Font = Enum.Font.GothamBold
B.brand.TextSize = 13
B.brand.TextXAlignment = Enum.TextXAlignment.Left
B.brand.TextColor3 = CLR.txt
B.brand.TextTruncate = Enum.TextTruncate.AtEnd
-- the hub's own name, fixed (no longer the runner's display name)
local HUB_NAME = "Onyx"
B.brand.Text = HUB_NAME
B.brand.Parent = U.header
B.brand.ZIndex = 5

-- the two title-row buttons. They call through B because the functions they
-- need (freecam, stop all) are defined much further down the file
local fcBtn, stopBtn
do
    local function hdrBtn(txt, xoff, colour)
        local b = Instance.new("TextButton")
        b.Size = UDim2.fromOffset(74, 17)
        b.Position = UDim2.fromOffset(xoff, 6)
        b.BackgroundColor3 = CLR.bg
        b.BackgroundTransparency = 0.2
        b.BorderSizePixel = 0
        b.Font = Enum.Font.GothamBold
        b.TextSize = 10
        b.TextColor3 = colour
        b.Text = txt
        b.AutoButtonColor = false
        b.Parent = U.header
        b.ZIndex = 7
        corner(b, 5)
        return b
    end
    stopBtn = hdrBtn("STOP ALL", 0, CLR.txt)
    fcBtn = hdrBtn("FREECAM", 0, CLR.txt)
    -- the pair sits under the attached dot and the X, not in the top corner
    stopBtn.Position = UDim2.new(1, -90, 0, 40)
    fcBtn.Position = UDim2.new(1, -164, 0, 40)
    stopBtn.MouseButton1Click:Connect(function()
        if B.stopAll then pcall(B.stopAll) end
    end)
    fcBtn.MouseButton1Click:Connect(function()
        if B.fcToggle then pcall(B.fcToggle) end
    end)
end

B.ver = Instance.new("TextLabel")
B.ver.Size = UDim2.new(0, 330, 0, 12)
B.ver.Position = UDim2.fromOffset(50, 24)
B.ver.BackgroundTransparency = 1
B.ver.Font = Enum.Font.GothamBold
B.ver.TextSize = 11
B.ver.TextXAlignment = Enum.TextXAlignment.Left
B.ver.TextColor3 = Color3.fromRGB(206, 200, 222)
B.ver.Text = "script engine  ·  " .. HUB_VER .. "  ·  Dragon0nx_ on discord"

-- outdated check: version.txt sits beside this script on GitHub
do
    task.spawn(function()
        local bases = {
            "https://raw.githubusercontent.com/dragon0nx/dragon0nx-hub/main/version.txt",
            "https://raw.githubusercontent.com/dragon0nx/dragon0nx-hub/main/version.txt",
            "https://raw.githubusercontent.com/dragon0nx/dragon0nx-hub/master/version.txt",
            "https://raw.githubusercontent.com/dragon0nx/hub/main/version.txt",
            "https://raw.githubusercontent.com/Dragon0nx/dragon0nx-hub/main/version.txt",
        }
        local txt = nil
        for _, u in ipairs(bases) do
            local ok, r = pcall(function() return game:HttpGet(u .. "?t=" .. tostring(math.floor(tick()))) end)
            if ok and type(r) == "string" and string.find(r, "%d") then txt = r break end
        end
        if txt then
            local r1, r2 = string.match(txt, "(%d+)%.(%d+)")
            local m1, m2 = string.match(HUB_VER, "(%d+)%.(%d+)")
            if r1 and m1 then
                r1 = tonumber(r1); r2 = tonumber(r2 or 0)
                m1 = tonumber(m1); m2 = tonumber(m2 or 0)
                if r1 > m1 or (r1 == m1 and r2 > m2) then
                    pcall(function()
                        if B.ver and B.ver.Parent then
                            B.ver.Text = "OLD COPY " .. HUB_VER .. "  -  newest is v" .. tostring(r1) .. "." .. tostring(r2)
                            B.ver.TextColor3 = CLR.red
                            B.ver.TextSize = 12
                        end
                        if U.win then
                            local w = Instance.new("TextLabel")
                            w.Name = "OldCopyWarn"
                            w.Size = UDim2.new(1, -30, 0, 40)
                            w.Position = UDim2.fromOffset(15, 62)
                            w.BackgroundColor3 = CLR.pinkDim
                            w.BackgroundTransparency = 0.02
                            w.BorderSizePixel = 0
                            w.Font = Enum.Font.GothamBold
                            w.TextSize = 12
                            w.TextWrapped = true
                            w.TextColor3 = CLR.red
                            w.Text = "YOU ARE ON AN OLD COPY " .. HUB_VER .. ". Put ?v=" .. tostring(r1) .. "." .. tostring(r2) .. " on the end of the loadstring link, then rejoin."
                            w.ZIndex = 60
                            w.Parent = U.win
                            corner(w, 8)
                            stroke(w, CLR.red, 1)
                        end
                    end)
                end
            end
        end
    end)
end
B.ver.Parent = U.header
B.ver.ZIndex = 5

B.dot = Instance.new("Frame")
B.dot.Size = UDim2.fromOffset(6, 6)
B.dot.Position = UDim2.new(1, -142, 0, 19)
B.dot.BackgroundColor3 = CLR.green
B.dot.BorderSizePixel = 0
B.dot.Parent = U.header
B.dot.ZIndex = 5
corner(B.dot, 3)

B.dotLabel = Instance.new("TextLabel")
B.dotLabel.Size = UDim2.fromOffset(60, 12)
B.dotLabel.Position = UDim2.new(1, -132, 0, 16)
B.dotLabel.BackgroundTransparency = 1
B.dotLabel.Font = Enum.Font.Gotham
B.dotLabel.TextSize = 11
B.dotLabel.TextXAlignment = Enum.TextXAlignment.Left
B.dotLabel.TextColor3 = CLR.muted
B.dotLabel.Text = "attached"
B.dotLabel.Parent = U.header
B.dotLabel.ZIndex = 5

function winBtn(x, label)
    local b = Instance.new("TextButton")
    b.Size = UDim2.fromOffset(26, 26)
    b.Position = UDim2.new(1, x, 0, 9)
    b.BackgroundColor3 = CLR.card
    b.BackgroundTransparency = 0.35
    b.BorderSizePixel = 0
    b.AutoButtonColor = false
    b.Font = Enum.Font.GothamBold
    b.TextSize = 13
    b.TextColor3 = CLR.muted
    b.Text = label
    b.ZIndex = 6
    b.Parent = U.header
    corner(b, 7)
    b.MouseEnter:Connect(function() b.TextColor3 = CLR.txt; b.BackgroundTransparency = 0.1 end)
    b.MouseLeave:Connect(function() b.TextColor3 = CLR.muted; b.BackgroundTransparency = 0.35 end)
    return b
end

B.minBtn = winBtn(-72, "_")
B.closeBtn = winBtn(-42, "X")
B.closeBtn.MouseEnter:Connect(function() B.closeBtn.TextColor3 = CLR.red end)

-- shortcut pill
B.keyPill = Instance.new("TextLabel")
B.keyPill.Size = UDim2.fromOffset(46, 18)
B.keyPill.Position = UDim2.new(1, -40, 1, -26)
B.keyPill.BackgroundColor3 = CLR.card
B.keyPill.BackgroundTransparency = 0.2
B.keyPill.BorderSizePixel = 0
B.keyPill.Font = Enum.Font.GothamBold
B.keyPill.TextSize = 11
B.keyPill.TextColor3 = CLR.muted
B.keyPill.Text = "J HIDE"
B.keyPill.Parent = U.win
corner(B.keyPill, 6)
stroke(B.keyPill, CLR.line, 1)

-- sidebar ------------------------------------------------------------
B.side = Instance.new("Frame")
B.side.Name = "Sidebar"
B.side.Size = UDim2.new(0, 152, 1, -62)
B.side.Position = UDim2.fromOffset(0, 62)
B.side.BackgroundColor3 = CLR.panel
B.side.BackgroundTransparency = 0.05
B.side.BorderSizePixel = 0
B.side.Parent = U.win

B.sidePad = pad(B.side, 10, 12, 10, 12)

B.navHolder = Instance.new("Frame")
B.navHolder.Size = UDim2.new(1, 0, 1, 0)
B.navHolder.BackgroundTransparency = 1
B.navHolder.Parent = B.side

B.navList = list(B.navHolder, 4)

B.main = Instance.new("Frame")
B.main.Name = "Main"
B.main.Size = UDim2.new(1, -152, 1, -62)
B.main.Position = UDim2.fromOffset(152, 62)
B.main.BackgroundTransparency = 1
B.main.Parent = U.win
pad(B.main, 14, 4, 14, 10)

B.pageTitle = Instance.new("TextLabel")
B.pageTitle.Size = UDim2.new(1, 0, 0, 22)
B.pageTitle.BackgroundTransparency = 1
B.pageTitle.Font = Enum.Font.GothamBold
B.pageTitle.TextSize = 16
B.pageTitle.TextXAlignment = Enum.TextXAlignment.Left
B.pageTitle.TextColor3 = CLR.txt
B.pageTitle.Text = "home"
B.pageTitle.Parent = B.main

U.searchBox = Instance.new("TextBox")
U.searchBox.Name = "Search"
U.searchBox.Size = UDim2.new(1, 0, 0, 30)
U.searchBox.Position = UDim2.fromOffset(0, 26)
U.searchBox.BackgroundColor3 = CLR.card
U.searchBox.BackgroundTransparency = 0.02
U.searchBox.BorderSizePixel = 0
U.searchBox.Font = Enum.Font.Gotham
U.searchBox.TextSize = 13
U.searchBox.TextColor3 = CLR.txt
U.searchBox.PlaceholderColor3 = Color3.fromRGB(204, 198, 222)
U.searchBox.PlaceholderText = "search commands..."
U.searchBox.Text = ""
U.searchBox.ClearTextOnFocus = false
U.searchBox.TextXAlignment = Enum.TextXAlignment.Left
U.searchBox.Parent = B.main
corner(U.searchBox, 8)
stroke(U.searchBox, CLR.line, 1)
pad(U.searchBox, 10, 0, 8, 0)

B.cmdHome = Instance.new("ScrollingFrame")
U.body = B.cmdHome
B.cmdHome.Visible = false
U.body.Name = "Body"
U.body.Size = UDim2.new(1, 0, 1, -96)
U.body.Position = UDim2.fromOffset(0, 94)
U.body.BackgroundTransparency = 1
U.body.BorderSizePixel = 0
U.body.ScrollBarThickness = 3
U.body.ScrollBarImageColor3 = CLR.line
U.body.CanvasSize = UDim2.new(0, 0, 0, 0)
U.body.AutomaticCanvasSize = Enum.AutomaticSize.Y
U.body.Parent = B.main
pad(U.body, 0, 0, 6, 0)

B.bodyList = list(U.body, 7)
B.bodyList.SortOrder = Enum.SortOrder.LayoutOrder

S.order = 0
S.commandCards = {}

function section(text, parent)
    S.order = S.order + 1
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, 0, 0, 16)
    l.BackgroundTransparency = 1
    l.Font = Enum.Font.GothamBold
    l.TextSize = 11
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.TextColor3 = CLR.muted
    l.Text = string.upper(text)
    l.LayoutOrder = S.order
    l.Parent = parent or U.body
    return l
end

function tile(name, parentFrame, clickFn)
    S.order = S.order + 1
    local b = Instance.new("TextButton")
    b.Name = name
    b.Size = UDim2.new(0.5, -4, 0, 54)
    b.BackgroundColor3 = CLR.card
    b.BackgroundTransparency = 0.15
    b.BorderSizePixel = 0
    b.AutoButtonColor = false
    b.Font = Enum.Font.GothamBold
    b.TextSize = 12
    b.TextColor3 = CLR.txt
    b.Text = name
    b.LayoutOrder = S.order
    b.Parent = parentFrame
    corner(b, 9)
    stroke(b, CLR.line, 1)
    table.insert(S.hoverCards, b)
    b.MouseEnter:Connect(function()
        b.BackgroundColor3 = CLR.pink
        b.BackgroundTransparency = 0.62
    end)
    b.MouseLeave:Connect(function()
        b.BackgroundColor3 = CLR.card
        b.BackgroundTransparency = 0.15
    end)
    b.MouseButton1Click:Connect(function() clickFn(name) end)
    table.insert(S.themed, b)
    return b
end

B.firstRun = false
B.favorites = {}
S.favFile = "dragon0nx_favourites.txt"
function saveFavs()
    local out = {}
    for k, v in pairs(B.favorites) do
        if v then table.insert(out, k) end
    end
    pcall(function() writefile(S.favFile, table.concat(out, string.char(10))) end)
end
pcall(function()
    local raw = readfile(S.favFile)
    if not raw or raw == "" then return end
    for line in string.gmatch(raw, "[^%c]+") do
        B.favorites[string.lower(line)] = true
    end
end)

B.favOrder = {}
S.favOrderFile = "dragon0nx_favorder.txt"
function saveFavOrder()
    local out = {}
    for _, k in ipairs(B.favOrder) do
        if B.favorites[k] then table.insert(out, k) end
    end
    pcall(function() writefile(S.favOrderFile, table.concat(out, string.char(10))) end)
end
pcall(function()
    local raw = readfile(S.favOrderFile)
    if not raw or raw == "" then return end
    for line in string.gmatch(raw, "[^%c]+") do
        table.insert(B.favOrder, string.lower(line))
    end
end)

-- two little arrows where the grip dots used to be: press one and the row
-- walks a single place up or down its own list. No dragging, no layout surgery.
function S.arrowGrip(parent, w, onUp, onDown)
    local box = Instance.new("Frame")
    box.Name = "Grip"
    box.Size = UDim2.new(0, w or 22, 1, 0)
    box.Position = UDim2.fromOffset(0, 0)
    box.BackgroundTransparency = 1
    box.BorderSizePixel = 0
    box.ZIndex = 60
    box.Parent = parent
    local function arrow(up, y)
        local b = Instance.new("TextButton")
        b.Name = up and "ArrowUp" or "ArrowDown"
        b.Size = UDim2.new(1, 0, 0.44, 0)
        b.Position = UDim2.new(0, 0, y, 0)
        b.BackgroundTransparency = 1
        b.BorderSizePixel = 0
        b.AutoButtonColor = false
        b.Active = true
        b.Selectable = false
        b.Font = Enum.Font.GothamBold
        b.TextSize = 36
        b.TextYAlignment = Enum.TextYAlignment.Center
        b.TextColor3 = CLR.pink
        b.Text = up and "\226\150\178" or "\226\150\188"
        b.ZIndex = 61
        b.Parent = box
        S.tints[b] = function()
            b.TextColor3 = CLR.pink
            return true
        end
        b.MouseButton1Click:Connect(function()
            pcall(function()
                if up then onUp() else onDown() end
            end)
        end)
        return b
    end
    arrow(true, 0.02)
    arrow(false, 0.54)
    return box
end



B.hotkeys = {}
B.capturing = false
B.capturingKey = nil
B.captureStop = nil
S.hotkeyFile = "dragon0nx_hotkeys.txt"
S.hotkeyPaint = {}

function saveHotkeys()
    local out = {}
    for k, v in pairs(B.hotkeys) do
        if v then table.insert(out, k .. "=" .. v.Name) end
    end
    pcall(function() writefile(S.hotkeyFile, table.concat(out, string.char(10))) end)
end

function repaintHotkeys()
    for k, list in pairs(S.hotkeyPaint) do
        local keep = {}
        for _, fn in ipairs(list) do
            if fn() then table.insert(keep, fn) end
        end
        S.hotkeyPaint[k] = keep
    end
end

pcall(function()
    local raw = readfile(S.hotkeyFile)
    if not raw or raw == "" then return end
    for line in string.gmatch(raw, "[^%c]+") do
        local k, codeName = string.match(line, "^(.-)=(.*)$")
        if k and codeName then
            local ok, code = pcall(function() return Enum.KeyCode[codeName] end)
            if ok and code then B.hotkeys[string.lower(k)] = code end
        end
    end
end)

-- settings persistence ---------------------------------------------
S.setFile = "dragon0nx_settings.txt"
S.setBak = "dragon0nx_settings_mirror.txt"
S.memKey = "dragon0nx_settings_mem"
S.haveWrite = (type(writefile) == "function") and (type(readfile) == "function")
S.profPos = nil
S.themeIdx = 1
S.scaleIdx = 2
S.extraBg = {}
S.extraLn = {}

S.fmtHex = function(col)
    if typeof(col) ~= "Color3" then return nil end
    local r = math.floor(col.R * 255)
    local g = math.floor(col.G * 255)
    local b = math.floor(col.B * 255)
    return string.format("#%02x%02x%02x", r, g, b)
end

S.parseHex = function(raw)
    local s = string.gsub(tostring(raw or ""), "#", "")
    if #s ~= 6 then return nil end
    local r = tonumber(string.sub(s, 1, 2), 16)
    local g = tonumber(string.sub(s, 3, 4), 16)
    local b = tonumber(string.sub(s, 5, 6), 16)
    if not r or not g or not b then return nil end
    return Color3.fromRGB(r, g, b)
end

S.saveSettings = function()
    if S.dragging then return end
    local lines = {}
    if U.win then
        local wp = U.win.Position
        table.insert(lines, "win=" .. math.floor(wp.X.Offset) .. "," .. math.floor(wp.Y.Offset))
    end
    if S.profPos then
        table.insert(lines, "prof=" .. math.floor(S.profPos.X) .. "," .. math.floor(S.profPos.Y))
    end
    table.insert(lines, "theme=" .. tostring(S.themeIdx))
    if S.themeHex then table.insert(lines, "themehex=" .. S.themeHex) end
    table.insert(lines, "scale=" .. tostring(S.scaleIdx))
    local bg = S.fmtHex(CLR.bg)
    local ln = S.fmtHex(CLR.hexline)
    if bg then table.insert(lines, "bg=" .. bg) end
    if ln then table.insert(lines, "line=" .. ln) end
    if #S.extraBg > 0 then table.insert(lines, "bgs=" .. table.concat(S.extraBg, ",")) end
    if #S.extraLn > 0 then table.insert(lines, "lns=" .. table.concat(S.extraLn, ",")) end
    table.insert(lines, "bubble=" .. (B.bubbleOn and "1" or "0"))
    table.insert(lines, "plates=" .. (B.plates and "1" or "0"))
    table.insert(lines, "faceme=" .. (B.faceMe and "1" or "0"))
    table.insert(lines, "bubsize=" .. tostring(B.bubSizeKey or "m"))
    table.insert(lines, "freecam=" .. (B.freeCam and "1" or "0"))
    table.insert(lines, "zoom=" .. (B.zoomOn and "1" or "0"))
    table.insert(lines, "zoomm=" .. tostring(B.zoomMult or 2))
    if type(wpSaveLine) == "function" then
        local wline = wpSaveLine()
        if wline and wline ~= "" then table.insert(lines, "wps=" .. wline) end
    end
    local text = table.concat(lines, string.char(10))
    _G[S.memKey] = text
    if S.haveWrite then
        local ok = pcall(writefile, S.setFile, text)
        pcall(writefile, S.setBak, text)
        if not ok and not S.warnedSave then
            S.warnedSave = true
            print("dragon0nx: the settings file could not be written")
        end
    elseif not S.warnedSave then
        S.warnedSave = true
        print("dragon0nx: this executor has no writefile - settings last for this session only")
    end
end

S.saved = {}
S.readSet = function(path)
    local t = {}
    local function eat(raw)
        if not raw or raw == "" then return end
        for line in string.gmatch(raw, "[^%c]+") do
            local k, v = string.match(line, "^(.-)=(.*)$")
            if k and v and v ~= "" then t[k] = v end
        end
    end
    pcall(function() eat(readfile(path)) end)
    eat(_G[S.memKey])
    return t
end
pcall(function()
    local a = S.readSet(S.setFile)
    local b = S.readSet(S.setBak)
    local na, nb = 0, 0
    for _ in pairs(a) do na = na + 1 end
    for _ in pairs(b) do nb = nb + 1 end
    S.saved = (nb > na) and b or a
end)

S.splitPos = function(str)
    local x, y = string.match(tostring(str or ""), "^(%-?%d+),(%-?%d+)$")
    if not x then return nil end
    return tonumber(x), tonumber(y)
end

if S.saved.bgs then
    for hex in string.gmatch(S.saved.bgs, "#%x%x%x%x%x%x") do
        if #S.extraBg < 24 then table.insert(S.extraBg, hex) end
    end
end
if S.saved.lns then
    for hex in string.gmatch(S.saved.lns, "#%x%x%x%x%x%x") do
        if #S.extraLn < 24 then table.insert(S.extraLn, hex) end
    end
end

S.cardRows = {}
local rebuildFavorites
S.cardActions = {}
S.cardMeta = {}
S.mirrors = {}

print("[dnx] step 3 (line 1024)")
function stateIsBool(text)
    return text == "ON" or text == "OFF" or text == "Enabled" or text == "Disabled" or text == "rounded" or text == "square"
end

function stateIsOn(text)
    return text == "ON" or text == "Enabled" or text == "rounded"
end

function layoutCard(row, bool)
    local nm = row:FindFirstChild("Title")
    local st = row:FindFirstChild("State")
    local isVal = row.Size and row.Size.Y.Offset >= 70
    if nm then
        if bool then
            nm.Position = UDim2.fromOffset(12, isVal and 8 or 13)
            nm.Size = UDim2.new(1, -130, 0, 20)
            nm.TextSize = isVal and 14 or 15
        else
            nm.Position = UDim2.fromOffset(12, 8)
            nm.Size = UDim2.new(1, -130, 0, 14)
            nm.TextSize = 13
        end
    end
    if st then st.Visible = not bool end
end


do
    local baseLayoutCard = layoutCard
    layoutCard = function(row, b)
        baseLayoutCard(row, b)
        local off = row:GetAttribute("gripOff")
        if off and off > 0 then
            for _, ch in ipairs(row:GetChildren()) do
                if ch:IsA("GuiObject") and ch.Position.X.Scale == 0 then
                    local x0 = ch.Position.X.Offset
                    if x0 >= 0 and x0 < 40 and ch.Name ~= "Grip" and ch.Name ~= "Hit" then
                        local bx = ch:GetAttribute("gbx")
                        if bx == nil then
                            bx = x0
                            ch:SetAttribute("gbx", bx)
                        end
                        ch.Position = UDim2.fromOffset(bx + off, ch.Position.Y.Offset)
                        if ch.Size.X.Scale == 1 then
                            local bw = ch:GetAttribute("gbw")
                            if bw == nil then
                                bw = ch.Size.X.Offset
                                ch:SetAttribute("gbw", bw)
                            end
                            ch.Size = UDim2.new(1, bw - off, ch.Size.Y.Scale, ch.Size.Y.Offset)
                        end
                    end
                end
            end
        end
    end
end

function card(name, state, onclick, isValue, label, def, parent, favMode, opts)
    local key = string.lower(name)
    opts = opts or {}
    S.order = S.order + 1
    local row = Instance.new("Frame")
    row.Name = name
    row.Size = UDim2.new(1, 0, 0, isValue and 76 or 46)
    row.BackgroundColor3 = CLR.card
    row.BackgroundTransparency = 0.02
    row.BorderSizePixel = 0
    row.LayoutOrder = S.order
    row.Parent = parent or U.body
    corner(row, 9)
    local s = stroke(row, CLR.line, 1)

    -- click layer sits above the text but below the box and buttons
    local hit = Instance.new("TextButton")
    hit.Name = "Hit"
    hit.Size = UDim2.new(1, 0, 1, 0)
    hit.BackgroundTransparency = 1
    hit.Text = ""
    hit.AutoButtonColor = false
    hit.ZIndex = 3
    hit.Parent = row
    if not favMode then
        table.insert(S.commandCards, { row = row, name = key })
        S.cardActions[key] = opts.hotkey or onclick
        S.cardMeta[key] = { name = name, isValue = isValue, label = label, def = def }
        S.cardRows[key] = row
    end
    table.insert(S.themed, row)
    table.insert(S.themedLines, s)
    table.insert(S.hoverCards, row)
    hit.MouseEnter:Connect(function()
        row.BackgroundColor3 = CLR.pink
        row.BackgroundTransparency = 0.62
    end)
    hit.MouseLeave:Connect(function()
        row.BackgroundColor3 = CLR.card
        row.BackgroundTransparency = 0.02
    end)

    local nameLbl = Instance.new("TextLabel")
    nameLbl.Name = "Title"
    nameLbl.Size = UDim2.new(1, -130, 0, 14)
    nameLbl.Position = UDim2.fromOffset(12, 8)
    nameLbl.BackgroundTransparency = 1
    nameLbl.Font = Enum.Font.GothamBold
    nameLbl.TextSize = 13
    nameLbl.TextXAlignment = Enum.TextXAlignment.Left
    nameLbl.TextYAlignment = Enum.TextYAlignment.Center
    nameLbl.TextTruncate = Enum.TextTruncate.AtEnd
    nameLbl.TextColor3 = CLR.txt
    nameLbl.Text = name
    nameLbl.ZIndex = 2
    nameLbl.Parent = row

    local stateLbl = Instance.new("TextLabel")
    stateLbl.Name = "State"
    stateLbl.Size = UDim2.new(1, -110, 0, 12)
    stateLbl.Position = UDim2.fromOffset(12, 23)
    stateLbl.BackgroundTransparency = 1
    stateLbl.Font = Enum.Font.Gotham
    stateLbl.TextSize = 11
    stateLbl.TextXAlignment = Enum.TextXAlignment.Left
    stateLbl.TextColor3 = CLR.muted
    stateLbl.Text = state
    stateLbl.ZIndex = 2
    stateLbl.Parent = row
    layoutCard(row, stateIsBool(state))

    local dots = Instance.new("TextButton")
    dots.Size = UDim2.fromOffset(32, 22)
    dots.Position = UDim2.new(1, -42, 0, 12)
    dots.BackgroundColor3 = CLR.panel
    dots.BackgroundTransparency = 0.2
    dots.BorderSizePixel = 0
    dots.AutoButtonColor = false
    dots.Font = Enum.Font.GothamBold
    dots.TextSize = 12
    dots.TextColor3 = CLR.txt
    dots.Text = "..."
    dots.ZIndex = 4
    dots.Parent = row
    corner(dots, 6)
    table.insert(S.themed, dots)
    local dotsStroke = stroke(dots, CLR.line, 1)
    table.insert(S.themedLines, dotsStroke)

    local function paintKey()
        if not dots.Parent then return false end
        if B.capturingKey == key then return true end
        local code = B.hotkeys[key]
        dots.Text = code and string.upper(code.Name) or "..."
        dots.TextColor3 = code and CLR.pink or CLR.txt
        dots.BackgroundTransparency = code and 0.5 or 0.2
        return true
    end
    paintKey()
    S.hotkeyPaint[key] = S.hotkeyPaint[key] or {}
    table.insert(S.hotkeyPaint[key], paintKey)
    dots.MouseButton1Click:Connect(function()
            if B.captureStop then B.captureStop() end
            B.capturingKey = key
            B.capturing = true
            dots.Text = "key"
            dots.TextColor3 = CLR.pink
            dots.BackgroundTransparency = 0.5
            local conn
            local settled = false
            local function stop()
                if settled then return end
                settled = true
                B.capturing = false
                B.capturingKey = nil
                B.captureStop = nil
                if conn then conn:Disconnect() end
                saveHotkeys()
                repaintHotkeys()
            end
            B.captureStop = stop
            -- the gameProcessed flag is ignored on purpose here: clicking this
            -- button leaves the GUI focused, and Roblox then marks every key
            -- press as processed, which is why nothing ever got bound.
            conn = UIS.InputBegan:Connect(function(k)
                if k.UserInputType ~= Enum.UserInputType.Keyboard then return end
                local code = k.KeyCode
                if code == Enum.KeyCode.Unknown then return end
                if code == Enum.KeyCode.Escape then
                    stop()
                    return
                end
                if code == Enum.KeyCode.Delete or code == Enum.KeyCode.Backspace then
                    B.hotkeys[key] = nil
                else
                    for other, oc in pairs(B.hotkeys) do
                        if oc == code and other ~= key then B.hotkeys[other] = nil; _G.dnxClashName = other end
                    end
                    do local _cw = _G.dnxClashName; _G.dnxClashName = nil; if not _cw then for _k2, _c2 in pairs(B.hotkeys) do if _c2 == code and _k2 ~= key then _cw = _k2 end end end; B.hotkeys[key] = code; if _cw and say then pcall(say, "key already used by " .. tostring(_cw) .. " - bound here now", true) end end
                end
                stop()
            end)
            task.delay(8, function() stop() end)
        end)

    local box
    if isValue then
        local subRow = Instance.new("Frame")
        subRow.Size = UDim2.new(1, -24, 0, 22)
        subRow.Position = UDim2.fromOffset(12, 44)
        subRow.BackgroundTransparency = 1
        subRow.ZIndex = 4
        subRow.Parent = row

        local subLbl = Instance.new("TextLabel")
        subLbl.Size = UDim2.new(1, -150, 1, 0)
        subLbl.BackgroundTransparency = 1
        subLbl.Font = Enum.Font.GothamBold
        subLbl.TextSize = 11
        subLbl.TextXAlignment = Enum.TextXAlignment.Left
        subLbl.TextColor3 = CLR.muted
        subLbl.Text = label or name
        subLbl.Parent = subRow

        box = Instance.new("TextBox")
        box.Name = "Value"
        box.Size = UDim2.fromOffset(58, 22)
        box.Position = UDim2.new(1, -118, 0, 0)
        box.BackgroundColor3 = CLR.panel
        box.BackgroundTransparency = 0.15
        box.BorderSizePixel = 0
        box.Font = Enum.Font.Gotham
        box.TextSize = 11
        box.TextColor3 = CLR.txt
        box.Text = tostring(def)
        box.ClearTextOnFocus = false
        box.ZIndex = 5
        box.Parent = subRow
        corner(box, 6)
        table.insert(S.themed, box)
        table.insert(S.themedLines, stroke(box, CLR.line, 1))

        local reset = Instance.new("TextButton")
        reset.Size = UDim2.fromOffset(54, 22)
        reset.Position = UDim2.new(1, -56, 0, 0)
        reset.BackgroundColor3 = CLR.panel
        reset.BackgroundTransparency = 0.15
        reset.BorderSizePixel = 0
        reset.AutoButtonColor = false
        reset.Font = Enum.Font.GothamBold
        reset.TextSize = 11
        reset.TextColor3 = CLR.muted
        reset.Text = "RESET"
        reset.ZIndex = 5
        reset.Parent = subRow
        corner(reset, 6)
        table.insert(S.themed, reset)
        table.insert(S.themedLines, stroke(reset, CLR.line, 1))
        reset.MouseButton1Click:Connect(function()
            box.Text = tostring(def)
        end)
    end

    if onclick then
        local handler = opts.onHit or onclick
        hit.MouseButton1Click:Connect(function()
            guardLine("card " .. key, handler)
        end)
        if isValue then
            box:GetPropertyChangedSignal("Text"):Connect(function()
                if B.firstRun then return end
                guardLine("card " .. key, opts.onType or onclick)
            end)
        end
    end

    local star = Instance.new("TextButton")
    star.Name = "Star"
    star.Size = UDim2.fromOffset(24, 24)
    star.Position = UDim2.new(1, -66, 0, isValue and 8 or 11)
    star.BackgroundTransparency = 1
    star.AutoButtonColor = false
    star.Font = Enum.Font.GothamBold
    star.TextSize = 18
    star.TextColor3 = CLR.txt
    star.Text = "★"
    star.ZIndex = 4
    star.Parent = row

    local function paintStar()
        star.TextColor3 = B.favorites[key] and CLR.pink or CLR.txt
        star.TextTransparency = B.favorites[key] and 0 or 0.35
    end
    S.tints[star] = paintStar
    paintStar()
    if favMode then
        S.mirrors[key] = S.mirrors[key] or {}
        table.insert(S.mirrors[key], row)
    end
    star.MouseButton1Click:Connect(function()
        B.favorites[key] = (not B.favorites[key]) and true or nil
        paintStar()
        saveFavs()
        rebuildFavorites()
    end)

    local sw = Instance.new("Frame")
    sw.Name = "Switch"
    sw.Size = UDim2.fromOffset(38, 20)
    sw.Position = UDim2.new(1, -112, 0, isValue and 10 or 13)
    sw.BackgroundColor3 = CLR.card
    sw.BorderSizePixel = 0
    sw.ZIndex = 4
    sw.Parent = row
    corner(sw, 10)

    local swStroke = stroke(sw, CLR.line, 1)
    swStroke.Transparency = 0.55

    local knobShadow = Instance.new("Frame")
    knobShadow.Name = "KnobShadow"
    knobShadow.Size = UDim2.fromOffset(14, 14)
    knobShadow.Position = UDim2.fromOffset(4, 4)
    knobShadow.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    knobShadow.BackgroundTransparency = 0.55
    knobShadow.BorderSizePixel = 0
    knobShadow.ZIndex = 4
    knobShadow.Parent = sw
    corner(knobShadow, 7)

    local knob = Instance.new("Frame")
    knob.Name = "Knob"
    knob.Size = UDim2.fromOffset(14, 14)
    knob.Position = UDim2.fromOffset(3, 3)
    knob.BackgroundColor3 = CLR.muted
    knob.BorderSizePixel = 0
    knob.ZIndex = 5
    knob.Parent = sw
    corner(knob, 7)

    local swProg = 0
    local swTarget = 0
    local swFrom = 0
    local swT0 = 0
    local swRunning = false
    local SW_DUR = 0.16

    -- draws the switch at its current slide position (0 = off, 1 = on)
    local function swApply()
        local p = swProg
        local offBg = CLR.bg:Lerp(Color3.fromRGB(150, 150, 166), 0.3)
        sw.BackgroundColor3 = offBg:Lerp(CLR.pink, p)
        local bright = (CLR.pink.R + CLR.pink.G + CLR.pink.B) > 2.55
        local onKnob = bright and CLR.bg or Color3.fromRGB(255, 255, 255)
        local offKnob = CLR.muted:Lerp(Color3.fromRGB(255, 255, 255), 0.42)
        knob.BackgroundColor3 = offKnob:Lerp(onKnob, p)
        swStroke.Color = CLR.line:Lerp(CLR.pink, p)
        swStroke.Transparency = 0.55 - 0.4 * p
        -- the knob stretches a little mid-slide so the motion reads as a glide
        local stretch = 14 + 3 * math.sin(math.pi * p)
        local x = 3 + 18 * p
        knob.Size = UDim2.fromOffset(stretch, 14)
        knob.Position = UDim2.fromOffset(x, 3)
        knobShadow.Size = UDim2.fromOffset(stretch, 14)
        knobShadow.Position = UDim2.fromOffset(x + 1, 4)
    end

    local function paintSwitch(instant)
        if not sw.Parent then return false end
        local want = row:GetAttribute("on") == true and 1 or 0
        if instant then
            swProg = want
            swTarget = want
            swFrom = want
        elseif want ~= swTarget then
            swTarget = want
            swFrom = swProg
            swT0 = os.clock()
            if not swRunning then
                swRunning = true
                task.spawn(function()
                    local ok = xpcall(function()
                        while sw.Parent do
                            local a = (os.clock() - swT0) / SW_DUR
                            if a >= 1 then a = 1 end
                            local e = 1 - (1 - a) * (1 - a) * (1 - a)
                            swProg = swFrom + (swTarget - swFrom) * e
                            swApply()
                            if a >= 1 then break end
                            RunService.Heartbeat:Wait()
                        end
                    end, function(m) return tostring(m) .. "  [line " .. tostring(debug.info(2, "l")) .. "]" end)
                    swRunning = false
                    swProg = swTarget
                    if sw.Parent then pcall(swApply) end
                    if not ok then say("switch " .. key .. " broke", false) end
                end)
            end
        end
        swApply()
        return true
    end
    S.tints[sw] = paintSwitch
    pcall(function()
        row:GetAttributeChangedSignal("on"):Connect(function() pcall(paintSwitch) end)
    end)
    S.switchPaint = S.switchPaint or {}
    table.insert(S.switchPaint, paintSwitch)

    row:SetAttribute("on", stateIsOn(state))
    sw.Visible = stateIsBool(state)
    paintSwitch(true)

    if favMode then
        row:SetAttribute("gripOff", 32)
        local function stepFav(dir)
            local key = row:GetAttribute("favKey")
            if not key then return end
            local at = nil
            for n, k in ipairs(B.favOrder or {}) do
                if k == key then at = n break end
            end
            if not at then return end
            local to = at + dir
            if to < 1 or to > #B.favOrder then return end
            B.favOrder[at], B.favOrder[to] = B.favOrder[to], B.favOrder[at]
            pcall(saveFavOrder)
            -- the click destroys the row it came from, so rebuild after it
            if rebuildFavorites then task.defer(function() pcall(rebuildFavorites) end) end
        end
        S.arrowGrip(row, 36, function() stepFav(-1) end, function() stepFav(1) end)
        layoutCard(row, stateIsBool(state))
    end

    return row
end

local function markRaw(row, text, on)
    local bool = stateIsBool(text)
    local lbl = row:FindFirstChild("State")
    if lbl then
        lbl.Text = text
        lbl.TextColor3 = on and CLR.pink or CLR.muted
        S.tints[lbl] = function() lbl.TextColor3 = on and CLR.pink or CLR.muted end
    end
    layoutCard(row, bool)
    row:SetAttribute("on", on and true or false)
    local sw = row:FindFirstChild("Switch")
    if sw then
        sw.Visible = bool
        if bool and S.tints[sw] then S.tints[sw]() end
    end
    local list = S.mirrors and S.mirrors[string.lower(row.Name)]
    if list then
        for _, m in ipairs(list) do

            local ml = m:FindFirstChild("State")
            if ml then
                ml.Text = text
                ml.TextColor3 = on and CLR.pink or CLR.muted
                S.tints[ml] = function() ml.TextColor3 = on and CLR.pink or CLR.muted end
            end
            layoutCard(m, bool)
            m:SetAttribute("on", on and true or false)
            local msw = m:FindFirstChild("Switch")
            if msw then
                msw.Visible = bool
                if bool and S.tints[msw] then S.tints[msw]() end
            end
        end
    end
end

-- mark is only ever a picture of the state; it is never allowed to throw,
-- because a throw here used to escape through the card and look like the
-- cheat itself had failed
function mark(row, text, on)
    local ok, err = xpcall(function() markRaw(row, text, on) end,
        function(m) return tostring(m) .. "  [line " .. tostring(debug.info(2, "l")) .. "]" end)
    if not ok then say("mark - " .. tostring(err), false) end
end

-- status line helpers
local statusLabel

-- a floating toast on its own layer above every window (the hub sits at 999
-- and the profile window at 1001), so a message can never hide behind a
-- profile again
local toastGui, toastLbl, toastGen = nil, nil, 0
local function toastShow(msg, good)
    toastGen = toastGen + 1
    local gen = toastGen
    pcall(function()
        if not (toastGui and toastGui.Parent) then
            local old = game.CoreGui:FindFirstChild("dragon0nxToast")
            if old then old:Destroy() end
            toastGui = Instance.new("ScreenGui")
            toastGui.Name = "dragon0nxToast"
            toastGui.ResetOnSpawn = false
            toastGui.IgnoreGuiInset = true
            toastGui.DisplayOrder = 1003
            toastGui.Parent = game.CoreGui
            local box = Instance.new("Frame")
            box.Name = "Toast"
            box.AnchorPoint = Vector2.new(0.5, 0)
            box.Position = UDim2.new(0.5, 0, 0, 14)
            box.Size = UDim2.fromOffset(380, 28)
            box.BackgroundColor3 = CLR.bg
            box.BackgroundTransparency = 0.06
            box.BorderSizePixel = 0
            box.Visible = false
            box.Parent = toastGui
            corner(box, 8)
            stroke(box, CLR.line, 1)
            toastLbl = Instance.new("TextLabel")
            toastLbl.Size = UDim2.new(1, -20, 1, 0)
            toastLbl.Position = UDim2.fromOffset(10, 0)
            toastLbl.BackgroundTransparency = 1
            toastLbl.Font = Enum.Font.GothamBold
            toastLbl.TextSize = 12
            toastLbl.TextTruncate = Enum.TextTruncate.AtEnd
            toastLbl.TextColor3 = CLR.txt
            toastLbl.Text = ""
            toastLbl.Parent = box
        end
        local box = toastGui and toastGui:FindFirstChild("Toast")
        if box and toastLbl then
            toastLbl.Text = tostring(msg or "")
            toastLbl.TextColor3 = good and CLR.green or CLR.red
            box.Visible = true
        end
        task.delay(4, function()
            if toastGen == gen and toastGui and toastGui.Parent then
                local b = toastGui:FindFirstChild("Toast")
                if b then b.Visible = false end
            end
        end)
    end)
end

function say(msg, good, pop)
    if statusLabel then
        statusLabel.Text = msg
        statusLabel.TextColor3 = good and CLR.green or CLR.red
    end
    -- every message stays in the hub's own strip now - nothing floats at the
    -- top of the screen any more
end

-- runs fn, and if it throws, puts the reason AND the exact line in the status
-- line. Nothing in the hub is allowed to die silently in the console again.
function guardLine(tag, fn)
    local ok, err = xpcall(fn, function(m)
        return tostring(m) .. "  [line " .. tostring(debug.info(2, "l")) .. "]"
    end)
    if not ok then say(tostring(tag) .. " - " .. tostring(err), false) end
    return ok
end

function valueOf(row)
    local box = row and row:FindFirstChild("Value", true)
    if box then
        local n = tonumber(box.Text)
        if n then return n end
    end
    return nil
end

-- fly ---------------------------------------------------------------
S.flying = false
B.flySpeed = 60
B.flyKeys = {}
local flyConn, flyBV, flyBG

function stopFly()
    S.flying = false
    if flyConn then flyConn:Disconnect() flyConn = nil end
    if flyBV then flyBV:Destroy() flyBV = nil end
    if flyBG then flyBG:Destroy() flyBG = nil end
    B.gDash = nil
    S.flyEmote = nil
    local c = LP.Character
    if c and not B.invisActive then
        local h = c:FindFirstChildOfClass("Humanoid")
        if h then h.PlatformStand = false end
    end
end

function startFly()
    if B.freeCam then pcall(freeCamOff, true) end
    local c = LP.Character
    if not c then return end
    local root = c:FindFirstChild("HumanoidRootPart")
    local hum = c:FindFirstChildOfClass("Humanoid")
    if not root or not hum then return end
    S.flying = true
    -- invisible: the copy above ground is the body that flies, so no platform
    -- stand and no body velocity on the buried body (both would fight the pin
    -- that holds it at its depth). the invis step does all the flying.
    if B.invisActive then return end
    hum.PlatformStand = true

    flyBV = Instance.new("BodyVelocity")
    flyBV.Name = "dragon0nxFly"
    flyBV.MaxForce = Vector3.new(1e6, 1e6, 1e6)
    flyBV.Velocity = Vector3.zero
    flyBV.Parent = root

    flyBG = Instance.new("BodyGyro")
    flyBG.Name = "dragon0nxGyro"
    flyBG.MaxTorque = Vector3.new(1e6, 1e6, 1e6)
    flyBG.P = 3000
    flyBG.CFrame = root.CFrame
    flyBG.Parent = root

    flyConn = RunService.RenderStepped:Connect(function()
        if not S.flying then return end
        local held = UIS:GetKeysPressed()
        local dir = Vector3.zero
        for _, k in ipairs(held) do
            local code = k.KeyCode
            if code == Enum.KeyCode.W or code == Enum.KeyCode.Up then dir = dir + Camera.CFrame.LookVector end
            if code == Enum.KeyCode.S or code == Enum.KeyCode.Down then dir = dir - Camera.CFrame.LookVector end
            if code == Enum.KeyCode.A or code == Enum.KeyCode.Left then dir = dir - Camera.CFrame.RightVector end
            if code == Enum.KeyCode.D or code == Enum.KeyCode.Right then dir = dir + Camera.CFrame.RightVector end
            if code == Enum.KeyCode.Space then dir = dir + Vector3.yAxis end
            if code == Enum.KeyCode.LeftControl then dir = dir - Vector3.yAxis end
        end
        if dir.Magnitude > 0 then
            flyBV.Velocity = dir.Unit * B.flySpeed
            flyBG.CFrame = CFrame.new(root.Position, root.Position + Camera.CFrame.LookVector)
        else
            flyBV.Velocity = Vector3.zero
        end
    end)
end

-- noclip ------------------------------------------------------------
local noclipConn

function setNoclip(on)
    if noclipConn then noclipConn:Disconnect() noclipConn = nil end
    if not on then
        local c = LP.Character
        if c then
            for _, part in ipairs(c:GetDescendants()) do
                if part:IsA("BasePart") then part.CanCollide = true end
            end
        end
        return
    end
    noclipConn = RunService.Stepped:Connect(function()
        local c = LP.Character
        if not c then return end
        for _, part in ipairs(c:GetDescendants()) do
            if part:IsA("BasePart") then part.CanCollide = false end
        end
    end)
end

local invisRow
-- invisible ---------------------------------------------------------
B.INV_DEPTH = 12
B.PhysicsService = game:GetService("PhysicsService")
B.ContentProvider = game:GetService("ContentProvider")
BODY_GROUP, PAD_GROUP = "dnxBody", "dnxPad"
NOHIT_GROUP, OTHER_GROUP = "dnxNoHit", "dnxOther"
local hitboxRow
B.groupsReady = false
B.invisActive = false
B.invisBound = false
B.invisBaseY = nil
B.invisHoldY = nil
B.physConn = nil
B.jumpConn = nil
B.spyTarget = nil
B.spyCam = nil
B.lift = 0
B.liftVel = 0
ghost, ghostRoot, ghostHead, ghostPad, ghostLid = nil, nil, nil, nil, nil
ghostPairs = {}
spinAngle, flipAngle = 0, 0
rayParams = RaycastParams.new()
rayParams.FilterType = Enum.RaycastFilterType.Exclude

-- the real floor under a point, ignoring the body, the ghost and the pad
function groundUnder(pos)
    local skip = {}
    if LP.Character then table.insert(skip, LP.Character) end
    if ghost then table.insert(skip, ghost) end
    if ghostPad then table.insert(skip, ghostPad) end
    if ghostLid then table.insert(skip, ghostLid) end
    rayParams.FilterDescendantsInstances = skip
    local hit = workspace:Raycast(Vector3.new(pos.X, pos.Y + 4, pos.Z), Vector3.new(0, -500, 0), rayParams)
    if hit then return hit.Position.Y end
    return nil
end

function ensureGroups()
    if B.groupsReady then return true end
    local ok = pcall(function()
        local have = {}
        for _, name in ipairs(B.PhysicsService:GetCollisionGroups()) do have[name] = true end
        if not have[BODY_GROUP] then B.PhysicsService:RegisterCollisionGroup(BODY_GROUP) end
        if not have[PAD_GROUP] then B.PhysicsService:RegisterCollisionGroup(PAD_GROUP) end
        if not have[NOHIT_GROUP] then B.PhysicsService:RegisterCollisionGroup(NOHIT_GROUP) end
        if not have[OTHER_GROUP] then B.PhysicsService:RegisterCollisionGroup(OTHER_GROUP) end
        B.PhysicsService:CollisionGroupSetCollidable(BODY_GROUP, "Default", false)
        B.PhysicsService:CollisionGroupSetCollidable(BODY_GROUP, PAD_GROUP, true)
        B.PhysicsService:CollisionGroupSetCollidable(PAD_GROUP, "Default", false)
        -- no-hitbox pair: you still stand on the map, but nothing you or another
        -- player is standing on can bump into each other
        B.PhysicsService:CollisionGroupSetCollidable(NOHIT_GROUP, "Default", true)
        B.PhysicsService:CollisionGroupSetCollidable(NOHIT_GROUP, OTHER_GROUP, false)
        B.PhysicsService:CollisionGroupSetCollidable(NOHIT_GROUP, BODY_GROUP, false)
        B.PhysicsService:CollisionGroupSetCollidable(OTHER_GROUP, "Default", true)
        B.PhysicsService:CollisionGroupSetCollidable(OTHER_GROUP, NOHIT_GROUP, false)
        B.PhysicsService:CollisionGroupSetCollidable(BODY_GROUP, OTHER_GROUP, false)
    end)
    B.groupsReady = ok
    return ok
end

-- on = back to normal, off = sunk and solid only against the pad
function invisCollide(on)
    local c = LP.Character
    if not c then return end
    local root = c:FindFirstChild("HumanoidRootPart")
    for _, part in ipairs(c:GetDescendants()) do
        if part:IsA("BasePart") then
            part.CanQuery = true
            part.CanTouch = true
            if on then
                part.CanCollide = true
                -- back to plain collisions; applyHitbox puts the Hitbox
                -- switch's own setting back right after this
                part.CollisionGroup = "Default"
            else
                -- full noclip while invisible: nothing down there can block it
                part.CanQuery = false
                part.CanTouch = false
                part.CollisionGroup = B.groupsReady and BODY_GROUP or "Default"
                part.CanCollide = false
            end
        end
    end
end

-- hitbox -------------------------------------------------------------
-- off = no hitbox: other players walk straight through you and cannot shove
-- you around. on = a solid hitbox, the same as everybody else.
--
-- This works by switching other players' body parts on and off directly
-- (CanCollide). Collision groups alone do nothing in games that give every
-- character their own physics setup, which is why the old version seemed to
-- do nothing at all.
B.hitboxOn = false
B.hitboxConn = nil
B.hitboxTick = 0
B.hbOrig = setmetatable({}, { __mode = "k" })

local function setGroup(list, group)
    for _, part in ipairs(list) do
        if part:IsA("BasePart") and part.CollisionGroup ~= group then
            pcall(function() part.CollisionGroup = group end)
        end
    end
end

-- your own body's collision group (a second layer; harmless if the game
-- ignores collision groups completely)
local function hbOwnGroup(group)
    local c = LP.Character
    if c then setGroup(c:GetDescendants(), group) end
end

-- everyone else's body: solid = bump into them like normal people,
-- not solid = walk straight through them
local function hbOthers(solid)
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LP then
            local oc = plr.Character
            if oc then
                for _, part in ipairs(oc:GetDescendants()) do
                    if part:IsA("BasePart") then
                        if solid then
                            local was = B.hbOrig[part]
                            if was ~= nil then
                                B.hbOrig[part] = nil
                                if part.CanCollide ~= was then
                                    pcall(function() part.CanCollide = was end)
                                end
                            end
                            -- the torso box stays solid while Hitbox is on, even
                            -- in games that switch everybody's collisions off
                            if part.Name == "HumanoidRootPart" and not part.CanCollide then
                                pcall(function() part.CanCollide = true end)
                            end
                            if part.CollisionGroup ~= "Default" then
                                pcall(function() part.CollisionGroup = "Default" end)
                            end
                        else
                            if B.hbOrig[part] == nil then B.hbOrig[part] = part.CanCollide end
                            if part.CanCollide then
                                pcall(function() part.CanCollide = false end)
                            end
                            if part.CollisionGroup ~= OTHER_GROUP then
                                pcall(function() part.CollisionGroup = OTHER_GROUP end)
                            end
                        end
                    end
                end
            end
        end
    end
end

-- kept so anything that still asks for it by collision group name works
function hitboxOthers(group)
    if group == OTHER_GROUP or group == NOHIT_GROUP then
        hbOthers(false)
    else
        hbOthers(true)
    end
end

function applyHitbox()
    local c = LP.Character
    if not c then return end
    if B.invisActive then return end
    local haveGroups = ensureGroups()
    if B.hitboxOn then
        if haveGroups then hbOwnGroup("Default") end
        hbOthers(true)
    else
        if haveGroups then hbOwnGroup(NOHIT_GROUP) end
        hbOthers(false)
    end
end

function setHitbox(on)
    B.hitboxOn = on
    if hitboxRow then mark(hitboxRow, on and "ON" or "OFF", on) end
    if B.hitboxConn then B.hitboxConn:Disconnect() B.hitboxConn = nil end
    -- keep re-stamping whichever way the switch is set: new players, respawns
    -- and the game itself can all put the old collisions back
    B.hitboxConn = RunService.Heartbeat:Connect(function()
        local now = os.clock()
        if now - B.hitboxTick < 0.35 then return end
        B.hitboxTick = now
        if B.invisActive then return end
        pcall(applyHitbox)
    end)
    pcall(applyHitbox)
end

function killGhost()
    if ghost then pcall(function() ghost:Destroy() end) end
    if ghostPad then pcall(function() ghostPad:Destroy() end) end
    if ghostLid then pcall(function() ghostLid:Destroy() end) end
    ghost, ghostRoot, ghostHead, ghostPad, ghostLid = nil, nil, nil, nil, nil
    ghostPairs = {}
    pcall(function() animSetStopAll(B.ghostSet) end)
    B.ghostSet, B.ghostAnim = nil, false
end

function makePad(x, y, z)
    if ghostPad and ghostPad.Parent then
        ghostPad.CFrame = CFrame.new(x, y, z)
        return ghostPad
    end
    local pad = Instance.new("Part")
    pad.Name = "dnxPad"
    pad.Size = Vector3.new(600, 2, 600)
    pad.Anchored = true
    pad.CanCollide = true
    -- queryable so the humanoid's own floor probe can see the pad: with it
    -- unqueryable the body thinks it is in mid-air down there, slides along on
    -- air control and plays the falling pose instead of walking
    pad.CanQuery = true
    pad.CanTouch = false
    pad.CastShadow = false
    pad.Transparency = 1
    if B.groupsReady then pad.CollisionGroup = PAD_GROUP end
    pad.CFrame = CFrame.new(x, y, z)
    pad.Parent = workspace
    ghostPad = pad
    return pad
end

-- an invisible ceiling just over the buried body's head: it only collides with
-- the body, so the hidden humanoid cannot hop up out of the floor even if the
-- game springs a jump of its own
function makeLid(x, y, z)
    if ghostLid and ghostLid.Parent then
        ghostLid.CFrame = CFrame.new(x, y, z)
        return ghostLid
    end
    local lid = Instance.new("Part")
    lid.Name = "dnxLid"
    lid.Size = Vector3.new(600, 2, 600)
    lid.Anchored = true
    lid.CanCollide = true
    lid.CanQuery = false
    lid.CanTouch = false
    lid.CastShadow = false
    lid.Transparency = 1
    if B.groupsReady then lid.CollisionGroup = PAD_GROUP end
    lid.CFrame = CFrame.new(x, y, z)
    lid.Parent = workspace
    ghostLid = lid
    return lid
end

function ghostDress(g)
    local gRoot = g:FindFirstChild("HumanoidRootPart")
    if not gRoot then return nil end
    local keepHum = g:FindFirstChildOfClass("Humanoid")
    local strip = {}
    for _, d in ipairs(g:GetDescendants()) do
        if d:IsA("Script") or d:IsA("LocalScript")
            or d:IsA("BodyPosition") or d:IsA("BodyVelocity") or d:IsA("BodyGyro")
            or d:IsA("BodyAngularVelocity") or d:IsA("AlignPosition") or d:IsA("AlignOrientation") then
            table.insert(strip, d)
        end
    end
    for _, d in ipairs(strip) do d:Destroy() end
    -- the Humanoid stays: roblox only paints a Shirt / Pants / face decal onto
    -- a model that has one. a humanoid on anchored parts just stands there
    if keepHum then
        pcall(function()
            keepHum.WalkSpeed = 0
            keepHum.JumpPower = 0
            keepHum.JumpHeight = 0
            keepHum.PlatformStand = true
            keepHum.AutoRotate = false
            keepHum.BreakJointsOnDeath = false
            keepHum.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
            keepHum.HealthDisplayType = Enum.HumanoidHealthDisplayType.Never
        end)
    end
    for _, d in ipairs(g:GetDescendants()) do
        if d:IsA("BasePart") then
            d.Anchored = true
            d.CanCollide = false
            d.CanQuery = false
            d.CanTouch = false
            d.Massless = true
            -- keep whatever transparency the part already has, so helper boxes
            -- the game leaves invisible stay invisible on the copy
            -- roblox fades your own body out in first person; the copy is not
            -- your body as far as it is concerned, so this makes it show anyway
            d.LocalTransparencyModifier = 0
            d.CastShadow = false
        elseif d:IsA("Shirt") or d:IsA("Pants") or d:IsA("ShirtGraphic") then
            pcall(function() d.Transparency = 0 end)
        elseif d:IsA("Decal") or d:IsA("Texture") then
            pcall(function() d.Transparency = 0 end)
        elseif d:IsA("BillboardGui") or d:IsA("TextLabel") then
            pcall(function() d.Enabled = false end)
        end
    end
    gRoot.Transparency = 1
    g.Name = "dnxGhost"
    g.PrimaryPart = gRoot
    return gRoot
end

-- pair each real part with its twin in the copy so the copy walks and hops
-- with the body, and keep every other part of the copy riding along with it
function ghostPairUp(g, gRoot, c)
    ghostPairs = {}
    local pool = {}
    for _, d in ipairs(g:GetDescendants()) do
        if d.Name == "dragon0nxFlingPlate" then
            d:Destroy()
        elseif d:IsA("BasePart") then
            table.insert(pool, d)
        end
    end
    for _, real in ipairs(c:GetDescendants()) do
        if real:IsA("BasePart") then
            for i = 1, #pool do
                local cand = pool[i]
                if cand.Name == real.Name and cand.ClassName == real.ClassName then
                    table.insert(ghostPairs, { real, cand, gRoot.CFrame:ToObjectSpace(cand.CFrame) })
                    table.remove(pool, i)
                    break
                end
            end
        end
    end
    -- hair, hats and extra mesh have no twin in the body: hold them at their
    -- resting spot so they travel with the copy instead of staying behind
    for _, cand in ipairs(pool) do
        if cand ~= gRoot then
            table.insert(ghostPairs, { nil, cand, gRoot.CFrame:ToObjectSpace(cand.CFrame) })
        end
    end
end

-- animation pack on the buried body, mirrored onto the copy ---------------
-- The buried body has no collision anywhere, so roblox decides it must be in
-- water and the game's own Animate script answers with the swim loop - and it
-- restarts it every frame, so the copy (which mirrors the body) swam too, in
-- one frozen frame. That script is switched off and the real pack is played on
-- the body by the hub instead: idle for standing, walk and run for moving,
-- jump and fall in the air. The copy above ground is a straight frame-by-frame
-- mirror of the body's parts, on the ground and in the air, so both bodies
-- always show exactly the same correct animation.
local ANIM_DEFAULTS = {
    R15 = { idle = { "rbxassetid://507766666", "rbxassetid://507766951" },
            walk = { "rbxassetid://507777826" }, run = { "rbxassetid://507767714" },
            jump = { "rbxassetid://507765000" }, fall = { "rbxassetid://507767968" } },
    R6 = { idle = { "rbxassetid://180435571", "rbxassetid://180435792" },
           walk = { "rbxassetid://180426354" }, run = { "rbxassetid://180426354" },
           jump = { "rbxassetid://125750702" }, fall = { "rbxassetid://180436148" } }
}
B.bodySet, B.ghostSet = nil, nil
B.ghostAnim = false

-- what a single Animation object is for. the pack's own names are
-- "idle/Animation1" and so on, so the parent name counts too
function animCatOf(a)
    local n = string.lower(tostring(a and a.Name or ""))
    local p = (a and a.Parent) and string.lower(tostring(a.Parent.Name)) or ""
    local s = p .. "/" .. n
    local function has(x) return string.find(s, x, 1, true) ~= nil end
    if has("swim") or has("climb") or has("sit") or has("tool") or has("dance")
        or has("wave") or has("point") or has("emote") or has("falling") then
        return nil
    end
    if has("idle") then return "idle" end
    if has("walk") then return "walk" end
    if has("run") then return "run" end
    if has("jump") then return "jump" end
    if has("fall") then return "fall" end
    return nil
end

function animBodyAnimator(c)
    local h = c and c:FindFirstChildOfClass("Humanoid")
    if not h then return nil end
    local animator = h:FindFirstChildOfClass("Animator")
    if not animator then
        local ok, a = pcall(function()
            local n = Instance.new("Animator")
            n.Parent = h
            return n
        end)
        animator = ok and a or nil
    end
    return animator
end

-- every animated model gets its own track set. the pack itself is read from
-- the player's real body (that is where the outfit's animations live) and the
-- tracks are loaded on the target's own animator, so the copy above ground
-- plays the real pack itself instead of waiting on a mirror of the body
function animBuildSet(target, src)
    local animator = animBodyAnimator(target)
    if not animator then return nil end
    src = src or target
    local hum = target:FindFirstChildOfClass("Humanoid")
    local rig = (hum and hum.RigType == Enum.HumanoidRigType.R6) and "R6" or "R15"
    local cat = { idle = {}, walk = {}, run = {}, jump = {}, fall = {} }
    local seen = {}
    local function add(a, which)
        if not a or a.AnimationId == "" or seen[a] then return end
        seen[a] = true
        if which and cat[which] then table.insert(cat[which], a) end
    end
    local an = src:FindFirstChild("Animate")
    if an then
        for _, d in ipairs(an:GetDescendants()) do
            if d:IsA("Animation") then add(d, animCatOf(d)) end
        end
    end
    for _, d in ipairs(src:GetDescendants()) do
        if d:IsA("Animation") then add(d, animCatOf(d)) end
    end
    local srcAn = animBodyAnimator(src)
    if srcAn then
        pcall(function()
            for _, tr in ipairs(srcAn:GetPlayingAnimationTracks()) do
                local ok, a = pcall(function() return tr.Animation end)
                if ok and a then add(a, animCatOf(a)) end
            end
        end)
    end
    local dflt = ANIM_DEFAULTS[rig]
    for which, ids in pairs(dflt) do
        if #cat[which] == 0 then
            for _, id in ipairs(ids) do
                local a = Instance.new("Animation")
                a.AnimationId = id
                table.insert(cat[which], a)
            end
        end
    end
    local set = { tracks = {}, animator = animator, target = target }
    local count = 0
    for which, list in pairs(cat) do
        set.tracks[which] = {}
        for _, a in ipairs(list) do
            local ok, tr = pcall(function() return animator:LoadAnimation(a) end)
            if ok and tr then
                pcall(function()
                    tr.Priority = Enum.AnimationPriority.Movement
                    tr.Looped = (which ~= "jump")
                end)
                table.insert(set.tracks[which], tr)
                count = count + 1
            end
        end
    end
    if count == 0 then return nil end
    return set
end

function animSetStopAll(set)
    if not set then return end
    for _, list in pairs(set.tracks) do
        for _, tr in ipairs(list) do
            local okp, playing = pcall(function() return tr.IsPlaying end)
            if okp and playing then pcall(function() tr:Stop(0.15) end) end
        end
    end
    set.now = nil
end

function animSetPlay(set, cat)
    if not set then return end
    local list = set.tracks[cat]
    if not list or #list == 0 then list = set.tracks.idle end
    if not list or #list == 0 then return end
    local pick = list[1]
    if cat == "idle" and #list > 1 then pick = list[math.random(#list)] end
    for _, other in pairs(set.tracks) do
        for _, tr in ipairs(other) do
            if tr ~= pick then
                local okp, playing = pcall(function() return tr.IsPlaying end)
                if okp and playing then pcall(function() tr:Stop(0.15) end) end
            end
        end
    end
    set.want = cat
    set.now = pick
    pcall(function() pick:Play(0.12) end)
end

-- our pose can be stopped by the game at any time: restart it if it died
function animSetReassert(set)
    if not set or not set.now or not set.want then return end
    if set.animator and not set.animator.Parent then return end
    local okp, playing = pcall(function() return set.now.IsPlaying end)
    if not okp or not playing then pcall(animSetPlay, set, set.want) end
end

-- called every frame with what the body is doing
function animSetTick(set, moving, spd, airborne)
    if not set then return end
    if set.animator and not set.animator.Parent then return end
    local want
    if airborne then
        want = ((B.gVy or 0) > 1) and "jump" or "fall"
    elseif moving then
        want = ((spd or 16) > 10) and "run" or "walk"
        if not set.tracks[want] or #set.tracks[want] == 0 then want = "walk" end
    else
        want = "idle"
    end
    if want ~= set.want then
        animSetPlay(set, want)
    elseif set.now then
        if want == "walk" or want == "run" then
            pcall(function() set.now:AdjustSpeed(math.clamp((spd or 16) / 16, 0.55, 1.5)) end)
        elseif want == "idle" then
            pcall(function() set.now:AdjustSpeed(1) end)
        end
        local okp, playing = pcall(function() return set.now.IsPlaying end)
        if okp and not playing then pcall(function() set.now:Play(0.1) end) end
    end
end

-- anything that is not one of our own tracks has to go, on both bodies: the
-- game's swim loop and its own leftovers are exactly what made this look wrong
function animKillForeign()
    local list = { { LP.Character, B.bodySet }, { ghost, B.ghostSet } }
    for _, ent in ipairs(list) do
        local animator = animBodyAnimator(ent[1])
        if animator and animator.Parent then
            local mine = {}
            local set = ent[2]
            if set then
                for _, list2 in pairs(set.tracks) do
                    for _, tr in ipairs(list2) do mine[tr] = true end
                end
            end
            pcall(function()
                for _, tr in ipairs(animator:GetPlayingAnimationTracks()) do
                    if not mine[tr] then pcall(function() tr:Stop(0.1) end) end
                end
            end)
        end
    end
end

function animRestore()
    pcall(function() animSetStopAll(B.ghostSet) end)
    pcall(function() animSetStopAll(B.bodySet) end)
    B.ghostSet, B.bodySet = nil, nil
    B.ghostAnim = false
    -- hand the body back to the game's own animation script
    if B.animScript and B.animScript.Parent then
        pcall(function() B.animScript.Disabled = false end)
    end
    B.animScript = nil
end

-- a faint label above the copy's head, so a screen share shows that the
-- player is invisible on their own screen. local only, dies with the copy
function invisTag(host)
    if not host then return end
    local bb = Instance.new("BillboardGui")
    bb.Name = "dragon0nxInvisTag"
    bb.Size = UDim2.fromOffset(130, 18)
    bb.StudsOffsetWorldSpace = Vector3.new(0, 1.35, 0)
    bb.AlwaysOnTop = true
    bb.LightInfluence = 0
    bb.MaxDistance = 500
    bb.Parent = host
    local t = Instance.new("TextLabel")
    t.Name = "tag"
    t.Size = UDim2.fromScale(1, 1)
    t.BackgroundTransparency = 1
    t.Font = Enum.Font.GothamBold
    t.TextSize = 11
    t.Text = "INVISIBLE"
    t.TextColor3 = Color3.fromRGB(236, 236, 242)
    t.TextTransparency = 0.205
    t.TextStrokeTransparency = 0.215
    t.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    t.Parent = bb
end

function makeGhost()
    if ghost then pcall(function() ghost:Destroy() end) end
    ghost, ghostRoot, ghostHead = nil, nil, nil
    B.ghostCleared = nil
    B.ghostSet = nil
    local c = LP.Character
    local root = c and c:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local hum = c:FindFirstChildOfClass("Humanoid")

    -- what the body is actually wearing right now. the copy has to match this,
    -- not a blank account rig
    local bodyShirt = c:FindFirstChildOfClass("Shirt")
    local bodyPants = c:FindFirstChildOfClass("Pants")
    local bodyGraphic = c:FindFirstChildOfClass("ShirtGraphic")
    local needClothes = false
    for _, d in ipairs(c:GetDescendants()) do
        if d:IsA("Shirt") or d:IsA("Pants") or d:IsA("ShirtGraphic")
            or d:IsA("Accessory") or d:IsA("Accoutrement")
            or ((d:IsA("Decal") or d:IsA("Texture")) and d.Transparency < 1) then
            needClothes = true
            break
        end
    end

    local function visibleParts(model)
        local v = 0
        for _, d in ipairs(model:GetDescendants()) do
            if d:IsA("BasePart") and d.Name ~= "HumanoidRootPart"
                and d.Transparency < 0.98
                and d.Size.X > 0 and d.Size.Y > 0 and d.Size.Z > 0 then
                v = v + 1
            end
        end
        return v
    end
    local function clothesCount(model)
        local n = 0
        for _, d in ipairs(model:GetDescendants()) do
            if d:IsA("Shirt") or d:IsA("Pants") or d:IsA("ShirtGraphic")
                or d:IsA("Accessory") or d:IsA("Accoutrement")
                or ((d:IsA("Decal") or d:IsA("Texture")) and d.Transparency < 1) then
                n = n + 1
            end
        end
        return n
    end
    local function hasRoot(model)
        return model ~= nil and model:FindFirstChild("HumanoidRootPart") ~= nil
    end
    -- R6 and R15 name the same body part differently, so match by family
    local FAMILY = {
        Torso = "torso", UpperTorso = "torso", LowerTorso = "torso",
        Head = "head",
        ["Left Arm"] = "larm", LeftUpperArm = "larm", LeftLowerArm = "larm", ["Left Hand"] = "larm",
        ["Right Arm"] = "rarm", RightUpperArm = "rarm", RightLowerArm = "rarm", ["Right Hand"] = "rarm",
        ["Left Leg"] = "lleg", LeftUpperLeg = "lleg", LeftLowerLeg = "lleg", ["Left Foot"] = "lleg",
        ["Right Leg"] = "rleg", RightUpperLeg = "rleg", RightLowerLeg = "rleg", ["Right Foot"] = "rleg"
    }
    local function findPart(m, name)
        local p = m:FindFirstChild(name, true)
        if p and p:IsA("BasePart") then return p end
        local fam = FAMILY[name]
        if fam then
            for _, d in ipairs(m:GetDescendants()) do
                if d:IsA("BasePart") and FAMILY[d.Name] == fam then return d end
            end
        end
        return nil
    end
    local function idFrom(t)
        if type(t) ~= "string" or t == "" then return nil end
        local n = tonumber(t:match("(%d+)"))
        if n and n > 0 then return n end
        return nil
    end
    -- copy the real outfit onto the copy instance by instance: works whatever
    -- way the game dressed you, and keeps the exact game textures
    local function copyClothes(g)
        if not g then return end
        pcall(function()
            local srcs = { { bodyShirt, "Shirt" }, { bodyPants, "Pants" }, { bodyGraphic, "ShirtGraphic" } }
            for _, spec in ipairs(srcs) do
                local src = spec[1]
                if src and src.Parent == c then
                    local tmpl
                    if src:IsA("Shirt") then tmpl = src.ShirtTemplate
                    elseif src:IsA("Pants") then tmpl = src.PantsTemplate
                    elseif src:IsA("ShirtGraphic") then tmpl = src.Graphic end
                    if tmpl and tmpl ~= "" then
                        local old = g:FindFirstChildOfClass(spec[2])
                        if old then old:Destroy() end
                        local cp = src:Clone()
                        if cp then
                            pcall(function() cp.Transparency = 0 end)
                            cp.Parent = g
                        end
                    end
                end
            end
            local bc = c:FindFirstChildOfClass("BodyColors")
            if bc and not g:FindFirstChildOfClass("BodyColors") then
                local cp = bc:Clone()
                if cp then cp.Parent = g end
            end
            for _, d in ipairs(c:GetDescendants()) do
                if d:IsA("Decal") or d:IsA("Texture") then
                    local hostName = d.Parent and d.Parent.Name
                    local host = hostName and findPart(g, hostName)
                    if host and host:IsA("BasePart") then
                        local dup = false
                        for _, ch in ipairs(host:GetChildren()) do
                            if ch.ClassName == d.ClassName and ch.Name == d.Name then dup = true end
                        end
                        if not dup then
                            local cp = d:Clone()
                            if cp then
                                pcall(function() cp.Transparency = 0 end)
                                cp.Parent = host
                            end
                        end
                    end
                elseif d:IsA("Accessory") or d:IsA("Accoutrement") then
                    local dup = false
                    for _, ch in ipairs(g:GetDescendants()) do
                        if ch.ClassName == d.ClassName and ch.Name == d.Name then
                            dup = true
                            break
                        end
                    end
                    if not dup then
                        local cp = d:Clone()
                        if cp then cp.Parent = g end
                    end
                end
            end
        end)
    end
    local function cloneChar()
        local arch
        pcall(function() arch = c.Archivable end)
        if arch == false then pcall(function() c.Archivable = true end) end
        local ok, clone = pcall(function() return c:Clone() end)
        if arch == false then pcall(function() c.Archivable = false end) end
        return ok and clone or nil
    end

    local g = nil

    -- 1. the character's own copy - exact look, clothes, tail and accessories
    --    included. lots of games mark the character not-archivable so Clone()
    --    hands back nothing; flip that on just for the copy and put it straight
    --    back, so the ghost is the real in-game avatar and not a blank rig
    local clone = cloneChar()
    if hasRoot(clone) and visibleParts(clone) > 0 then
        g = clone
    elseif clone then
        pcall(function() clone:Destroy() end)
    end
    if g then
        copyClothes(g)
        -- a copy that came back with no outfit is worse than the next option
        if needClothes and clothesCount(g) == 0 then
            pcall(function() g:Destroy() end)
            g = nil
        end
    end

    -- 2. build the player's own avatar instead, dressed with the ids of the
    --    outfit the game has actually put on the body right now
    local rig = Enum.HumanoidRigType.R15
    if hum and hum.RigType == Enum.HumanoidRigType.R6 then
        rig = Enum.HumanoidRigType.R6
    end
    local function fromDesc(desc)
        if not desc then return nil end
        local ok2, dressed = pcall(function()
            return Players:CreateHumanoidModelFromDescription(desc, rig)
        end)
        if ok2 and dressed and dressed:FindFirstChild("HumanoidRootPart") then
            return dressed
        end
        if dressed then pcall(function() dressed:Destroy() end) end
        return nil
    end
    local function useDesc(desc)
        local built = fromDesc(desc)
        if not built then return end
        copyClothes(built)
        if needClothes and clothesCount(built) == 0 then
            pcall(function() built:Destroy() end)
            return
        end
        g = built
    end

    if not g and hum then
        local okA, ad = pcall(function() return hum:GetAppliedDescription() end)
        if okA and ad then
            pcall(function()
                local sid = idFrom(bodyShirt and bodyShirt.ShirtTemplate)
                if sid then ad.Shirt = sid end
                local pid = idFrom(bodyPants and bodyPants.PantsTemplate)
                if pid then ad.Pants = pid end
                local gid = idFrom(bodyGraphic and bodyGraphic.Graphic)
                if gid then ad.GraphicTShirt = gid end
            end)
            useDesc(ad)
        end
    end

    -- 2b. your account's own avatar and clothes
    if not g then
        local okU, desc = pcall(function() return Players:GetHumanoidDescriptionFromUserId(LP.UserId) end)
        if okU and desc then useDesc(desc) end
    end

    -- 2c. the full appearance model roblox builds for the account
    if not g then
        local ok3, model = pcall(function() return Players:GetCharacterAppearanceAsync(LP.UserId) end)
        if ok3 and model and hasRoot(model) then
            copyClothes(model)
            g = model
        end
    end

    if not g then return end

    local gRoot = g:FindFirstChild("HumanoidRootPart")
    if not gRoot then
        pcall(function() g:Destroy() end)
        return
    end

    -- 3. last resort: a plain stand-in so the camera still has a subject and
    --    there is still something on screen
    local visible = 0
    for _, d in ipairs(g:GetDescendants()) do
        if d:IsA("BasePart") and d.Name ~= "HumanoidRootPart" then visible = visible + 1 end
    end
    if visible == 0 then
        local names = { { "Torso", Vector3.new(2, 2, 1), Vector3.new(0, 0, 0) },
                        { "Head", Vector3.new(1.4, 1.4, 1.4), Vector3.new(0, 1.6, 0) },
                        { "Left Leg", Vector3.new(0.8, 2, 0.9), Vector3.new(-0.55, -1.1, 0) },
                        { "Right Leg", Vector3.new(0.8, 2, 0.9), Vector3.new(0.55, -1.1, 0) } }
        for _, spec in ipairs(names) do
            local b = Instance.new("Part")
            b.Name = spec[1]
            b.Size = spec[2]
            b.CFrame = gRoot.CFrame * CFrame.new(spec[3])
            b.Anchored = true
            b.CanCollide = false
            b.CanQuery = false
            b.Massless = true
            b.Color = Color3.fromRGB(210, 210, 215)
            b.Parent = g
            table.insert(ghostPairs, { nil, b, CFrame.new(spec[3]) })
        end
    end

    local dressed = ghostDress(g)
    if dressed then gRoot = dressed end
    ghostPairUp(g, gRoot, c)
    local selfAn = false
    pcall(function()
        local gh = g:FindFirstChildOfClass("Humanoid")
        if gh then
            if not gh:FindFirstChildOfClass("Animator") then
                local an = Instance.new("Animator")
                an.Parent = gh
            end
            local j = 0
            for _, d in ipairs(g:GetDescendants()) do
                if d:IsA("JointInstance") or d:IsA("Motor6D") then j = j + 1 end
            end
            if j >= 4 then selfAn = true end
        end
    end)
    ghost, ghostRoot = g, gRoot
    ghostHead = g:FindFirstChild("Head")
    -- the copy turns to face the camera while shift locked, the way the real
    -- character does; its own physics is switched off below, so this only
    -- affects the direction the hub writes onto it
    pcall(function()
        local gh = g:FindFirstChildOfClass("Humanoid")
        if gh then gh.AutoRotate = false end
    end)
    -- the clone was made from the buried body, which carries the hub's own
    -- camera lift: clear it here so Roblox's camera starts at the copy's head
    pcall(function()
        local ghum = g:FindFirstChildOfClass("Humanoid")
        if ghum then ghum.CameraOffset = Vector3.zero end
    end)
    pcall(invisTag, ghostHead or gRoot)
    B.ghostFor = LP.Character
    g.Parent = workspace
    local gset = nil
    pcall(function() gset = animBuildSet(g, c) end)
    if gset then
        B.ghostSet = gset
        B.ghostAnim = true
    end
    if selfAn and gset then
        -- the copy has its own joints and animator: it plays the animation
        -- pack itself, so the parts are freed from the frame mirror and the
        -- root is the only thing held in place
        B.ghostSelf = true
        for _, pair in ipairs(ghostPairs) do
            local pp = pair[2]
            if pp and pp:IsA("BasePart") and pp ~= gRoot then
                pcall(function()
                    pp.Anchored = false
                    pp.CanCollide = false
                    pp.Massless = true
                end)
            end
        end
    else
        B.ghostSelf = false
    end
    if B.ghostSet then pcall(function() animSetPlay(B.ghostSet, "idle") end) end
end

-- runs AFTER physics, so nothing gets a chance to push the body back up
-- shift lock while invisible ----------------------------------------
-- Roblox's own shift lock pivots the camera around the buried body's root,
-- 12 studs underground, so the screen jumps off its spot and never locks
-- over the shoulder. These let the shift key keep working while invisible:
-- the camera orbits the copy above ground, the mouse still turns the view,
-- and the buried body turns to face the camera with it.

function shiftLockOn()
    local now = os.clock()
    local cams = B.slCams
    if not cams and now - (B.slLook or 0) > 1 then
        B.slLook = now
        local ok, found = pcall(function()
            local pm = LP.PlayerScripts:FindFirstChild("PlayerModule")
            if not pm then return nil end
            local mod = require(pm)
            if type(mod) ~= "table" or type(mod.GetCameras) ~= "function" then return nil end
            return mod:GetCameras()
        end)
        if ok and found then
            B.slCams = found
            cams = found
        end
    end
    if cams then
        local ok, v = pcall(function()
            local fn = cams.GetShiftLockEnabled
            if type(fn) == "function" then
                local a, b = pcall(fn, cams)
                if a and b ~= nil then return b end
            end
            local slc = rawget(cams, "shiftLockController")
            if type(slc) == "table" and slc.enabled ~= nil then return slc.enabled end
            local acc = rawget(cams, "activeCameraController")
            if type(acc) == "table" then
                local f2 = acc.GetShiftLockEnabled
                if type(f2) == "function" then
                    local a, b = pcall(f2, acc)
                    if a and b ~= nil then return b end
                end
                if acc.isMouseLocked ~= nil then return acc.isMouseLocked end
                local s2 = rawget(acc, "shiftLockController")
                if type(s2) == "table" and s2.enabled ~= nil then return s2.enabled end
            end
            return nil
        end)
        if ok and v ~= nil then return v and true or false end
    end
    -- backup: roblox locks the cursor to the middle of the screen for shift
    -- lock. a mouse button on screen also leaves the cursor unlocked, so this
    -- reading is only trusted when it clearly says locked; otherwise nil means
    -- "could not read", and the shift key decides instead
    local ok2, mb = pcall(function() return UIS.MouseBehavior end)
    if ok2 and mb == Enum.MouseBehavior.LockCenter then return true end
    return nil
end

-- the camera while invisible is Roblox's own: it orbits the copy above ground
-- (Camera.CameraSubject is the copy's Humanoid), so shift lock, mouse turning
-- and the scroll wheel behave exactly as they do when the player is visible.
-- this only marks whether shift lock is on, so the copy turns to face the
-- camera the way the real body does
-- the shift key itself: roblox toggles its own or shift lock with this key,
-- and some games swap the camera module out, so the key edge is tracked here
-- as the backup signal that shift lock is on while invisible
pcall(function()
    if B.shiftInputConn then B.shiftInputConn:Disconnect() end
    B.shiftInputConn = UIS.InputBegan:Connect(function(input, processed)
        local k = input.KeyCode
        if k == Enum.KeyCode.LeftShift or k == Enum.KeyCode.RightShift then
            B.shiftHeld = true
        end
    end)
    if B.shiftInputEnd then B.shiftInputEnd:Disconnect() end
    B.shiftInputEnd = UIS.InputEnded:Connect(function(input)
        local k = input.KeyCode
        if k == Enum.KeyCode.LeftShift or k == Enum.KeyCode.RightShift then
            B.shiftHeld = false
        end
    end)
end)

function invisShiftStep()
    if B.freeCam or not B.invisActive or B.spyCam then
        B.invisShift = false
        return
    end
    -- what roblox's own shift lock says. nil means the camera module could
    -- not be read at all (a game swapped it) - only then does the key decide,
    -- so a held shift can never disagree with the real shift lock
    local sl = shiftLockOn()
    if sl == nil then
        B.invisShift = B.shiftHeld and true or false
    else
        B.invisShift = sl and true or false
    end
end

-- what Roblox's own camera should orbit while invisible: the copy's Humanoid
-- above ground, so the default camera, shift lock and zoom work on it exactly
-- as they work on the real character
function ghostSubject()
    if ghost and ghost.Parent then
        local gh = ghost:FindFirstChildOfClass("Humanoid")
        if gh and gh.Parent then return gh end
        if ghostHead and ghostHead.Parent then return ghostHead end
        if ghostRoot and ghostRoot.Parent then return ghostRoot end
    end
    return nil
end

-- runs before physics as well as after it: nothing can lift the buried body
function invisPinStep()
    if not B.invisActive or B.invisHoldY == nil then return end
    local c = LP.Character
    local root = c and c:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local p = root.Position
    if math.abs(p.Y - B.invisHoldY) > 0.001 then
        local look = root.CFrame.LookVector
        local yaw = 0
        if look.X * look.X + look.Z * look.Z > 0.0001 then
            yaw = math.atan2(-look.X, -look.Z)
        end
        pcall(function()
            root.CFrame = CFrame.new(p.X, B.invisHoldY, p.Z) * CFrame.Angles(0, yaw, 0)
        end)
    end
    local v = root.AssemblyLinearVelocity
    if math.abs(v.Y) > 0.01 then
        pcall(function() root.AssemblyLinearVelocity = Vector3.new(v.X, 0, v.Z) end)
    end
end

-- true while a movement key is down: the heading hold after landing lets go
-- the instant the player steers, so WASD turns the body as normal again
function pinHeld()
    local ok, keys = pcall(function() return UIS:GetKeysPressed() end)
    if not ok or type(keys) ~= "table" then return false end
    for _, k in ipairs(keys) do
        local kc = k.KeyCode
        if kc == Enum.KeyCode.W or kc == Enum.KeyCode.A or kc == Enum.KeyCode.S or kc == Enum.KeyCode.D
            or kc == Enum.KeyCode.Up or kc == Enum.KeyCode.Down
            or kc == Enum.KeyCode.Left or kc == Enum.KeyCode.Right then
            return true
        end
    end
    return false
end

function invisStep(dt)
    local c = LP.Character
    local root = c and c:FindFirstChild("HumanoidRootPart")
    local hum = c and c:FindFirstChildOfClass("Humanoid")
    if not root or not hum then return end

    if B.invisBaseY == nil or B.invisHoldY == nil then return end

    local off = B.invisOffset or 3

    -- rays for the copy above ground ignore the buried body, the copy itself
    -- and the two helper bricks under the floor
    local skip = {}
    if LP.Character then table.insert(skip, LP.Character) end
    if ghost then table.insert(skip, ghost) end
    if ghostPad then table.insert(skip, ghostPad) end
    if ghostLid then table.insert(skip, ghostLid) end
    -- people: solid to the copy only while the Hitbox card is on
    if not B.hitboxOn then
        for _, pl in ipairs(Players:GetPlayers()) do
            if pl ~= LP and pl.Character then table.insert(skip, pl.Character) end
        end
    end
    rayParams.FilterDescendantsInstances = skip

    local function floorBelow(x, z, fromY, dist)
        local hit = workspace:Raycast(Vector3.new(x, fromY, z), Vector3.new(0, -dist, 0), rayParams)
        if hit then return hit.Position.Y end
        return nil
    end

    -- how far the copy can walk in a straight line before a wall stops it:
    -- checked a little above a stair step and at chest height, so small steps
    -- are walked up but walls, railings and furniture block it like a player
    local function clearMove(fx, fz, dx, dz, feetY)
        local d = math.sqrt(dx * dx + dz * dz)
        if d < 0.0001 then return 0 end
        local dir = Vector3.new(dx / d, 0, dz / d)
        local best = d
        local rad = 1.1
        local heights = { feetY + 2.25, feetY + 3.6, feetY + off * 2 - 0.3 }
        for _, hy in ipairs(heights) do
            local org = Vector3.new(fx, hy, fz) + dir * 0.05
            local hit = workspace:Raycast(org, dir * (d + rad), rayParams)
            if hit then
                local free = hit.Distance - rad + 0.05
                if free < 0 then free = 0 end
                if free < best then best = free end
            end
        end
        return best
    end

    -- the walk sim starts where the body stands the first time it goes under
    if not B.gInit then
        B.gInit = true
        B.gx, B.gz = root.Position.X, root.Position.Z
        B.gFeet = B.invisGroundY or (B.invisBaseY - off)
        B.gVy = 0
        B.gGrounded = true
        B.gYaw = nil
        B.gJumpYaw = nil
    end

    local gx, gz = B.gx, B.gz
    local feet = B.gFeet
    local vy = B.gVy or 0
    local grounded = B.gGrounded and true or false

    -- the humanoid's own move signal: the game's controls already turned the
    -- keys into a camera-relative direction, so walking feels the same
    local mv = hum.MoveDirection
    local mx, mz = mv.X, mv.Z
    local ml = math.sqrt(mx * mx + mz * mz)
    if ml > 0.001 and not S.flying then
        -- the copy walks at the speed set on the Walk Speed card; a game can
        -- rewrite the buried body's WalkSpeed at any time
        local spd = B.speedValue or tonumber(hum.WalkSpeed) or 16
        if spd > 0 then
            local stepX = mx / ml * spd * dt
            local stepZ = mz / ml * spd * dt
            if S.noclip then
                -- noclip card on: nothing above ground blocks the copy either
                gx = gx + stepX
                gz = gz + stepZ
            else
                local okX = clearMove(gx, gz, stepX, 0, feet)
                gx = gx + ((stepX >= 0) and okX or -okX)
                local okZ = clearMove(gx, gz, 0, stepZ, feet)
                gz = gz + ((stepZ >= 0) and okZ or -okZ)
            end
        end
    end

    -- a dash: eased forward glide at a held height, blocked by walls unless
    -- the Noclip card is on, so it behaves exactly like the real body's dash
    if B.gDash then
        local d = B.gDash
        local p = math.clamp((os.clock() - d.t0) / d.dur, 0, 1)
        local ease = 1 - (1 - p) ^ 3
        local tx = d.sx + (d.ex - d.sx) * ease
        local tz = d.sz + (d.ez - d.sz) * ease
        local dx = tx - gx
        local dz = tz - gz
        if S.noclip then
            gx = tx
            gz = tz
        else
            local okX = clearMove(gx, gz, dx, 0, feet)
            gx = gx + ((dx >= 0) and okX or -okX)
            local okZ = clearMove(gx, gz, 0, dz, feet)
            gz = gz + ((dz >= 0) and okZ or -okZ)
        end
        if p >= 1 then B.gDash = nil end
    end

    local gy
    if S.flying then
        -- the Fly card flies the copy: camera relative WASD at Fly Speed,
        -- space and ctrl for up and down - the same as flying the real body
        local held = UIS:GetKeysPressed()
        local cl = Camera.CFrame
        local fdir = Vector3.zero
        for _, k in ipairs(held) do
            local code = k.KeyCode
            if code == Enum.KeyCode.W or code == Enum.KeyCode.Up then fdir = fdir + cl.LookVector end
            if code == Enum.KeyCode.S or code == Enum.KeyCode.Down then fdir = fdir - cl.LookVector end
            if code == Enum.KeyCode.A or code == Enum.KeyCode.Left then fdir = fdir - cl.RightVector end
            if code == Enum.KeyCode.D or code == Enum.KeyCode.Right then fdir = fdir + cl.RightVector end
        end
        local fl = Vector3.new(fdir.X, 0, fdir.Z).Magnitude
        if fl > 0.01 and not B.gDash then
            local sp = B.flySpeed * dt
            local sx = fdir.X / fl * sp
            local sz = fdir.Z / fl * sp
            if S.noclip then
                gx = gx + sx
                gz = gz + sz
            else
                local okX = clearMove(gx, gz, sx, 0, feet)
                gx = gx + ((sx >= 0) and okX or -okX)
                local okZ = clearMove(gx, gz, 0, sz, feet)
                gz = gz + ((sz >= 0) and okZ or -okZ)
            end
        end
        for _, k in ipairs(held) do
            if k.KeyCode == Enum.KeyCode.Space then
                B.lift = (B.lift or 0) + B.flySpeed * dt
            elseif k.KeyCode == Enum.KeyCode.LeftControl then
                B.lift = math.max(0, (B.lift or 0) - B.flySpeed * dt)
            end
        end
        B.liftVel = 0
        gy = floorBelow(gx, gz, feet + 200, 400) or B.invisGroundY or feet
        feet = gy + (B.lift or 0)
        vy = 0
        grounded = true
    else
        -- ground under the copy: a stair step is anything up to 2 studs,
        -- anything lower than that is a ledge and the copy falls off it
        local fBel = floorBelow(gx, gz, feet + 2.1, 2.9)
        if grounded then
            if fBel and fBel >= feet - 0.7 then
                feet = fBel
            else
                grounded = false
                vy = 0
            end
        end
        if not grounded then
            vy = vy - 196.2 * dt
            local nextFeet = feet + vy * dt
            local f2 = floorBelow(gx, gz, feet + 2.1, 400)
            if vy <= 0 and f2 and nextFeet <= f2 then
                nextFeet = f2
                vy = 0
                grounded = true
            end
            feet = nextFeet
        end
        gy = floorBelow(gx, gz, feet + 2.1, 400) or B.invisGroundY or feet
    end

    B.gx, B.gz, B.gFeet, B.gVy, B.gGrounded = gx, gz, feet, vy, grounded
    B.invisGroundY = gy
    local base = gy + off
    -- the buried body holds the exact height it was switched on at: however
    -- high the copy above ground climbs, the body underneath never rides up
    -- or down - it only follows side to side, so it can never poke through
    -- the floor and be seen
    if B.invisHoldY0 == nil then
        B.invisHoldY0 = B.invisHoldY or (gy - B.INV_DEPTH + off)
    end
    local holdY = B.invisHoldY0
    B.invisBaseY = base
    B.invisHoldY = holdY
    B.lift = math.max(0, feet - gy)
    B.liftVel = vy

    -- re-assert the focus lift every frame; a game camera script that writes
    -- the subject back to the humanoid gets the same view as the copy, and the
    -- hop rides along so jumping still looks like jumping
    -- the copy above ground is the camera subject, and a humanoid's
    -- CameraOffset is added only in third person - in shift lock roblox skips
    -- it. a lift left on either humanoid is what threw the view 12 studs into
    -- the sky when shift lock was pressed, so both are held at zero here
    if hum.CameraOffset.Magnitude > 0.01 then
        hum.CameraOffset = Vector3.zero
    end
    if hum.JumpPower ~= 0 then pcall(function() hum.JumpPower = 0 end) end
    if hum.UseJumpPower == false and hum.JumpHeight ~= 0 then
        pcall(function() hum.JumpHeight = 0 end)
    end

    local floorY = holdY - off - 1
    if not ghostPad or not ghostPad.Parent or not B.padAt
        or (Vector3.new(gx, 0, gz) - B.padAt).Magnitude > 60
        or math.abs(floorY - (B.padY or floorY)) > 3 then
        B.padAt = Vector3.new(gx, 0, gz)
        B.padY = floorY
        makePad(gx, floorY, gz)
    end

    local lidY = holdY + (root.Size.Y * 0.5) + 1.15
    if not ghostLid or not ghostLid.Parent or not B.lidAt
        or (Vector3.new(gx, 0, gz) - B.lidAt).Magnitude > 60
        or math.abs(lidY - (B.lidY or lidY)) > 0.05 then
        B.lidAt = Vector3.new(gx, 0, gz)
        B.lidY = lidY
        makeLid(gx, lidY, gz)
    end

    -- facing: the body's own facing on the ground, or the camera's in shift
    -- lock. in the air the take-off facing is held, so a jump can never spin
    -- the copy around
    local airborne = (not grounded) or (B.lift > 0.02)
    local yaw = B.gYaw or 0
    if airborne and B.gJumpYaw then
        yaw = B.gJumpYaw
    else
        -- facing comes from the direction the body is trying to walk (or the
        -- camera while shift locked), never from the root the hub rewrites
        -- itself every frame - reading that back fed its own rotation round
        -- and round, which spun the copy on the spot
        local look = nil
        if B.invisShift and Camera then
            local cl = Camera.CFrame.LookVector
            if cl.X * cl.X + cl.Z * cl.Z > 0.04 then look = cl end
        end
        if not look then
            local md = hum.MoveDirection
            if md.X * md.X + md.Z * md.Z > 0.01 then look = md end
        end
        if look then
            -- a keyboard only ever reports eight ways to walk, so taking the
            -- facing straight from it snapped the copy between them. the
            -- wanted heading is the same, but the copy turns toward it by a
            -- small step every frame, the short way round, so it swings
            -- through every angle in between and settles instead of jumping
            local want = math.atan2(-look.X, -look.Z)
            local turn = B.gTurnStep or 0.25
            local diff = (want - yaw + math.pi) % (2 * math.pi) - math.pi
            if math.abs(diff) <= turn then
                yaw = want
            else
                yaw = yaw + (diff > 0 and turn or -turn)
            end
            yaw = (yaw + math.pi) % (2 * math.pi) - math.pi
        end
        if grounded and B.lift <= 0.02 then B.gJumpYaw = yaw end
    end
    B.gYaw = yaw
    -- the last heading the copy actually faced: coming out of invisible
    -- lands the real body on exactly this, so it never spins round on the way
    B.gLastYaw = yaw

    local upright = CFrame.new(gx, holdY, gz) * CFrame.Angles(0, yaw, 0)
    root.CFrame = upright
    root.AssemblyLinearVelocity = Vector3.zero
    root.AssemblyAngularVelocity = Vector3.zero

    -- the buried body is full noclip down there; put the humanoid back to
    -- Running if it ever drifts off it - but only every half second: every
    -- ChangeState makes the Animate script restart the animation from frame
    -- zero, so calling it every frame held the idle frozen
    local st = hum:GetState()
    if st ~= Enum.HumanoidStateType.Running and st ~= Enum.HumanoidStateType.Seated
        and st ~= Enum.HumanoidStateType.Dead and st ~= Enum.HumanoidStateType.Climbing then
        local nw = os.clock()
        if nw - (B.invisStFix or 0) > 0.5 then
            B.invisStFix = nw
            hum:ChangeState(Enum.HumanoidStateType.Running)
        end
    end
    -- the game puts its own animation back now and then: throw everything
    -- that is not one of our own tracks away, shut its Animate script again,
    -- and only restart our pose if it actually died (a replay restarts it at
    -- frame zero, so doing it every frame would stutter the animation)
    local atNow = os.clock()
    if atNow - (B.animKill or 0) > (B.lowEnd and 1.5 or 0.6) then
        B.animKill = atNow
        pcall(animKillForeign)
        if B.animScript and B.animScript.Parent and not B.animScript.Disabled then
            pcall(function() B.animScript.Disabled = true end)
        end
        if not B.bodySet or not B.bodySet.animator or not B.bodySet.animator.Parent then
            pcall(function() B.bodySet = animBuildSet(c, c) end)
        end
        pcall(function() animSetReassert(B.bodySet) end)
        pcall(function() animSetReassert(B.ghostSet) end)
    end

    if not ghost or not ghost.Parent or B.ghostFor ~= c then
        B.ghostFor = c
        makeGhost()
    end
    if ghost and ghostRoot then
        local showY = feet + off
        local gRootCF = CFrame.new(gx, showY, gz) * CFrame.Angles(0, yaw, 0)
        ghostRoot.CFrame = gRootCF
        -- in the air the copy keeps the exact pose it took off with and just
        -- rises and falls; only while standing on the ground does it copy the
        -- walking pose, so a jump can never flip or crumple it
        for i = 1, #ghostPairs do
            local pair = ghostPairs[i]
            local real, twin = pair[1], pair[2]
            if twin.Parent then
                if not B.ghostSelf or not B.ghostSet then
                    if real and real.Parent then
                        pair[3] = root.CFrame:ToObjectSpace(real.CFrame)
                    end
                    local poff = pair[3]
                    if poff then twin.CFrame = gRootCF * poff end
                end
            end
        end
        local movingNow = ml > 0.001
        local spdNow = B.speedValue or tonumber(hum.WalkSpeed) or 16
        pcall(function() animSetTick(B.ghostSet, movingNow, spdNow, airborne) end)
        pcall(function() animSetTick(B.bodySet, movingNow, spdNow, airborne) end)
        if not B.ghostCleared or os.clock() - B.ghostCleared > 0.2 then
            B.ghostCleared = os.clock()
            local hideHead = false
            if ghostHead and ghostHead.Parent and Camera then
                hideHead = (Camera.CFrame.Position - ghostHead.Position).Magnitude < 1.25
            end
            for _, d in ipairs(ghost:GetDescendants()) do
                if d:IsA("BasePart") then
                    local ltm = (hideHead and d == ghostHead) and 1 or 0
                    if d.LocalTransparencyModifier ~= ltm then d.LocalTransparencyModifier = ltm end
                end
            end
        end
        if not B.spyTarget then
            -- the copy is the camera's subject. roblox adds a humanoid's
            -- CameraOffset only in third person and skips it in shift lock, so
            -- any lift here would make the shift-lock view snap 12 studs up
            -- into the sky the moment shift is pressed. keep it at zero: the
            -- shift-lock camera then sits on the copy's head, exactly where the
            -- normal camera sits when the player is visible
            local ghum = ghost:FindFirstChildOfClass("Humanoid")
            if ghum and ghum.CameraOffset.Magnitude > 0.0001 then
                pcall(function() ghum.CameraOffset = Vector3.zero end)
            end
            local subject = ghostSubject()
            if subject and Camera.CameraSubject ~= subject then
                pcall(function() Camera.CameraSubject = subject end)
            end
        end
    end
end

-- belt and braces after any invisible / spy / shadow exit: a second later, if
-- the body still cannot turn and nothing else is holding its heading, switch
-- its own turning back on. nothing in the hub may leave the player frozen
function invisReleaseWatch()
    task.delay(1, function()
        if B.pinRoot or B.invisActive or B.faceMe or B.spyTarget or B.shadowTarget then return end
        if next(B.mv or {}) then return end
        local c = LP.Character
        local h = c and c:FindFirstChildOfClass("Humanoid")
        if h and not h.AutoRotate then pcall(function() h.AutoRotate = true end) end
    end)
end

function sinkEnd()
    if B.spyCam then
        B.spyCam = nil
        pcall(function() RunService:UnbindFromRenderStep("dnxSpyCam") end)
    end
    if B.spyConn then
        pcall(function() B.spyConn:Disconnect() end)
        B.spyConn = nil
    end
    Camera.CameraType = Enum.CameraType.Custom
    if B.physConn then
        pcall(function() B.physConn:Disconnect() end)
        B.physConn = nil
    end
    if B.invisBound then
        pcall(function() RunService:UnbindFromRenderStep("dnxInvis") end)
        B.invisBound = false
    end
    B.invisShift = false
    B.slZoom = nil
    pcall(function() RunService:UnbindFromRenderStep("dnxInvisCam") end)
    if B.pinConn then
        pcall(function() B.pinConn:Disconnect() end)
        B.pinConn = nil
    end
    if B.jumpConn then
        pcall(function() B.jumpConn:Disconnect() end)
        B.jumpConn = nil
    end
    if B.jumpConn2 then
        pcall(function() B.jumpConn2:Disconnect() end)
        B.jumpConn2 = nil
    end
    -- where the copy above ground is standing right now - even mid-hop, or on
    -- top of somebody's head. turning invisible off puts the real body there
    local dropPos = nil
    if ghostRoot and ghostRoot.Parent then
        pcall(function() dropPos = ghostRoot.Position end)
    end
    killGhost()
    B.lift = 0
    B.liftVel = 0
    B.gInit = nil
    B.gVy = 0
    B.gGrounded = nil
    B.gJumpYaw = nil
    local c = LP.Character
    local hum = c and c:FindFirstChildOfClass("Humanoid")
    if hum then
        hum.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.Viewer
        hum.CameraOffset = B.invisLiftBack or Vector3.zero
        B.invisLiftBack = nil
        pcall(function() hum.AutoRotate = true end)
        Camera.CameraSubject = hum
        if B.jumpPower0 ~= nil then
            pcall(function()
                hum.JumpPower = B.jumpPower0
                if B.jumpHeight0 ~= nil then hum.JumpHeight = B.jumpHeight0 end
                if B.useJumpPower0 ~= nil then hum.UseJumpPower = B.useJumpPower0 end
            end)
        end
        B.jumpPower0, B.jumpHeight0, B.useJumpPower0 = nil, nil, nil
    end
    if hum then
        pcall(function()
            hum:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
            hum:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
            hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
            hum:SetStateEnabled(Enum.HumanoidStateType.Landed, true)
        end)
    end
    pcall(animRestore)
    local root = c and c:FindFirstChild("HumanoidRootPart")
    if root and (dropPos or B.invisBaseY) then
        -- coming out always faces the body the way the camera is pointing:
        -- the camera's look is flattened to level so the body stands upright.
        -- the walking heading and the current rotation are only fallbacks for
        -- the rare frame where the camera has no usable direction
        local yaw
        do
            local cam = workspace.CurrentCamera
            local look = cam and cam.CFrame.LookVector
            if look and look.X * look.X + look.Z * look.Z > 0.0001 then
                yaw = math.atan2(-look.X, -look.Z)
            end
        end
        if yaw == nil then yaw = B.gLastYaw or B.gYaw end
        if yaw == nil then
            local look = root.CFrame.LookVector
            if look.X * look.X + look.Z * look.Z > 0.0001 then
                yaw = math.atan2(-look.X, -look.Z)
            end
        end
        if yaw == nil then yaw = 0 end
        local tx = dropPos and dropPos.X or root.Position.X
        local ty = dropPos and dropPos.Y or B.invisBaseY
        local tz = dropPos and dropPos.Z or root.Position.Z
        pcall(function()
            root.AssemblyLinearVelocity = Vector3.zero
            root.AssemblyAngularVelocity = Vector3.zero
            root.CFrame = CFrame.new(tx, ty, tz) * CFrame.Angles(0, yaw, 0)
        end)
        -- hold the heading only for the frame the body lands on, so the
        -- game's own turning cannot swing it while it settles, then let go
        -- the instant a movement key is touched
        if hum then
            -- the hold lasts only for the frame the body lands on. it always
            -- ends with the humanoid's own turning switched back ON - not with
            -- whatever it was before landing, which may already be off, and
            -- that is what used to leave the body frozen facing one way
            B.pinYaw = yaw
            B.pinRoot = root
            hum.AutoRotate = false
            local pinStart = os.clock()
            task.spawn(function()
                -- an error inside the loop must never escape without releasing
                xpcall(function()
                    while true do
                        if B.pinRoot and B.pinRoot ~= root then break end
                        if not root.Parent or not hum.Parent then break end
                        -- short ceiling so the hold can never stick by itself
                        if os.clock() - pinStart > 0.35 then break end
                        local px, pz = root.Position.X, root.Position.Z
                        pcall(function()
                            root.CFrame = CFrame.new(px, root.Position.Y, pz) * CFrame.Angles(0, yaw, 0)
                            if hum.Parent then hum.AutoRotate = false end
                        end)
                        -- the moment the player steers, the game gets the body back
                        if pinHeld() then break end
                        task.wait()
                    end
                end, function(e) warn("dragon0nx release: " .. tostring(e)) end)
                -- release: drop the hold first, then hand turning back
                -- unconditionally, so a second exit or a respawn cannot skip it
                B.pinRoot, B.pinYaw = nil, nil
                pcall(function() hum.AutoRotate = true end)
                invisReleaseWatch()
            end)
        end
    end
    invisCollide(true)
    B.hitboxTick = 0
    pcall(applyHitbox)
    B.invisBaseY = nil
    B.invisHoldY = nil
    B.invisHoldY0 = nil
    B.invisGroundY = nil
    B.invisOffset = nil
    B.lidAt, B.lidY = nil, nil
    B.gDash = nil
    B.gLastYaw = nil
    B.lastYaw = nil
    B.pinRoot, B.pinYaw = nil, nil
    -- fly has to be rebuilt either way: it drives the buried body normally and
    -- the copy while invisible
    if S.flying then
        pcall(function()
            stopFly()
            startFly()
        end)
    end
end

-- while flying, a fresh space press is the jump: it ends an emote (and
-- nothing else does - plain WASD flight and rising on held space keep it)
function flyHop()
    if S.emoteActive ~= nil then
        S.emoteActive = nil
        S.stopEmote()
        return true
    end
    return false
end

-- one hop per press: the copy up top jumps like a normal jump, the body down
-- the hole only walks (and has a lid over its head so it stays down there)
function invisHop()
    if not B.invisActive then return end
    if S.flying then return flyHop() end
    -- the Infinite Jump card lets the copy keep hopping in mid-air, one
    -- normal-height jump per fresh press, exactly like the card does on the
    -- real body
    if B.lift > 0.05 and not B.infJump then return end
    if B.gInit and B.gGrounded == false and not B.infJump then return end
    -- take-off speed is the humanoid's own JumpPower, or worked out from
    -- JumpHeight when the game uses that instead, so the hop reaches exactly
    -- the height a normal jump does and stairs and ledges are as climbable
    local v = 50
    if B.useJumpPower0 == false then
        local jh = tonumber(B.jumpHeight0) or 0
        if jh > 0 then v = math.sqrt(2 * 196.2 * jh) end
    else
        local jp = tonumber(B.jumpPower0) or 0
        if jp > 0 then v = jp end
    end
    if v < 20 then v = 20 end
    if v > 140 then v = 140 end
    if S.emoteActive ~= nil then
        S.emoteActive = nil
        S.stopEmote()
    end
    B.gJumpYaw = B.gYaw
    B.gVy = v
    B.gGrounded = false
    B.lift = 0.05
    B.liftVel = v
end

function setInvisible(on)
    if on and B.freeCam then pcall(freeCamOff, true) end
    B.invisActive = on
    do
        local c0 = LP.Character
        local r0 = c0 and c0:FindFirstChild("HumanoidRootPart")
        if on and r0 then
            local lk = r0.CFrame.LookVector
            if lk.X * lk.X + lk.Z * lk.Z > 0.0001 then
                B.lastYaw = math.atan2(-lk.X, -lk.Z)
            end
        end
    end
    sinkEnd()
    if not on then
        if invisRow then mark(invisRow, "OFF", false) end
        return
    end
    -- invisibility owns the body's height; a me-mover would fight it
    if B.mvClear then B.mvClear() end
    local c = LP.Character
    local root = c and c:FindFirstChild("HumanoidRootPart")
    local hum = c and c:FindFirstChildOfClass("Humanoid")
    if not root or not hum then
        B.invisActive = false
        say("no character")
        return
    end
    local gy = groundUnder(root.Position) or (root.Position.Y - (hum.HipHeight or 2) - 2)
    B.invisGroundY = gy
    B.invisOffset = math.max(root.Position.Y - gy, hum.HipHeight or 2)
    B.invisBaseY = gy + B.invisOffset
    B.invisHoldY = gy - B.INV_DEPTH + B.invisOffset
    -- the height the buried body stays at for the whole session: the copy
    -- above ground may climb as high as it likes, this number never changes
    B.invisHoldY0 = B.invisHoldY
    B.invisScan = os.clock()
    -- the walk sim starts fresh: the copy above ground walks the real map
    B.gInit = nil
    B.gVy = 0
    B.gGrounded = true
    B.gJumpYaw = nil
    B.gYaw = nil
    ensureGroups()
    invisCollide(false)
    -- the pad sits one stud under the sunk feet so the body never falls further
    makePad(root.Position.X, gy - B.INV_DEPTH - 1, root.Position.Z)
    B.padAt = Vector3.new(root.Position.X, 0, root.Position.Z)
    B.padY = gy - B.INV_DEPTH - 1
    local lidY0 = B.invisHoldY + (root.Size.Y * 0.5) + 1.15
    makeLid(root.Position.X, lidY0, root.Position.Z)
    B.lidAt = Vector3.new(root.Position.X, 0, root.Position.Z)
    B.lidY = lidY0
    local rot = root.CFrame - root.CFrame.Position
    root.CFrame = CFrame.new(root.Position.X, B.invisHoldY, root.Position.Z) * rot
    -- start the copy facing exactly the way the body was already facing
    do
        local lk = rot.LookVector
        if lk.X * lk.X + lk.Z * lk.Z > 0.0001 then
            B.gYaw = math.atan2(-lk.X, -lk.Z)
        end
    end

    hum.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
    -- the buried body is not the camera subject any more: the copy above
    -- ground is. roblox's camera adds a humanoid's CameraOffset only in third
    -- person and ignores it in shift lock, so leaving the lift on would make
    -- the view jump 12 studs the moment shift lock turned on. zero it here,
    -- at the same moment the body sinks, before the camera ever reads it
    B.invisLiftBack = hum.CameraOffset
    hum.CameraOffset = Vector3.zero
    Camera.CameraSubject = hum

    -- the buried body only walks: switching its own jump off means space hops
    -- the copy above ground instead of kicking the real body about
    B.jumpPower0 = hum.JumpPower
    B.jumpHeight0 = hum.JumpHeight
    B.useJumpPower0 = hum.UseJumpPower
    pcall(function()
        hum.JumpPower = 0
        hum.JumpHeight = 0
        -- no jump state at all down there: space only lifts the copy above
        -- ground, the buried body never kicks, tips or hops
        hum:SetStateEnabled(Enum.HumanoidStateType.Jumping, false)
        -- and no falling states: a body with every part non-collidable looks
        -- airborne to the humanoid, so it kept flickering between Freefall
        -- and Running every frame - that restarted the animation nonstop
        -- (the outfit's idle never played and the limbs flapped about)
        hum:SetStateEnabled(Enum.HumanoidStateType.Freefall, false)
        hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
        hum:SetStateEnabled(Enum.HumanoidStateType.Landed, false)
        -- and no swimming: a fully non-collidable body down a hole looks like
        -- water to roblox, and the game's Animate script answers with the
        -- swim loop - there is no water anywhere near the body
        hum:SetStateEnabled(Enum.HumanoidStateType.Swimming, false)
        if hum:GetState() ~= Enum.HumanoidStateType.Running then
            hum:ChangeState(Enum.HumanoidStateType.Running)
        end
    end)

    local anS = c and c:FindFirstChild("Animate")
    if anS and anS:IsA("BaseScript") then
        B.animScript = anS
        pcall(function() anS.Disabled = true end)
    end
    makeGhost()
    if not ghost or not ghostRoot then
        invisCollide(true)
        pcall(function()
            local r2 = root.CFrame - root.CFrame.Position
            root.CFrame = CFrame.new(root.Position.X, B.invisBaseY, root.Position.Z) * r2
        end)
        pcall(function()
            hum.CameraOffset = Vector3.zero
            Camera.CameraSubject = hum
            hum.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.Viewer
            hum.JumpPower = B.jumpPower0 or hum.JumpPower
            hum.JumpHeight = B.jumpHeight0 or hum.JumpHeight
            hum.UseJumpPower = (B.useJumpPower0 == nil) and hum.UseJumpPower or B.useJumpPower0
            hum:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
            hum:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
            hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
            hum:SetStateEnabled(Enum.HumanoidStateType.Landed, true)
            hum:SetStateEnabled(Enum.HumanoidStateType.Swimming, true)
        end)
        pcall(animRestore)
        B.invisBaseY = nil
        B.invisHoldY = nil
        B.invisActive = false
        if invisRow then mark(invisRow, "OFF", false) end
        say("could not clone your character")
        return
    end
    B.lift = 0
    B.liftVel = 0
    do
        local gs = ghostSubject()
        if gs then pcall(function() Camera.CameraSubject = gs end) end
    end
    pcall(function() B.bodySet = animBuildSet(c, c) end)
    B.slZoom = nil
    B.slWheelOn = true
    B.jumpConn = UIS.InputBegan:Connect(function(input, processed)
        if processed then return end
        if input.KeyCode == Enum.KeyCode.Space then invisHop() end
    end)
    -- JumpRequest still fires when the game has swallowed the space key itself
    local jok, jconn = pcall(function() return UIS.JumpRequest:Connect(function() invisHop() end) end)
    if jok then B.jumpConn2 = jconn end
    spinAngle, flipAngle = 0, 0
    B.physConn = RunService.Heartbeat:Connect(invisStep)
    -- shift lock view on the copy: runs right after Roblox's camera update
    -- every frame, so the game camera has already had its say
    pcall(function()
        RunService:UnbindFromRenderStep("dnxInvisCam")
        RunService:BindToRenderStep("dnxInvisCam", Enum.RenderPriority.Camera.Value + 1, invisShiftStep)
    end)
    -- and a pin before physics too, so the buried body can never ride up
    if B.pinConn then pcall(function() B.pinConn:Disconnect() end) end
    B.pinConn = RunService.Stepped:Connect(invisPinStep)
    B.invisBound = true
    if invisRow then mark(invisRow, "ON", true) end
end


-- the Invisible card calls this; it paints the switch from the real state
-- instead of trusting the click, and reports a failure instead of dying mute
function invisToggle()
    local row = invisRow
    local want = not B.invisActive
    local ok, err = pcall(setInvisible, want)
    local live = B.invisActive and true or false
    if row then
        pcall(mark, row, live and "ON" or "OFF", live)
        pcall(function() row:SetAttribute("on", live) end)
    end
    if not ok then
        if type(say) == "function" then say("invisible failed - " .. tostring(err), false) end
    elseif live then
        if type(say) == "function" then say("invisible on", true) end
    else
        if type(say) == "function" then say("invisible off", false) end
    end
end

-- spy --------------------------------------------------------------
-- body stays sunk where I stood (invisibility); the camera - and with it the
-- ear that voice chat listens from - rides THEIR head and looks where they look,
-- while my microphone stays down by my body so they never hear me
function asPlayerRef(t)
    if not t then return nil end
    if typeof(t) == "Instance" then return t end
    local byId = t.UserId and Players:GetPlayerByUserId(t.UserId)
    if byId then return byId end
    if t.Name then return Players:FindFirstChild(t.Name) end
    return nil
end

function spyCamTarget()
    return asPlayerRef(B.spyTarget)
end

print("[dnx] step 5 (line 2224)")
function spyCamHead()
    local t = spyCamTarget()
    local c = t and t.Character
    if not c then return nil end
    local head = c:FindFirstChild("Head")
    if not (head and head:IsA("BasePart")) then
        head = c:FindFirstChild("HumanoidRootPart")
    end
    if not (head and head:IsA("BasePart")) then return nil end
    return head
end

-- places the camera on a ring around their head, looking in at them. Nothing
-- in the game is asked to help: the CFrame is simply written last every frame,
-- so whatever their camera scripts do first, this is what ends up on screen
function camNow()
    -- the game can swap CurrentCamera out from under us; follow the live one
    local c = workspace.CurrentCamera
    if c and c ~= Camera then Camera = c end
    return Camera
end

function spyCamPaint(dt)
    camNow()
    if B.spyEngine then return end
    local head = spyCamHead()
    local focus = head and (head.Position + Vector3.new(0, 0.7, 0)) or nil
    if focus then
        if not B.spyFocus then
            B.spyFocus = focus
        else
            B.spyFocus = B.spyFocus:Lerp(focus, math.clamp((dt or 0.016) * 14, 0, 1))
        end
    end
    if not B.spyFocus then return end
    -- the wheel only moves a target distance; the camera eases toward that
    -- target a little every frame so the zoom glides instead of snapping
    B.spyZoomTo = B.spyZoomTo or B.spyZoom or 12
    B.spyZoom = B.spyZoom or B.spyZoomTo
    local ease = math.clamp((dt or 0.016) * 6, 0, 1)
    B.spyZoom = B.spyZoom + (B.spyZoomTo - B.spyZoom) * ease
    if math.abs(B.spyZoomTo - B.spyZoom) < 0.02 then B.spyZoom = B.spyZoomTo end
    local rot = CFrame.fromEulerAnglesYXZ(B.spyPitch or 0, B.spyYaw or 0, 0)
    local pos = B.spyFocus - rot.LookVector * B.spyZoom
    Camera.CFrame = CFrame.new(pos) * rot
    B.spyWrote = pos
end

function spyCamLook(input)
    -- every bit of mouse movement is collected here and turned into camera
    -- movement once a frame in spyCamStep. it only counts while the right
    -- button is held, which is the same gesture the normal camera uses
    if not B.spyCam or B.spyEngine then return end
    if input.UserInputType ~= Enum.UserInputType.MouseMovement then return end
    if not B.spyHeld then return end
    local d = input.Delta
    B.spyDx = (B.spyDx or 0) + d.X
    B.spyDy = (B.spyDy or 0) + d.Y
end

function spyCamStep(dt)
    camNow()
    B.spyTicks = (B.spyTicks or 0) + 1
    -- looking round is a right-drag, the same gesture the normal camera uses:
    -- hold the right button, the cursor stays exactly where it is and the mouse
    -- swings the view round their head; let go and it freezes on that spot
    if not B.spyEngine then
        -- the right button is a UserInputType (MouseButton2). the old line
        -- asked for Enum.MouseButton, which does not exist, so this whole step
        -- threw an error every frame and the view never turned
        local held = false
        pcall(function() held = UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) end)
        if held and not B.spyHeld then
            B.spyHeld = true
            B.spyDx, B.spyDy = 0, 0
            pcall(function() UIS.MouseBehavior = Enum.MouseBehavior.LockCurrentPosition end)
        elseif B.spyHeld and not held then
            B.spyHeld = nil
            B.spyDx, B.spyDy = 0, 0
            pcall(function() UIS.MouseBehavior = Enum.MouseBehavior.Default end)
        end
        if B.spyHeld then
            local ax, ay = B.spyDx or 0, B.spyDy or 0
            B.spyDx, B.spyDy = 0, 0
            if ax == 0 and ay == 0 then
                -- backup: the locked-cursor delta, in case the movement events
                -- themselves carried nothing
                pcall(function()
                    local d2 = UIS:GetMouseDelta()
                    if d2 then ax, ay = d2.X, d2.Y end
                end)
            end
            if ax ~= 0 or ay ~= 0 then
                -- left/right mirrored: mouse right swings the view left, mouse left
                -- swings it right. up/down is normal: mouse up lifts the view, mouse
                -- down dips it.
                -- Speed matches Roblox's own camera: 0.5 degrees per pixel sideways
                -- and 0.77 of that up/down, scaled by the player's mouse sensitivity
                local mds = (UIS.MouseDeltaSensitivity or 1)
                local sx = math.rad(0.5) * mds
                local sy = math.rad(0.5) * 0.77 * mds
                B.spyYaw = (B.spyYaw or 0) - ax * sx
                B.spyPitch = math.clamp((B.spyPitch or 0) - ay * sy, -1.45, 1.45)
            end
        end
    end
    -- their head stays the subject whatever happens: if the game rewrites the
    -- camera after this runs, Roblox still ends up orbiting THEM rather than
    -- the body I left underground
    local head = spyCamHead()
    if head and Camera.CameraSubject ~= head then
        pcall(function() Camera.CameraSubject = head end)
    end
    if B.spyEngine then
        -- the engine drives it here: give the cursor back and let it orbit
        if UIS.MouseBehavior ~= Enum.MouseBehavior.Default then
            pcall(function() UIS.MouseBehavior = Enum.MouseBehavior.Default end)
        end
        B.spyHeld = nil
        if Camera.CameraType ~= Enum.CameraType.Custom then
            pcall(function() Camera.CameraType = Enum.CameraType.Custom end)
        end
        return
    end
    -- did last frame's CFrame survive? if the game keeps overwriting it, stop
    -- fighting and let the engine's own camera orbit their head instead
    if B.spyWrote then
        if (Camera.CFrame.Position - B.spyWrote).Magnitude > 2 then
            B.spyMiss = (B.spyMiss or 0) + 1
            if B.spyMiss >= 8 then
                B.spyEngine = true
                pcall(function() Camera.CameraType = Enum.CameraType.Custom end)
                say("engine look - hold right mouse to turn")
                return
            end
        else
            B.spyMiss = 0
        end
    end
    if Camera.CameraType ~= Enum.CameraType.Scriptable then
        pcall(function() Camera.CameraType = Enum.CameraType.Scriptable end)
    end
    spyCamPaint(dt)
end

-- is the pointer sitting on the hub itself? then the hub keeps the wheel
function mouseOverHubUi()
    local ok, m = pcall(function() return UIS:GetMouseLocation() end)
    if not ok or not m then return false end
    local ok2, objs = pcall(function() return UIS:GetGuiObjectsAtPosition(m.X, m.Y) end)
    if not ok2 or type(objs) ~= "table" then return false end
    for _, o in ipairs(objs) do
        if o then
            if B.gui and o:IsDescendantOf(B.gui) then return true end
            if B.profGui and o:IsDescendantOf(B.profGui) then return true end
        end
    end
    return false
end

function spyCamWheel(input)
    if not B.spyCam then return end
    if input.UserInputType ~= Enum.UserInputType.MouseWheel then return end
    if mouseOverHubUi() then return end
    local to = B.spyZoomTo or B.spyZoom or 12
    local was = math.floor(to)
    -- reversed: wheel OUT pulls the camera closer, wheel IN pushes it away
    B.spyZoomTo = math.clamp(to - input.Position.Z * 2, 3, 45)
    local now = math.floor(B.spyZoomTo)
    if now ~= was then say("zoom " .. now) end
end

function spyCamOn()
    B.spyCam = true
    B.spyHeld = nil
    B.spyDx, B.spyDy = 0, 0
    camNow()
    B.spyTicks = 0
    B.spyMiss = 0
    B.spyEngine = nil
    B.spyWrote = nil
    local head = spyCamHead()
    B.spyZoom = 12
    B.spyZoomTo = 12
    B.spyPitch = 0
    B.spyYaw = 0
    B.spyFocus = head and (head.Position + Vector3.new(0, 0.7, 0)) or nil
    if head then
        -- start looking the way they are looking
        local look = head.CFrame.LookVector
        B.spyYaw = math.atan2(-look.X, -look.Z)
    end
    pcall(function() RunService:UnbindFromRenderStep("dnxSpyCam") end)
    if B.spyConn then pcall(function() B.spyConn:Disconnect() end) end
    if B.spyWheel then pcall(function() B.spyWheel:Disconnect() end) end
    if B.spyLook then pcall(function() B.spyLook:Disconnect() end) end
    if B.spyKey then pcall(function() B.spyKey:Disconnect() end) end
    -- the very last slot in the frame: after the game's camera, after everything
    pcall(function()
        RunService:BindToRenderStep("dnxSpyCam", Enum.RenderPriority.Last.Value, spyCamStep)
    end)
    B.spyConn = RunService.RenderStepped:Connect(spyCamPaint)
    B.spyWheel = UIS.InputChanged:Connect(spyCamWheel)
    B.spyLook = UIS.InputChanged:Connect(spyCamLook)
    B.spyKey = UIS.InputBegan:Connect(function(input)
        if not B.spyCam then return end
        if input.UserInputType ~= Enum.UserInputType.Keyboard then return end
        if input.KeyCode == Enum.KeyCode.X then stopSpy() end
    end)
    pcall(function() Camera.CameraType = Enum.CameraType.Scriptable end)
    if head then pcall(function() Camera.CameraSubject = head end) end
    pcall(function() UIS.MouseBehavior = Enum.MouseBehavior.Default end)
    pcall(spyCamPaint, 0.016)
    say("spy on - hold right mouse to look, wheel to zoom, X to stop")
    print("dragon0nx: spy on - hold RIGHT MOUSE and move it to swing the view, wheel to zoom, X or the button to stop")
end

function spyCamOff()
    B.spyCam = nil
    B.spyHeld = nil
    B.spyDx, B.spyDy = 0, 0
    pcall(function() RunService:UnbindFromRenderStep("dnxSpyCam") end)
    if B.spyConn then
        pcall(function() B.spyConn:Disconnect() end)
        B.spyConn = nil
    end
    if B.spyWheel then
        pcall(function() B.spyWheel:Disconnect() end)
        B.spyWheel = nil
    end
    if B.spyLook then
        pcall(function() B.spyLook:Disconnect() end)
        B.spyLook = nil
    end
    if B.spyKey then
        pcall(function() B.spyKey:Disconnect() end)
        B.spyKey = nil
    end
    -- the cursor is free the whole time, so there is nothing to hand back
    -- here; only the camera and the ring state need clearing
    pcall(function() UIS.MouseBehavior = Enum.MouseBehavior.Default end)
    B.spyFocus = nil
    B.spyYaw = nil
    B.spyPitch = nil
    B.spyZoom = nil
    B.spyZoomTo = nil
    B.spyWrote = nil
    B.spyEngine = nil
    B.spyMiss = nil
    -- always give the camera back, even when the invisibility side already
    -- cleared the flag on its way out
    camNow()
    pcall(function() Camera.CameraType = Enum.CameraType.Custom end)
    local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
    if hum then pcall(function() Camera.CameraSubject = hum end) end
end

function stopSpy(reveal)
    local had = B.spyTarget ~= nil
    B.spyTarget = nil
    pcall(function() B.profSpy.Text = "spy" end)
    -- camera first: setInvisible(false) tears the camera down on its way past
    spyCamOff()
    if had then
        local spBack = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
        if spBack and B.spySpeed then pcall(function() spBack.WalkSpeed = B.spySpeed end) end
    end
    if had and reveal ~= false then
        setInvisible(false)
        if invisRow then mark(invisRow, "OFF", false) end
    end
end

function startSpy(p)
    B.spyHeld = true
    if B.shadowTarget then stopShadow(true) end
    if B.mvClear then B.mvClear() end
    stopSpy()
    local spStood = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
    if spStood then
        B.spySpeed = spStood.WalkSpeed
        pcall(function() spStood.WalkSpeed = 0 end)
    end
    B.spyTarget = p
    pcall(function()
        if not B.invisActive then setInvisible(true) end
        if invisRow then pcall(mark, invisRow, "ON", true) end
    end)
    spyCamOn()
    task.delay(1, function()
        if B.spyTarget ~= p then return end
        local c2 = p.Character
        local h2 = c2 and (c2:FindFirstChild("Head") or c2:FindFirstChild("HumanoidRootPart"))
        if not h2 then return end
        local dist = (Camera.CFrame.Position - h2.Position).Magnitude
        if dist > 60 or (B.spyTicks or 0) < 10 then
            warn("dragon0nx: spy camera weak - ticks " .. tostring(B.spyTicks)
                .. " distance " .. math.floor(dist) .. " type " .. tostring(Camera.CameraType)
                .. " mode " .. (B.spyEngine and "engine" or "own"))
        end
    end)
    say("spy: body underground here, camera and ears on " .. p.Name, true)
end

function humanoid()
    local c = LP.Character
    return c and c:FindFirstChildOfClass("Humanoid")
end

print("[dnx] step 6 (line 2533)")
function applySpeed(v)
    local h = humanoid()
    if h then h.WalkSpeed = v end
end

function applyJump(v)
    local h = humanoid()
    if h then h.JumpPower = v end
end

function applyHeight(v)
    local h = humanoid()
    if h then h.HipHeight = v end
end

function applyGravity(v)
    workspace.Gravity = v
end

B.speedValue = 16
B.jumpValue = 50
B.heightValue = 2
B.gravityValue = 196.2

function applyAll()
    applySpeed(B.speedValue)
end

LP.CharacterAdded:Connect(function(c)
    c:WaitForChild("Humanoid")
    task.wait(0.4)
    applyAll()
    pcall(applyHitbox)
    if B.freeCam then pcall(freeCamOff, true) end
    if B.invisActive then setInvisible(true) end
    if B.flyOn then buildPad() end
    if B.bubbleOn then pcall(buildBubble) end
    if S.flying then
        stopFly()
        startFly()
    end
end)

-- fly --------------------------------------------------------------
-- NOT the flying card in Movement. This one is a firefly: whoever you touch
-- gets picked up, spun end over end and left hanging there, bobbing and
-- tumbling, until you turn it off again.
--
-- The spin can only be written, not pushed. A part owned by somebody else is
-- simulated on their own client, so a BodyAngularVelocity dropped inside it
-- gets overwritten on their next step. Writing the CFrame here every frame,
-- after their simulation has run, is the only version that holds.
B.flyOn = false
B.flyPad = nil
B.spins = {}
B.flyTick = 0

FLY_PAD = Vector3.new(4.6, 4.8, 2.4)
FLY_MAX = 12
FLY_REACH = 6.5

function endSpin(model)
    local st = model and B.spins[model]
    if not st then return false end
    B.spins[model] = nil
    if st.hum then pcall(function() st.hum.AutoRotate = true end) end
    if st.root and st.root.Parent then
        pcall(function() st.root.CFrame = CFrame.new(st.root.Position) end)
    end
    return true
end

function startSpin(model, quiet)
    if not model or model == LP.Character then return false end
    if B.spins[model] then return false end
    if not Players:GetPlayerFromCharacter(model) then return false end
    local root = model:FindFirstChild("HumanoidRootPart")
    local hum = model:FindFirstChildOfClass("Humanoid")
    if not root or not hum or hum.Health <= 0 then return false end
    local count = 0
    for _ in pairs(B.spins) do count = count + 1 end
    if count >= FLY_MAX then
        for m in pairs(B.spins) do
            endSpin(m)
            break
        end
    end
    B.spins[model] = {
        root = root,
        hum = hum,
        y = root.Position.Y,
        angle = 0,
        clock = 0,
        seed = math.random() * 6.28,
        rate = 5.5 + math.random() * 3,
    }
    -- the humanoid turns them towards wherever they walk; that fights the spin
    pcall(function() hum.AutoRotate = false end)
    if not quiet then
        local plr = Players:GetPlayerFromCharacter(model)
        say("fly - " .. tostring(plr and plr.Name or "someone"), true)
    end
    return true
end

-- one pass of every spin in flight
function spinRunner(dt)
    for model, st in pairs(B.spins) do
        local root, hum = st.root, st.hum
        if not root or not root.Parent or not hum or hum.Health <= 0 or not model.Parent then
            endSpin(model)
        else
            st.clock = st.clock + dt
            st.angle = st.angle + dt * st.rate
            -- bob and wobble out of phase so they look alive, not on a spit
            local bob = math.sin(st.clock * 6.5 + st.seed) * 1.3
            local tiltX = math.sin(st.clock * 4.7 + st.seed) * 0.45
            local tiltZ = math.cos(st.clock * 3.9 + st.seed * 1.7) * 0.45
            local p = root.Position
            pcall(function()
                -- height is held where they were picked up: sideways is theirs
                root.CFrame = CFrame.new(Vector3.new(p.X, st.y + bob, p.Z))
                    * CFrame.Angles(0, st.angle, 0)
                    * CFrame.Angles(tiltX, 0, tiltZ)
            end)
        end
    end
end

-- the pad is the trigger: solid and welded to us, so they bump it
function killPad()
    if B.flyPad then pcall(function() B.flyPad:Destroy() end) end
    B.flyPad = nil
    _G.dragon0nxFlyPad = nil
end

buildPad = function()
    killPad()
    local c = LP.Character
    local root = c and c:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local p = Instance.new("Part")
    p.Name = "dragon0nxFlyPad"
    p.Size = FLY_PAD
    p.CFrame = root.CFrame
    p.Transparency = 1
    p.CanCollide = true
    p.CanQuery = false
    p.CanTouch = true
    p.Massless = true
    p.Anchored = false
    p.Parent = c
    local w = Instance.new("WeldConstraint")
    w.Part0 = p
    w.Part1 = root
    w.Parent = p
    B.flyPad = p
    _G.dragon0nxFlyPad = p

    p.Touched:Connect(function(hit)
        if not B.flyOn then return end
        local model = hit:FindFirstAncestorOfClass("Model")
        if not model or model == LP.Character then return end
        startSpin(model)
    end)
end

-- CanTouch can miss a fast pass, so work the pad area on a slow timer too
function flyScan(dt)
    B.flyTick = B.flyTick + dt
    if B.flyTick < 0.2 then return end
    B.flyTick = 0
    local c = LP.Character
    if not c then return end
    local myRoot = c:FindFirstChild("HumanoidRootPart")
    if not myRoot then return end
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LP and plr.Character then
            local orp = plr.Character:FindFirstChild("HumanoidRootPart")
            if orp and (orp.Position - myRoot.Position).Magnitude < FLY_REACH then
                startSpin(plr.Character, true)
            end
        end
    end
end

function setFly(on)
    B.flyOn = on
    B.flyTick = 0
    if on then
        buildPad()
    else
        killPad()
        for m in pairs(B.spins) do endSpin(m) end
        B.spins = {}
    end
end

if _G.dragon0nxFlyLoop then
    pcall(function() _G.dragon0nxFlyLoop:Disconnect() end)
end
_G.dragon0nxFlyLoop = RunService.Heartbeat:Connect(function(dt)
    if B.flyOn then flyScan(dt) end
    spinRunner(dt)
end)

-- shadow ------------------------------------------------------------
-- Locks your body to the right-hand side of one person and rewrites the spot
-- every frame, so running, jumping or flying away cannot shake you off. Their
-- client owns their body, so writing the CFrame after their step is the only
-- version that holds; nothing on their side has to change.
local shadowRow
B.shadowTarget = nil
B.shadowConn = nil
B.shadowGap = 3.4

shadowPaint = function()
    if not B.profShadow then return end
    pcall(function()
        if B.shadowTarget and B.shadowConn and B.shadowConn.Connected then
            B.profShadow.Text = "stop"
            B.profShadow.BackgroundColor3 = CLR.pink
            B.profShadow.TextColor3 = CLR.pinkDim
        else
            B.profShadow.Text = "shadow"
            B.profShadow.BackgroundColor3 = CLR.panel
            B.profShadow.TextColor3 = CLR.txt
        end
    end)
end

stopShadow = function(quiet)
    if B.shadowConn then
        pcall(function() B.shadowConn:Disconnect() end)
        B.shadowConn = nil
    end
    local had = B.shadowTarget ~= nil
    B.shadowTarget = nil
    local mc = LP.Character
    local h = mc and mc:FindFirstChildOfClass("Humanoid")
    if h then pcall(function() h.AutoRotate = true end) end
    shadowPaint()
    if shadowRow then mark(shadowRow, "OFF", false) end
    if had and not quiet then say("shadow off - you are free") end
    return had
end

function shadowStep()
    local p = B.shadowTarget
    if not p then return end
    local myC = LP.Character
    if not myC then return end
    local tc = p.Character
    local troot = tc and tc:FindFirstChild("HumanoidRootPart")
    local thum = tc and tc:FindFirstChildOfClass("Humanoid")
    local myRoot = myC:FindFirstChild("HumanoidRootPart")
    if not troot or not thum or thum.Health <= 0 or not myRoot then
        stopShadow()
        return
    end
    local cf = troot.CFrame
    local pos = cf.Position + cf.RightVector * B.shadowGap
    local look = Vector3.new(cf.LookVector.X, 0, cf.LookVector.Z)
    if look.Magnitude < 0.05 then look = Vector3.new(0, 0, -1) end
    pcall(function()
        myRoot.CFrame = CFrame.lookAt(pos, pos + look)
        myRoot.AssemblyLinearVelocity = Vector3.zero
        myRoot.AssemblyAngularVelocity = Vector3.zero
    end)
end

local shadowErrs = 0
local function shadowStepSafe()
    local ok, err = pcall(shadowStep)
    if not ok then
        shadowErrs = shadowErrs + 1
        if shadowErrs <= 3 then print("dragon0nx: shadow step - " .. tostring(err)) end
    end
end

print("[dnx] step 7 (line 2802)")
function startShadow(p, quiet)
    if not p then return false end
    if B.shadowTarget == p and B.shadowConn and B.shadowConn.Connected then return true end
    local tc = p.Character
    local troot = tc and tc:FindFirstChild("HumanoidRootPart")
    local thum = tc and tc:FindFirstChildOfClass("Humanoid")
    if not troot or not thum or thum.Health <= 0 then
        say("they are not in this server")
        return false
    end
    stopShadow(true)
    -- one body, one owner: anything throwing ME around has to let go
    if B.mvClear then B.mvClear() end
    -- invisibility pins the body to its own recorded floor; one at a time
    if B.spyTarget then stopSpy(true) end
    if B.invisActive then setInvisible(false) end
    if invisRow then mark(invisRow, "OFF", false) end
    B.shadowTarget = p
    local mc = LP.Character
    local h = mc and mc:FindFirstChildOfClass("Humanoid")
    if h then pcall(function() h.AutoRotate = false end) end
    shadowPaint()
    if shadowRow then mark(shadowRow, "ON", true) end
    B.shadowConn = RunService.RenderStepped:Connect(shadowStepSafe)
    shadowStepSafe()
    if not quiet then say("shadow - locked to " .. p.Name .. "'s right", true) end
    return true
end

-- orbit / sit / scare ------------------------------------------------
-- Three ways to throw MY OWN body at somebody else. That matters: my
-- client owns my character, so a CFrame written here sticks, with no
-- fight from anybody else's client and nothing for the server to check.
-- Only one can run at a time - there is one of me.
B.mv = {}
B.mvConn = nil
B.cardMv = {}
B.profMv = {}
-- B.profWho is set by openProfile; profTarget is declared long after this
-- block, so the paint has to read a field instead of the local.
mvKindList = { "orbit", "sit", "scare", "pack" }

function mvPaint()
    for kind, btn in pairs(B.profMv) do
        local on = B.profWho ~= nil and B.mv[B.profWho] ~= nil and B.mv[B.profWho].kind == kind and B.mvConn ~= nil and B.mvConn.Connected
        pcall(function()
            btn.Text = on and (kind == "scare" and "back" or "stop") or kind
            btn.BackgroundColor3 = on and CLR.pink or CLR.panel
            btn.TextColor3 = on and CLR.pinkDim or CLR.txt
        end)
    end
    for kind, row in pairs(B.cardMv) do
        local any = false
        for _, st in pairs(B.mv) do
            if st.kind == kind then any = true end
        end
        mark(row, any and "ON" or "OFF", any)
    end
end

function mvDrop(p, quiet)
    local st = B.mv[p]
    if not st then return false end
    B.mv[p] = nil
    local c = LP.Character
    -- jump scare is a one-shot: letting go puts me back where I started
    -- anything that pinned the body has to be let go first, or it stays
    -- frozen where it was left
    local hr0 = c and c:FindFirstChild("HumanoidRootPart")
    if hr0 then pcall(function() hr0.Anchored = false end) end
    if st.kind == "scare" and st.home then
        local hr = c and c:FindFirstChild("HumanoidRootPart")
        if hr then
            pcall(function()
                hr.CFrame = st.home
                hr.AssemblyLinearVelocity = Vector3.zero
                hr.AssemblyAngularVelocity = Vector3.zero
            end)
        end
        local hh = c and c:FindFirstChildOfClass("Humanoid")
        local cam = workspace.CurrentCamera
        if hh and cam then pcall(function() cam.CameraSubject = hh end) end
    end
    local h = c and c:FindFirstChildOfClass("Humanoid")
    if h then
        pcall(function()
            h.WalkSpeed = st.myspeed
            h.AutoRotate = true
        end)
    end
    if st.tracks then
        for _, t in ipairs(st.tracks) do pcall(function() t:Stop(0.15) end) end
    end
    if st.crouch then
        for _, e in ipairs(st.crouch) do pcall(function() e[1].C0 = e[2] end) end
    end
    if st.packEngine then
        st.packEngine = nil
        local h2 = c and c:FindFirstChildOfClass("Humanoid")
        if h2 then
            pcall(function()
                if h2.PlayEmoteAsync then h2:PlayEmoteAsync(st.packName) else h2:PlayEmote(st.packName) end
            end)
            pcall(function() h2:ChangeState(Enum.HumanoidStateType.None) end)
        end
    end
    if B.mvConn and not next(B.mv) then
        pcall(function() B.mvConn:Disconnect() end)
        B.mvConn = nil
    end
    mvPaint()
    if not quiet then say(st.kind .. " off", true) end
    return true
end

function mvClear()
    for p in pairs(B.mv) do mvDrop(p, true) end
end
-- startShadow / startSpy / setInvisible all sit above this block, so they
-- reach the clearer through B instead of as a forward local.
B.mvClear = mvClear

-- the stock sit animation, played by hand on my own Animator. The default id
-- differs between rigs, so both are tried; whichever rig I am is the one that
-- shows. Priority sits above the Animate script so idle cannot argue with it.
function sitTracks(model)
    local hum = model and model:FindFirstChildOfClass("Humanoid")
    local anim = hum and hum:FindFirstChildOfClass("Animator")
    if not anim then return {} end
    local out = {}
    for _, id in ipairs({ "rbxassetid://2506281703", "rbxassetid://178130996" }) do
        local a = Instance.new("Animation")
        a.AnimationId = id
        local ok, track = pcall(function() return anim:LoadAnimation(a) end)
        if ok and track then
            pcall(function()
                track.Priority = Enum.AnimationPriority.Action4
                track.Looped = true
                track:Play(0.1)
            end)
            table.insert(out, track)
        end
        a:Destroy()
    end
    return out
end

-- one animation by id, played on my own Animator, looped at high priority.
-- The Backpack cheat uses this so the hang-off-their-back pose is the exact
-- animation the owner picked instead of folded leg joints.
function oneTrack(model, id)
    local hum = model and model:FindFirstChildOfClass("Humanoid")
    local anim = hum and hum:FindFirstChildOfClass("Animator")
    if not anim then return {} end
    local out = {}
    local function spin(aid)
        local a = Instance.new("Animation")
        a.AnimationId = aid
        local ok, track = pcall(function() return anim:LoadAnimation(a) end)
        if ok and track and (track.Length or 0) > 0 then
            pcall(function()
                track.Priority = Enum.AnimationPriority.Action4
                track.Looped = true
                track:Play(0.1)
            end)
            table.insert(out, track)
            return true
        end
        a:Destroy()
        return false
    end
    local num = tostring(id):match("(%d+)") or tostring(id)
    local first = "rbxassetid://" .. num
    if not spin(first) and S.emoteCandidates then
        for _, cand in ipairs(S.emoteCandidates(num)) do
            if cand ~= first and spin(cand) then break end
        end
    end
    return out
end

-- Crouch made from the R15 leg joints: thighs up, knees folded, a little lean
-- forward. Every joint's old C0 is kept so letting go puts the rig exactly
-- back. R6 has no knees, so nothing is found and the caller falls back to the
-- sit animation instead.
function packCrouch(model)
    local out = {}
    local function bend(name, rx)
        local j = model and model:FindFirstChild(name, true)
        if j and j:IsA("Motor6D") then
            local c0 = j.C0
            j.C0 = c0 * CFrame.Angles(rx, 0, 0)
            table.insert(out, { j, c0 })
        end
    end
    bend("LeftHip", 0.95)
    bend("RightHip", 0.95)
    bend("LeftKnee", -1.75)
    bend("RightKnee", -1.75)
    bend("LeftAnkle", 0.45)
    bend("RightAnkle", 0.45)
    bend("Waist", -0.2)
    return out
end

-- The Backpack pose is an emote number from the Roblox catalogue, so it goes
-- through the engine's own emote system first: that is the one route that
-- hands back the version of the animation made for my rig. Whatever it hands
-- back is measured on the body before it is trusted, because a wrong-rig track
-- loads, plays and reports its length while barely moving a joint.
function packAnimate(p, st)
    local mc = LP.Character
    local hum = mc and mc:FindFirstChildOfClass("Humanoid")
    if not hum or B.mv[p] ~= st then return end
    local num = st.packId
    local name = st.packName

    -- 1. engine emote: the number goes into the description's emote table
    --    under a private name, then Roblox is asked to play that name
    local okDesc = pcall(function()
        local d = S.emoteDesc and S.emoteDesc(hum)
        if not d then return end
        local got = d:GetEmotes()
        local merged = {}
        if type(got) == "table" then
            for k, v in pairs(got) do merged[k] = v end
        end
        merged[name] = { num }
        d:SetEmotes(merged)
    end)
    if okDesc then
        local motors, base = S.emotePose(mc)
        local played = false
        pcall(function()
            if hum.PlayEmoteAsync then
                played = hum:PlayEmoteAsync(name) and true or false
            elseif hum.PlayEmote then
                played = hum:PlayEmote(name) and true or false
            end
        end)
        if played then
            local best, hits = S.emoteMoved(motors, base)
            if B.mv[p] ~= st then return end
            if S.emotePassed(best, hits) then
                st.packEngine = true
                return
            end
            pcall(function()
                if hum.PlayEmoteAsync then hum:PlayEmoteAsync(name) else hum:PlayEmote(name) end
            end)
        end
    end

    -- 2. load the animation by hand, one candidate at a time, and keep only
    --    the one that actually moves the body
    local animator = hum:FindFirstChildOfClass("Animator")
    if animator and S.emoteCandidates then
        for _, cand in ipairs(S.emoteCandidates(num)) do
            if B.mv[p] ~= st then return end
            local a = Instance.new("Animation")
            a.AnimationId = cand
            local ok, track = pcall(function() return animator:LoadAnimation(a) end)
            if ok and track and (track.Length or 0) > 0 then
                local motors, base = S.emotePose(mc)
                pcall(function()
                    track.Priority = Enum.AnimationPriority.Action4
                    track.Looped = true
                    track:Play(0.1)
                end)
                local best, hits = S.emoteMoved(motors, base)
                if B.mv[p] ~= st then
                    pcall(function() track:Stop(0.1) end)
                    return
                end
                if S.emotePassed(best, hits) then
                    st.tracks = { track }
                    return
                end
                pcall(function() track:Stop(0.1) end)
            end
            a:Destroy()
        end
    end

    -- 3. nothing moved: fold the leg joints by hand (R15), or the stock sit
    --    pose on R6 which has no knees
    if B.mv[p] ~= st then return end
    st.crouch = packCrouch(mc)
    if not st.crouch or #st.crouch == 0 then
        st.crouch = nil
        st.tracks = sitTracks(mc)
    end
end

function mvStep()
    local mc = LP.Character
    local mroot = mc and mc:FindFirstChild("HumanoidRootPart")
    local mhum = mc and mc:FindFirstChildOfClass("Humanoid")
    if not mroot or not mhum then return end
    local now = os.clock()
    for p, st in pairs(B.mv) do
        local tc = p.Character
        local troot = tc and tc:FindFirstChild("HumanoidRootPart")
        local thum = tc and tc:FindFirstChildOfClass("Humanoid")
        if not troot or not thum or thum.Health <= 0 or p.Parent == nil then
            mvDrop(p, true)
        else
            local gap = now - st.last
            if gap > 0.2 then gap = 0.2 end
            st.last = now
            local base = troot.Position
            local look = troot.CFrame.LookVector
            local rot = troot.CFrame - troot.CFrame.Position
            local cf
            if st.kind == "orbit" then
                st.angle = st.angle + st.spin * gap
                local pos = base + Vector3.new(math.cos(st.angle) * st.radius, st.high, math.sin(st.angle) * st.radius)
                cf = CFrame.lookAt(pos, Vector3.new(base.X, pos.Y, base.Z))
            elseif st.kind == "sit" then
                -- pinned above their head. Their own rotation supplies the yaw so
                -- we turn together, and the position is eased, so nothing snaps
                -- between frames - that chatter was what shook the camera.
                local slot = base + Vector3.new(0, st.high, 0)
                if st.pos then
                    st.pos = st.pos:Lerp(slot, math.min(1, gap * 16))
                else
                    st.pos = slot
                end
                cf = CFrame.new(st.pos) * rot
            elseif st.kind == "pack" then
                -- back glued to their back, facing away from them, tucked up
                -- like a backpack. Follows their height and their turn, eased
                -- so their network updates do not shake me about.
                local flat = Vector3.new(look.X, 0, look.Z)
                if flat.Magnitude < 0.05 then flat = Vector3.new(0, 0, 1) end
                local slot = base - flat.Unit * st.off + Vector3.new(0, st.high, 0)
                if st.pos then
                    st.pos = st.pos:Lerp(slot, math.min(1, gap * 18))
                else
                    st.pos = slot
                end
                cf = CFrame.new(st.pos) * rot * CFrame.Angles(0, math.pi, 0)
            else
                -- scare: I start fully under the ground, shoot straight up to
                -- standing in front of them, and stay there until clicked again
                st.t = st.t + gap
                local up = math.clamp(st.t / st.dur, 0, 1)
                local e = 1 - (1 - up) * (1 - up) * (1 - up)
                cf = CFrame.new(st.spot.X, st.fromY + (st.standY - st.fromY) * e, st.spot.Z) * st.rot
                if up >= 1 then
                    -- risen: pin the body where it stands so gravity, the
                    -- humanoid and the game cannot drop it back down the hole
                    if not st.held then
                        st.held = true
                        pcall(function()
                            mhum.WalkSpeed = 0
                            mhum.AutoRotate = false
                            mhum:ChangeState(Enum.HumanoidStateType.Running)
                            local cam = workspace.CurrentCamera
                            if cam then cam.CameraSubject = mhum end
                        end)
                    end
                    if not mroot.Anchored then pcall(function() mroot.Anchored = true end) end
                    cf = CFrame.new(st.spot.X, st.standY, st.spot.Z) * st.rot
                end
            end
            pcall(function()
                mroot.CFrame = cf
                mroot.AssemblyLinearVelocity = Vector3.zero
                mroot.AssemblyAngularVelocity = Vector3.zero
                if mhum.WalkSpeed ~= 0 then mhum.WalkSpeed = 0 end
            end)
        end
    end
end

local mvErrs = 0
local function mvStepSafe()
    local ok, err = pcall(mvStep)
    if not ok then
        mvErrs = mvErrs + 1
        if mvErrs <= 3 then print("dragon0nx: orbit step - " .. tostring(err)) end
    end
end

function mvStart(p, kind, quiet)
    if not p then return false end
    local mc = LP.Character
    local mroot = mc and mc:FindFirstChild("HumanoidRootPart")
    local mhum = mc and mc:FindFirstChildOfClass("Humanoid")
    if not mroot or not mhum then
        say("no character")
        return false
    end
    local tc = p.Character
    local troot = tc and tc:FindFirstChild("HumanoidRootPart")
    local thum = tc and tc:FindFirstChildOfClass("Humanoid")
    if not troot or not thum or thum.Health <= 0 then
        say("they are not in this server")
        return false
    end
    mvClear()
    -- shadow, spy and invisibility all pin my body too; last one wins
    if B.shadowTarget then stopShadow(true) end
    if B.spyTarget then stopSpy(true) end
    if B.invisActive then setInvisible(false) end
    if invisRow then mark(invisRow, "OFF", false) end
    local st = { kind = kind, myspeed = mhum.WalkSpeed, last = os.clock(), angle = 0 }
    if kind == "orbit" then
        st.spin = 1.785
        st.radius = 5.5
        st.high = 1.6
        st.angle = math.random() * 6.283
    elseif kind == "sit" then
        st.high = 3.55
        st.tracks = sitTracks(mc)
    elseif kind == "pack" then
        st.off = 1.15
        st.high = 0.35
        st.packId = 100017736252186
        st.packName = "dragon0nx_pack"
    else
        -- jump scare: remember where I stood so letting go puts me right back
        st.home = mroot.CFrame
        local look = troot.CFrame.LookVector
        local flat = Vector3.new(look.X, 0, look.Z)
        if flat.Magnitude < 0.05 then flat = Vector3.new(0, 0, 1) end
        local spot = troot.Position + flat.Unit * 3.4
        local floorY = groundUnder(spot) or (troot.Position.Y - 3)
        local myFloor = groundUnder(mroot.Position)
        local off = myFloor and (mroot.Position.Y - myFloor) or 3
        off = math.clamp(off, 2, 3.5)
        st.spot = Vector3.new(spot.X, 0, spot.Z)
        st.standY = floorY + off
        st.fromY = st.standY - 6.2
        st.t = 0
        st.dur = 0.3
        local dx, dz = troot.Position.X - spot.X, troot.Position.Z - spot.Z
        if dx * dx + dz * dz < 0.01 then dx, dz = 0, 1 end
        st.rot = CFrame.lookAt(Vector3.zero, Vector3.new(dx, 0, dz))
    end
    B.mv[p] = st
    if kind == "pack" then
        task.spawn(function()
            if B.mv[p] == st then packAnimate(p, st) end
        end)
    end
    pcall(function() mhum.AutoRotate = false end)
    if not B.mvConn then B.mvConn = RunService.RenderStepped:Connect(mvStepSafe) end
    mvPaint()
    if not quiet then say(kind .. " - " .. p.Name, true) end
    return true
end

function mvToggle(p, row)
    for _, kind in ipairs(mvKindList) do
        if row == B.cardMv[kind] then
            if B.mv[p] and B.mv[p].kind == kind then mvDrop(p) else mvStart(p, kind) end
            return
        end
    end
end

function mvNearest()
    local mc = LP.Character
    local mroot = mc and mc:FindFirstChild("HumanoidRootPart")
    if not mroot then return nil end
    local best, bestD = nil, 400
    for _, plr in ipairs(Players:GetPlayers()) do
        local orp = plr ~= LP and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
        if orp then
            local d = (orp.Position - mroot.Position).Magnitude
            if d < bestD then best, bestD = plr, d end
        end
    end
    return best
end

print("[dnx] step 8 (line 3251)")
function mvCardClick(kind, row)
    for p, st in pairs(B.mv) do
        if st.kind == kind then mvDrop(p) return end
    end
    local p = mvNearest()
    if not p then say("nobody nearby") return end
    mvStart(p, kind)
end

-- teleport ----------------------------------------------------------
function teleportTo(target)
    local c = LP.Character
    local root = c and c:FindFirstChild("HumanoidRootPart")
    if not root then say("no character") return false end
    local cf = CFrame.new(target + Vector3.new(0, 3, 0))
    if typeof(target) ~= "Vector3" then cf = target + Vector3.new(0, 3, 0) end
    -- move the whole body, not just the root: the limbs and anything welded
    -- on come with PivotTo
    local moved = false
    if c.PivotTo then moved = pcall(function() c:PivotTo(cf) end) end
    if not moved then moved = pcall(function() root.CFrame = cf end) end
    if moved then
        pcall(function()
            root.AssemblyLinearVelocity = Vector3.zero
            root.AssemblyAngularVelocity = Vector3.zero
        end)
    end
    say(moved and "teleported" or "teleport failed - try again", moved)
    return moved
end

B.landing = {}

function setClickTP(on)
    if on then
        local conn = UIS.InputBegan:Connect(function(input, proc)
            if proc then return end
            local clicked = input.UserInputType == Enum.UserInputType.MouseButton1
            local keyed = input.KeyCode == Enum.KeyCode.E
            if not clicked and not keyed then return end
            local m = UIS:GetMouseLocation()
            local ray = Camera:ViewportPointToRay(m.X, m.Y)
            local params = RaycastParams.new()
            params.FilterType = Enum.RaycastFilterType.Exclude
            if LP.Character then
                params.FilterDescendantsInstances = { LP.Character }
            end
            local res = workspace:Raycast(ray.Origin, ray.Direction * 2000, params)
            if res then
                teleportTo(res.Position)
            else
                say("no floor under the cursor")
            end
        end)
        table.insert(B.landing, conn)
    else
        for _, c in ipairs(B.landing) do c:Disconnect() end
        B.landing = {}
    end
end

-- air walk ----------------------------------------------------------
local airPad, airConn

function clearAirPad()
    if airConn then airConn:Disconnect() airConn = nil end
    if airPad then airPad:Destroy() airPad = nil end
    local stray = workspace:FindFirstChild("dragon0nxAirPad")
    if stray then stray:Destroy() end
end

function setAirWalk(on)
    clearAirPad()
    if not on then
        workspace.Gravity = B.gravityValue
        return
    end
    local c = LP.Character
    local root = c and c:FindFirstChild("HumanoidRootPart")
    local hum = c and c:FindFirstChildOfClass("Humanoid")
    if not root then say("no character") return end
    local padY = root.Position.Y - (hum and hum.HipHeight or 2) - 2.6

    airPad = Instance.new("Part")
    airPad.Name = "dragon0nxAirPad"
    airPad.Size = Vector3.new(9, 1, 9)
    airPad.Anchored = true
    airPad.CanCollide = true
    airPad.Massless = true
    airPad.Transparency = 1
    airPad.CanQuery = false
    airPad.CanTouch = false
    airPad.CFrame = CFrame.new(root.Position.X, padY, root.Position.Z)
    airPad.Parent = workspace

    airConn = RunService.Stepped:Connect(function()
        local ch = LP.Character
        local r = ch and ch:FindFirstChild("HumanoidRootPart")
        if not r or not airPad then return end
        airPad.CFrame = CFrame.new(r.Position.X, padY, r.Position.Z)
    end)
end

-- spider walk --------------------------------------------------------
-- Walk on any face as if it were the floor: walls, ceilings, ledges and
-- corners. Nothing about the game's gravity or physics is changed.
--
-- On a normal floor the hub keeps its hands off completely: the humanoid
-- walks itself, turns itself and falls itself, so the ground feels exactly
-- like it always has. Only when the face under the feet is not a floor --
-- a wall or a ceiling -- or when you walk into one, does the hub take the
-- body over. Then it turns the body's own up onto that face, so the feet
-- stand on it, and it walks along it. With nothing in reach it lets go and
-- touches nothing at all, so a fall is the game's own gravity at full
-- strength, not a nudge.
--
-- Jumping is switched off while the feet are on a face (it still works on
-- normal ground) so nothing peels the body back off it.
local spiderConn
B.spiderOn = false
B.spiderUp = Vector3.yAxis
B.spiderLook = nil
B.spiderChar = nil
B.spiderMode = "flat"
B.spiderAir = 0
B.spiderStand = nil
B.spiderSpeed = nil
local spiderPrevAuto = nil
local spiderHeldJump = false
local spiderPrevJumpPower, spiderPrevJumpHeight
local spiderRig = nil
local spiderRay = RaycastParams.new()
spiderRay.FilterType = Enum.RaycastFilterType.Exclude
spiderRay.IgnoreWater = true
pcall(function() spiderRay.RespectCanCollide = true end)

-- anything rounder than this is ordinary floor (about 37 degrees)
local SPIDER_FLAT = 0.80

-- the smallest turn that takes one direction onto another (rotation only)
local function spiderTurnCF(a, b)
    local dot = math.clamp(a.Unit:Dot(b.Unit), -1, 1)
    if dot > 0.99995 then return CFrame.new() end
    if dot < -0.99995 then
        local axis = a:Cross(Vector3.xAxis)
        if axis.Magnitude < 1e-3 then axis = a:Cross(Vector3.zAxis) end
        return CFrame.fromAxisAngle(axis.Unit, math.pi)
    end
    return CFrame.fromAxisAngle(a:Cross(b).Unit, math.acos(dot))
end

-- ease a direction toward another without snapping
local function spiderEase(a, b, k)
    if k >= 0.999 then return b end
    local q = CFrame.new():Lerp(spiderTurnCF(a, b), k)
    local r = q * a
    if r.Magnitude < 1e-4 then return b end
    return r.Unit
end

local function spiderFree(hum)
    return S.flying or B.invisActive or B.freeCam or B.spyCam or B.dashing
        or B.shadowTarget or hum.PlatformStand or hum.Sit
end

local function spiderRigKill()
    if spiderRig then
        for _, o in pairs(spiderRig) do pcall(function() o:Destroy() end) end
        spiderRig = nil
    end
end

-- the rotator that turns the body's up onto the face
local function spiderRigMake(root)
    spiderRigKill()
    local att = Instance.new("Attachment")
    att.Name = "OnyxSpider"
    att.Parent = root
    local ao = Instance.new("AlignOrientation")
    ao.Name = "OnyxSpiderAO"
    pcall(function() ao.Mode = Enum.OrientationAlignmentMode.OneAttachment end)
    pcall(function() ao.AlignType = Enum.AlignmentType.Parallel end)
    ao.Attachment0 = att
    ao.RigidityEnabled = true
    ao.MaxTorque = math.huge
    pcall(function() ao.MaxAngularVelocity = math.huge end)
    ao.Responsiveness = 200
    ao.CFrame = CFrame.new()
    ao.Enabled = false
    ao.Parent = root
    spiderRig = { att = att, ao = ao }
end

-- walking is the humanoid's own on a floor, and the hub's on a face
local function spiderRelease(hum)
    if not hum then return end
    pcall(function() hum.AutoRotate = (spiderPrevAuto == nil) and true or spiderPrevAuto end)
    pcall(function() hum.WalkSpeed = B.spiderSpeed or hum.WalkSpeed end)
end

local function spiderTakeover(hum)
    if not hum then return end
    if spiderPrevAuto == nil then spiderPrevAuto = hum.AutoRotate end
    pcall(function() hum.AutoRotate = false end)
    pcall(function() hum.WalkSpeed = 0 end)
end

-- no jumping while the feet are on a face
local function spiderHoldJump(hum)
    if not hum or spiderHeldJump then return end
    spiderHeldJump = true
    spiderPrevJumpPower = hum.JumpPower
    spiderPrevJumpHeight = hum.JumpHeight
    pcall(function() hum.JumpPower = 0 end)
    pcall(function() hum.JumpHeight = 0 end)
end

local function spiderFreeJump(hum)
    if not hum or not spiderHeldJump then return end
    spiderHeldJump = false
    if spiderPrevJumpPower ~= nil then pcall(function() hum.JumpPower = spiderPrevJumpPower end) end
    if spiderPrevJumpHeight ~= nil then pcall(function() hum.JumpHeight = spiderPrevJumpHeight end) end
    spiderPrevJumpPower = nil
    spiderPrevJumpHeight = nil
end

-- one probe for a face that is not the floor underfoot
local function spiderFace(pos, up, look, standoff, ring)
    local best, bestD = nil, math.huge
    local function try(origin, dir, dist)
        local hit = workspace:Raycast(origin, dir * dist, spiderRay)
        if not hit then return end
        if hit.Normal:Dot(up) > 0.985 then return end
        local dd = (origin - hit.Position).Magnitude
        if dd < bestD then best, bestD = hit.Normal, dd end
    end
    try(pos + up * (standoff * 0.95), look, 3.2)
    try(pos + up * (standoff * 0.25), look, 3.4)
    try(pos - up * (standoff * 0.90), look, 3.2)
    if ring then
        for i = 0, 5 do
            local dir = CFrame.fromAxisAngle(up, math.rad(i * 60)) * look
            try(pos + up * (standoff * 0.6), dir, 5.0)
            try(pos - up * (standoff * 0.6), dir, 5.0)
        end
    end
    return best, bestD
end

-- the face under the feet, and how far away it is
local function spiderGround(pos, up, reach)
    local hit = workspace:Raycast(pos, -up * reach, spiderRay)
    if not hit then return nil end
    if hit.Normal:Dot(up) < 0.2 then return nil end
    local d = (pos - hit.Position):Dot(up)
    if d < -0.2 or d > reach then return nil end
    return hit.Normal, d
end

-- the face just under a ledge lip. if the floor you are on ends in front of
-- the feet and there is a face below that edge, this is a corner to walk
-- round, not a drop: the face is returned so the body is turned onto it
-- before the feet can leave the floor and fall away from it
local function spiderLip(pos, up, look, standoff)
    -- a floor still under the point in front of the feet means no edge yet
    local ahead = pos + look * (standoff * 0.55) - up * (standoff * 0.70)
    local under = workspace:Raycast(ahead, -up * 3.2, spiderRay)
    if under and under.Normal:Dot(up) > 0.55 then return nil end

    local origin = pos + look * (standoff * 0.35)

    local function try(dir, dist)
        local hit = workspace:Raycast(origin, dir * dist, spiderRay)
        if not hit then return nil end
        if hit.Normal:Dot(up) > 0.985 then return nil end
        return hit.Normal
    end

    -- sweep down off the horizontal, so the face below the lip is found at
    -- any depth instead of only straight ahead
    local face = try((look - up * 0.45).Unit, 3.6)
    if face then return face end
    face = try((look * 0.85 - up * 1.10).Unit, 4.0)
    if face then return face end
    return try((look * 0.55 - up * 1.60).Unit, 4.6)
end

local function spiderStep(dt)
    if not B.spiderOn then return end
    local c = LP.Character
    local root = c and c:FindFirstChild("HumanoidRootPart")
    local hum = c and c:FindFirstChildOfClass("Humanoid")
    if not root or not hum or hum.Health <= 0 then return end
    if not dt or dt <= 0 or dt > 0.35 then dt = 1 / 60 end

    if B.spiderChar ~= c then
        B.spiderChar = c
        B.spiderUp = Vector3.yAxis
        B.spiderLook = nil
        B.spiderMode = "flat"
        B.spiderAir = 0
        B.spiderSpeed = nil
        if hum.WalkSpeed and hum.WalkSpeed > 0 then B.spiderSpeed = hum.WalkSpeed end
    end
    if not B.spiderSpeed or B.spiderSpeed <= 0 then B.spiderSpeed = 16 end
    if not spiderRig or not spiderRig.att or spiderRig.att.Parent ~= root then spiderRigMake(root) end

    -- another card is driving the body: hand it straight back
    if spiderFree(hum) then
        if B.spiderMode ~= "flat" then
            B.spiderMode = "flat"
            if spiderRig and spiderRig.ao then pcall(function() spiderRig.ao.Enabled = false end) end
        end
        B.spiderAir = 0
        B.spiderUp = Vector3.yAxis
        B.spiderLook = nil
        spiderRelease(hum)
        spiderFreeJump(hum)
        return
    end

    spiderRay.FilterDescendantsInstances = { c }

    local up = B.spiderUp
    local look = B.spiderLook
    if not look then
        local lv = root.CFrame.LookVector
        look = lv - up * lv:Dot(up)
        if look.Magnitude < 0.01 then look = root.CFrame.RightVector end
        look = look.Unit
    end

    local pos = root.Position
    local standoff = B.spiderStand or ((hum.HipHeight or 2) + root.Size.Y * 0.5)
    -- the ring probe is for when there is nothing under the feet: falling,
    -- or already hanging on a face that has run out
    local ring = not groundD
    local faceN, faceD = spiderFace(pos, up, look, standoff, ring)
    local groundN, groundD = spiderGround(pos, up, standoff + 1.1)
    local moving = hum.MoveDirection.Magnitude > 0.05

    local mode
    if groundD and groundN then
        if groundN.Y > SPIDER_FLAT then
            -- a floor. only leave it for a wall in our face, or for the lip
            -- of the edge we are walking off
            if faceN and faceD and faceD <= 1.8 then
                mode = "wall"
            elseif moving then
                local lipN = spiderLip(pos, up, look, standoff)
                if lipN then
                    mode = "wall"
                    faceN, faceD = lipN, standoff
                else
                    mode = "flat"
                end
            else
                mode = "flat"
            end
        else
            mode = "wall"
        end
    elseif faceN and faceD and faceD <= ((B.spiderMode == "wall") and 6.5 or standoff + 1.4) then
        -- in the air: right against something, or still within reach of the
        -- face we just came off, so an edge never drops us
        mode = "wall"
    else
        mode = "air"
    end
    B.spiderMode = mode

    if mode == "wall" then
        if hum.WalkSpeed and hum.WalkSpeed > 0 then B.spiderSpeed = hum.WalkSpeed end
        spiderTakeover(hum)
        spiderHoldJump(hum)
        B.spiderAir = 0
    else
        spiderFreeJump(hum)
        if mode == "flat" and hum.WalkSpeed and hum.WalkSpeed > 0 then B.spiderSpeed = hum.WalkSpeed end
        spiderRelease(hum)
        if mode == "air" then B.spiderAir = B.spiderAir + dt else B.spiderAir = 0 end
    end

    -- the turn that puts the feet on the face
    if mode == "wall" then
        local target = faceN or groundN
        if target then up = spiderEase(up, target, 1 - math.exp(-dt * 26)) end
    elseif mode == "flat" then
        up = spiderEase(up, Vector3.yAxis, 1 - math.exp(-dt * 18))
    elseif B.spiderAir > 0.55 then
        up = spiderEase(up, Vector3.yAxis, 1 - math.exp(-dt * 10))
    end

    -- keep the facing square to the body's new up
    look = look - up * look:Dot(up)
    if look.Magnitude < 0.05 then
        local alt = root.CFrame.RightVector
        look = alt - up * alt:Dot(up)
    end
    if look.Magnitude < 0.05 then look = up:Cross(Vector3.zAxis) end
    if look.Magnitude < 0.05 then look = Vector3.new(0, 0, -1) end
    look = look.Unit

    -- what WASD is asking for, laid flat on the face. the camera is the
    -- reference, and when it looks straight at the face - where its look
    -- cannot be laid flat - the camera's own up is used, so on a wall W
    -- climbs it, S goes back down and A/D move along it
    local md = hum.MoveDirection
    local moveDir, mag = nil, 0
    if md.Magnitude > 0.05 then
        mag = math.min(1, md.Magnitude)
        local camCF = Camera.CFrame
        local cl, cr, cu = camCF.LookVector, camCF.RightVector, camCF.UpVector
        local flatLook = Vector3.new(cl.X, 0, cl.Z)
        if flatLook.Magnitude < 0.05 then flatLook = Vector3.new(0, 0, -1) end
        flatLook = flatLook.Unit
        local flatRight = Vector3.new(cr.X, 0, cr.Z)
        if flatRight.Magnitude < 0.05 then flatRight = Vector3.new(-flatLook.Z, 0, flatLook.X) end
        flatRight = flatRight.Unit
        local axF = md:Dot(flatLook)
        local axR = md:Dot(flatRight)
        local fwd = cl - up * cl:Dot(up)
        if fwd.Magnitude < 0.25 then fwd = cu - up * cu:Dot(up) end
        if fwd.Magnitude < 0.05 then fwd = look end
        fwd = fwd.Unit
        local rgt = cr - up * cr:Dot(up)
        if rgt.Magnitude < 0.05 then rgt = fwd:Cross(up) end
        if rgt.Magnitude < 0.05 then rgt = Vector3.new(1, 0, 0) end
        rgt = rgt.Unit
        local want = fwd * axF + rgt * axR
        want = want - up * want:Dot(up)
        if want.Magnitude > 0.05 then
            moveDir = want.Unit
        elseif math.abs(axF) > 0.05 then
            moveDir = axF > 0 and look or -look
        end
    end

    -- face where you walk, the way the normal Roblox turn does
    if moveDir then
        local ang = math.acos(math.clamp(look:Dot(moveDir), -1, 1))
        if ang > 0.02 then
            look = spiderEase(look, moveDir, 1 - math.exp(-dt * 16))
            look = look - up * look:Dot(up)
            if look.Magnitude > 0.01 then look = look.Unit else look = moveDir end
        end
    end

    -- wall and ceiling only: walk along the face and hold the feet on it.
    -- a floor and open air are left entirely to the humanoid, so no gravity
    -- is ever rewritten
    if mode == "wall" then
        -- the REAL face normal, not the eased one: the walking plane then
        -- is exactly the face, so nothing is steered off at an angle and
        -- the press goes straight into it
        local n = faceN or groundN or up
        local speed = B.spiderSpeed or 16
        if speed <= 0 then speed = 16 end

        -- the input, laid flat on the face, at full walking speed
        local mv = moveDir and (moveDir - n * moveDir:Dot(n))
        if mv and mv.Magnitude > 0.05 then mv = mv.Unit else mv = nil end

        local v = root.AssemblyLinearVelocity
        local vn = v:Dot(n)
        local vt = v - n * vn
        if mv then
            -- full normal walking speed, reached almost at once
            vt = vt:Lerp(mv * speed, 1 - math.exp(-dt * 45))
        elseif vt.Magnitude < 8 then
            -- standing still: the slide is killed outright. gravity adds a
            -- little every frame and it is thrown away here again, which is
            -- what holds the body still instead of letting it creep down
            vt = Vector3.zero
        else
            vt = vt:Lerp(Vector3.zero, 1 - math.exp(-dt * 18))
        end

        -- hold the feet at standing height off the face. this press is the
        -- only thing keeping the body on a wall or ceiling, and it acts
        -- along the face normal, not along world up
        local gh = workspace:Raycast(root.Position, -n * (standoff + 2), spiderRay)
        local toFace = gh and (root.Position - gh.Position):Dot(n) or standoff
        local err = standoff - toFace
        local press = math.clamp(err * 6, -12, 12) - 2.2
        pcall(function()
            root.AssemblyLinearVelocity = vt + n * press
            root.AssemblyAngularVelocity = Vector3.zero
        end)
    elseif mode == "air" and faceN and faceD then
        -- falling past something that is not a floor. the fall itself is
        -- left exactly as it is, at the game's own gravity: only the bit
        -- along the face normal is nudged, so the body is drawn onto the
        -- face and catches it instead of dropping past
        local v = root.AssemblyLinearVelocity
        local vn = v:Dot(faceN)
        local wantN = math.min(vn, 0) + math.clamp((faceD - standoff) * 10, -16, 0)
        pcall(function()
            root.AssemblyLinearVelocity = v + faceN * (wantN - vn)
        end)
    end

    -- the rotator only exists while the body is off a floor
    local wantAO = (mode == "wall") or (mode == "air" and B.spiderAir < 0.55 and up:Dot(Vector3.yAxis) < 0.999)
    if spiderRig and spiderRig.ao then
        pcall(function() spiderRig.ao.Enabled = wantAO end)
        if wantAO then pcall(function() spiderRig.ao.CFrame = CFrame.lookAt(Vector3.zero, look, up) end) end
    end

    B.spiderUp = up
    B.spiderLook = look
end

local spiderErrs = 0
local function spiderStepSafe(dt)
    local ok, err = pcall(spiderStep, dt)
    if not ok then
        spiderErrs = spiderErrs + 1
        if spiderErrs <= 3 then print("onyx: spider walk - " .. tostring(err)) end
    end
end

function setSpiderWalk(on)
    if spiderConn then pcall(function() spiderConn:Disconnect() end) spiderConn = nil end
    B.spiderOn = on and true or false
    local c = LP.Character
    local hum = c and c:FindFirstChildOfClass("Humanoid")
    local root = c and c:FindFirstChild("HumanoidRootPart")
    if on then
        B.spiderChar = c
        B.spiderUp = Vector3.yAxis
        B.spiderLook = nil
        B.spiderMode = "flat"
        B.spiderAir = 0
        B.spiderStand = nil
        B.spiderSpeed = nil
        if hum and hum.WalkSpeed and hum.WalkSpeed > 0 then B.spiderSpeed = hum.WalkSpeed end
        if root then
            local rp = RaycastParams.new()
            rp.FilterType = Enum.RaycastFilterType.Exclude
            rp.FilterDescendantsInstances = { c }
            local hit = workspace:Raycast(root.Position, -Vector3.yAxis * 10, rp)
            if hit and hit.Normal.Y > 0.9 then
                local d = (root.Position - hit.Position):Dot(Vector3.yAxis)
                if d > 1 and d < 6 then B.spiderStand = d end
            end
            spiderRigMake(root)
        end
        if hum then
            spiderPrevAuto = hum.AutoRotate
            pcall(function() hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false) end)
        end
        spiderConn = RunService.RenderStepped:Connect(spiderStepSafe)
    else
        spiderRigKill()
        if hum then
            spiderFreeJump(hum)
            pcall(function() hum.AutoRotate = (spiderPrevAuto == nil) and true or spiderPrevAuto end)
            pcall(function() hum.WalkSpeed = B.spiderSpeed or hum.WalkSpeed end)
            pcall(function() hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true) end)
        end
        spiderPrevAuto = nil
        B.spiderLook = nil
        B.spiderUp = Vector3.yAxis
        B.spiderMode = "flat"
        B.spiderAir = 0
        B.spiderChar = nil
        B.spiderSpeed = nil
    end
end

-- visuals -----------------------------------------------------------
local brightConn
local oldBright

function setBright(on)
    if on then
        oldBright = B.Lighting.Brightness
        B.Lighting.Brightness = 3
        B.Lighting.ClockTime = 14
        brightConn = RunService.Stepped:Connect(function()
            if B.Lighting.Brightness < 2 then B.Lighting.Brightness = 3 end
        end)
    else
        if brightConn then brightConn:Disconnect() brightConn = nil end
        if oldBright then B.Lighting.Brightness = oldBright end
    end
end

B.espParts = {}
local espConn

function clearESP()
    for _, guiObj in ipairs(B.espParts) do
        if guiObj then guiObj:Destroy() end
    end
    B.espParts = {}
    if espConn then espConn:Disconnect() espConn = nil end
end

function espPack(hl)
    hl.FillColor = CLR.pink
    hl.OutlineColor = CLR.pink
end

function espPaint()
    if B.lowEnd and (tick() - (B.espAt or 0)) < 0.8 then return end
    B.espAt = tick()
    for _, hl in ipairs(B.espParts or {}) do
        if hl and hl.Parent then espPack(hl) end
    end
    for _, rec in pairs(B.espSolo or {}) do
        if rec.hl and rec.hl.Parent then espPack(rec.hl) end
    end
end

function highlight(player)
    local c = player.Character
    local h = c and c:FindFirstChildOfClass("Humanoid")
    if not h or h.Health <= 0 then return end
    local hl = Instance.new("Highlight")
    espPack(hl)
    hl.FillTransparency = 0.6
    hl.Parent = c
    table.insert(B.espParts, hl)
end

B.espSolo = {}

function soloESP(p, on)
    local rec = B.espSolo[p]
    if rec then
        if rec.conn then pcall(function() rec.conn:Disconnect() end) end
        if rec.hl then pcall(function() rec.hl:Destroy() end) end
        B.espSolo[p] = nil
    end
    if not on then return end
    local r = {}
    B.espSolo[p] = r
    local function addIt()
        if B.espSolo[p] ~= r then return end
        local c = p.Character
        local h = c and c:FindFirstChildOfClass("Humanoid")
        if not h or h.Health <= 0 then return end
        if r.hl and r.hl.Parent then pcall(function() r.hl:Destroy() end) end
        local hl = Instance.new("Highlight")
        espPack(hl)
        hl.FillTransparency = 0.6
        hl.Parent = c
        r.hl = hl
    end
    addIt()
    r.conn = p.CharacterAdded:Connect(function()
        task.wait(0.8)
        addIt()
    end)
end

function setESP(on)
    clearESP()
    if not on then return end
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LP then highlight(p) end
    end
    espConn = Players.PlayerAdded:Connect(function(p)
        p.CharacterAdded:Connect(function()
            task.wait(1)
            local c = p.Character
            local h = c and c:FindFirstChildOfClass("Humanoid")
            if h and h.Health > 0 then highlight(p) end
        end)
    end)
end

-- S.pages -------------------------------------------------------------
S.owner = (string.find(string.lower(LP.Name), "dragon0nx", 1, true) ~= nil)
S.locked = false
S.pages = { "favorites", "movement", "character", "visuals", "players", "waypoints", "settings" }
if S.owner then table.insert(S.pages, "dev") end
S.pageViews = {}
S.navRows = {}

print("[dnx] step 9 (line 3454)")
function showPage(name)
    for k, view in pairs(S.pageViews) do
        view.Visible = (k == name)
    end
    for k, btn in pairs(S.navRows) do
        if k == name then
            btn.BackgroundColor3 = CLR.pinkDim
            btn.BackgroundTransparency = 0.25
            btn.TextColor3 = CLR.pink
        else
            btn.BackgroundColor3 = CLR.panel
            btn.BackgroundTransparency = 0.05
            btn.TextColor3 = CLR.muted
        end
    end
    B.pageTitle.Text = name
    local isCmd = (name == "movement" or name == "character" or name == "visuals")
    U.searchBox.Visible = isCmd
    B.cmdHome.Visible = false
end

for i = 1, #S.pages do
    local pname = S.pages[i]
    local ICON = {
        favorites = "*", movement = "~", character = "@",
        visuals = "*", players = "o", settings = "=", waypoints = "#",
    }
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, 0, 0, 30)
    b.BackgroundColor3 = CLR.panel
    b.BackgroundTransparency = 0.05
    b.BorderSizePixel = 0
    b.AutoButtonColor = false
    b.Font = Enum.Font.GothamBold
    b.TextSize = 11
    b.TextXAlignment = Enum.TextXAlignment.Left
    b.TextColor3 = CLR.muted
    b.Text = " " .. (ICON[pname] or ">") .. "   " .. string.upper(pname)
    b.LayoutOrder = i
    b.Parent = B.navHolder
    S.navRows[pname] = b
    corner(b, 7)
    pad(b, 10, 0, 10, 0)
    b.MouseEnter:Connect(function()
        if B.pageTitle.Text ~= pname then b.TextColor3 = CLR.txt end
    end)
    b.MouseLeave:Connect(function()
        if B.pageTitle.Text ~= pname then b.TextColor3 = CLR.muted end
    end)
    b.MouseButton1Click:Connect(function() showPage(pname) end)
end

function newPage(name)
    local page = Instance.new("Frame")
    page.Name = name
    page.Size = UDim2.new(1, 0, 1, -50)
    page.Position = UDim2.fromOffset(0, 50)
    page.BackgroundTransparency = 1
    page.Visible = false
    page.Parent = B.main
    S.pageViews[name] = page
    return page
end

-- HOME page ---------------------------------------------------------
U.homePage = newPage("favorites")
B.homeList = list(U.homePage, 8)

B.homeScroller = Instance.new("ScrollingFrame")
B.homeScroller.Size = UDim2.new(1, 0, 1, -70)
B.homeScroller.BackgroundTransparency = 1
B.homeScroller.BorderSizePixel = 0
B.homeScroller.ScrollBarThickness = 3
B.homeScroller.ScrollBarImageColor3 = CLR.line
B.homeScroller.CanvasSize = UDim2.new(0, 0, 0, 0)
B.homeScroller.AutomaticCanvasSize = Enum.AutomaticSize.Y
B.homeScroller.Parent = U.homePage
pad(B.homeScroller, 0, 0, 6, 0)

B.homeInner = list(B.homeScroller, 6)

B.titleBox = Instance.new("Frame")
B.titleBox.Size = UDim2.new(1, 0, 0, 58)
B.titleBox.BackgroundColor3 = CLR.card
B.titleBox.BackgroundTransparency = 0.35
B.titleBox.BorderSizePixel = 0
B.titleBox.Parent = B.homeScroller
corner(B.titleBox, 10)
stroke(B.titleBox, CLR.line, 1)
pad(B.titleBox, 14, 8, 14, 8)

B.welcome = Instance.new("TextLabel")
B.welcome.Size = UDim2.new(1, 0, 0, 22)
B.welcome.BackgroundTransparency = 1
B.welcome.Font = Enum.Font.GothamBold
B.welcome.TextSize = 15
B.welcome.TextXAlignment = Enum.TextXAlignment.Left
B.welcome.TextColor3 = CLR.txt
B.welcome.Text = "Onyx"
B.welcome.Parent = B.titleBox

sub = Instance.new("TextLabel")
sub.Size = UDim2.new(1, 0, 0, 16)
sub.Position = UDim2.fromOffset(0, 22)
sub.BackgroundTransparency = 1
sub.Font = Enum.Font.GothamBold
sub.TextSize = 11
sub.TextXAlignment = Enum.TextXAlignment.Left
sub.TextColor3 = Color3.fromRGB(206, 200, 222)
sub.Text = "script engine  ·  " .. HUB_VER .. "  ·  press J to hide"
sub.Parent = B.titleBox

function homeSection(text)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, 0, 0, 16)
    l.BackgroundTransparency = 1
    l.Font = Enum.Font.GothamBold
    l.TextSize = 11
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.TextColor3 = CLR.muted
    l.Text = string.upper(text)
    l.Parent = B.homeScroller
    return l
end

function tileRow()
    local holder = Instance.new("Frame")
    holder.Size = UDim2.new(1, 0, 0, 54)
    holder.BackgroundTransparency = 1
    holder.Parent = B.homeScroller
    local layout = Instance.new("UIListLayout")
    layout.FillDirection = Enum.FillDirection.Horizontal
    layout.Padding = UDim.new(0, 8)
    layout.Parent = holder
    return holder
end

local nocRow, ctRow, airRow, dashRow, spiderRow
local flySpeedRow, speedRow
local ragRow, flyRow, brightRow, espRow, styleRow, roundRow, bubbleRow

homeSection("favorites")

U.favHolder = Instance.new("Frame")
U.favHolder.Size = UDim2.new(1, 0, 0, 0)
U.favHolder.AutomaticSize = Enum.AutomaticSize.Y
U.favHolder.BackgroundTransparency = 1
U.favHolder.Parent = B.homeScroller
B.favList = Instance.new("UIListLayout")
B.favList.Padding = UDim.new(0, 6)
B.favList.SortOrder = Enum.SortOrder.LayoutOrder
B.favList.Parent = U.favHolder

rebuildFavorites = function()
    for k in pairs(S.mirrors) do S.mirrors[k] = {} end
    for _, ch in ipairs(U.favHolder:GetChildren()) do
        if ch:IsA("Frame") or ch:IsA("TextButton") or ch:IsA("TextLabel") then ch:Destroy() end
    end
    S.favRowByKey = {}
    local keys, seen = {}, {}
    for _, k in ipairs(B.favOrder or {}) do
        if B.favorites[k] and S.cardActions[k] and S.cardMeta[k] and not seen[k] then
            seen[k] = true
            table.insert(keys, k)
        end
    end
    local extra = {}
    for key in pairs(S.cardMeta) do
        if B.favorites[key] and S.cardActions[key] and not seen[key] then
            seen[key] = true
            table.insert(extra, key)
        end
    end
    table.sort(extra)
    for _, k in ipairs(extra) do table.insert(keys, k) end
    B.favOrder = keys
    local any = false
    for i, key in ipairs(keys) do
        local meta = S.cardMeta[key]
        any = true
        local src = S.cardRows[key]
        local st = "OFF"
        if src then
            local l = src:FindFirstChild("State")
            if l then st = l.Text end
        end
        local favRow = card(meta.name, st, S.cardActions[key], meta.isValue, meta.label, meta.def, U.favHolder, true)
        if favRow then
            if key == "zoom" and zoomDecorate then pcall(zoomDecorate, favRow) end
            favRow:SetAttribute("favKey", key)
            favRow.LayoutOrder = i
            S.favRowByKey[key] = favRow
        end
    end
    pcall(saveFavOrder)
    if not any then
        local e = Instance.new("TextLabel")
        e.Size = UDim2.new(1, 0, 0, 26)
        e.BackgroundTransparency = 1
        e.Font = Enum.Font.Gotham
        e.TextSize = 11
        e.TextXAlignment = Enum.TextXAlignment.Left
        e.TextColor3 = CLR.muted
        e.Text = "no favorites yet  -  press the star on any command"
        e.Parent = U.favHolder
    end
end

homeSection("quick actions")
B.rowA = tileRow()
local toggleFly, flyRow, flyTile
flyTile = tile("Fly", B.rowA, function() toggleFly() end)
tile("Noclip", B.rowA, function()
    local on = not nocRow:GetAttribute("on")
    nocRow:SetAttribute("on", on)
    setNoclip(on)
    mark(nocRow, on and "ON" or "OFF", on)
    say(on and "noclip on" or "noclip off", on)
end)

homeSection("toolbox")
B.rowB = tileRow()
tile("Speed x3", B.rowB, function()
    B.speedValue = 90
    applySpeed(B.speedValue)
    say("speed 90", true)
end)
tile("Reset Physics", B.rowB, function()
    B.speedValue = 16
    applyAll()
    workspace.Gravity = 196.2
    say("physics reset", true)
end)

B.statusBox = Instance.new("Frame")
B.statusBox.Size = UDim2.new(1, 0, 0, 26)
B.statusBox.BackgroundColor3 = CLR.card
B.statusBox.BackgroundTransparency = 0.35
B.statusBox.BorderSizePixel = 0
B.statusBox.Parent = B.homeScroller
corner(B.statusBox, 8)
stroke(B.statusBox, CLR.line, 1)
pad(B.statusBox, 12, 0, 12, 0)

statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(1, 0, 1, 0)
statusLabel.BackgroundTransparency = 1
statusLabel.Font = Enum.Font.Gotham
statusLabel.TextSize = 11
statusLabel.TextXAlignment = Enum.TextXAlignment.Left
statusLabel.TextColor3 = CLR.muted
statusLabel.Text = "ready"
statusLabel.Parent = B.statusBox

-- COMMAND S.pages -----------------------------------------------------
S.bodies = {}

function commandPage(name)
    local page = newPage(name)
    page.Size = UDim2.new(1, 0, 1, -66)
    page.Position = UDim2.fromOffset(0, 64)
    local sc = Instance.new("ScrollingFrame")
    sc.Name = "Body"
    sc.Size = UDim2.new(1, 0, 1, 0)
    sc.BackgroundTransparency = 1
    sc.BorderSizePixel = 0
    sc.ScrollBarThickness = 3
    sc.ScrollBarImageColor3 = CLR.line
    sc.CanvasSize = UDim2.new(0, 0, 0, 0)
    sc.AutomaticCanvasSize = Enum.AutomaticSize.Y
    sc.Parent = page
    pad(sc, 0, 0, 6, 0)
    list(sc, 7)
    S.bodies[name] = sc
    U.body = sc
    return page
end

commandPage("movement")
commandPage("character")
commandPage("visuals")

-- command cards land on their own tabs
U.body = S.bodies.movement

flyRow = card("Fly", "OFF", function() toggleFly() end)

toggleFly = function()
    if S.flying then
        stopFly()
        mark(flyRow, "OFF", false)
        if flyTile then flyTile.TextColor3 = CLR.txt end
        say("fly off")
    else
        startFly()
        mark(flyRow, "ON", true)
        if flyTile then flyTile.TextColor3 = CLR.pink end
        say("fly on - WASD + space", true)
    end
end

flySpeedRow = card("Fly Speed", "how fast you move while S.flying", function()
    local n = valueOf(flySpeedRow)
    if n and n > 0 and n < 2000 then
        B.flySpeed = n
        if S.flying and flyBV then flyBV.Velocity = flyBV.Velocity.Unit * n end
        say("fly speed " .. n, true)
    else
        say("use 1 - 2000")
    end
end, true, "fly speed", 60)

nocRow = card("Noclip", "OFF", function()
    local on = nocRow:GetAttribute("on")
    on = not on
    nocRow:SetAttribute("on", on)
    setNoclip(on)
    mark(nocRow, on and "ON" or "OFF", on)
end)

ctRow = card("Click TP", "OFF", function()
    local on = ctRow:GetAttribute("on")
    on = not on
    ctRow:SetAttribute("on", on)
    setClickTP(on)
    mark(ctRow, on and "ON" or "OFF", on)
end)

airRow = card("Air Walk", "OFF", function()
    local on = airRow:GetAttribute("on")
    on = not on
    airRow:SetAttribute("on", on)
    setAirWalk(on)
    mark(airRow, on and "ON" or "OFF", on)
    say(on and "air walk on - floor under your feet" or "air walk off", on)
end)

spiderRow = card("Spider Walk", "OFF", function()
    local on = spiderRow:GetAttribute("on")
    on = not on
    spiderRow:SetAttribute("on", on)
    setSpiderWalk(on)
    mark(spiderRow, on and "ON" or "OFF", on)
    say(on and "spider walk on - walk on any surface" or "spider walk off", on)
end)

-- infinite jump ------------------------------------------------------
B.infJump = false
infJumpConns = {}
local infJumpTrack, infJumpChar

-- the jump animation the character already owns: whatever the game's own
-- Animate script keeps for "jump", else the stock one for this rig
function infJumpAnimId(char)
    local function scan(root)
        for _, d in ipairs(root:GetDescendants()) do
            if d:IsA("Animation") and d.AnimationId ~= ""
                and string.find(string.lower(d.Name), "jump", 1, true) then
                return d.AnimationId
            end
        end
        return nil
    end
    local an = char:FindFirstChild("Animate")
    local found = an and scan(an) or nil
    if not found then found = scan(char) end
    if found then return found end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if hum and hum.RigType == Enum.HumanoidRigType.R6 then
        return "rbxassetid://125750702"
    end
    return "rbxassetid://507765000"
end

-- the jump pose, restarted from frame one on every single press, above the
-- Animate script so idle and fall cannot cover it while it runs
function infJumpAnim(char)
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    local animator = hum:FindFirstChildOfClass("Animator")
    if not animator then
        local okA, newA = pcall(function()
            local a0 = Instance.new("Animator")
            a0.Parent = hum
            return a0
        end)
        animator = okA and newA or nil
    end
    if not animator then return end
    if infJumpChar ~= char or not infJumpTrack then
        infJumpChar, infJumpTrack = char, nil
        local a = Instance.new("Animation")
        a.AnimationId = infJumpAnimId(char)
        local ok, tr = pcall(function() return animator:LoadAnimation(a) end)
        if ok and tr then
            pcall(function()
                tr.Priority = Enum.AnimationPriority.Action2
                tr.Looped = false
            end)
            infJumpTrack = tr
        end
    end
    if infJumpTrack then
        pcall(function()
            infJumpTrack:Stop(0)
            infJumpTrack.TimePosition = 0
            infJumpTrack:Play(0.05)
        end)
    end
end

-- the game's own jump is switched off while the card is on: a held space bar
-- makes the engine jump again the moment you land, and that is the endless
-- bouncing. The card does every jump itself, one per fresh press.
function infJumpBlock(char, block)
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    pcall(function()
        hum:SetStateEnabled(Enum.HumanoidStateType.Jumping, not block)
    end)
end

-- a respawn builds a brand new humanoid with its own jump switched back on,
-- so the block has to follow the character
if _G.dragon0nxInfJumpChar then
    pcall(function() _G.dragon0nxInfJumpChar:Disconnect() end)
end
function dnxRespawnSweep()
    pcall(function() if ghost then ghost:Destroy() end end)
    ghost, ghostRoot, ghostHead = nil, nil, nil
    ghostPairs = {}
    B.ghostFor, B.ghostCleared, B.invisOffset, B.gDash = nil, nil, nil, nil
    B.ghostSelf = false
    if B.ragConn then
        pcall(function() B.ragConn:Disconnect() end)
        B.ragConn = nil
    end
    pcall(flopRestore)
    pcall(blockRestore)
    if B.ragdollOn or B.floppyOn then
        B.ragdollOn, B.floppyOn = false, false
        pcall(function() if ragdollRow then mark(ragdollRow, "OFF", false) end end)
        pcall(function() if floppyRow then mark(floppyRow, "OFF", false) end end)
    end
    if B.invisActive then pcall(function() setInvisible(false) end) end
    if S.flying then pcall(function() stopFly() startFly() end) end
end

_G.dragon0nxInfJumpChar = LP.CharacterAdded:Connect(function(c)
    pcall(dnxRespawnSweep)
    if not B.infJump then return end
    local hum = c:WaitForChild("Humanoid", 10)
    if hum then infJumpBlock(c, true) end
end)

function infJumpNow()
    local c = LP.Character
    local root = c and c:FindFirstChild("HumanoidRootPart")
    local hum = c and c:FindFirstChildOfClass("Humanoid")
    if not root or not hum or hum.Health <= 0 then return end
    infJumpBlock(c, true)
    local sp = 50
    if hum.UseJumpPower then
        sp = hum.JumpPower or 50
    else
        sp = math.sqrt(2 * workspace.Gravity * math.max(hum.JumpHeight or 7.2, 1))
    end
    sp = math.clamp(sp, 20, 250)
    local v = root.AssemblyLinearVelocity
    if v.Y < sp then
        pcall(function()
            root.AssemblyLinearVelocity = Vector3.new(v.X, sp, v.Z)
        end)
    end
    infJumpAnim(c)
end

function setInfJump(on)
    B.infJump = on
    local list = infJumpConns
    infJumpConns = {}
    for _, c in ipairs(list) do pcall(function() c:Disconnect() end) end
    B.infJumpHeld = false
    B.infJumpTouch = false
    B.infJumpReq = 0
    -- card off: hand the game its own jump back, so normal space bar jumping
    -- works again
    infJumpBlock(LP.Character, on)
    if not on then return end
    -- space and pad A: InputBegan is one event per press, so holding the key
    -- gives exactly one jump. With the engine's own jump switched off there
    -- is nothing left to re-jump you when you land.
    table.insert(infJumpConns, UIS.InputBegan:Connect(function(input)
        if not B.infJump then return end
        if UIS:GetFocusedTextBox() then return end
        local k = input.KeyCode
        if k ~= Enum.KeyCode.Space and k ~= Enum.KeyCode.ButtonA then return end
        if B.infJumpHeld then return end
        B.infJumpHeld = true
        infJumpNow()
    end))
    table.insert(infJumpConns, UIS.InputEnded:Connect(function(input)
        local k = input.KeyCode
        if k == Enum.KeyCode.Space or k == Enum.KeyCode.ButtonA then
            B.infJumpHeld = false
        end
    end))
    -- the touch jump button has no key code. Roblox repeats JumpRequest every
    -- frame while it is held, so one tap counts once: the latch clears on the
    -- first heartbeat where those requests have stopped coming.
    table.insert(infJumpConns, UIS.JumpRequest:Connect(function()
        B.infJumpReq = os.clock()
        if not B.infJump then return end
        if UIS:GetFocusedTextBox() then return end
        if B.infJumpHeld then return end
        if B.infJumpTouch then return end
        B.infJumpTouch = true
        infJumpNow()
    end))
    table.insert(infJumpConns, RunService.Heartbeat:Connect(function()
        if B.infJumpTouch and os.clock() - (B.infJumpReq or 0) > 0.12 then
            B.infJumpTouch = false
        end
    end))
end
infRow = card("Infinite Jump", "OFF", function()
    local on = infRow:GetAttribute("on")
    on = not on
    infRow:SetAttribute("on", on)
    setInfJump(on)
    mark(infRow, on and "ON" or "OFF", on)
    say(on and "infinite jump on - press space each time" or "infinite jump off", on)
end)

B.dashing = false
function doDash()
    local ch = LP.Character
    local root = ch and ch:FindFirstChild("HumanoidRootPart")
    local hum = ch and ch:FindFirstChildOfClass("Humanoid")
    if not root or not hum then
        say("no character")
        return
    end
    if B.dashing then return end
    local n = tonumber(valueOf(dashRow)) or 40
    if n < 5 or n > 250 then n = 40 end

    -- invisible: the buried body cannot dash (it is pinned in the hole), so
    -- the copy above ground glides instead - same flat, smooth push out of
    -- the middle of the screen, worked out by the invis step
    if B.invisActive and B.gx and B.gz then
        local nd = tonumber(valueOf(dashRow)) or 40
        if nd < 5 or nd > 250 then nd = 40 end
        if B.gDash then return end
        local dd = Camera.CFrame.LookVector
        dd = Vector3.new(dd.X, 0, dd.Z)
        if dd.Magnitude < 0.01 then dd = Vector3.new(0, 0, -1) end
        dd = dd.Unit
        B.gDash = {
            sx = B.gx, sz = B.gz,
            ex = B.gx + dd.X * nd, ez = B.gz + dd.Z * nd,
            t0 = os.clock(), dur = math.clamp(nd / 300, 0.1, 0.24)
        }
        say("dash " .. math.floor(nd) .. " studs", true)
        task.delay(1, function() B.gDash = nil end)
        return
    end

    -- straight out from the middle of the screen, flattened so it never climbs
    local dir = Camera.CFrame.LookVector
    dir = Vector3.new(dir.X, 0, dir.Z)
    if dir.Magnitude < 0.01 then
        local lv = root.CFrame.LookVector
        dir = Vector3.new(lv.X, 0, lv.Z)
    end
    if dir.Magnitude < 0.01 then dir = Vector3.new(0, 0, -1) end
    dir = dir.Unit

    local basePos = root.Position
    local finishPos = basePos + dir * n
    local y = basePos.Y
    local dur = math.clamp(n / 300, 0.1, 0.24)

    B.dashing = true
    say("dash " .. math.floor(n) .. " studs", true)

    -- written after physics, every frame, with the height held: a glide, not a hop
    local t0 = os.clock()
    local conn
    conn = RunService.Heartbeat:Connect(function()
        local r = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
        if not r then
            B.dashing = false
            conn:Disconnect()
            return
        end
        local p = math.clamp((os.clock() - t0) / dur, 0, 1)
        local ease = 1 - (1 - p) ^ 3
        local pos = Vector3.new(
            basePos.X + (finishPos.X - basePos.X) * ease,
            y,
            basePos.Z + (finishPos.Z - basePos.Z) * ease
        )
        pcall(function()
            r.CFrame = CFrame.new(pos) * (r.CFrame - r.CFrame.Position)
            r.AssemblyLinearVelocity = Vector3.zero
            r.AssemblyAngularVelocity = Vector3.zero
        end)
        if p >= 1 then
            B.dashing = false
            conn:Disconnect()
        end
    end)
end

dashRow = card("Dash", "dash forward", function()
    doDash()
end, true, "studs", 40, nil, false, {
    onType = function()
        local n = valueOf(dashRow)
        if n and n >= 5 and n <= 250 then B.dashDist = n end
    end,
    hotkey = function() doDash() end,
})

speedRow = card("Walk Speed", "16 is normal", function()
    local n = valueOf(speedRow)
    if n and n > 0 and n <= 500 then
        B.speedValue = n
        applySpeed(n)
        say("walk speed " .. n, true)
    else
        say("use 1 - 500")
    end
end, true, "walkspeed", 16)

STAGE = "character page"
U.body = S.bodies.character
invisRow = card("Invisible", "OFF", function() invisToggle() end)

shadowRow = card("Shadow", "locks you at their right side", function()
    if B.shadowTarget then
        stopShadow()
        return
    end
    local mc = LP.Character
    local mroot = mc and mc:FindFirstChild("HumanoidRootPart")
    if not mroot then return end
    local best, bestD = nil, 400
    for _, plr in ipairs(Players:GetPlayers()) do
        local orp = plr ~= LP and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
        if orp then
            local d = (orp.Position - mroot.Position).Magnitude
            if d < bestD then best, bestD = plr, d end
        end
    end
    if not best then say("nobody nearby") return end
    startShadow(best)
end)

local orbitRow, sitRow, scareRow, packRow

orbitRow = card("Orbit", "orbits you around them", function() mvCardClick("orbit", orbitRow) end)
B.cardMv.orbit = orbitRow

sitRow = card("Sit", "perches you on their head", function() mvCardClick("sit", sitRow) end)
B.cardMv.sit = sitRow

scareRow = card("Jump Scare", "rises up in their face", function() mvCardClick("scare", scareRow) end)
B.cardMv.scare = scareRow

packRow = card("Backpack", "clings to their back, facing away", function() mvCardClick("pack", packRow) end)
B.cardMv.pack = packRow

-- face me -----------------------------------------------------------
B.faceMe = false
B.faceMeConn = nil

function faceMeStep()
    local mc = LP.Character
    local mroot = mc and mc:FindFirstChild("HumanoidRootPart")
    local mhum = mc and mc:FindFirstChildOfClass("Humanoid")
    if not mroot or not mhum then return end
    local best, bestD = nil, math.huge
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LP and p.Character then
            local hr = p.Character:FindFirstChild("HumanoidRootPart")
            if hr then
                local d = (hr.Position - mroot.Position).Magnitude
                if d < bestD then bestD = d; best = hr end
            end
        end
    end
    if not best then return end
    local d = best.Position - mroot.Position
    local yaw = math.atan2(-d.X, -d.Z)
    if B.invisActive then
        B.gYaw = yaw
    else
        if mhum.AutoRotate then mhum.AutoRotate = false end
        local at = mroot.Position
        mroot.CFrame = CFrame.new(at) * CFrame.Angles(0, yaw, 0)
    end
end

function setFaceMe(on, save)
    on = on and true or false
    B.faceMe = on
    if faceRow then
        faceRow:SetAttribute("on", on)
        mark(faceRow, on and "ON" or "OFF", on)
    end
    if on then
        if not B.faceMeConn then B.faceMeConn = RunService.Heartbeat:Connect(faceMeStep) end
    else
        if B.faceMeConn then pcall(function() B.faceMeConn:Disconnect() end) end
        B.faceMeConn = nil
        if not next(B.mv or {}) and not B.spyStart then
            local mc = LP.Character
            local mhum = mc and mc:FindFirstChildOfClass("Humanoid")
            if mhum then pcall(function() mhum.AutoRotate = true end) end
        end
    end
    if save and S.saveSettings then pcall(S.saveSettings) end
end
S.setFaceMe = setFaceMe

faceRow = card("Face Me", "always looks at the nearest player", function()
    setFaceMe(not B.faceMe, true)
end)

hitboxRow = card("Hitbox", "OFF", function()
    setHitbox(not B.hitboxOn)
    say(B.hitboxOn and "hitbox on" or "hitbox off - nobody can push you", true)
end)

ragRow = card("Anti Ragdoll", "Disabled", function()
    local on = ragRow:GetAttribute("on")
    on = not on
    ragRow:SetAttribute("on", on)
    mark(ragRow, on and "Enabled" or "Disabled", on)
    B.antiRagOn = on
    if on then
        if not B.antiRagConn then
            B.antiRagConn = RunService.Heartbeat:Connect(function()
                if not B.antiRagOn then return end
                if B.ragdollOn or B.floppyOn or B.invisActive then return end
                local cc = LP.Character
                local hh = cc and cc:FindFirstChildOfClass("Humanoid")
                if not hh then return end
                pcall(function()
                    if hh.PlatformStand then hh.PlatformStand = false end
                    local st = hh:GetState()
                    if st == Enum.HumanoidStateType.Ragdoll
                        or st == Enum.HumanoidStateType.FallingDown
                        or st == Enum.HumanoidStateType.PlatformStanding then
                        hh:ChangeState(Enum.HumanoidStateType.GettingUp)
                        hh:ChangeState(Enum.HumanoidStateType.Running)
                    end
                end)
            end)
        end
    elseif B.antiRagConn then
        pcall(function() B.antiRagConn:Disconnect() end)
        B.antiRagConn = nil
    end
end)

-- Ragdoll ------------------------------------------------------------
-- Blocky Ragdoll : your body drops flat and every limb is locked stiff -
-- it falls to the floor like one solid block and then freezes dead still
-- there - no swinging, no sliding, no standing back up - until you turn
-- the switch off.
-- Floppy Ragdoll : every joint goes loose - neck, waist, shoulders,
-- elbows, wrists, hips, knees, ankles - so your head, torso and every
-- limb fall to the ground under their own weight and flop out there
-- until you turn the switch off.
-- Tap a card, or tap its ... keybind button and press any key.
-- Only ever touches your own body.
B.ragdollOn = false
B.floppyOn = false
B.ragConn = nil
B.flopSaved = nil
B.blockSaved = nil

-- the joint that pins your invisible root part to the torso is left alone
-- so the body still moves as one piece from the waist up
local FLOP_KEEP_RIGID = {
    RootJoint = true,
    rootjoint = true,
}

local function ragParts()
    local mc = LP.Character
    if B.invisActive and ghost and ghost.Parent then mc = ghost end
    local hum = mc and mc:FindFirstChildOfClass("Humanoid")
    return mc, hum
end

-- straight back out of the physics state and up on your feet again
local function ragStandUp(hum)
    pcall(function()
        if hum.PlatformStand then hum.PlatformStand = false end
        local st = hum:GetState()
        if st == Enum.HumanoidStateType.Physics or st == Enum.HumanoidStateType.GettingUp then
            hum:ChangeState(Enum.HumanoidStateType.GettingUp)
        end
    end)
end

-- Blocky ragdoll -----------------------------------------------------
-- every Motor6D in the body is remembered exactly the way the game made
-- it, so a limb that comes unhooked can be put straight back and nothing
-- is ever allowed to swing.
local function blockSave(mc)
    if B.blockSaved and B.blockSaved.char == mc then return B.blockSaved end
    local data = { char = mc, joints = {}, restFor = 0, anchored = false }
    for _, d in ipairs(mc:GetDescendants()) do
        if d:IsA("Motor6D") and d.Part0 and d.Part1 then
            table.insert(data.joints, {
                motor = d, p0 = d.Part0, p1 = d.Part1, c0 = d.C0, c1 = d.C1,
            })
        end
    end
    B.blockSaved = data
    return data
end

function blockRestore()
    local data = B.blockSaved
    if not data then return end
    B.blockSaved = nil
    if data.root then
        pcall(function() data.root.Anchored = data.rootAnchored end)
        data.root = nil
    end
    for _, rec in ipairs(data.joints) do
        pcall(function()
            if rec.motor and rec.motor.Parent then
                if rec.motor.Part0 ~= rec.p0 then rec.motor.Part0 = rec.p0 end
                if rec.motor.Part1 ~= rec.p1 then rec.motor.Part1 = rec.p1 end
                rec.motor.C0 = rec.c0
                rec.motor.C1 = rec.c1
                rec.motor.Transform = CFrame.new()
                if rec.motor.Enabled == false then rec.motor.Enabled = true end
            end
        end)
    end
end

local function blockApply(mc)
    local data = blockSave(mc)
    -- limbs stay frozen: anything the game unhooked or loosened is put
    -- straight back, so no arm or leg can flap about
    for _, rec in ipairs(data.joints) do
        pcall(function()
            if rec.motor and rec.motor.Parent then
                if rec.motor.Part0 ~= rec.p0 then rec.motor.Part0 = rec.p0 end
                if rec.motor.Part1 ~= rec.p1 then rec.motor.Part1 = rec.p1 end
                if rec.motor.C0 ~= rec.c0 then rec.motor.C0 = rec.c0 end
                if rec.motor.C1 ~= rec.c1 then rec.motor.C1 = rec.c1 end
                rec.motor.Transform = CFrame.new()
                if rec.motor.Enabled == false then rec.motor.Enabled = true end
            end
        end)
    end
    -- any floppy joint the game dropped into the body is thrown away
    for _, d in ipairs(mc:GetDescendants()) do
        if (d:IsA("BallSocketConstraint") or d:IsA("HingeConstraint")) then
            local mine = false
            pcall(function() mine = d:GetAttribute("dragon0nxFlop") == true end)
            if not mine then
                pcall(function() d:Destroy() end)
            end
        end
    end
    if data.anchored then return end
    local root = mc:FindFirstChild("HumanoidRootPart") or mc.PrimaryPart
    if not root then return end
    local speed = 99
    pcall(function() speed = root.AssemblyLinearVelocity.Magnitude end)
    if speed < 0.8 then
        data.restFor = (data.restFor or 0) + 1
    else
        data.restFor = 0
    end
    -- once it has landed and stopped tumbling, pin it: from here nothing
    -- of yours moves a millimetre until the switch goes off
    if data.restFor >= 15 then
        data.root = root
        data.rootAnchored = root.Anchored
        pcall(function() root.Anchored = true end)
        data.anchored = true
    end
end

-- Floppy ragdoll -----------------------------------------------------
-- put every joint in the body back exactly the way the game made it
function flopRestore()
    local data = B.flopSaved
    if not data then return end
    B.flopSaved = nil
    for _, rec in ipairs(data.joints) do
        pcall(function()
            if rec.bs then rec.bs:Destroy() end
            if rec.a0 then rec.a0:Destroy() end
            if rec.a1 then rec.a1:Destroy() end
            if rec.motor then
                rec.motor.Part0 = rec.p0
                rec.motor.Part1 = rec.p1
                rec.motor.C0 = rec.c0
                rec.motor.C1 = rec.c1
                if rec.motor.Enabled == false then rec.motor.Enabled = true end
            end
        end)
    end
    for _, rec in ipairs(data.parts) do
        pcall(function()
            if rec.part and rec.part.Parent then
                rec.part.CanCollide = rec.collide
                rec.part.Massless = rec.massless
            end
        end)
    end
end

-- let the whole body go: every joint is swapped for a loose ball socket and
-- every part of the body is given weight and collision, so head, torso and
-- limbs all fall to the floor under gravity instead of hanging in the air
local function flopLoose(mc)
    if B.flopSaved and B.flopSaved.char == mc then return end
    flopRestore()
    local data = { char = mc, joints = {}, parts = {} }
    B.flopSaved = data
    local body, order = {}, {}
    for _, d in ipairs(mc:GetDescendants()) do
        if d:IsA("Motor6D") and not FLOP_KEEP_RIGID[d.Name] and d.Part0 and d.Part1 then
            local p0, p1 = d.Part0, d.Part1
            local c0, c1 = d.C0, d.C1
            local a0 = Instance.new("Attachment")
            a0.Name = "dragon0nxFlop0"
            a0.CFrame = c0
            a0.Parent = p0
            local a1 = Instance.new("Attachment")
            a1.Name = "dragon0nxFlop1"
            a1.CFrame = c1
            a1.Parent = p1
            local bs = Instance.new("BallSocketConstraint")
            bs.Name = "dragon0nxFlop"
            bs.Attachment0 = a0
            bs.Attachment1 = a1
            bs.LimitsEnabled = true
            bs.UpperAngle = 170
            bs.TwistLimitsEnabled = true
            bs.TwistLowerAngle = -170
            bs.TwistUpperAngle = 170
            bs.Restitution = 0
            pcall(function() bs:SetAttribute("dragon0nxFlop", true) end)
            bs.Parent = d
            table.insert(data.joints, {
                motor = d, p0 = p0, p1 = p1, c0 = c0, c1 = c1,
                a0 = a0, a1 = a1, bs = bs,
            })
            for _, p in ipairs({ p0, p1 }) do
                if not body[p] then
                    body[p] = true
                    table.insert(order, p)
                end
            end
            d.Part0 = nil
            d.Part1 = nil
        end
    end
    -- head and torso are in the list through their own neck/waist joints;
    -- add them anyway for rigs that attach them differently
    for _, name in ipairs({ "Head", "Torso", "UpperTorso", "LowerTorso" }) do
        local p = mc:FindFirstChild(name)
        if p and p:IsA("BasePart") and not body[p] then
            body[p] = true
            table.insert(order, p)
        end
    end
    for _, p in ipairs(order) do
        table.insert(data.parts, {
            part = p, collide = p.CanCollide, massless = p.Massless,
        })
        pcall(function()
            p.CanCollide = true
            p.Massless = false
        end)
    end
end

local function flopApply(mc)
    local data = B.flopSaved
    if not data or data.char ~= mc then return end
    -- joints stay loose even if the game hooks its solid ones back up
    for _, rec in ipairs(data.joints) do
        pcall(function()
            if rec.motor and rec.motor.Parent then
                if rec.motor.Part0 ~= nil then rec.motor.Part0 = nil end
                if rec.motor.Part1 ~= nil then rec.motor.Part1 = nil end
            end
        end)
    end
    for _, rec in ipairs(data.parts) do
        pcall(function()
            if rec.part and rec.part.Parent then
                if rec.part.CanCollide ~= true then rec.part.CanCollide = true end
                if rec.part.Massless then rec.part.Massless = false end
            end
        end)
    end
end

-- keeps you down. the game stands the humanoid back up and hooks its own
-- joints whenever it likes, so the flop is put back on again every single
-- frame while a ragdoll switch is on - it is never allowed to wear off.
function applyRagdoll()
    local mc, hum = ragParts()
    if not mc or not hum then return end
    if B.ragdollOn or B.floppyOn then
        if not B.ragConn then
            B.ragConn = RunService.Heartbeat:Connect(function()
                if B.ragdollOn or B.floppyOn then pcall(applyRagdoll) end
            end)
        end
        if B.invisActive and ghost and ghostRoot then pcall(function() ghostRoot.Anchored = false end) end
        pcall(function()
            if B.floppyOn then
                blockRestore()
                if not B.flopSaved or B.flopSaved.char ~= mc then flopLoose(mc) end
                flopApply(mc)
            else
                flopRestore()
                blockApply(mc)
            end
            if hum.PlatformStand ~= true then hum.PlatformStand = true end
            if hum:GetState() ~= Enum.HumanoidStateType.Physics then
                hum:ChangeState(Enum.HumanoidStateType.Physics)
            end
        end)
    else
        if B.ragConn then B.ragConn:Disconnect() B.ragConn = nil end
        pcall(flopRestore)
        pcall(blockRestore)
        if ghost and ghostRoot then pcall(function() ghostRoot.Anchored = true end) end
        ragStandUp(hum)
    end
end

function setRagdoll(on)
    B.ragdollOn = on and true or false
    if B.ragdollOn and B.floppyOn then
        B.floppyOn = false
        if floppyRow then mark(floppyRow, "OFF", false) end
    end
    if ragdollRow then mark(ragdollRow, B.ragdollOn and "ON" or "OFF", B.ragdollOn) end
    pcall(applyRagdoll)
end

function setFloppy(on)
    B.floppyOn = on and true or false
    if B.floppyOn and B.ragdollOn then
        B.ragdollOn = false
        if ragdollRow then mark(ragdollRow, "OFF", false) end
    end
    if floppyRow then mark(floppyRow, B.floppyOn and "ON" or "OFF", B.floppyOn) end
    pcall(applyRagdoll)
end

ragdollRow = card("Blocky Ragdoll", "OFF", function()
    setRagdoll(not B.ragdollOn)
    say(B.ragdollOn and "blocky ragdoll on - limbs locked, frozen till you turn it off"
        or "blocky ragdoll off", true)
end)

floppyRow = card("Floppy Ragdoll", "OFF", function()
    setFloppy(not B.floppyOn)
    say(B.floppyOn and "floppy ragdoll on - every part drops, stays down till you turn it off"
        or "floppy ragdoll off", true)
end)

B.bubbleOn = true
B.bubbleGui = nil
B.bubBars = {}
B.bubTick = 0

S.bubSizes = { { "s", 200, 56, 32 }, { "m", 300, 76, 48 }, { "l", 400, 98, 64 } }
B.bubSizeIdx = 2
B.bubSizeKey = "m"
B.bubbleW, B.bubbleH, B.bubbleText = 300, 76, 48
B.bubPad = 10

function bubblePaint()
    local g = B.bubbleGui
    if not g or not g.Parent then return false end
    local box = g:FindFirstChild("box")
    if box then
        box.BackgroundColor3 = CLR.bg
        local bd = box:FindFirstChild("Border")
        local st = bd and bd:FindFirstChildOfClass("UIStroke")
        if st then st.Color = CLR.pink end
        local lbl = box:FindFirstChild("name")
        if lbl then lbl.TextColor3 = CLR.pink end
        local row = box:FindFirstChild("row")
        local chip = row and row:FindFirstChild("admin")
        if chip then
            chip.BackgroundColor3 = CLR.pink
            chip.TextColor3 = CLR.bg
        end
    end
    return true
end

print("[dnx] step 10 (line 4111)")
function bubbleDrop()
    if B.bubbleConn then
        pcall(function() B.bubbleConn:Disconnect() end)
        B.bubbleConn = nil
    end
    if B.bubbleGui then
        pcall(function() B.bubbleGui:Destroy() end)
        B.bubbleGui = nil
    end
    B.bubScale = nil
    B.bubBars = {}
end

function bubPingNow()
    local ok, v = pcall(function()
        local net = game:GetService("Stats"):FindFirstChild("Network")
        if not net then return nil end
        local item = net:FindFirstChild("ServerStatsItem")
        if not item then return nil end
        local d = item:FindFirstChild("Data Ping")
        if d then return d:GetValue() end
        return nil
    end)
    if ok and type(v) == "number" then return math.floor(v + 0.5) end
    return nil
end

function bubPingColor(ms)
    if not ms then return Color3.fromRGB(150, 150, 160) end
    if ms <= 90 then return Color3.fromRGB(90, 220, 120) end
    if ms <= 180 then return Color3.fromRGB(245, 205, 80) end
    return Color3.fromRGB(255, 95, 95)
end

-- honeycomb wallpaper inside the pill: the same clean lattice and the
-- same soft drifting light as the main window, sized to the pill -------
function bubHexEdge(x, y, len, deg, host, band)
    local q = Instance.new("Frame")
    q.Size = UDim2.fromOffset(len + 1, 1)
    q.AnchorPoint = Vector2.new(0.5, 0.5)
    q.Position = UDim2.fromOffset(x, y)
    q.Rotation = deg
    q.BackgroundColor3 = CLR.hexline
    q.BorderSizePixel = 0
    q.BackgroundTransparency = 0.86
    q.ZIndex = 3
    q.Parent = host
    table.insert(band.bars, { b = q, x = x, y = y })
end

function bubHexBuild(host, w, h, r)
    local band = { bars = {} }
    B.bubBand = band
    hexBandSetup(band, w, h, r)
    local stepX, stepY = r * 1.7320508075688772, r * 1.5
    local row = -1
    local y = -stepY
    while y < h + stepY do
        local x = -stepX + (row % 2 == 1 and stepX / 2 or 0)
        while x < w + stepX do
            for k = 1, 3 do
                local i = S.hexSides[k]
                local a = math.rad(30 + 60 * i)
                local bb = math.rad(90 + 60 * i)
                local x1, y1 = x + r * math.cos(a), y + r * math.sin(a)
                local x2, y2 = x + r * math.cos(bb), y + r * math.sin(bb)
                bubHexEdge((x1 + x2) / 2, (y1 + y2) / 2, r, (150 + 60 * i) % 180, host, band)
            end
            x = x + stepX
        end
        y = y + stepY
        row = row + 1
    end
end

function bubHexPaint(t)
    if B.bubBand then paintHexBand(B.bubBand, t) end
end

-- the pill is sized in pixels so its text stays crisp, and a UIScale
-- shrinks the whole thing as the camera pulls back, so it stays the
-- same size next to your body instead of looming when you zoom out
function bubbleSize()
    local g = B.bubbleGui
    if not g or not g.Parent then return end
    g.Size = UDim2.fromOffset(B.bubbleW + B.bubPad * 2, B.bubbleH + B.bubPad * 2)
    -- keep the pill the same size next to your body: it shrinks as the
    -- camera pulls back, so zooming out does not leave a giant label
    -- hovering over a tiny character. 14 studs out = full size.
    local cam = workspace.CurrentCamera
    local ad = g.Adornee
    if cam and ad and B.bubScale then
        local d = (cam.CFrame.Position - ad.Position).Magnitude
        B.bubScale.Scale = math.clamp(14 / math.max(d, 2), 0.40, 1.60)
    end
    local now = os.clock()
    if now - (B.bubHexAt or 0) > 0.033 then
        B.bubHexAt = now
        bubHexPaint(now)
    end
    if now - (B.bubTick or 0) > 0.5 then
        B.bubTick = now
        local box = g:FindFirstChild("box")
        local pl = box and box:FindFirstChild("ping")
        if pl then
            local ms = bubPingNow()
            if ms then
                pl.Text = "ping " .. ms .. " ms"
            else
                pl.Text = "ping -- ms"
            end
            pl.TextColor3 = bubPingColor(ms)
        end
    end
end

function bubSetSize(idx, save)
    local e = S.bubSizes[idx] or S.bubSizes[2]
    B.bubSizeIdx = idx
    B.bubSizeKey = e[1]
    B.bubbleW, B.bubbleH, B.bubbleText = e[2], e[3], e[4]
    if B.bubbleOn and B.bubbleGui then
        pcall(buildBubble)
    end
    if save and S.saveSettings then pcall(S.saveSettings) end
end

function buildBubble()
    bubbleDrop()
    local c = LP.Character
    -- an earlier run of the hub leaves its own pill on this character,
    -- which stacks a second nameplate over this one
    if c then
        for _, d in ipairs(c:GetDescendants()) do
            if d:IsA("BillboardGui") and d.Name == "dragon0nxBubble" then
                pcall(function() d:Destroy() end)
            end
        end
    end
    local head = c and (c:FindFirstChild("Head") or c:FindFirstChild("HumanoidRootPart"))
    if not head then return end

    local nm = (LP.DisplayName ~= "" and LP.DisplayName or LP.Name)
    local pingH = math.max(10, math.floor(B.bubbleH * 0.22))
    local pingSize = math.max(8, math.floor(pingH * 0.62))

    -- narrow the pill to just fit the name and the ping line
    local need = 0
    pcall(function()
        local ts = game:GetService("TextService")
        local va = ts:GetTextSize(nm, B.bubbleText or 16, Enum.Font.GothamBold, Vector2.new(2400, 600))
        local vb = ts:GetTextSize("ping 999 ms", pingSize, Enum.Font.Gotham, Vector2.new(2400, 600))
        need = math.max(va.X + 20 + math.floor((B.bubbleText or 16) * 2.4), vb.X + 40)
    end)
    if need > 20 then
        B.bubbleW = math.clamp(math.floor(need + 34), 140, 480)
    end

    local bb = Instance.new("BillboardGui")
    bb.Name = "dragon0nxBubble"
    bb.Size = UDim2.fromOffset(B.bubbleW + B.bubPad * 2, B.bubbleH + B.bubPad * 2)
    bb.StudsOffsetWorldSpace = Vector3.new(0, 2.3, 0)
    bb.AlwaysOnTop = true
    bb.LightInfluence = 0
    bb.MaxDistance = 400
    bb.Parent = c
    bb.Adornee = head

    local box = Instance.new("Frame")
    box.Name = "box"
    box.AnchorPoint = Vector2.new(0.5, 0.5)
    box.Position = UDim2.fromScale(0.5, 0.5)
    box.Size = UDim2.fromOffset(B.bubbleW, B.bubbleH)
    box.BackgroundColor3 = CLR.bg
    box.BackgroundTransparency = 0.05
    box.BorderSizePixel = 0
    box.ClipsDescendants = true
    box.Parent = bb
    local brad = math.clamp(math.floor(B.bubbleH * 0.22), 10, 18)
    corner(box, brad)
    addFade(box, 10, 14, 0.85)
    local bborder = Instance.new("Frame")
    bborder.Name = "Border"
    bborder.Size = UDim2.fromScale(1, 1)
    bborder.BackgroundTransparency = 1
    bborder.BorderSizePixel = 0
    bborder.Active = false
    bborder.ZIndex = 8
    bborder.Parent = box
    corner(bborder, brad)
    local bstroke = stroke(bborder, CLR.pink, 1.5)
    bstroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

    -- one scale handle the frame loop drives, so the whole pill can
    -- grow and shrink with the camera instead of sitting at one size
    local usc = Instance.new("UIScale")
    usc.Name = "scale"
    usc.Scale = 1
    usc.Parent = box
    B.bubScale = usc

    local hexHost = Instance.new("Frame")
    hexHost.Name = "hex"
    hexHost.Size = UDim2.fromScale(1, 1)
    hexHost.BackgroundTransparency = 1
    hexHost.BorderSizePixel = 0
    hexHost.ZIndex = 2
    hexHost.Parent = box
    bubHexBuild(hexHost, B.bubbleW, B.bubbleH, math.max(8, math.floor(B.bubbleH * 0.24)))

    local row = Instance.new("Frame")
    row.Name = "row"
    row.Size = UDim2.new(1, -22, 1, -(pingH + 4))
    row.Position = UDim2.fromOffset(11, 0)
    row.BackgroundTransparency = 1
    row.ZIndex = 4
    row.Parent = box
    local rl = Instance.new("UIListLayout")
    rl.FillDirection = Enum.FillDirection.Horizontal
    rl.HorizontalAlignment = Enum.HorizontalAlignment.Center
    rl.VerticalAlignment = Enum.VerticalAlignment.Center
    rl.Padding = UDim.new(0, 6)
    rl.SortOrder = Enum.SortOrder.LayoutOrder
    rl.Parent = row

    local lbl = Instance.new("TextLabel")
    lbl.Name = "name"
    lbl.Size = UDim2.new(0, 0, 1, 0)
    lbl.AutomaticSize = Enum.AutomaticSize.X
    lbl.BackgroundTransparency = 1
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = B.bubbleText or 16
    lbl.TextColor3 = CLR.pink
    local outl = stroke(lbl, Color3.fromRGB(0, 0, 0), math.clamp(lbl.TextSize * 0.07, 1.6, 3.2))
    outl.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
    lbl.TextScaled = false
    lbl.TextTruncate = Enum.TextTruncate.SplitWord
    lbl.TextXAlignment = Enum.TextXAlignment.Center
    lbl.TextYAlignment = Enum.TextYAlignment.Center
    lbl.ZIndex = 4
    lbl.LayoutOrder = 1
    lbl.Text = nm
    lbl.Parent = row

    -- the little tag that sits right after the name
    local chip = Instance.new("TextLabel")
    chip.Name = "admin"
    chip.Size = UDim2.fromOffset(math.max(40, math.floor((B.bubbleText or 16) * 2.1)), math.max(12, math.floor((B.bubbleText or 16) * 1.05)))
    chip.BackgroundColor3 = CLR.pink
    chip.BorderSizePixel = 0
    chip.Font = Enum.Font.GothamBold
    chip.TextSize = math.max(8, math.floor((B.bubbleText or 16) * 0.5))
    chip.TextColor3 = CLR.bg
    chip.Text = "ADMIN"
    chip.TextXAlignment = Enum.TextXAlignment.Center
    chip.TextYAlignment = Enum.TextYAlignment.Center
    chip.ZIndex = 5
    chip.LayoutOrder = 2
    chip.Parent = row
    corner(chip, 8)
    print("dragon0nx: name bubble " .. tostring(B.bubSizeKey) .. " - name text " .. tostring(lbl.TextSize) .. " px on a " .. tostring(B.bubbleW) .. " x " .. tostring(B.bubbleH) .. " pill (shrinks with the camera)")

    local pg = Instance.new("TextLabel")
    pg.Name = "ping"
    pg.AnchorPoint = Vector2.new(0, 1)
    pg.Position = UDim2.new(0, 16, 1, -4)
    pg.Size = UDim2.new(1, -32, 0, pingH)
    pg.BackgroundTransparency = 1
    pg.Font = Enum.Font.Gotham
    pg.TextSize = pingSize
    pg.TextColor3 = Color3.fromRGB(150, 150, 160)
    pg.TextXAlignment = Enum.TextXAlignment.Left
    pg.TextYAlignment = Enum.TextYAlignment.Bottom
    pg.Text = "ping -- ms"
    pg.ZIndex = 4
    pg.Parent = box

    B.bubbleGui = bb
    S.tints[bb] = bubblePaint
    bubblePaint()
    bubbleSize()
    if not B.bubbleConn then
        B.bubbleConn = RunService.RenderStepped:Connect(bubbleSize)
    end
end

-- one shared switch for the name plate: the Character card and the
-- Settings toggle both call this, so they always agree
function setBubbleOn(on, save)
    on = on and true or false
    B.bubbleOn = on
    if bubbleRow then
        bubbleRow:SetAttribute("on", on)
        mark(bubbleRow, on and "ON" or "OFF", on)
    end
    if U.plateBtn then
        U.plateBtn.Text = on and "name plate  -  shown" or "name plate  -  hidden"
        U.plateBtn.TextColor3 = on and CLR.pink or CLR.txt
    end
    if on then pcall(buildBubble) else pcall(bubbleDrop) end
    if save and S.saveSettings then pcall(S.saveSettings) end
end
S.setBubbleOn = setBubbleOn

bubbleRow = card("Name Bubble", "ON", function()
    setBubbleOn(not bubbleRow:GetAttribute("on"), true)
end)
bubbleRow:SetAttribute("on", true)
pcall(buildBubble)


U.body = S.bodies.visuals
brightRow = card("Fullbright", "OFF", function()
    local on = brightRow:GetAttribute("on")
    on = not on
    brightRow:SetAttribute("on", on)
    setBright(on)
    mark(brightRow, on and "ON" or "OFF", on)
end, nil, nil, nil, S.bodies.visuals)

-- zoom: a snapping bar from 2x out to 20x. The switch turns the chosen
-- distance on and off, and the game's own number is put back whenever it is off.
B.zoomOn = false
B.zoomSaved = nil
B.zoomMult = 2
B.zoomStops = { 2, 4, 6, 8, 10, 12, 14, 16, 18, 20 }
S.zoomPainters = S.zoomPainters or {}

function setZoom(on)
    on = on and true or false
    if on then
        if not B.zoomSaved then
            local cur = 128
            pcall(function() cur = LP.CameraMaxZoomDistance end)
            B.zoomSaved = tonumber(cur) or 128
        end
        B.zoomOn = true
        local want = math.max(B.zoomSaved * (B.zoomMult or 2), 256)
        pcall(function() LP.CameraMaxZoomDistance = want end)
    else
        B.zoomOn = false
        if B.zoomSaved then
            local back = B.zoomSaved
            pcall(function() LP.CameraMaxZoomDistance = back end)
            B.zoomSaved = nil
        end
    end
end
setZoomX2 = setZoom

task.spawn(function()
    while true do
        task.wait(0.5)
        if B.zoomOn and B.zoomSaved then
            local want = math.max(B.zoomSaved * (B.zoomMult or 2), 256)
            pcall(function()
                if LP.CameraMaxZoomDistance ~= want then
                    LP.CameraMaxZoomDistance = want
                end
            end)
        end
    end
end)

-- repaints every zoom bar on screen at the stop the multiplier sits on
function zoomPaint()
    local keep = {}
    for _, p in ipairs(S.zoomPainters) do
        local ok, alive = pcall(p)
        if ok and alive then table.insert(keep, p) end
    end
    S.zoomPainters = keep
end

-- puts a new multiplier into effect (clamped to a stop) and saves it
function zoomSetMult(m)
    m = tonumber(m) or 2
    local best = B.zoomStops[1]
    for _, v in ipairs(B.zoomStops) do
        if math.abs(v - m) < math.abs(best - m) then best = v end
    end
    B.zoomMult = best
    pcall(zoomPaint)
    if B.zoomOn then pcall(setZoom, true) end
    pcall(function() if S.saveSettings then S.saveSettings() end end)
end

-- builds the bar under a ZOOM card: track, fill, snapping dot and the value
function zoomDecorate(row)
    if not row or row:GetAttribute("zoomBar") then return end
    row:SetAttribute("zoomBar", true)
    row.Size = UDim2.new(1, 0, 0, 78)

    local valLbl = Instance.new("TextLabel")
    valLbl.Name = "ZoomVal"
    valLbl.Size = UDim2.fromOffset(50, 20)
    valLbl.Position = UDim2.new(1, -166, 0, 10)
    valLbl.BackgroundTransparency = 1
    valLbl.Font = Enum.Font.GothamBold
    valLbl.TextSize = 12
    valLbl.TextXAlignment = Enum.TextXAlignment.Right
    valLbl.TextColor3 = CLR.pink
    valLbl.Text = "x" .. tostring(B.zoomMult or 2)
    valLbl.ZIndex = 4
    valLbl.Parent = row

    local track = Instance.new("Frame")
    track.Name = "ZoomTrack"
    track.Position = UDim2.new(0, 16, 0, 50)
    track.Size = UDim2.new(1, -32, 0, 8)
    track.BackgroundColor3 = CLR.line
    track.BackgroundTransparency = 0.25
    track.BorderSizePixel = 0
    track.ZIndex = 4
    track.Parent = row
    corner(track, 4)

    local fill = Instance.new("Frame")
    fill.Name = "ZoomFill"
    fill.Size = UDim2.new(0, 0, 1, 0)
    fill.BackgroundColor3 = CLR.pink
    fill.BorderSizePixel = 0
    fill.ZIndex = 5
    fill.Parent = track
    corner(fill, 4)

    local dot = Instance.new("Frame")
    dot.Name = "ZoomDot"
    dot.AnchorPoint = Vector2.new(0.5, 0.5)
    dot.Size = UDim2.fromOffset(16, 16)
    dot.Position = UDim2.new(0, 0, 0.5, 0)
    dot.BackgroundColor3 = CLR.pink
    dot.BorderSizePixel = 0
    dot.ZIndex = 6
    dot.Parent = track
    corner(dot, 8)

    local barHit = Instance.new("TextButton")
    barHit.Name = "ZoomHit"
    barHit.Size = UDim2.new(1, -16, 0, 32)
    barHit.Position = UDim2.new(0, 8, 0, 40)
    barHit.BackgroundTransparency = 1
    barHit.Text = ""
    barHit.AutoButtonColor = false
    barHit.ZIndex = 7
    barHit.Parent = row

    local function paint()
        if not row.Parent then return false end
        local i = 1
        for k2, v in ipairs(B.zoomStops) do
            if v == (B.zoomMult or 2) then i = k2 break end
        end
        local f = (i - 1) / math.max(#B.zoomStops - 1, 1)
        fill.Size = UDim2.new(f, 0, 1, 0)
        dot.Position = UDim2.new(f, 0, 0.5, 0)
        fill.BackgroundColor3 = CLR.pink
        dot.BackgroundColor3 = CLR.pink
        track.BackgroundColor3 = CLR.line
        valLbl.TextColor3 = CLR.pink
        valLbl.Text = "x" .. tostring(B.zoomMult or 2)
        return true
    end
    table.insert(S.zoomPainters, paint)
    S.tints[fill] = zoomPaint
    S.tints[dot] = zoomPaint
    S.tints[track] = zoomPaint
    S.tints[valLbl] = zoomPaint
    paint()

    local function snap(px)
        local ax = track.AbsolutePosition.X
        local aw = math.max(track.AbsoluteSize.X, 1)
        local f = math.clamp((px - ax) / aw, 0, 1)
        local n = #B.zoomStops
        local idx = math.clamp(math.floor(f * (n - 1) + 0.5) + 1, 1, n)
        if B.zoomStops[idx] ~= B.zoomMult then
            zoomSetMult(B.zoomStops[idx])
        end
    end

    local held = false
    barHit.MouseButton1Down:Connect(function(x)
        held = true
        snap(x)
    end)
    UIS.InputChanged:Connect(function(inp)
        if not held then return end
        if inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch then
            snap(inp.Position.X)
        end
    end)
    UIS.InputEnded:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
            held = false
        end
    end)
    pcall(layoutCard, row, true)
end

zoomRow = card("ZOOM", "OFF", function()
    local on = not zoomRow:GetAttribute("on")
    zoomRow:SetAttribute("on", on)
    setZoom(on)
    mark(zoomRow, on and "ON" or "OFF", on)
    if on then say("zoom x" .. tostring(B.zoomMult or 2) .. " - scroll out", true) end
end, nil, nil, nil, S.bodies.visuals)
zoomDecorate(zoomRow)

espRow = card("ESP Players", "OFF", function()
    local on = espRow:GetAttribute("on")
    on = not on
    espRow:SetAttribute("on", on)
    setESP(on)
    mark(espRow, on and "ON" or "OFF", on)
end)

-- name plates over anyone else in the server running the hub --------
S.peers = S.peers or {}
B.plates = true
B.plateGuis = {}
B.plateTick = 0

function platePaint()
    for _, g in pairs(B.plateGuis) do
        if g and g.Parent then
            local t = g:FindFirstChild("tag")
            if t then
                t.BackgroundColor3 = CLR.bg
                t.TextColor3 = CLR.pink
                local bd = t:FindFirstChildOfClass("UIStroke")
                if bd then bd.Color = CLR.pink end
            end
        end
    end
end

function plateDropOne(plr)
    local g = B.plateGuis[plr]
    if not g then return end
    B.plateGuis[plr] = nil
    pcall(function() g:Destroy() end)
end

function plateDropAll()
    for plr in pairs(B.plateGuis) do plateDropOne(plr) end
    B.plateGuis = {}
end

function plateStep()
    if not B.plates then return end
    local now = os.clock()
    if now - (B.plateTick or 0) < 0.3 then return end
    B.plateTick = now
    for plr in pairs(B.plateGuis) do
        if not S.peers[plr] or not plr.Parent then plateDropOne(plr) end
    end
    for p, alive in pairs(S.peers) do
        if alive and p ~= LP and p.Parent then
            local c = p.Character
            local head = c and (c:FindFirstChild("Head") or c:FindFirstChild("HumanoidRootPart"))
            local g = B.plateGuis[p]
            if head then
                if not g or not g.Parent or g.Adornee ~= head then
                    plateDropOne(p)
                    g = Instance.new("BillboardGui")
                    g.Name = "dragon0nxPlate"
                    g.Size = UDim2.fromOffset(220, 34)
                    g.StudsOffsetWorldSpace = Vector3.new(0, 2.6, 0)
                    g.AlwaysOnTop = true
                    g.LightInfluence = 0
                    g.MaxDistance = 300
                    g.Adornee = head
                    local t = Instance.new("TextLabel")
                    t.Name = "tag"
                    t.Size = UDim2.fromScale(1, 1)
                    t.BackgroundColor3 = CLR.bg
                    t.BackgroundTransparency = 0.15
                    t.Font = Enum.Font.GothamBold
                    t.TextSize = 16
                    t.TextColor3 = CLR.pink
                    t.BorderSizePixel = 0
                    t.Text = (p.DisplayName ~= "" and p.DisplayName or p.Name)
                    t.Parent = g
                    corner(t, 10)
                    stroke(t, CLR.pink, 1.5)
                    g.Parent = c
                    B.plateGuis[p] = g
                end
            elseif g then
                plateDropOne(p)
            end
        end
    end
    platePaint()
end

function setPlates(on, save)
    on = on and true or false
    B.plates = on
    if plateRow then
        plateRow:SetAttribute("on", on)
        mark(plateRow, on and "ON" or "OFF", on)
    end
    if on then
        if not B.plateConn then B.plateConn = RunService.Heartbeat:Connect(plateStep) end
    else
        if B.plateConn then pcall(function() B.plateConn:Disconnect() end) end
        B.plateConn = nil
        pcall(plateDropAll)
    end
    if save and S.saveSettings then pcall(S.saveSettings) end
end
S.setPlates = setPlates

plateRow = card("Hub Name Plates", "name over anyone else running the hub", function()
    setPlates(not B.plates, true)
end, nil, nil, nil, S.bodies.visuals)
plateRow:SetAttribute("on", true)
task.spawn(function()
    task.wait(1)
    pcall(setPlates, B.plates, false)
end)


-- STOP ALL / FREECAM ------------------------------------------------
-- the two title-row buttons reach these through B
B.freeCam = false
B.fcHeld = {}
B.fcSpeed = 45
B.INV_DEPTH = B.INV_DEPTH or 12

local function fcUnhook()
    for _, c in ipairs(B.fcConns or {}) do pcall(function() c:Disconnect() end) end
    B.fcConns = {}
    pcall(function() RunService:UnbindFromRenderStep("dnxFreeCam") end)
end

local function fcPaint()
    if not fcBtn then return end
    if B.freeCam then
        fcBtn.Text = "FREECAM ON"
        fcBtn.TextColor3 = CLR.pink
        fcBtn.BackgroundColor3 = CLR.pink
        fcBtn.BackgroundTransparency = 0.72
    else
        fcBtn.Text = "FREECAM"
        fcBtn.TextColor3 = CLR.txt
        fcBtn.BackgroundColor3 = CLR.bg
        fcBtn.BackgroundTransparency = 0.2
    end
end

function freeCamOn()
    if B.freeCam then return end
    local c = LP.Character
    local root = c and c:FindFirstChild("HumanoidRootPart")
    local hum = c and c:FindFirstChildOfClass("Humanoid")
    if not (c and root and hum) then say("no character") return end

    B.fcType = Camera.CameraType
    B.fcSubject = Camera.CameraSubject
    B.fcCam = Camera.CFrame
    B.fcBody = root.CFrame
    B.fcWalk = hum.WalkSpeed
    -- if invisible already has the body buried, the camera is all we take
    B.fcOwnBody = not B.invisActive

    if B.fcOwnBody then
        pcall(function()
            for _, p in ipairs(c:GetDescendants()) do
                if p:IsA("BasePart") then
                    p.CanCollide = false
                    p.CanTouch = false
                    p.CanQuery = false
                end
            end
        end)
        pcall(function() hum.WalkSpeed = 0 end)
        pcall(function() end)
        root.Anchored = true
        local keep = root.CFrame - root.CFrame.Position
        root.CFrame = CFrame.new(root.Position - Vector3.new(0, B.INV_DEPTH, 0)) * keep
    end

    local look = Camera.CFrame.LookVector
    B.fcYaw = math.atan2(-look.X, -look.Z)
    B.fcPitch = math.asin(math.clamp(look.Y, -1, 1))
    B.fcPos = Camera.CFrame.Position
    B.fcLast = os.clock()
    B.fcHeld = {}
    B.fcLook = false
    B.freeCam = true
    fcUnhook()
    table.insert(B.fcConns, UIS.InputBegan:Connect(function(i, proc)
        if proc or not B.freeCam then return end
        -- looking is a held gesture: right mouse, or a finger on a phone
        if i.UserInputType == Enum.UserInputType.MouseButton2
            or i.UserInputType == Enum.UserInputType.Touch then
            B.fcLook = true
        end
        B.fcHeld[i.KeyCode] = true
    end))
    table.insert(B.fcConns, UIS.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton2
            or i.UserInputType == Enum.UserInputType.Touch then
            B.fcLook = false
        end
        B.fcHeld[i.KeyCode] = false
    end))
    table.insert(B.fcConns, UIS.InputChanged:Connect(function(i)
        if not B.freeCam then return end
        if i.UserInputType == Enum.UserInputType.MouseMovement then
            if B.fcLook then
                B.fcYaw = B.fcYaw - i.Delta.X * 0.0035
                B.fcPitch = math.clamp(B.fcPitch - i.Delta.Y * 0.0035, -1.45, 1.45)
            end
        elseif i.UserInputType == Enum.UserInputType.Touch then
            if B.fcLook then
                B.fcYaw = B.fcYaw - i.Delta.X * 0.006
                B.fcPitch = math.clamp(B.fcPitch - i.Delta.Y * 0.006, -1.45, 1.45)
            end
        elseif i.UserInputType == Enum.UserInputType.MouseWheel then
            B.fcSpeed = math.clamp(B.fcSpeed + i.Position.Z * 8, 5, 250)
        end
    end))
    RunService:BindToRenderStep("dnxFreeCam", Enum.RenderPriority.Camera.Value + 2, function()
        if not B.freeCam then return end
        local now = os.clock()
        local dt = math.min(now - (B.fcLast or now), 0.1)
        B.fcLast = now
        if Camera.CameraType ~= Enum.CameraType.Scriptable then
            Camera.CameraType = Enum.CameraType.Scriptable
        end
        local rot = CFrame.fromEulerAnglesYXZ(B.fcPitch, B.fcYaw, 0)
        local move = Vector3.zero
        local held = B.fcHeld
        if held[Enum.KeyCode.W] then move = move + rot.LookVector end
        if held[Enum.KeyCode.S] then move = move - rot.LookVector end
        if held[Enum.KeyCode.D] then move = move + rot.RightVector end
        if held[Enum.KeyCode.A] then move = move - rot.RightVector end
        if held[Enum.KeyCode.Space] then move = move + Vector3.yAxis end
        if held[Enum.KeyCode.LeftControl] or held[Enum.KeyCode.RightControl] then
            move = move - Vector3.yAxis
        end
        if move.Magnitude > 0.01 then
            B.fcPos = B.fcPos + move.Unit * B.fcSpeed * dt
        end
        Camera.CFrame = CFrame.new(B.fcPos) * rot
    end)
    fcPaint()
    say("freecam on - hold right mouse to look, wasd, space/ctrl, scroll for speed", true)
end

function freeCamOff(quiet)
    if not B.freeCam then return end
    B.freeCam = false
    B.fcHeld = {}
    B.fcLook = false
    fcUnhook()
    local c = LP.Character
    local root = c and c:FindFirstChild("HumanoidRootPart")
    local hum = c and c:FindFirstChildOfClass("Humanoid")
    if B.fcOwnBody then
        if root then
            pcall(function() if B.fcBody then root.CFrame = B.fcBody end end)
            pcall(function() root.Anchored = false end)
        end
        if hum then
            pcall(function()
                local want = B.speedValue or 16
                hum.WalkSpeed = (want > 0 and want or 16)
            end)
        end
        pcall(function() if applyHitbox then applyHitbox() end end)
        pcall(function() if invisCollide then invisCollide(true) end end)
    end
    pcall(function()
        Camera.CameraSubject = B.fcSubject or (c and c:FindFirstChildOfClass("Humanoid")) or Camera.CameraSubject
        Camera.CameraType = B.fcType or Enum.CameraType.Custom
        if B.fcCam then Camera.CFrame = B.fcCam end
    end)
    fcPaint()
    if not quiet then say("freecam off", false) end
end
B.fcToggle = function()
    if B.freeCam then freeCamOff() else freeCamOn() end
end

function stopAll()
    local function off(fn) pcall(fn) end
    off(function() if B.freeCam then freeCamOff(true) end end)
    off(function() if B.spyCam then stopSpy() end end)
    off(function() if B.shadowTarget then stopShadow(true) end end)
    off(function() mvClear() end)
    off(function() setRagdoll(false) end)
    off(function() setFloppy(false) end)
    off(function() if B.invisActive then setInvisible(false) end end)
    off(function() if S.flying then stopFly() end end)
    off(function() setNoclip(false) end)
    off(function() setClickTP(false) end)
    off(function() setAirWalk(false) end)
    off(function() setSpiderWalk(false) end)
    off(function() setInfJump(false) end)
    off(function() setFaceMe(false) end)
    off(function() setZoomX2(false) end)
    off(function() setBright(false) end)
    off(function() clearESP() end)
    off(function() setPlates(false, true) end)
    off(function() setHitbox(false) end)
    -- whatever a setter managed or missed, every switch is put back to off,
    -- so the panel never lies about what is still running
    B.espSolo = {}
    B.hitboxOn = false
    for _, key in ipairs({
        "fly", "noclip", "click tp", "air walk", "spider walk", "infinite jump", "face me",
        "invisible", "shadow", "orbit", "sit", "backpack", "jump scare",
        "blocky ragdoll", "floppy ragdoll", "hitbox", "fullbright",
        "esp players", "hub name plates", "zoom",
    }) do
        local r = S.cardRows[key]
        if r and r.Parent then pcall(mark, r, "OFF", false) end
    end
    local ar = S.cardRows["anti ragdoll"]
    if ar and ar.Parent then pcall(mark, ar, "Disabled", false) end
    -- hard restore, whatever the setters managed to do
    local c = LP.Character
    if c then
        local root = c:FindFirstChild("HumanoidRootPart")
        local hum = c:FindFirstChildOfClass("Humanoid")
        if root then off(function() root.Anchored = false end) end
        if hum then
            off(function() hum.PlatformStand = false end)
            off(function() hum.Sit = false end)
            off(function() hum.AutoRotate = true end)
            off(function() hum:ChangeState(Enum.HumanoidStateType.Running) end)
        end
    end
    off(function() applySpeed() end)
    off(function()
        if LP.Character then
            Camera.CameraSubject = LP.Character:FindFirstChildOfClass("Humanoid")
        end
        Camera.CameraType = Enum.CameraType.Custom
    end)
    off(function() if ghost then killGhost() end end)
    off(function() clearAirPad() end)
    fcPaint()
    stopBtn.TextColor3 = CLR.txt
    say("all scripts stopped", true)
end
B.stopAll = stopAll

stopBtn.MouseEnter:Connect(function() stopBtn.TextColor3 = CLR.pink end)
stopBtn.MouseLeave:Connect(function() stopBtn.TextColor3 = CLR.txt end)
fcBtn.MouseEnter:Connect(function() if not B.freeCam then fcBtn.TextColor3 = CLR.pink end end)
fcBtn.MouseLeave:Connect(function() if not B.freeCam then fcBtn.TextColor3 = CLR.txt end end)


-- EMOTES -------------------------------------------------------------
S.emotes = {}
S.emoteChips = {}
S.emoteFile = "dragon0nx_emotes.txt"

U.emoteLabel = Instance.new("TextLabel")
U.emoteLabel.Size = UDim2.new(1, 0, 0, 14)
U.emoteLabel.BackgroundTransparency = 1
U.emoteLabel.Font = Enum.Font.GothamBold
U.emoteLabel.TextSize = 11
U.emoteLabel.TextXAlignment = Enum.TextXAlignment.Left
U.emoteLabel.TextColor3 = CLR.muted
U.emoteLabel.Text = "EMOTES"
U.emoteLabel.Parent = S.bodies.visuals

S.saveEmotes = function()
    local out = {}
    for _, e in ipairs(S.emotes) do
        table.insert(out, e.id .. "|" .. e.name)
    end
    pcall(function() writefile(S.emoteFile, table.concat(out, string.char(10))) end)
end

S.emotePaints = S.emotePaints or {}

S.emoteOldEmotes = nil
S.emoteOldEquipped = nil
-- the description's own emote table, copied once and kept as the base the
-- merged table is rebuilt from
S.emoteBase = nil
S.emoteDescObj = nil
S.emoteEngine = nil
S.emoteStoleAnimate = nil

S.restartAnimate = function()
    if not S.emoteAnimate then return end
    local a2 = S.emoteAnimate
    S.emoteAnimate = nil
    pcall(function()
        a2.Disabled = true
        task.wait()
        a2.Disabled = false
    end)
end

-- the emotes that were on the body before the hub touched them, put back
S.restoreEmotes = function()
    local name = S.emoteDescName
    S.emoteDescName = nil
    local hum = humanoid()
    local d = hum and hum:FindFirstChildOfClass("HumanoidDescription")
    local back = S.emoteOldEmotes
    local eq = S.emoteOldEquipped
    S.emoteOldEmotes = nil
    S.emoteOldEquipped = nil
    if not d then return end
    if back then
        pcall(function() d:SetEmotes(back) end)
        if eq then pcall(function() d:SetEquippedEmotes(eq) end) end
    elseif name then
        pcall(function() d:RemoveEmote(name) end)
    end
end

-- the description the body is actually wearing. PlayEmote looks the name up in
-- that one and nowhere else, so a copy that was never applied is useless.
S.emoteDesc = function(hum)
    local d = hum:FindFirstChildOfClass("HumanoidDescription")
    if d then return d end
    local ok, applied = pcall(function() return hum:GetAppliedDescription() end)
    if ok and applied then
        applied.Parent = hum
        return applied
    end
    return nil
end
-- The emote has to be IN the description before it is played, and it has to
-- stay in there while it runs: SetEmotes fires EmotesChanged and tears down
-- anything mid-flight. So the table is merged once, and rebuilt only when the
-- saved list changes -- never between a press and its playback.
S.emoteEnsure = function()
    local hum = humanoid()
    local d = hum and S.emoteDesc(hum)
    if not d then return nil end
    if S.emoteDescObj ~= d then
        S.emoteDescObj = d
        S.emoteBase = nil
    end
    if not S.emoteBase then
        local ok, got = pcall(function() return d:GetEmotes() end)
        S.emoteBase = (ok and type(got) == "table") and got or {}
    end
    local merged = {}
    for k, v in pairs(S.emoteBase) do merged[k] = v end
    for _, e in ipairs(S.emotes) do
        local n = tonumber(tostring(e.id):match("(%d+)"))
        if n then merged["dragon0nx_" .. tostring(n)] = { n } end
    end
    pcall(function() d:SetEmotes(merged) end)
    return d
end

S.stopEmote = function()
    local hum = humanoid()
    if S.emoteAnim then
        pcall(function() S.emoteAnim:Destroy() end)
        S.emoteAnim = nil
    end
    if S.emoteTrack then
        local t = S.emoteTrack
        S.emoteTrack = nil
        pcall(function() t:Stop(0.2) end)
    end
    -- an emote the engine played is not handed back as a track, so the state
    -- has to be reset or the pose sticks
    if hum then
        pcall(function() hum:ChangeState(Enum.HumanoidStateType.None) end)
    end
    S.emoteEngine = nil
    -- the description is left alone now: rebuilding it here would cancel the
    -- very next emote. The Animate script is only put back if the fallback
    -- took it out of the way.
    if S.emoteStoleAnimate then
        S.emoteStoleAnimate = nil
        S.restartAnimate()
    end
    if S.emoteMoveConn then
        pcall(function() S.emoteMoveConn:Disconnect() end)
        S.emoteMoveConn = nil
    end
    for _, c in pairs(S.emoteChips) do
        if c.play then c.play.TextColor3 = CLR.txt end
    end
end

-- the number people type is a CATALOG emote id, and that is not an animation
-- id. Loading "rbxassetid://<emote id>" succeeds and hands back a track of
-- length 0, which is why the chip lit up and nothing ever moved. The real
-- animation is nested inside the emote, so it has to be dug out first.
-- Every route below is pcall'd and returns candidates; the caller tries them
-- in order and rejects any track that comes back with no length.
S.emoteCandidates = function(id)
    local num = tonumber(id)
    local out, seen = {}, {}
    local function add(v)
        local n = tostring(v or ""):match("(%d+)")
        if not n or n == "" then return end
        if seen[n] then return end
        seen[n] = true
        table.insert(out, "rbxassetid://" .. n)
    end

    if not num then return out end

    -- 1. it may already BE an animation asset; 24 and 72 both mean animation
    pcall(function()
        local info = game:GetService("MarketplaceService"):GetProductInfo(num)
        if info and (info.AssetTypeId == 24 or info.AssetTypeId == 72) then add(num) end
    end)

    -- 2. AvatarEditorService knows exactly what is bundled inside a catalog
    -- emote, and it runs in-engine so no proxy is involved
    pcall(function()
        local res = game:GetService("AvatarEditorService"):GetItemDetails({ num })
        local d = res and res[1]
        local bundled = d and d.BundledItems
        if bundled then
            for _, it in ipairs(bundled) do
                local at = tostring(it.AssetType)
                if at == "EmoteAnimation" or at == "Animation" then add(it.Id) end
            end
        end
    end)

    -- 3. a bundle id in hand; AssetService lists the assets inside it
    pcall(function()
        local b = game:GetService("AssetService"):GetBundleDetailsAsync(num)
        if b and b.Items then
            for _, it in ipairs(b.Items) do
                if tostring(it.Type) == "Asset" then add(it.Id) end
            end
        end
    end)

    -- 4. catalog over a proxy -- catalog.roblox.com refuses in-engine, the
    -- roproxy mirror is the documented way round it
    pcall(function()
        local body = game:HttpGet("https://catalog.roproxy.com/v1/catalog/items/" .. tostring(num) .. "/details")
        if type(body) == "string" then
            local bid = body:match('"bundleId":(%d+)')
            if bid then
                local b2 = game:HttpGet("https://catalog.roproxy.com/v1/bundles/" .. bid .. "/details")
                if type(b2) == "string" then
                    for aid in b2:gmatch('"id":(%d+)') do add(aid) end
                end
            end
            for aid in body:gmatch('"animationId":(%d+)') do add(aid) end
        end
    end)

    -- 5. asset delivery: an emote asset's content is a link to its animation
    pcall(function()
        local xml = game:HttpGet("https://assetdelivery.roblox.com/v1/asset/?id=" .. tostring(num))
        if type(xml) == "string" then
            for v in xml:gmatch("assetId=(%d+)") do add(v) end
            local inner = xml:match("AnimationId[^<]-id=(%d+)")
            if inner then add(inner) end
        end
    end)

    -- 6. InsertService last; it is server-only so it usually refuses here
    pcall(function()
        local model = game:GetService("InsertService"):LoadAsset(num)
        if model then
            local found = model:FindFirstChildWhichIsA("Animation", true)
            if found then add(found.AnimationId) end
            model:Destroy()
        end
    end)

    -- 7. and finally the number itself, so raw animation ids always work
    add(num)
    return out
end

S.paintChip = function(id, on)
    for _, c in ipairs(S.emoteChips) do
        if c.id == id and c.play then
            c.play.TextColor3 = on and CLR.pink or CLR.txt
        end
    end
    local mirror = S.emotePaints[id]
    if mirror then
        for _, fn in ipairs(mirror) do pcall(fn) end
    end
end

-- A track from the wrong rig loads with a length and cheerfully reports that it
-- is playing while every joint stays where it started, so the body only buzzes.
-- The honest test is how far each joint has travelled away from the pose it was
-- in BEFORE the emote, not how jittery the frame-to-frame deltas are: a buzz
-- wobbles by a degree or two, a real emote throws an arm half a stud.
S.emotePose = function(char)
    local motors, base = {}, {}
    for _, d in ipairs(char:GetDescendants()) do
        if d:IsA("Motor6D") then
            table.insert(motors, d)
            table.insert(base, d.Transform)
        end
    end
    return motors, base
end

S.emoteMoved = function(motors, base)
    local best, hits = 0, 0
    for _ = 1, 12 do
        task.wait(0.06)
        local moved = 0
        for i, m in ipairs(motors) do
            if m.Parent and base[i] then
                local t = m.Transform
                local dev = (t.Position - base[i].Position).Magnitude * 2
                    + (t.LookVector - base[i].LookVector).Magnitude
                if dev > 0.16 then moved = moved + 1 end
                if dev > best then best = dev end
            end
        end
        if moved > hits then hits = moved end
    end
    return best, hits
end

S.emotePassed = function(best, hits)
    return hits >= 2 or best > 0.35
end

-- a running emote is cancelled by walking, and never by standing still
S.watchEmote = function()
    local track = S.emoteTrack
    local slow = 0
    if S.emoteMoveConn then
        pcall(function() S.emoteMoveConn:Disconnect() end)
    end
    S.emoteMoveConn = RunService.Heartbeat:Connect(function()
        if S.emoteActive == nil then return end
        if track and S.emoteTrack ~= track then return end
        local h = humanoid()
        if not h then return end
        if S.flying then
            -- in the air the only thing that ends an emote is a fresh space
            -- press, and that is counted where the space key is read: flying
            -- with WASD or rising on held space never touches the emote
            return
        end
        -- real walk input only: residual velocity after a jump was lighting
        -- this up and stopping emotes that had barely begun
        local moving = h.MoveDirection.Magnitude > 0.1
        if moving then
            slow = slow + 1
            if slow > 18 then
                S.emoteActive = nil
                S.stopEmote()
            end
        else
            slow = 0
        end
    end)
end

-- The engine plays emotes, and it is the only route that picks the variant that
-- matches the body. The documented trap: AddEmote on a player's description is
-- unreliable, it can switch the whole emote table off. SetEmotes replaces the
-- table properly, so the body's own emotes are copied out first, ours is merged
-- in, and the copy is put back afterwards. PlayEmoteAsync is the current call;
-- PlayEmote is the deprecated one and only a fallback.
S.playEmote = function(chip, id)
    local num0 = tonumber(tostring(id):match("(%d+)"))
    local name0 = num0 and ("dragon0nx_" .. tostring(num0)) or nil
    local wasActive = (S.emoteActive == id)
    local wasEngine = S.emoteEngine
    -- switching OFF: the Animate script toggles, so asking it for the same
    -- emote again is the cancel -- there is no StopEmote function. A full
    -- stopEmote here would fire ChangeState and start the thing up again.
    if wasActive then
        S.emoteActive = nil
        S.paintChip(id, false)
        if wasEngine and name0 then
            local h0 = humanoid()
            if h0 then
                pcall(function()
                    if h0.PlayEmoteAsync then
                        h0:PlayEmoteAsync(name0)
                    else
                        h0:PlayEmote(name0)
                    end
                end)
            end
            S.emoteEngine = nil
        else
            S.stopEmote()
        end
        if S.emoteStoleAnimate then
            S.emoteStoleAnimate = nil
            S.restartAnimate()
        end
        if S.emoteMoveConn then
            pcall(function() S.emoteMoveConn:Disconnect() end)
            S.emoteMoveConn = nil
        end
        for _, c in pairs(S.emoteChips) do
            if c.play then c.play.TextColor3 = CLR.txt end
        end
        return
    end
    S.stopEmote()
    local char = (B.invisActive and ghost) or LP.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hum then
        say("no character")
        return
    end
    -- flying: an emote is allowed and it stays for the whole flight. the
    -- flight loop parks the humanoid, so its own ground/fall test is skipped
    if not S.flying and hum:GetState() == Enum.HumanoidStateType.Freefall then
        say("stand on the ground to emote")
        return
    end

    S.emoteActive = id
    S.paintChip(id, true)
    say("playing emote " .. tostring(id))

    local animator = hum:FindFirstChildOfClass("Animator")
    if not animator then
        animator = Instance.new("Animator")
        animator.Parent = hum
    end

    -- The Animate script STAYS ENABLED on the engine route. PlayEmote is only
    -- a BindableFunction on that script, and with it disabled nothing keeps the
    -- emote running after the first half second.
    local animateScript = char:FindFirstChild("Animate")
    if animateScript and animateScript:IsA("BaseScript") then
        S.emoteAnimate = animateScript
    end

    task.spawn(function()
        local num = tonumber(tostring(id):match("(%d+)"))
        local name = "dragon0nx_" .. tostring(id)

        -- 1. engine route
        local desc = num and S.emoteEnsure() or nil
        if desc then

            local played = false
            pcall(function()
                if hum.PlayEmoteAsync and hum:PlayEmoteAsync(name) then played = true end
            end)
            if not played then
                pcall(function()
                    if hum:PlayEmote(name) then played = true end
                end)
            end
            if not played then
                pcall(function() hum:ApplyDescription(desc) end)
                task.wait(0.1)
                pcall(function()
                    if hum.PlayEmoteAsync and hum:PlayEmoteAsync(name) then played = true end
                end)
            end

            if played then
                S.emoteDescName = name
                local motors, base = S.emotePose(char)
                local best, hits = S.emoteMoved(motors, base)
                if S.emoteActive ~= id then return end
                if S.emotePassed(best, hits) then
                    S.emoteEngine = true
                    S.watchEmote()
                    say("emote playing")
                    return
                end
                print("dragon0nx emote: engine said yes but the body stayed still", tostring(id), best, hits)
            else
                print("dragon0nx emote: engine refused", tostring(id))
            end
            if S.emoteActive ~= id then return end
        end

        -- 2. load it by hand and prove it moves before keeping it. Only here is
        -- the Animate script disabled, so the idle track cannot fight it
        if S.emoteAnimate and not S.emoteAnimate.Disabled then
            pcall(function() S.emoteAnimate.Disabled = true end)
            S.emoteStoleAnimate = true
        end
        local tried = {}
        local function giveUp(msg)
            say("emote " .. tostring(id) .. " " .. msg)
            print("dragon0nx emote:", msg, tostring(id))
            print("dragon0nx emote tried:", table.concat(tried, ", "))
            S.emoteActive = nil
            S.stopEmote()
        end

        for _, candidate in ipairs(S.emoteCandidates(id)) do
            if S.emoteActive ~= id then return end
            for _, old in ipairs(animator:GetPlayingAnimationTracks()) do
                pcall(function() old:Stop(0.1) end)
            end
            local thisAnim = Instance.new("Animation")
            thisAnim.AnimationId = candidate
            thisAnim.Parent = animator
            local okLoad, thisTrack = pcall(function() return animator:LoadAnimation(thisAnim) end)
            if okLoad and thisTrack and (thisTrack.Length or 0) > 0 then
                pcall(function() thisTrack.Priority = Enum.AnimationPriority.Action4 end)
                pcall(function() thisTrack.Looped = true end)
                local motors, base = S.emotePose(char)
                pcall(function() thisTrack:Play(0.1, 1, 1) end)
                task.wait(0.08)
                if S.emoteActive ~= id then
                    pcall(function() thisTrack:Stop(0.1) end)
                    pcall(function() thisAnim:Destroy() end)
                    return
                end
                local best, hits = S.emoteMoved(motors, base)
                if S.emotePassed(best, hits) then
                    S.emoteTrack = thisTrack
                    S.emoteAnim = thisAnim
                    S.watchEmote()
                    say("emote playing")
                    return
                end
                table.insert(tried, candidate .. " " .. tostring(math.floor(best * 100)) .. "/" .. tostring(hits))
                pcall(function() thisTrack:Stop(0.1) end)
                pcall(function() thisAnim:Destroy() end)
            else
                table.insert(tried, candidate .. " none")
                pcall(function() thisAnim:Destroy() end)
            end
        end

        giveUp("not found")
    end)
end

S.playEmoteById = function(id)
    for _, c in ipairs(S.emoteChips) do
        if c.id == id then
            S.playEmote(c, id)
            return
        end
    end
end

-- shared capture used by every "..." binder in the hub
S.bindButton = function(btn, key)
    local function paint()
        if not btn.Parent then return false end
        if B.capturingKey == key then return true end
        local code = B.hotkeys[key]
        btn.Text = code and string.upper(code.Name) or "..."
        btn.TextColor3 = code and CLR.pink or CLR.txt
        btn.BackgroundTransparency = code and 0.5 or 0.15
        return true
    end
    paint()
    S.hotkeyPaint[key] = S.hotkeyPaint[key] or {}
    table.insert(S.hotkeyPaint[key], paint)
    btn.MouseButton1Click:Connect(function()
        if B.captureStop then B.captureStop() end
        B.capturingKey = key
        B.capturing = true
        btn.Text = "key"
        btn.TextColor3 = CLR.pink
        btn.BackgroundTransparency = 0.5
        local conn
        local settled = false
        local function stop()
            if settled then return end
            settled = true
            B.capturing = false
            B.capturingKey = nil
            B.captureStop = nil
            if conn then conn:Disconnect() end
            saveHotkeys()
            repaintHotkeys()
        end
        B.captureStop = stop
        conn = UIS.InputBegan:Connect(function(k)
            if k.UserInputType ~= Enum.UserInputType.Keyboard then return end
            local code = k.KeyCode
            if code == Enum.KeyCode.Unknown then return end
            if code == Enum.KeyCode.Escape then
                stop()
                return
            end
            if code == Enum.KeyCode.Delete or code == Enum.KeyCode.Backspace then
                B.hotkeys[key] = nil
            else
                for other, oc in pairs(B.hotkeys) do
                    if oc == code and other ~= key then B.hotkeys[other] = nil; _G.dnxClashName = other end
                end
                do local _cw = _G.dnxClashName; _G.dnxClashName = nil; if not _cw then for _k2, _c2 in pairs(B.hotkeys) do if _c2 == code and _k2 ~= key then _cw = _k2 end end end; B.hotkeys[key] = code; if _cw and say then pcall(say, "key already used by " .. tostring(_cw) .. " - bound here now", true) end end
            end
            stop()
        end)
        task.delay(8, function() stop() end)
    end)
end

S.rmEmote = function(id)
    for i = #S.emotes, 1, -1 do
        if S.emotes[i].id == id then
            table.remove(S.emotes, i)
        end
    end
    if S.emoteActive == id then
        S.emoteActive = nil
        S.stopEmote()
    end
    local key = "emote:" .. id
    if B.hotkeys[key] then
        B.hotkeys[key] = nil
        S.cardActions[key] = nil
        saveHotkeys()
    end
    S.emotePaints[id] = nil
    S.buildEmotes()
    if S.emoteEnsure then pcall(S.emoteEnsure) end
    S.saveEmotes()
end

S.buildEmotes = function()
    for _, c in pairs(S.emoteChips) do
        if c.frame then pcall(function() c.frame:Destroy() end) end
    end
    S.emoteChips = {}
    for ei, e in ipairs(S.emotes) do
        local row = Instance.new("Frame")
        row.Size = UDim2.new(1, 0, 0, 44)
        row.BackgroundColor3 = CLR.card
        row.BackgroundTransparency = 0.15
        row.BorderSizePixel = 0
        row.Parent = S.bodies.visuals
        row.LayoutOrder = ei
        corner(row, 7)
        local function stepEmote(dir)
            local at = nil
            for n, e2 in ipairs(S.emotes) do
                if e2.id == e.id then at = n break end
            end
            if not at then return end
            local to = at + dir
            if to < 1 or to > #S.emotes then return end
            S.emotes[at], S.emotes[to] = S.emotes[to], S.emotes[at]
            S.saveEmotes()
            -- rebuild after the click finishes: the row in hand gets destroyed
            task.defer(function()
                if S.buildEmotes then S.buildEmotes() end
                if S.emoteEnsure then pcall(S.emoteEnsure) end
            end)
        end
        S.arrowGrip(row, 36, function() stepEmote(-1) end, function() stepEmote(1) end)
        table.insert(S.themedLines, stroke(row, CLR.line, 1))
        local play = Instance.new("TextButton")
        play.Size = UDim2.new(1, -122, 1, 0)
        play.Position = UDim2.fromOffset(44, 0)
        play.BackgroundTransparency = 1
        play.BorderSizePixel = 0
        play.AutoButtonColor = false
        play.Font = Enum.Font.GothamBold
        play.TextSize = 13
        play.TextXAlignment = Enum.TextXAlignment.Left
        play.TextColor3 = CLR.txt
        play.Text = e.name
        play.Parent = row
        local rm = Instance.new("TextButton")
        rm.Size = UDim2.new(0, 32, 1, 0)
        rm.Position = UDim2.new(1, -34, 0, 0)
        rm.BackgroundTransparency = 1
        rm.BorderSizePixel = 0
        rm.AutoButtonColor = false
        rm.Font = Enum.Font.GothamBold
        rm.TextSize = 14
        rm.TextColor3 = CLR.muted
        rm.Text = "x"
        rm.Parent = row
        local dots = Instance.new("TextButton")
        dots.Size = UDim2.fromOffset(36, 24)
        dots.Position = UDim2.new(1, -72, 0.5, -12)
        dots.BackgroundColor3 = CLR.panel
        dots.BackgroundTransparency = 0.15
        dots.BorderSizePixel = 0
        dots.AutoButtonColor = false
        dots.Font = Enum.Font.GothamBold
        dots.TextSize = 12
        dots.TextColor3 = CLR.txt
        dots.Text = "..."
        dots.ZIndex = 5
        dots.Parent = row
        corner(dots, 6)
        stroke(dots, CLR.line, 1)

        local chip = { frame = row, play = play, id = e.id }
        table.insert(S.emoteChips, chip)
        play.MouseButton1Click:Connect(function() S.playEmote(chip, e.id) end)
        rm.MouseButton1Click:Connect(function() S.rmEmote(e.id) end)
        S.cardActions["emote:" .. e.id] = function() S.playEmoteById(e.id) end
        S.bindButton(dots, "emote:" .. e.id)

        local function emoteRows()
            local out = {}
            for _, c in ipairs(S.emoteChips) do
                if c.frame and c.frame.Parent then table.insert(out, c.frame) end
            end
            return out
        end
        local function emoteApply(rows)
            local byFrame = {}
            for _, c in ipairs(S.emoteChips) do if c.frame then byFrame[c.frame] = c end end
            local newChips, newEmotes = {}, {}
            for i, r in ipairs(rows) do
                local c = byFrame[r]
                if c then
                    r.LayoutOrder = i
                    table.insert(newChips, c)
                    for _, e2 in ipairs(S.emotes) do
                        if e2.id == c.id then
                            table.insert(newEmotes, e2)
                            break
                        end
                    end
                end
            end
            if #newEmotes == #S.emotes then
                S.emoteChips = newChips
                S.emotes = newEmotes
            end
        end
        S.emotePaints[e.id] = S.emotePaints[e.id] or {}
        table.insert(S.emotePaints[e.id], function()
            if not play.Parent then return false end
            play.TextColor3 = (S.emoteActive == e.id) and CLR.pink or CLR.txt
            return true
        end)
    end
end

S.addEmote = function(raw)
    local id = string.gsub(tostring(raw), "[^%d]", "")
    if #id < 4 then
        say("enter an emote number id")
        return
    end
    for _, e in ipairs(S.emotes) do
        if e.id == id then
            say("already added")
            return
        end
    end
    local nm = "Emote " .. id
    pcall(function()
        local d = B.HS:JSONDecode(game:HttpGet("https://economy.roproxy.com/v2/assets/" .. id .. "/details"))
        if d and d.Name then nm = d.Name end
    end)
    table.insert(S.emotes, { id = id, name = nm })
    S.buildEmotes()
    if repaintHotkeys then pcall(repaintHotkeys) end
    S.saveEmotes()
    if S.emoteEnsure then pcall(S.emoteEnsure) end
    say("emote added", true)
end

U.emoteRow = Instance.new("Frame")
U.emoteRow.Size = UDim2.new(1, 0, 0, 38)
U.emoteRow.BackgroundColor3 = CLR.card
U.emoteRow.BackgroundTransparency = 0.15
U.emoteRow.BorderSizePixel = 0
U.emoteRow.Parent = S.bodies.visuals
corner(U.emoteRow, 8)
stroke(U.emoteRow, CLR.line, 1)

U.emoteBox = Instance.new("TextBox")
U.emoteBox.Size = UDim2.new(1, -74, 0, 26)
U.emoteBox.Position = UDim2.fromOffset(7, 6)
U.emoteBox.BackgroundColor3 = CLR.panel
U.emoteBox.BorderSizePixel = 0
U.emoteBox.Font = Enum.Font.Gotham
U.emoteBox.TextSize = 12
U.emoteBox.TextColor3 = CLR.txt
U.emoteBox.PlaceholderText = "emote number id"
U.emoteBox.PlaceholderColor3 = Color3.fromRGB(204, 198, 222)
U.emoteBox.Text = ""
U.emoteBox.ClearTextOnFocus = false
U.emoteBox.Parent = U.emoteRow
corner(U.emoteBox, 6)

U.emoteAdd = Instance.new("TextButton")
U.emoteAdd.Size = UDim2.fromOffset(60, 26)
U.emoteAdd.Position = UDim2.new(1, -67, 0, 6)
U.emoteAdd.BackgroundColor3 = CLR.pink
U.emoteAdd.BorderSizePixel = 0
U.emoteAdd.AutoButtonColor = false
U.emoteAdd.Font = Enum.Font.GothamBold
U.emoteAdd.TextSize = 12
U.emoteAdd.TextColor3 = CLR.bg
U.emoteAdd.Text = "add"
U.emoteAdd.Parent = U.emoteRow
corner(U.emoteAdd, 6)

S.tints[U.emoteAdd] = function()
    U.emoteAdd.BackgroundColor3 = CLR.pink
    U.emoteAdd.TextColor3 = ((CLR.pink.R + CLR.pink.G + CLR.pink.B) > 2.05) and CLR.bg or CLR.txt
end
S.tints[U.emoteAdd]()

U.emoteAdd.MouseButton1Click:Connect(function() S.addEmote(U.emoteBox.Text) end)
U.emoteBox.FocusLost:Connect(function(enter)
    if enter then S.addEmote(U.emoteBox.Text) end
end)

pcall(function()
    local raw = readfile(S.emoteFile)
    if not raw or raw == "" then return end
    for line in string.gmatch(raw, "[^%c]+") do
        local id, nm = string.match(line, "^(%d+)|(.+)$")
        if id then table.insert(S.emotes, { id = id, name = nm }) end
    end
end)
S.buildEmotes()
if S.emoteEnsure then pcall(S.emoteEnsure) end

-- visual style now lives on the visuals page

-- PLAYERS page ------------------------------------------------------
U.playersPage = newPage("players")

B.pScroll = Instance.new("ScrollingFrame")
B.pScroll.Name = "PList"
B.pScroll.Size = UDim2.new(1, 0, 1, -74)
B.pScroll.Position = UDim2.fromOffset(0, 68)
B.pScroll.BackgroundTransparency = 1
B.pScroll.BorderSizePixel = 0
B.pScroll.ScrollBarThickness = 4
B.pScroll.ScrollBarImageColor3 = CLR.line
B.pScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
B.pScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
B.pScroll.ClipsDescendants = true
B.pScroll.Parent = U.playersPage
pad(B.pScroll, 0, 0, 6, 0)

B.pList = list(B.pScroll, 6)

B.pBar = Instance.new("Frame")
B.pBar.Name = "PTabs"
B.pBar.Size = UDim2.new(1, 0, 0, 30)
B.pBar.BackgroundTransparency = 1
B.pBar.Parent = U.playersPage
list(B.pBar, 6, true)

S.pTab = "server"
S.friendBusy = false
B.pSwitch = {}
local selectPTab

function friendKey(v)
    return tonumber(v) or v
end

function addFriend(set, id, nm, disp)
    id = friendKey(id)
    if type(id) == "number" and id > 0 then
        set[id] = (type(nm) == "string" and nm ~= "" and nm) or "friend"
        if type(disp) == "string" and disp ~= "" then S.friendDisp[id] = disp end
        return true
    end
    return false
end

-- three independent sources, because any one of them can be blocked
print("[dnx] step 11 (line 5223)")
function srcPages(set)
    local got = false
    local pages = LP:GetFriendsAsync()
    local guard = 0
    while true do
        guard = guard + 1
        for _, f in ipairs(pages:GetCurrentPage()) do
            if addFriend(set, f.Id, f.Username, f.DisplayName) then got = true end
        end
        if pages.IsFinished or guard > 20 then break end
        pages:AdvanceToNextPageAsync()
    end
    return got
end

function srcWeb(set)
    local got = false
    local cursor = ""
    for _ = 1, 6 do
        local url = "https://friends.roblox.com/v1/users/" .. LP.UserId .. "/friends?limit=50&sortOrder=Desc"
        if cursor ~= "" then url = url .. "&cursor=" .. cursor end
        local data = B.HS:JSONDecode(game:HttpGet(url))
        for _, f in ipairs(data.data or {}) do
            if addFriend(set, f.id, f.name or f.username, f.displayName) then got = true end
        end
        cursor = data.nextCursor or ""
        if cursor == "" then break end
    end
    return got
end

function srcOnline(set)
    local got = false
    for _, f in ipairs(LP:GetFriendsOnline(200)) do
        if addFriend(set, f.VisitorId, f.UserName, f.DisplayName) then got = true end
    end
    return got
end

function loadFriends(cb)
    if S.friendBusy then return end
    S.friendBusy = true
    S.friends = S.friends or {}
    task.spawn(function()
        local set = S.friends
        local anyOk = false
        for _, fn in ipairs({ srcPages, srcWeb, srcOnline }) do
            local ok, got = pcall(fn, set)
            if ok and got then anyOk = true end
        end
        S.friendsTried = true
        S.friendsFailed = not anyOk and not next(set)
        S.friendsDone = true
        S.friendBusy = false
        if cb then cb() end
    end)
end

function friendIn(srv)
    if S.presence then
        local nm = S.presence[srv.id]
        if nm then return nm end
    end
    if S.presenceById then
        for uid, gid in pairs(S.presenceById) do
            if gid == srv.id then
                local nm2 = S.friends and S.friends[uid]
                if nm2 then return nm2 end
            end
        end
    end
    local toks = srv.playerTokens
    if not toks or #toks == 0 or not S.friends then return nil end
    local seen = {}
    for _, tk in ipairs(toks) do seen[tk] = true end
    local budget = os.clock() + 2
    local n = 0
    for id, nm in pairs(S.friends) do
        n = n + 1
        if n > 100 or os.clock() > budget then break end
        if seen[sha256hex(tostring(id) .. ":" .. tostring(srv.id))] then return nm end
    end
    return nil
end

-- where each friend is right now (presence api: gameId is the job id).
-- posts to roblox first and to the mirror second, keeps the first answer
-- with a userPresences list, and records whether it worked so the server
-- list can say "could not read where your friends are" out loud.
function loadPresence(cb)
    local ids = {}
    for id in pairs(S.friends or {}) do
        if type(id) == "number" then table.insert(ids, id) end
    end
    S.presence = S.presence or {}
    S.presenceById = S.presenceById or {}
    S.presenceOk = false
    local function finish()
        S.presenceReady = true
        if cb then cb() end
    end
    if #ids == 0 then return finish() end
    local fn = (syn and syn.request) or (http and http.request) or http_request or request
    if not fn then return finish() end
    local function ping(host, tok)
        local hdr = profHdr(false, { ["Content-Type"] = "application/json", ["Accept"] = "application/json" })
        if tok then hdr["X-CSRF-TOKEN"] = tok end
        return fn({ Url = host, Method = "POST", Body = B.HS:JSONEncode({ userIds = ids }), Headers = hdr })
    end
    local hosts = {
        "https://presence.roblox.com/v1/presence/users",
        "https://presence.roproxy.com/v1/presence/users",
    }
    for _, host in ipairs(hosts) do
        local ok, r = pcall(ping, host, nil)
        if ok and r then
            if type(r.Headers) == "table" then
                for k, v in pairs(r.Headers) do
                    if string.lower(k) == "x-csrf-token" then
                        local ok2, r2 = pcall(ping, host, v)
                        if ok2 then r = r2 end
                        break
                    end
                end
            end
            if type(r.Body) == "string" then
                local ok3, data = pcall(function() return B.HS:JSONDecode(r.Body) end)
                if ok3 and data and data.userPresences then
                    for _, pr in ipairs(data.userPresences) do
                        local gid = pr.gameId
                        local nm = S.friends[pr.userId]
                        if gid and gid ~= "" and nm then
                            S.presence[gid] = nm
                            if pr.userId then S.presenceById[pr.userId] = gid end
                        end
                    end
                    S.presenceOk = true
                    break
                end
            end
        end
        task.wait(0.2)
    end
    finish()
end

for _, def in ipairs({ { "server", "server" }, { "friends", "friends" } }) do
    btn = tabBtn(B.pBar, def[2])
    B.pSwitch[def[1]] = btn
    S.tints[btn] = function() paintTabs(B.pSwitch, S.pTab) end
    btn.MouseButton1Click:Connect(function()
        if selectPTab then selectPTab(def[1]) end
    end)
end
paintTabs(B.pSwitch, S.pTab)

U.pRejoin = Instance.new("TextButton")
U.pRejoin.Size = UDim2.new(0, 0, 1, 0)
U.pRejoin.AutomaticSize = Enum.AutomaticSize.X
U.pRejoin.BackgroundColor3 = CLR.card
U.pRejoin.BorderSizePixel = 0
U.pRejoin.AutoButtonColor = false
U.pRejoin.Font = Enum.Font.GothamBold
U.pRejoin.TextSize = 14
U.pRejoin.TextColor3 = Color3.fromRGB(240, 236, 248)
U.pRejoin.Text = "rejoin"
U.pRejoin.Parent = B.pBar
corner(U.pRejoin, 7)
pad(U.pRejoin, 12, 0, 12, 0)
table.insert(S.themedLines, stroke(U.pRejoin, CLR.line, 1))
U.pRejoin.MouseButton1Click:Connect(function() B.rejoin() end)

U.pRefresh = Instance.new("TextButton")
U.pRefresh.Size = UDim2.new(0, 0, 1, 0)
U.pRefresh.AutomaticSize = Enum.AutomaticSize.X
U.pRefresh.BackgroundColor3 = CLR.card
U.pRefresh.BorderSizePixel = 0
U.pRefresh.AutoButtonColor = false
U.pRefresh.Font = Enum.Font.GothamBold
U.pRefresh.TextSize = 14
U.pRefresh.TextColor3 = Color3.fromRGB(240, 236, 248)
U.pRefresh.Text = "refresh"
U.pRefresh.Parent = B.pBar
corner(U.pRefresh, 7)
pad(U.pRefresh, 12, 0, 12, 0)
table.insert(S.themedLines, stroke(U.pRefresh, CLR.line, 1))
U.pRefresh.MouseButton1Click:Connect(function() B.reloadFriends() end)

local profPanel, profName, profAvatar, profStats, profCounts
local profFitsScroll, profFitsHint, fillProfFits
local profFriendsScroll, profFriendsHint, profFriendMode, fillProfFriends
local profTarget

B.profGui = Instance.new("ScreenGui")
B.profGui.Name = "dragon0nxProfile"
B.profGui.ResetOnSpawn = false
B.profGui.IgnoreGuiInset = true
B.profGui.DisplayOrder = 1001
B.profGui.Parent = game.CoreGui

profPanel = Instance.new("Frame")
profPanel.Name = "Panel"
profPanel.Size = UDim2.fromOffset(356, 470)
profPanel.Position = UDim2.fromOffset(16, 64)
profPanel.BackgroundColor3 = CLR.bg
profPanel.BackgroundTransparency = 0
profPanel.BorderSizePixel = 0
profPanel.Visible = false
profPanel.ZIndex = 40
profPanel.ClipsDescendants = true
profPanel.Parent = B.profGui
corner(profPanel, 9)

B.profHex = Instance.new("Frame")
B.profHex.Name = "Hex"
B.profHex.Size = UDim2.new(1, 0, 1, 0)
B.profHex.BackgroundTransparency = 1
B.profHex.BorderSizePixel = 0
B.profHex.ClipsDescendants = true
B.profHex.ZIndex = 40
B.profHex.Parent = profPanel
corner(B.profHex, 9)
buildHexes(B.profHex, 366, 480, 24, S.hexProf)

B.profBar = Instance.new("Frame")
B.profBar.Name = "Bar"
B.profBar.Size = UDim2.new(1, 0, 0, 24)
B.profBar.BackgroundColor3 = CLR.panel
B.profBar.BackgroundTransparency = 0.05
B.profBar.BorderSizePixel = 0
B.profBar.ZIndex = 41
B.profBar.Parent = profPanel
corner(B.profBar, 9)

B.profBarLbl = Instance.new("TextLabel")
B.profBarLbl.Size = UDim2.new(1, -14, 1, 0)
B.profBarLbl.Position = UDim2.fromOffset(11, 0)
B.profBarLbl.BackgroundTransparency = 1
B.profBarLbl.Font = Enum.Font.GothamBold
B.profBarLbl.TextSize = 11
B.profBarLbl.TextXAlignment = Enum.TextXAlignment.Left
B.profBarLbl.TextColor3 = CLR.muted
B.profBarLbl.Text = "PROFILE  -  drag to move"
B.profBarLbl.ZIndex = 42
B.profBarLbl.Parent = B.profBar

profAvatar = Instance.new("ImageLabel")
profAvatar.Name = "Avatar"
profAvatar.Size = UDim2.fromOffset(82, 82)
profAvatar.Position = UDim2.fromOffset(15, 44)
profAvatar.BackgroundColor3 = CLR.panel
profAvatar.BorderSizePixel = 0
profAvatar.ZIndex = 42
profAvatar.Image = "rbxthumb://type=AvatarHeadShot&id=1&w=150&h=150"
profAvatar.Parent = profPanel
corner(profAvatar, 8)
stroke(profAvatar, CLR.line, 1)
addFade(profPanel, 18, 18, 0.9)
B.profBorder = Instance.new("Frame")
B.profBorder.Name = "Border"
B.profBorder.Size = UDim2.fromScale(1, 1)
B.profBorder.BackgroundTransparency = 1
B.profBorder.BorderSizePixel = 0
B.profBorder.Active = false
B.profBorder.ZIndex = 50
B.profBorder.Parent = profPanel
corner(B.profBorder, 9)
B.profStroke = stroke(B.profBorder, CLR.pink, 1)
B.profStroke.Thickness = 1
table.insert(S.themedLines, B.profStroke)

profName = Instance.new("TextLabel")
profName.Size = UDim2.new(1, -124, 0, 20)
profName.Position = UDim2.fromOffset(108, 44)
profName.BackgroundTransparency = 1
profName.Font = Enum.Font.GothamBold
profName.TextSize = 14
profName.TextXAlignment = Enum.TextXAlignment.Left
profName.TextColor3 = CLR.txt
profName.Text = "player"
profName.ZIndex = 42
profName.Parent = profPanel

profStats = Instance.new("TextLabel")
profStats.Size = UDim2.new(1, -124, 0, 18)
profStats.Position = UDim2.fromOffset(108, 66)
profStats.BackgroundTransparency = 1
profStats.Font = Enum.Font.Gotham
profStats.TextSize = 11
profStats.TextXAlignment = Enum.TextXAlignment.Left
profStats.TextColor3 = CLR.muted
profStats.Text = "loading..."
profStats.ZIndex = 42
profStats.Parent = profPanel

profCounts = Instance.new("TextLabel")
profCounts.Size = UDim2.new(1, -124, 0, 18)
profCounts.Position = UDim2.fromOffset(108, 86)
profCounts.BackgroundTransparency = 1
profCounts.Font = Enum.Font.Gotham
profCounts.TextSize = 11
profCounts.TextXAlignment = Enum.TextXAlignment.Left
profCounts.TextColor3 = CLR.muted
profCounts.Text = ""
profCounts.ZIndex = 42
profCounts.Parent = profPanel

profFriendMode = "friends"
B.profSw = {}
profFriendTabs = Instance.new("Frame")
profFriendTabs.Size = UDim2.fromOffset(326, 20)
profFriendTabs.Position = UDim2.fromOffset(15, 138)
profFriendTabs.BackgroundTransparency = 1
profFriendTabs.ZIndex = 42
profFriendTabs.Parent = profPanel
list(profFriendTabs, 6, true)

for _, def in ipairs({ { "friends", "friends" }, { "followers", "followers" }, { "following", "following" }, { "fits", "fits" } }) do
    b = tabBtn(profFriendTabs, def[2])
    b.ZIndex = 43
    b.TextSize = 12
    local p0 = b:FindFirstChildOfClass("UIPadding")
    if p0 then
        p0.PaddingLeft = UDim.new(0, 8)
        p0.PaddingRight = UDim.new(0, 8)
    end
    B.profSw[def[1]] = b
    b.MouseButton1Click:Connect(function()
        if profShowTab then profShowTab(def[1]) end
    end)
end
paintTabs(B.profSw, profFriendMode)

profFriendsHint = Instance.new("TextLabel")
profFriendsHint.Size = UDim2.new(1, -30, 0, 26)
profFriendsHint.Position = UDim2.fromOffset(15, 162)
profFriendsHint.BackgroundTransparency = 1
profFriendsHint.Font = Enum.Font.Gotham
profFriendsHint.TextSize = 11
profFriendsHint.TextWrapped = true
profFriendsHint.TextXAlignment = Enum.TextXAlignment.Left
profFriendsHint.TextColor3 = CLR.muted
profFriendsHint.Text = "loading..."
profFriendsHint.Visible = false
profFriendsHint.ZIndex = 42
profFriendsHint.Parent = profPanel

profFriendsScroll = Instance.new("ScrollingFrame")
profFriendsScroll.Name = "ProfList"
profFriendsScroll.Size = UDim2.new(1, -30, 0, 186)
profFriendsScroll.Position = UDim2.fromOffset(15, 190)
profFriendsScroll.BackgroundTransparency = 1
profFriendsScroll.BorderSizePixel = 0
profFriendsScroll.ScrollBarThickness = 3
profFriendsScroll.ScrollBarImageColor3 = CLR.line
profFriendsScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
profFriendsScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
profFriendsScroll.ClipsDescendants = true
profFriendsScroll.ZIndex = 42
profFriendsScroll.Parent = profPanel
pad(profFriendsScroll, 0, 0, 6, 0)
list(profFriendsScroll, 6)

-- the SAVED FITS strip the loader writes into (it was referenced but
-- never built, so every fits call was writing to nil)
B.profFitsHead = Instance.new("TextLabel")
B.profFitsHead.Size = UDim2.new(1, -30, 0, 16)
B.profFitsHead.Position = UDim2.fromOffset(15, 162)
B.profFitsHead.Visible = false
B.profFitsHead.BackgroundTransparency = 1
B.profFitsHead.Font = Enum.Font.GothamBold
B.profFitsHead.TextSize = 11
B.profFitsHead.TextXAlignment = Enum.TextXAlignment.Left
B.profFitsHead.TextColor3 = CLR.pink
B.profFitsHead.Text = "SAVED FITS"
B.profFitsHead.ZIndex = 42
B.profFitsHead.Parent = profPanel
table.insert(S.themed, B.profFitsHead)
S.tints[B.profFitsHead] = function()
    if B.profFitsHead.Parent then B.profFitsHead.TextColor3 = CLR.pink end
end

profFitsHint = Instance.new("TextLabel")
profFitsHint.Size = UDim2.new(1, -30, 0, 14)
profFitsHint.Position = UDim2.fromOffset(15, 180)
profFitsHint.Visible = false
profFitsHint.BackgroundTransparency = 1
profFitsHint.Font = Enum.Font.Gotham
profFitsHint.TextSize = 10
profFitsHint.TextXAlignment = Enum.TextXAlignment.Left
profFitsHint.TextTruncate = Enum.TextTruncate.AtEnd
profFitsHint.TextColor3 = CLR.muted
profFitsHint.Text = ""
profFitsHint.ZIndex = 42
profFitsHint.Parent = profPanel

-- every step of a wear is written here, so the button can never look dead
B.fitsStatus = Instance.new("TextLabel")
B.fitsStatus.Name = "FitsStatus"
B.fitsStatus.Size = UDim2.new(1, -30, 0, 12)
B.fitsStatus.Position = UDim2.fromOffset(15, 194)
B.fitsStatus.Visible = false
B.fitsStatus.BackgroundTransparency = 1
B.fitsStatus.Font = Enum.Font.GothamBold
B.fitsStatus.TextSize = 10
B.fitsStatus.TextXAlignment = Enum.TextXAlignment.Left
B.fitsStatus.TextTruncate = Enum.TextTruncate.AtEnd
B.fitsStatus.TextColor3 = CLR.pink
B.fitsStatus.Text = ""
B.fitsStatus.ZIndex = 42
B.fitsStatus.Parent = profPanel
table.insert(S.themed, B.fitsStatus)
S.tints[B.fitsStatus] = function()
    if B.fitsStatus.Parent then B.fitsStatus.TextColor3 = CLR.pink end
end

function fitsNote(msg)
    local st = B.fitsStatus
    if st and st.Parent then
        pcall(function() st.Text = tostring(msg or "") end)
    end
end

profFitsScroll = Instance.new("ScrollingFrame")
profFitsScroll.Name = "ProfFits"
profFitsScroll.Size = UDim2.new(1, -30, 0, 172)
profFitsScroll.Position = UDim2.fromOffset(15, 208)
profFitsScroll.Visible = false
profFitsScroll.BackgroundTransparency = 1
profFitsScroll.BorderSizePixel = 0
profFitsScroll.ScrollBarThickness = 3
profFitsScroll.ScrollBarImageColor3 = CLR.line
profFitsScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
profFitsScroll.ClipsDescendants = true
profFitsScroll.ZIndex = 42
profFitsScroll.Parent = profPanel
pad(profFitsScroll, 0, 0, 6, 0)
list(profFitsScroll, 6)

B.profMyFit = Instance.new("TextButton")
B.profMyFit.Name = "MyFit"
B.profMyFit.Size = UDim2.fromOffset(58, 16)
B.profMyFit.Position = UDim2.fromOffset(283, 161)
B.profMyFit.BackgroundColor3 = CLR.panel
B.profMyFit.BorderSizePixel = 0
B.profMyFit.AutoButtonColor = false
B.profMyFit.Font = Enum.Font.GothamBold
B.profMyFit.TextSize = 10
B.profMyFit.TextColor3 = CLR.txt
B.profMyFit.Text = "my fit"
B.profMyFit.Visible = false
B.profMyFit.ZIndex = 43
B.profMyFit.Parent = profPanel
corner(B.profMyFit, 6)
stroke(B.profMyFit, CLR.line, 1)
B.profMyFit.MouseButton1Click:Connect(function()
    if myFitWear then myFitWear() end
end)

function profButton(text, x, wide, click, row)
    local b = Instance.new("TextButton")
    b.Size = UDim2.fromOffset(wide, 30)
    b.Position = UDim2.new(0, x, 1, row or -47)
    b.BackgroundColor3 = CLR.panel
    b.BackgroundTransparency = 0.1
    b.BorderSizePixel = 0
    b.AutoButtonColor = false
    b.Font = Enum.Font.GothamBold
    b.TextSize = 11
    b.TextColor3 = CLR.txt
    b.Text = text
    b.ZIndex = 42
    b.Parent = profPanel
    corner(b, 7)
    stroke(b, CLR.line, 1)
    b.MouseButton1Click:Connect(click)
    return b
end

-- a profile can outlive the object it was opened for (a respawn, a tab
-- switch, a list that rebuilt itself), so every button looks the person up
-- again instead of returning with nothing to say
local function profWho()
    local t = profTarget
    if type(t) == "table" then
        local live = asPlayerRef(t)
        if live then return live end
        return t
    end
    if t and t.Parent then return t end
    if B.profUid then
        local plr = Players:GetPlayerByUserId(B.profUid)
        if plr then return plr end
    end
    return nil
end

local function profBody(t)
    local c = t and t.Character
    local root = c and c:FindFirstChild("HumanoidRootPart")
    local hum = c and c:FindFirstChildOfClass("Humanoid")
    if root and hum and hum.Health > 0 then return root, hum, c end
    return nil
end

local function profWhy(t)
    if not t then return "open a profile first" end
    if not Players:GetPlayerByUserId(t.UserId) then
        return (t.Name or "they") .. " is not in this server"
    end
    return (t.Name or "they") .. " has no body right now"
end

local function mvFind(t)
    if not t then return nil end
    if B.mv[t] then return t end
    for k in pairs(B.mv) do
        if k.UserId == t.UserId then return k end
    end
    return nil
end

B.profTp = profButton("teleport", 15, 74, function()
    local t = profWho()
    local root = profBody(t)
    if not root then say(profWhy(t), false) return end
    if not teleportTo(root.CFrame) then say("could not teleport - try again", false) end
end, -82)

B.profSpy = profButton("spy", 95, 56, function()
    local t = profWho()
    local sp = t and asPlayerRef(t)
    if not sp then say(profWhy(t), false) return end
    if not profBody(sp) then say(profWhy(sp), false) return end
    if B.spyTarget and (B.spyTarget == profTarget or B.spyTarget == t or B.spyTarget == sp) then
        stopSpy()
        B.profSpy.Text = "spy"
    else
        startSpy(sp)
        B.profSpy.Text = "stop spy"
    end
end, -82)

B.profShadow = profButton("shadow", 15, 66, function()
    local t = profWho()
    local sp = t and asPlayerRef(t)
    if not sp then say(profWhy(t), false) return end
    if not profBody(sp) then say(profWhy(sp), false) return end
    local live = B.shadowConn ~= nil and B.shadowConn.Connected
    if live and (B.shadowTarget == sp or B.shadowTarget == t) then
        stopShadow()
    else
        startShadow(sp)
    end
end, -47)

local function mvProfClick(kind)
    return function()
        local t = profWho()
        local sp = t and asPlayerRef(t)
        if not sp then say(profWhy(t), false) return end
        if not profBody(sp) then say(profWhy(sp), false) return end
        local key = mvFind(sp) or mvFind(t)
        local st = key and B.mv[key]
        local live = st ~= nil and st.kind == kind and B.mvConn ~= nil and B.mvConn.Connected
        if live then mvDrop(key) else mvStart(sp, kind) end
    end
end

B.profMv.orbit = profButton("orbit", 86, 56, mvProfClick("orbit"), -47)
B.profMv.sit = profButton("sit", 147, 56, mvProfClick("sit"), -47)
B.profMv.scare = profButton("scare", 208, 56, mvProfClick("scare"), -47)
B.profMv.pack = profButton("pack", 269, 56, mvProfClick("pack"), -47)

B.profEsp = profButton("esp", 219, 56, function()
    local t = profWho()
    local sp = t and asPlayerRef(t)
    if not sp then say(profWhy(t), false) return end
    if not profBody(sp) then say(profWhy(sp), false) return end
    if B.espSolo[sp] or (t ~= nil and B.espSolo[t]) then
        soloESP(sp, false)
        if t ~= nil and t ~= sp then pcall(function() soloESP(t, false) end) end
        B.profEsp.Text = "esp"
    else
        soloESP(sp, true)
        B.profEsp.Text = "stop"
    end
end, -82)

profButton("close", 157, 56, function()
    profPanel.Visible = false
end, -82)

B.profDrag = false
local profFrom

B.profGrab = Instance.new("TextButton")
B.profGrab.Name = "Grab"
B.profGrab.Size = UDim2.new(1, 0, 1, 0)
B.profGrab.BackgroundTransparency = 1
B.profGrab.Text = ""
B.profGrab.AutoButtonColor = false
B.profGrab.ZIndex = 46
B.profGrab.Parent = B.profBar
B.profGrab.MouseButton1Down:Connect(function()
    B.profDrag = true
    profFrom = UIS:GetMouseLocation()
end)
B.profGrab.MouseButton1Up:Connect(function() B.profDrag = false end)

B.profBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        B.profDrag = true
        profFrom = UIS:GetMouseLocation()
    end
end)

UIS.InputChanged:Connect(function(input)
    if B.profDrag and input.UserInputType == Enum.UserInputType.MouseMovement then
        local now = UIS:GetMouseLocation()
        local d = now - profFrom
        local pos = profPanel.Position
        local vp = Camera.ViewportSize
        local nx = math.clamp(pos.X.Offset + d.X, -150, vp.X - 150)
        local ny = math.clamp(pos.Y.Offset + d.Y, -10, vp.Y - 60)
        profPanel.Position = UDim2.fromOffset(nx, ny)
        S.profPos = Vector2.new(nx, ny)
        profFrom = now
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 and B.profDrag then
        B.profDrag = false
        S.saveSettings()
    end
end)

-- profile list helpers ---------------------------------------------
-- One GET through the executor's own request function when it has one
-- (Potassium's request reports the status code and can send the login
-- cookie), falling back to game:HttpGet. Returns the decoded body and
-- the HTTP status, or nil when nothing answered.
-- names come back blank without a login cookie, and the site's own
-- list-json routes only answer a signed-in browser - so the login cookie
-- from the executor folder is attached when it can be read.
local profCk
function profHeaders()
    if profCk == nil then
        profCk = false
        local ok, raw = pcall(function() return readfile(".ROBLOSECURITY") end)
        if ok and type(raw) == "string" and #raw > 20 then
            profCk = (string.gsub(raw, "%s+$", ""))
        end
    end
    if profCk then return { ["Cookie"] = ".ROBLOSECURITY=" .. profCk } end
    return nil
end

-- Every roblox web call now goes out looking like a normal browser. Without
-- a browser User-Agent the game's own tag ("Roblox/WinInet") is refused with
-- a 403 (forbidden) by the server list. auth adds the login cookie when one
-- could be read; extra merges any per-call headers on top.
profUA = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36"
function profHdr(auth, extra)
    local h = {
        ["User-Agent"] = profUA,
        ["Accept"] = "application/json, text/plain, */*",
        ["Accept-Language"] = "en-US,en;q=0.9",
        ["Referer"] = "https://www.roblox.com/",
    }
    if auth then
        local c = profHeaders()
        if c then
            for k, v in pairs(c) do h[k] = v end
        end
    end
    if type(extra) == "table" then
        for k, v in pairs(extra) do h[k] = v end
    end
    return h
end

function profGet(url, auth)
    local fn = (syn and syn.request) or (http and http.request) or http_request or request
    local hdr = profHdr(auth)
    if fn then
        local ok, r = pcall(fn, { Url = url, Method = "GET", Headers = hdr })
        if ok and type(r) == "table" and type(r.Body) == "string" then
            local ok2, body = pcall(function() return B.HS:JSONDecode(r.Body) end)
            if ok2 then return body, r.StatusCode end
            return nil, r.StatusCode
        end
    end
    local ok, body = pcall(function() return B.HS:JSONDecode(game:HttpGet(url)) end)
    if ok then return body, 200 end
    return nil, nil
end

-- A request that can never hang the caller: the fetch runs on its own
-- thread and the caller stops waiting after `secs`, so a dead endpoint
-- ends the line instead of spinning it forever.
function profWaitGet(url, auth, secs)
    local done, body, code = false, nil, nil
    task.spawn(function()
        local b, c = profGet(url, auth)
        body, code, done = b, c, true
    end)
    local t0 = os.clock()
    while not done and (os.clock() - t0) < (secs or 4) do task.wait(0.05) end
    return body, code, done
end

profInfoCache = {}
function profInfo(uid)
    local hit = profInfoCache[tostring(uid)]
    if hit then return hit end
    local routes = {
        { "https://users.roblox.com/v1/users/" .. uid, true },
        { "https://users.roproxy.com/v1/users/" .. uid, false },
    }
    for _ = 1, 2 do
        for _, r in ipairs(routes) do
            local body, code = profWaitGet(r[1], r[2], 4)
            if type(body) == "table" and body.name then
                profInfoCache[tostring(uid)] = body
                return body
            end
            if code == 429 then task.wait(1) end
        end
    end
    return nil
end

-- One cached count request per user+list, shared by the counts line and
-- the list loader so opening a profile doesn't fire duplicates into the
-- friends host's 20-per-minute limit.
profCntCache = {}
function profCount(uid, path)
    local key = tostring(uid) .. ":" .. path
    local hit = profCntCache[key]
    if hit and (os.time() - hit.t) < 120 then return hit.n end
    local body = profGet("https://friends.roblox.com/v1/users/" .. uid .. "/" .. path .. "/count")
    if type(body) == "table" and type(body.count) == "number" then
        profCntCache[key] = { n = body.count, t = os.time() }
        return body.count
    end
    return nil
end

-- The friends list comes back with ids only for a game client (names are
-- blank without a login cookie), so names are resolved in one batch call.
function profNames(ids)
    local out = {}
    if #ids == 0 then return out end
    local fn = (syn and syn.request) or (http and http.request) or http_request or request
    if fn then
        for i = 1, #ids, 50 do
            local chunk = {}
            local last = math.min(i + 49, #ids)
            for j = i, last do table.insert(chunk, ids[j]) end
            local function ask(tok)
                local hdr = profHdr(false, { ["Content-Type"] = "application/json" })
                if tok then hdr["X-CSRF-TOKEN"] = tok end
                return fn({ Url = "https://users.roblox.com/v1/users", Method = "POST",
                    Body = B.HS:JSONEncode({ userIds = chunk }), Headers = hdr })
            end
            local ok, r = pcall(ask, nil)
            if ok and r and type(r) == "table" and type(r.Headers) == "table" and r.StatusCode ~= 200 then
                for k, v in pairs(r.Headers) do
                    if string.lower(k) == "x-csrf-token" then
                        local ok2, r2 = pcall(ask, v)
                        if ok2 and r2 then r = r2 end
                        break
                    end
                end
            end
            if ok and r and type(r.Body) == "string" then
                local ok2, arr = pcall(function() return B.HS:JSONDecode(r.Body) end)
                if ok2 and type(arr) == "table" then
                    for _, u in ipairs(arr) do
                        if u.id and u.name then out[u.id] = { name = u.name, disp = u.displayName } end
                    end
                end
            end
            if last < #ids then task.wait(0.2) end
        end
    end
    local triedPer = 0
    for _, id in ipairs(ids) do
        if not out[id] and triedPer < 16 then
            triedPer = triedPer + 1
            local ok, info = pcall(function()
                return B.HS:JSONDecode(game:HttpGet("https://users.roblox.com/v1/users/" .. id))
            end)
            if ok and type(info) == "table" and info.name then
                out[id] = { name = info.name, disp = info.displayName }
            end
        end
    end
    return out
end

openProfile = function(p)
    if type(p) == "table" then
        p = { UserId = p.UserId, Name = p.Name, DisplayName = p.DisplayName }
    end
    profTarget = p
    B.profUid = p.UserId
    if S.profPos then profPanel.Position = UDim2.fromOffset(S.profPos.X, S.profPos.Y) end
    profPanel.Visible = true
    profName.Text = p.DisplayName .. "  (@" .. p.Name .. ")"
    profStats.Text = "loading..."
    profCounts.Text = ""
    profFriendsHint.Visible = false
    if profFitsHint then
        profFitsHint.Text = ""
        if B.profFitsHead then B.profFitsHead.Text = "SAVED FITS" end
        if B.fitsStatus then B.fitsStatus.Text = "" end
    end
    profFriendMode = "friends"
    if profShowTab then profShowTab("friends", true) else paintTabs(B.profSw, profFriendMode) end
    if fillProfFriends then fillProfFriends(p, profFriendMode) end
    profAvatar.Image = "rbxthumb://type=AvatarHeadShot&id=" .. p.UserId .. "&w=150&h=150"
     B.profSpy.Text = (B.spyTarget == p or B.spyTarget == asPlayerRef(p)) and "stop spy" or "spy"
    B.profEsp.Text = B.espSolo[p] and "stop" or "esp"
    B.profWho = asPlayerRef(p) or p
    mvPaint()
    shadowPaint()

    task.spawn(function()
        if B.profStatsRetry then B.profStatsRetry:Destroy() B.profStatsRetry = nil end
        local info = profInfo(p.UserId)
        if profTarget ~= p then return end
        if info and info.name then
            profName.Text = (info.displayName or info.name) .. "  (@" .. info.name .. ")"
        end
        if info and info.created then
            local y, m, d = string.match(info.created, "(%d+)-(%d+)-(%d+)")
            local joined = y and os.time({ year = tonumber(y), month = tonumber(m), day = tonumber(d), hour = 12 })
            local days = joined and math.max(0, math.floor((os.time() - joined) / 86400)) or 0
            profStats.Text = "joined " .. y .. "-" .. m .. "-" .. d .. "  -  " .. days .. " days on roblox"
        else
            profStats.Text = "roblox did not answer"
            local rb = Instance.new("TextButton")
            rb.Size = UDim2.fromOffset(46, 16)
            rb.Position = UDim2.fromOffset(108, 104)
            rb.BackgroundColor3 = CLR.panel
            rb.BorderSizePixel = 0
            rb.AutoButtonColor = false
            rb.Font = Enum.Font.GothamBold
            rb.TextSize = 10
            rb.TextColor3 = CLR.txt
            rb.Text = "retry"
            rb.ZIndex = 44
            rb.Parent = profPanel
            corner(rb, 5)
            stroke(rb, CLR.line, 1)
            rb.MouseButton1Click:Connect(function()
                profInfoCache[tostring(p.UserId)] = nil
                if profTarget == p then openProfile(p) end
            end)
            B.profStatsRetry = rb
        end

        task.wait(0.5)
        local function cnt(name)
            local n = profCount(p.UserId, name)
            if type(n) == "number" then return tostring(n) end
            return "-"
        end
        if profTarget ~= p then return end
        profCounts.Text = cnt("friends") .. " friends    "
            .. cnt("followers") .. " followers    "
            .. cnt("followings") .. " following"
    end)
end

function profFriendRow(id, name, disp)
    local row = Instance.new("Frame")
    row.Name = "FRow"
    row.Size = UDim2.new(1, -6, 0, 38)
    row.BackgroundColor3 = CLR.card
    row.BackgroundTransparency = 0.15
    row.BorderSizePixel = 0
    row.Parent = profFriendsScroll
    corner(row, 8)
    stroke(row, CLR.line, 1)

    local img = Instance.new("ImageLabel")
    img.Name = "Shot"
    img.Size = UDim2.fromOffset(30, 30)
    img.Position = UDim2.fromOffset(4, 4)
    img.BackgroundColor3 = CLR.panel
    img.BorderSizePixel = 0
    img.Image = "rbxthumb://type=Avatar&id=" .. id .. "&w=150&h=150"
    img.ZIndex = 42
    img.Parent = row
    corner(img, 6)

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -92, 1, 0)
    lbl.Position = UDim2.fromOffset(42, 0)
    lbl.BackgroundTransparency = 1
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 13
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.TextTruncate = Enum.TextTruncate.AtEnd
    lbl.TextColor3 = CLR.txt
    if name and name ~= "" and name ~= tostring(id) then
        lbl.Text = (disp or name) .. "  (@" .. name .. ")"
    else
        lbl.Text = "user " .. id
    end
    lbl.ZIndex = 42
    lbl.Parent = row

    local view = Instance.new("TextButton")
    view.Size = UDim2.fromOffset(50, 24)
    view.Position = UDim2.new(1, -56, 0, 7)
    view.BackgroundColor3 = CLR.panel
    view.BorderSizePixel = 0
    view.AutoButtonColor = false
    view.Font = Enum.Font.GothamBold
    view.TextSize = 13
    view.TextColor3 = Color3.fromRGB(255, 255, 255)
    view.Text = "view"
    view.ZIndex = 43
    view.Parent = row
    corner(view, 6)
    view.MouseButton1Click:Connect(function()
        openProfile({ UserId = id, Name = name or tostring(id), DisplayName = disp or name })
    end)
end

fillProfFriends = function(p, mode)
    if not p or not p.UserId then return end
    local mine = p
    local path = (mode == "following") and "followings"
        or ((mode == "followers") and "followers" or "friends")

    local function clearRows()
        for _, c in ipairs(profFriendsScroll:GetChildren()) do
            if c:IsA("Frame") then c:Destroy() end
        end
    end

    clearRows()
    profFriendsScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
    profFriendsHint.Text = "loading..."
    profFriendsHint.Visible = true

    task.spawn(function()
        local uid = mine.UserId
        local ids, names, seen = {}, {}, {}
        local answered = false

        local function alive()
            return profTarget == mine and profFriendMode == mode
        end

        local function take(body)
            if type(body) ~= "table" then return false end
            local arr = body.Data or body.data or body.PageItems or body.friends or body.Users
            if type(arr) ~= "table" then
                if body.errors then return false end
                if #body > 0 then arr = body else return false end
            end
            for _, f in ipairs(arr) do
                if type(f) == "table" then
                    local id = f.id or f.Id or f.userId
                    if type(id) == "number" and id > 0 and not seen[id] then
                        seen[id] = true
                        table.insert(ids, id)
                        local un = f.name or f.Username
                        if type(un) == "string" and #un > 0 then
                            names[id] = { name = un, disp = f.displayName or f.DisplayName }
                        end
                    end
                end
            end
            return true
        end

        -- 1. the engine's own friend pager: no throttle, names included
        if path == "friends" then
            pcall(function()
                local pages = Players:GetFriendsAsync(uid)
                local guard = 0
                while true do
                    guard = guard + 1
                    for _, f in ipairs(pages:GetCurrentPage()) do
                        local id = f.Id
                        if type(id) == "number" and id > 0 and not seen[id] then
                            seen[id] = true
                            table.insert(ids, id)
                            names[id] = { name = f.Username, disp = f.DisplayName }
                        end
                    end
                    if pages.IsFinished or guard > 4 or #ids >= 100 then break end
                    pages:AdvanceToNextPageAsync()
                end
                if #ids > 0 then answered = true end
            end)
        end

        -- 2. the web routes, signed in and signed out, twice over
        if #ids == 0 then
            local site = "https://www.roblox.com/users/" .. path .. "/list-json?userId="
                .. uid .. "&pageSize=100&currentPage=1"
            local api = "https://friends.roblox.com/v1/users/" .. uid .. "/" .. path
            local routes = {
                { site, true },
                { api, true },
                { api, false },
                { "https://friends.roproxy.com/v1/users/" .. uid .. "/" .. path, false },
            }
            for round = 1, 2 do
                if not alive() then return end
                if #ids >= 100 then break end
                for _, r in ipairs(routes) do
                    if not alive() then return end
                    if #ids >= 100 then break end
                    local body, code = profGet(r[1], r[2])
                    if body and take(body) then answered = true end
                    if #ids == 0 then
                        if code == 429 then task.wait(1.1) else task.wait(0.3) end
                    end
                end
                if #ids > 0 or answered then break end
                if round < 2 then task.wait(0.8) end
            end
        end

        if not alive() then return end
        clearRows()
        if #ids == 0 then
            if answered then
                profFriendsHint.Text = "no one on their " .. path .. " list"
            else
                local total = profCount(uid, path)
                if type(total) == "number" and total > 0 then
                    profFriendsHint.Text = "could not read their " .. path
                        .. " (" .. total .. " on the count) - tap the tab to retry"
                else
                    profFriendsHint.Text = "roblox did not answer - tap the tab to retry"
                end
            end
            profFriendsHint.Visible = true
            profFriendsScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
            return
        end
        local missing = false
        for _, id in ipairs(ids) do
            if not names[id] then missing = true break end
        end
        if missing then
            profFriendsHint.Text = "loading names..."
            profFriendsHint.Visible = true
            local got = profNames(ids)
            for id, n in pairs(got) do
                if not names[id] then names[id] = n end
            end
        end
        if not alive() then return end
        profFriendsHint.Visible = false
        for _, id in ipairs(ids) do
            if not alive() then return end
            local n = names[id]
            if n then
                profFriendRow(id, n.name, n.disp)
            else
                profFriendRow(id, tostring(id), nil)
            end
        end
        profFriendsScroll.CanvasSize = UDim2.new(0, 0, 0, #ids * 44)
    end)
end

-- Roblox's outfit routes differ by caller, so several are tried before the
-- strip gives up; a hidden profile answers with an empty list, not an error.
B.fitsCache = {}

function fitsGet(uid)
    if B.fitsCache[uid] then return B.fitsCache[uid] end
    local routes = {
        "https://www.roblox.com/users/" .. uid .. "/outfits?page=1&itemsPerPage=50",
        "https://avatar.roblox.com/v1/users/" .. uid .. "/outfits?page=1&itemsPerPage=50",
        "https://avatar.roproxy.com/v1/users/" .. uid .. "/outfits?page=1&itemsPerPage=50",
        "https://www.roproxy.com/users/" .. uid .. "/outfits?page=1&itemsPerPage=50",
    }
    local out, answered = nil, false
    for round = 1, 2 do
        for _, url in ipairs(routes) do
            local body, code = profGet(url, true)
            if type(body) == "table" then
                local arr = body.data or body.Data or body.outfits
                if type(arr) == "table" then out = arr answered = true break end
                if code == 200 then answered = true end
            end
            if code == 429 then task.wait(1.1) else task.wait(0.25) end
        end
        if out or answered then break end
        if round < 2 then task.wait(0.8) end
    end
    B.fitsCache[uid] = { list = out, answered = answered }
    return B.fitsCache[uid]
end

function fitsPreview(url, title)
    local box = Instance.new("Frame")
    box.Size = UDim2.fromOffset(210, 220)
    box.Position = UDim2.new(0.5, -105, 0.5, -110)
    box.BackgroundColor3 = CLR.bg
    box.BorderSizePixel = 0
    box.ZIndex = 60
    box.Parent = profPanel
    corner(box, 9)
    stroke(box, CLR.pink, 1)

    local img = Instance.new("ImageLabel")
    img.Size = UDim2.new(1, -16, 1, -58)
    img.Position = UDim2.fromOffset(8, 8)
    img.BackgroundColor3 = CLR.panel
    img.BorderSizePixel = 0
    img.ScaleType = Enum.ScaleType.Fit
    img.Image = url
    img.ZIndex = 61
    img.Parent = box
    corner(img, 7)

    local t = Instance.new("TextLabel")
    t.Size = UDim2.new(1, -16, 0, 16)
    t.Position = UDim2.new(0, 8, 1, -42)
    t.BackgroundTransparency = 1
    t.Font = Enum.Font.GothamBold
    t.TextSize = 11
    t.TextXAlignment = Enum.TextXAlignment.Left
    t.TextTruncate = Enum.TextTruncate.AtEnd
    t.TextColor3 = CLR.txt
    t.Text = title or "outfit"
    t.ZIndex = 61
    t.Parent = box

    local close = Instance.new("TextButton")
    close.Size = UDim2.fromOffset(52, 20)
    close.Position = UDim2.new(1, -60, 1, -22)
    close.BackgroundColor3 = CLR.card
    close.BorderSizePixel = 0
    close.AutoButtonColor = false
    close.Font = Enum.Font.GothamBold
    close.TextSize = 10
    close.TextColor3 = CLR.txt
    close.Text = "close"
    close.ZIndex = 61
    close.Parent = box
    corner(close, 6)
    close.MouseButton1Click:Connect(function() box:Destroy() end)
end

-- press the confirm button on Roblox's own Save Avatar box for the player.
-- The box is CoreGui's prompt frame: Prompt > AlertContents > Footer >
-- Buttons > "2" is the one that saves. If Roblox ever renames any of it,
-- this quietly gives up and the 90 second manual wait still applies.
local function autoClickSave(isDone)
    local CG, VIM, GS = nil, nil, nil
    pcall(function() CG = game:GetService("CoreGui") end)
    pcall(function() VIM = game:GetService("VirtualInputManager") end)
    pcall(function() GS = game:GetService("GuiService") end)
    if not (CG and VIM) then return end

    local function confirmBtn()
        local pf = CG:FindFirstChild("PromptFrame", true)
        if not pf then return nil end
        local prompt = pf:FindFirstChild("Prompt")
        if not prompt then return nil end
        local ac = prompt:FindFirstChild("AlertContents")
        local footer = ac and ac:FindFirstChild("Footer")
        local btns = footer and footer:FindFirstChild("Buttons")
        local cand
        if btns then
            cand = btns:FindFirstChild("2")
            if not (cand and cand:IsA("GuiButton")) then cand = nil end
        end
        if not cand then
            for _, b in ipairs(prompt:GetDescendants()) do
                if b:IsA("GuiButton") and b.Visible then
                    local t = ""
                    pcall(function() t = string.lower(tostring(b.Text)) end)
                    if t == "save" or t == "save avatar" or t == "ok" or t == "confirm" or t == "yes" then
                        cand = b
                        break
                    end
                end
            end
        end
        if cand and cand.Visible and cand.AbsoluteSize.X > 4 and cand.AbsoluteSize.Y > 4 then
            return cand
        end
        return nil
    end

    local until_ = os.clock() + 8
    while os.clock() < until_ do
        if isDone and isDone() then return end
        local b = confirmBtn()
        if b then
            local ok = pcall(function()
                local p = b.AbsolutePosition + b.AbsoluteSize / 2
                if GS then
                    local ins = GS:GetGuiInset()
                    if typeof(ins) == "Vector2" then p = p + ins end
                end
                VIM:SendMouseButtonEvent(p.X, p.Y, 0, true, b, 1)
                task.wait(0.06)
                VIM:SendMouseButtonEvent(p.X, p.Y, 0, false, b, 1)
            end)
            task.wait(ok and 0.45 or 0.25)
        else
            task.wait(0.2)
        end
    end
end

function promptSaveDesc(desc, rig, settle)
    local AES = nil
    pcall(function() AES = game:GetService("AvatarEditorService") end)
    if not (AES and AES.PromptSaveAvatar) then return "nobox" end

    -- the answer comes back on its own event, and the enum is the first arg;
    -- some builds hand the description first, so check both positions
    local answered, got = false, nil
    local conn
    local hook = function(a, b)
        if answered then return end
        local res = a
        if typeof(res) ~= "EnumItem" then res = b end
        if typeof(res) ~= "EnumItem" then return end
        answered = true
        got = res
    end
    pcall(function() conn = AES.PromptSaveAvatarCompleted:Connect(hook) end)

    local code = "timeout"
    local tries = 0
    while tries < 2 do
        tries = tries + 1
        answered, got = false, nil
        fitsNote(tries == 1 and "opened the save box - pressing save" or "trying the save box again")
        local fired = pcall(function() AES:PromptSaveAvatar(desc, rig) end)
        if not fired then
            code = "nobox"
            break
        end
        -- press the box's own save button for the player; if it misses, the
        -- box stays open and they can press it themselves
        task.spawn(function() pcall(autoClickSave, function() return answered end) end)
        local waited = 0
        while not answered and waited < 90 do
            task.wait(0.25)
            waited = waited + 0.25
            B.fitsBeat = os.clock()
        end
        if not answered then
            code = "timeout"
            break
        end
        if got == Enum.AvatarPromptResult.Success then
            code = "saved"
            break
        elseif got == Enum.AvatarPromptResult.Failed then
            code = "failed"
            if tries >= 2 then break end
            task.wait(0.6)
        else
            code = "closed"
            break
        end
    end
    if conn then pcall(function() conn:Disconnect() end) end
    if code == "saved" and (settle or 0) > 0 then task.wait(settle) end
    return code
end

-- a saved fit only shows to everyone after the respawn, so put the body down
-- and let the game rebuild it from the account's new avatar. Returns true
-- only when a new body actually arrived.
function resetForSavedFit()
    pcall(function() if B.freeCam then freeCamOff(true) end end)
    pcall(function() setInvisible(false) end)
    pcall(function() setFly(false) end)
    task.wait(0.8)
    local before = LP.Character
    pcall(function() LP:LoadCharacter() end)
    local rebuilt = false
    for _ = 1, 40 do
        task.wait(0.1)
        if LP.Character and LP.Character ~= before then rebuilt = true break end
    end
    if not rebuilt then
        -- LoadCharacter did nothing here: let the game rebuild the character
        local c2 = LP.Character
        local h2 = c2 and c2:FindFirstChildOfClass("Humanoid")
        if h2 then
            pcall(function() h2.Health = 0 end)
            pcall(function() c2:BreakJoints() end)
        end
        for _ = 1, 120 do
            task.wait(0.1)
            if LP.Character and LP.Character ~= before and LP.Character ~= c2 then rebuilt = true break end
        end
    end
    return rebuilt
end

-- asset type name -> HumanoidDescription property, for the fallback that
-- builds the outfit from Roblox's own outfit page
FIT_PROP = {
    ["Head"] = "Head", ["Torso"] = "Torso", ["Left Arm"] = "LeftArm", ["Right Arm"] = "RightArm",
    ["Left Leg"] = "LeftLeg", ["Right Leg"] = "RightLeg", ["Face"] = "Face",
    ["T-Shirt"] = "GraphictShirt", ["Shirt"] = "Shirt", ["Pants"] = "Pants",
    ["Hair"] = "HairAccessory", ["Hat"] = "HatAccessory", ["Face Accessory"] = "FaceAccessory",
    ["Neck Accessory"] = "NeckAccessory", ["Shoulder Accessory"] = "ShoulderAccessory",
    ["Front Accessory"] = "FrontAccessory", ["Back Accessory"] = "BackAccessory",
    ["Waist Accessory"] = "WaistAccessory", ["TShirt Accessory"] = "TShirtAccessory",
    ["Shirt Accessory"] = "ShirtAccessory", ["Pants Accessory"] = "PantsAccessory",
    ["Jacket Accessory"] = "JacketAccessory", ["Sweater Accessory"] = "SweaterAccessory",
    ["Shorts Accessory"] = "ShortsAccessory", ["Dress Skirt Accessory"] = "DressSkirtAccessory",
    ["Eyebrow Accessory"] = "EyebrowAccessory", ["Eyelash Accessory"] = "EyelashAccessory",
}

-- last resort: read the outfit page ourselves and build the description, so a
-- rename on Roblox's side can never kill the wear button again
function fitDescFromWeb(id)
    local raw = game:HttpGet("https://avatar.roblox.com/v1/outfits/" .. tostring(id) .. "/details")
    local data = B.HS:JSONDecode(raw)
    if type(data) ~= "table" then return nil, "outfit page empty" end
    local hd = Instance.new("HumanoidDescription")
    local pieces = 0
    for _, a in ipairs(data.assets or {}) do
        local nm = type(a) == "table" and a.assetType and a.assetType.name
        local prop = nm and FIT_PROP[nm]
        if prop and a.id then
            if pcall(function() hd[prop] = tostring(a.id) end) then pieces = pieces + 1 end
        end
    end
    local bc = data.bodyColors
    if type(bc) == "table" then
        local cols = {
            { "headColorId", "HeadColor" }, { "torsoColorId", "TorsoColor" },
            { "leftArmColorId", "LeftArmColor" }, { "rightArmColorId", "RightArmColor" },
            { "leftLegColorId", "LeftLegColor" }, { "rightLegColorId", "RightLegColor" },
        }
        for _, c in ipairs(cols) do
            local n = bc[c[1]]
            if type(n) == "number" then
                pcall(function() hd[c[2]] = BrickColor.new(n).Color end)
            end
        end
    end
    local sc = data.scales
    if type(sc) == "table" then
        local sm = { height = "HeightScale", width = "WidthScale", head = "HeadScale", proportion = "ProportionScale", bodyType = "BodyTypeScale" }
        for k, prop in pairs(sm) do
            local n = sc[k]
            if type(n) == "number" then pcall(function() hd[prop] = n end) end
        end
    end
    if pieces == 0 then return nil, "outfit page had no pieces" end
    return hd
end

-- read one saved outfit's description. Players:GetHumanoidDescriptionFromOutfitIdAsync
-- is the current documented name (Dec 2025); the old Players call without Async,
-- the Avatar Editor service and then the outfit page itself follow, so nothing
-- on Roblox's side can quietly break wear. Every miss records the real text.
function fitsOutfitDesc(id)
    local AES = nil
    pcall(function() AES = game:GetService("AvatarEditorService") end)
    local why = {}
    local got
    local function try(fn, tag)
        local ok, r = pcall(fn)
        if ok and typeof(r) == "Instance" and r:IsA("HumanoidDescription") then
            got = r
            return true
        end
        table.insert(why, tag .. ": " .. (ok and "empty" or tostring(r)))
        return false
    end
    if Players.GetHumanoidDescriptionFromOutfitIdAsync then
        if try(function() return Players:GetHumanoidDescriptionFromOutfitIdAsync(id) end, "outfit async") then return got end
    else
        table.insert(why, "no async call")
    end
    if Players.GetHumanoidDescriptionFromOutfitId then
        if try(function() return Players:GetHumanoidDescriptionFromOutfitId(id) end, "outfit old") then return got end
    end
    if AES and AES.GetOutfitDetailsAsync then
        local okD, det = pcall(function() return AES:GetOutfitDetailsAsync(id) end)
        if not okD then table.insert(why, "details: " .. tostring(det)) end
    end
    local okW, hd, whyW = pcall(function() return fitDescFromWeb(id) end)
    if okW and hd then return hd end
    table.insert(why, "outfit page: " .. tostring(okW and (whyW or "empty") or hd))
    if #why == 0 then table.insert(why, "roblox gave nothing") end
    return nil, table.concat(why, ", ")
end

-- frees the wear flag if a job ever stops answering: the button can never be
-- left stuck on "..." again
local function busyWatch(gen, btn, label, resetText)
    task.spawn(function()
        while B.fitsGen == gen and B.fitsBusy do
            task.wait(5)
            if B.fitsGen ~= gen or not B.fitsBusy then break end
            if (os.clock() - (B.fitsBeat or 0)) > 100 then
                B.fitsBusy = false
                B.fitsGen = gen + 1
                fitsNote(label .. " timed out")
                if btn and btn.Parent and btn.Text == "..." then btn.Text = resetText end
                say(label .. " timed out - tap it again", false)
                break
            end
        end
    end)
end

function fitsWear(id, btn)
    if B.fitsBusy then return end
    B.fitsBusy = true
    B.fitsGen = (B.fitsGen or 0) + 1
    local gen = B.fitsGen
    B.fitsBeat = os.clock()
    if btn then btn.Text = "..." end
    fitsNote("reading outfit")
    busyWatch(gen, btn, "wear", "wear")
    task.spawn(function()
        local done = false
        local function finish(label)
            if done then return end
            done = true
            if B.fitsGen == gen then B.fitsBusy = false end
            if btn and btn.Parent and btn.Text == "..." then
                btn.Text = label or "wear"
                task.delay(2, function()
                    if btn and btn.Parent and btn.Text == (label or "wear") then btn.Text = "wear" end
                end)
            end
        end

        local ok, err = xpcall(function()
            B.fitsBeat = os.clock()
            -- the body can be dead for a moment at respawn; give it 3 seconds
            local hum, char
            for _ = 1, 12 do
                char = LP.Character
                hum = char and char:FindFirstChildOfClass("Humanoid")
                if hum then break end
                task.wait(0.25)
            end
            if not hum then
                fitsNote("no body right now - reset then tap wear")
                say("no body yet - reset then tap wear", false)
                finish("no body")
                return
            end

            B.fitsDescCache = B.fitsDescCache or {}
            local desc = B.fitsDescCache[tostring(id)]
            if not desc then
                fitsNote("reading outfit")
                local why
                desc, why = fitsOutfitDesc(id)
                if desc then
                    pcall(function() B.fitsDescCache[tostring(id)] = desc end)
                else
                    fitsNote("no outfit data - " .. tostring(why or "roblox gave nothing"))
                    say("no outfit data - tap wear again", false)
                    finish("no data")
                    return
                end
            end

            local rig = Enum.HumanoidRigType.R15
            pcall(function() rig = hum.RigType end)
            -- only ever keep the real avatar as "my fit", never a try-on
            if not B.myFitDesc and not B.wornTryOn then
                pcall(function() B.myFitDesc = hum:GetAppliedDescription() end)
            end

            fitsNote("putting it on")
            B.fitsBeat = os.clock()
            local applied = pcall(function() hum:ApplyDescription(desc) end)
            if not applied then
                applied = pcall(function() hum:ApplyDescription(desc, rig) end)
            end
            if not applied then
                fitsNote("could not put it on - saving it anyway")
            end
            B.wornTryOn = id

            -- get the hub and the profile out of the way of Roblox's box
            local hubWas = U.win and U.win.Visible
            local profWas = profPanel and profPanel.Visible
            pcall(function() if U.win then U.win.Visible = false end end)
            pcall(function() if profPanel then profPanel.Visible = false end end)

            local code = promptSaveDesc(desc, rig, 1.4)

            pcall(function() if U.win and hubWas then U.win.Visible = true end end)
            pcall(function() if profPanel and profWas then profPanel.Visible = true end end)
            B.fitsBeat = os.clock()

            if code ~= "saved" then
                if code == "closed" then
                    fitsNote("you closed the box - only you see the fit")
                    say("you closed the box - only you see it", true, true)
                    finish("not saved")
                elseif code == "failed" then
                    fitsNote("save failed - tap wear again")
                    say("save failed - tap wear again", false)
                    finish("failed")
                elseif code == "timeout" then
                    fitsNote("timed out - tap wear again")
                    say("timed out - tap wear again", false)
                    finish("timed out")
                else
                    fitsNote("no save box - tap wear again")
                    say("no save box - tap wear again", false)
                    finish("no box")
                end
                return
            end

            fitsNote("saved - respawning")
            say("saved - respawning", true, true)
            if resetForSavedFit() then
                fitsNote("saved - you are wearing it now")
                say("saved - you are wearing it now", true, true)
            else
                fitsNote("saved - rejoin or reset to see it")
                say("saved - rejoin or reset to see it", true, true)
            end
            finish("worn")
        end, function(m)
            return tostring(m) .. "  [line " .. tostring(debug.info(2, "l")) .. "]"
        end)

        if not ok then
            fitsNote("wear error - " .. tostring(err))
            say("wear error - tap wear again", false)
            print("dragon0nx: wear error - " .. tostring(err))
        end
        if not done then finish("wear") end
        B.fitsBeat = os.clock()
    end)
end

function myFitWear()
    if B.fitsBusy then return end
    B.fitsBusy = true
    B.fitsGen = (B.fitsGen or 0) + 1
    local gen = B.fitsGen
    B.fitsBeat = os.clock()
    local btn = B.profMyFit
    if btn then btn.Text = "..." end
    fitsNote("putting your own fit on")
    busyWatch(gen, btn, "my fit", "my fit")
    task.spawn(function()
        local okAll, errAll = xpcall(function()
            B.fitsBeat = os.clock()
            local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
            local desc = B.myFitDesc
            if not desc then
                pcall(function() desc = Players:GetHumanoidDescriptionFromUserId(LP.UserId) end)
            end
            if not (desc and hum) then
                fitsNote("could not read your avatar")
                say("could not read your avatar", false, true)
                return
            end
            local rig = Enum.HumanoidRigType.R15
            pcall(function() rig = hum.RigType end)
            pcall(function() hum:ApplyDescription(desc) end)
            local hubWas = U.win and U.win.Visible
            local profWas = profPanel and profPanel.Visible
            pcall(function() if U.win then U.win.Visible = false end end)
            pcall(function() if profPanel then profPanel.Visible = false end end)
            local code = promptSaveDesc(desc, rig, 1.4)
            pcall(function() if U.win and hubWas then U.win.Visible = true end end)
            pcall(function() if profPanel and profWas then profPanel.Visible = true end end)
            B.fitsBeat = os.clock()
            if code == "saved" then
                B.wornTryOn = nil
                fitsNote("saved - respawning")
                say("your own fit saved - respawning", true, true)
                if resetForSavedFit() then
                    fitsNote("saved - you are wearing it now")
                    say("saved - you are wearing it now", true, true)
                else
                    fitsNote("saved - rejoin or reset to see it")
                    say("saved - rejoin or reset to see it", true, true)
                end
            elseif code == "closed" then
                fitsNote("you closed the box - only you see it")
                say("you closed the box - only you see it", true, true)
            elseif code == "failed" then
                fitsNote("save failed - tap my fit again")
                say("save failed - tap my fit again", false)
            elseif code == "timeout" then
                fitsNote("timed out - tap my fit again")
                say("timed out - tap my fit again", false)
            else
                fitsNote("no save box - tap my fit again")
                say("no save box - tap my fit again", false)
            end
        end, function(m)
            return tostring(m) .. "  [line " .. tostring(debug.info(2, "l")) .. "]"
        end)
        if not okAll then
            fitsNote("my fit error - " .. tostring(errAll))
            say("my fit error - tap it again", false)
            print("dragon0nx: my fit error - " .. tostring(errAll))
        end
        if B.fitsGen == gen then B.fitsBusy = false end
        if btn then btn.Text = "my fit" end
        B.fitsBeat = os.clock()
    end)
end

function fitsRow(outfit, uid)
    local id = outfit.id
    local name = outfit.name or ("outfit " .. tostring(id))
    local row = Instance.new("Frame")
    row.Name = "FRow"
    row.Size = UDim2.new(1, -6, 0, 46)
    row.BackgroundColor3 = CLR.card
    row.BackgroundTransparency = 0.15
    row.BorderSizePixel = 0
    row.ZIndex = 42
    row.Parent = profFitsScroll
    corner(row, 8)
    stroke(row, CLR.line, 1)

    local img = Instance.new("ImageLabel")
    img.Size = UDim2.fromOffset(38, 38)
    img.Position = UDim2.fromOffset(4, 4)
    img.BackgroundColor3 = CLR.panel
    img.BorderSizePixel = 0
    img.ScaleType = Enum.ScaleType.Fit
    img.Image = "rbxthumb://type=Outfit&id=" .. tostring(id) .. "&w=150&h=150"
    img.ZIndex = 43
    img.Parent = row
    corner(img, 6)

    local nm = Instance.new("TextLabel")
    nm.Size = UDim2.new(1, -152, 0, 18)
    nm.Position = UDim2.fromOffset(50, 5)
    nm.BackgroundTransparency = 1
    nm.Font = Enum.Font.GothamBold
    nm.TextSize = 11
    nm.TextXAlignment = Enum.TextXAlignment.Left
    nm.TextTruncate = Enum.TextTruncate.AtEnd
    nm.TextColor3 = CLR.txt
    nm.Text = name
    nm.ZIndex = 43
    nm.Parent = row

    local sub = Instance.new("TextLabel")
    sub.Size = UDim2.new(1, -152, 0, 14)
    sub.Position = UDim2.fromOffset(50, 24)
    sub.BackgroundTransparency = 1
    sub.Font = Enum.Font.Gotham
    sub.TextSize = 10
    sub.TextXAlignment = Enum.TextXAlignment.Left
    sub.TextColor3 = CLR.muted
    sub.Text = "saved outfit"
    sub.ZIndex = 43
    sub.Parent = row

    local wear = Instance.new("TextButton")
    wear.Size = UDim2.fromOffset(44, 22)
    wear.Position = UDim2.new(1, -92, 0, 12)
    wear.BackgroundColor3 = CLR.panel
    wear.BorderSizePixel = 0
    wear.AutoButtonColor = false
    wear.Font = Enum.Font.GothamBold
    wear.TextSize = 10
    wear.TextColor3 = CLR.txt
    wear.Text = "wear"
    wear.ZIndex = 43
    wear.Parent = row
    corner(wear, 6)
    stroke(wear, CLR.line, 1)
    wear.MouseButton1Click:Connect(function() fitsWear(id, wear) end)

    local view = Instance.new("TextButton")
    view.Size = UDim2.fromOffset(38, 22)
    view.Position = UDim2.new(1, -42, 0, 12)
    view.BackgroundColor3 = CLR.panel
    view.BorderSizePixel = 0
    view.AutoButtonColor = false
    view.Font = Enum.Font.GothamBold
    view.TextSize = 10
    view.TextColor3 = CLR.txt
    view.Text = "view"
    view.ZIndex = 43
    view.Parent = row
    corner(view, 6)
    stroke(view, CLR.line, 1)
    view.MouseButton1Click:Connect(function()
        fitsPreview("rbxthumb://type=Outfit&id=" .. tostring(id) .. "&w=420&h=420", name)
    end)
end

fillProfFits = function(p)
    local mine = p
    for _, c in ipairs(profFitsScroll:GetChildren()) do
        if c:IsA("Frame") then c:Destroy() end
    end
    profFitsScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
    B.profFitsHead.Text = "SAVED FITS"
    profFitsHint.Text = "loading..."
    task.spawn(function()
        local got = fitsGet(mine.UserId)
        if profTarget ~= mine then return end
        if not got or not got.list then
            profFitsHint.Text = got and got.answered
                and "none public - they may have hidden their fits"
                or "roblox did not answer - reopen the profile to retry"
            return
        end
        if #got.list == 0 then
            profFitsHint.Text = "none public - they may have hidden their fits"
            return
        end
        B.profFitsHead.Text = "SAVED FITS  -  " .. #got.list
        profFitsHint.Text = "wear saves the fit to your avatar - everyone sees it"
        local rows = 0
        for _, outfit in ipairs(got.list) do
            if profTarget ~= mine then return end
            if type(outfit) == "table" and type(outfit.id) == "number" then
                fitsRow(outfit, mine.UserId)
                rows = rows + 1
            end
        end
        profFitsScroll.CanvasSize = UDim2.new(0, 0, 0, rows * 50)
    end)
end

-- the profile's tab strip: friends / followers / following show the
-- list, fits swaps the same space over to their saved outfits ------
function profShowTab(mode, noLoad)
    local isFits = (mode == "fits")
    profFriendMode = mode
    paintTabs(B.profSw, mode)
    if B.profFitsHead then B.profFitsHead.Visible = isFits end
    if profFitsHint then profFitsHint.Visible = isFits end
    if B.fitsStatus then B.fitsStatus.Visible = isFits end
    if profFitsScroll then profFitsScroll.Visible = isFits end
    if B.profMyFit then B.profMyFit.Visible = isFits end
    profFriendsScroll.Visible = not isFits
    if isFits then profFriendsHint.Visible = false end
    if noLoad then return end
    if isFits then
        if fillProfFits and profTarget then fillProfFits(profTarget) end
    else
        if fillProfFriends and profTarget then fillProfFriends(profTarget, mode) end
    end
end


local buildPlayers

print("[dnx] step 12 (line 6051)")
function playerRow(p, isFriend)
    local row = Instance.new("Frame")
    row.Name = "PRow"
    row.Size = UDim2.new(1, 0, 0, 44)
    row.BackgroundColor3 = CLR.card
    row.BackgroundTransparency = 0.15
    row.BorderSizePixel = 0
    row.Parent = B.pScroll
    corner(row, 8)
    stroke(row, CLR.line, 1)

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -162, 0, 18)
    lbl.Position = UDim2.fromOffset(12, 4)
    lbl.BackgroundTransparency = 1
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 14
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.TextColor3 = CLR.txt
    lbl.TextTruncate = Enum.TextTruncate.AtEnd
    lbl.Text = (isFriend and "★  " or "") .. (p.DisplayName or p.Name) .. (p == LP and "  (you)" or "")
    lbl.ZIndex = 2
    lbl.Parent = row

    local sub = Instance.new("TextLabel")
    sub.Size = UDim2.new(1, -162, 0, 14)
    sub.Position = UDim2.fromOffset(12, 23)
    sub.BackgroundTransparency = 1
    sub.Font = Enum.Font.Gotham
    sub.TextSize = 13
    sub.TextXAlignment = Enum.TextXAlignment.Left
    sub.TextColor3 = isFriend and CLR.green or Color3.fromRGB(204, 198, 222)
    sub.TextTruncate = Enum.TextTruncate.AtEnd
    sub.Text = "@" .. (p.Name or p.DisplayName or "")
    sub.ZIndex = 2
    sub.Parent = row

    local hitR = Instance.new("TextButton")
    hitR.Size = UDim2.new(1, 0, 1, 0)
    hitR.BackgroundTransparency = 1
    hitR.Text = ""
    hitR.AutoButtonColor = false
    hitR.ZIndex = 3
    hitR.Parent = row
    hitR.MouseButton1Click:Connect(function() openProfile(p) end)

    local view = Instance.new("TextButton")
    view.Size = UDim2.fromOffset(60, 26)
    view.Position = UDim2.new(1, -146, 0, 9)
    view.BackgroundColor3 = CLR.panel
    view.BorderSizePixel = 0
    view.AutoButtonColor = false
    view.Font = Enum.Font.GothamBold
    view.TextSize = 14
    view.TextColor3 = Color3.fromRGB(255, 255, 255)
    view.Text = "view"
    view.ZIndex = 4
    view.Parent = row
    corner(view, 7)
    stroke(view, CLR.line, 1)
    view.MouseButton1Click:Connect(function() openProfile(p) end)

    if p ~= LP then
        local go = Instance.new("TextButton")
        go.Size = UDim2.fromOffset(62, 26)
        go.Position = UDim2.new(1, -76, 0, 9)
        go.BackgroundColor3 = CLR.pink
        go.BorderSizePixel = 0
        go.AutoButtonColor = false
        go.Font = Enum.Font.GothamBold
        go.TextSize = 14
        go.TextColor3 = Color3.fromRGB(12, 9, 15)
        go.ZIndex = 4
        go.Parent = row
        corner(go, 7)
        local isHere = (typeof(p) == "Instance") and p:IsA("Player")
        local gid = (not isHere) and S.presenceById[p.UserId]
        if gid and not isHere then
            go.Text = "join"
            go.MouseButton1Click:Connect(function() B.joinFriend(gid) end)
        else
            go.Text = "tp"
            go.MouseButton1Click:Connect(function()
                local c = p.Character
                local root = c and c:FindFirstChild("HumanoidRootPart")
                if root then teleportTo(root.CFrame) else say("they are not in this server") end
            end)
        end
    end
    return row
end

buildPlayers = function()
    for _, child in ipairs(B.pScroll:GetChildren()) do
        if child.Name == "PRow" or child.Name == "PHint" then child:Destroy() end
    end
    local n = 0
    local hintMsg
    local q = string.lower(S.pQuery or "")
    local function hit(p)
        if q == "" then return true end
        if string.find(string.lower(p.Name or ""), q, 1, true) then return true end
        if string.find(string.lower(p.DisplayName or ""), q, 1, true) then return true end
        return false
    end
    if S.pTab == "friends" then
        local known = S.friends or {}
        local here = {}
        for _, pp in ipairs(Players:GetPlayers()) do
            if pp ~= LP then here[pp.UserId] = pp end
        end
        for _, pp in ipairs(Players:GetPlayers()) do
            if pp ~= LP and known[pp.UserId] and hit(pp) then
                n = n + 1
                local r = playerRow(pp, true)
                r.LayoutOrder = n
            end
        end
        local ids = {}
        for id in pairs(known) do
            if not here[id] then table.insert(ids, id) end
        end
        table.sort(ids)
        for _, id in ipairs(ids) do
            local nm = known[id]
            local who = { UserId = id, Name = nm, DisplayName = (S.friendDisp and S.friendDisp[id]) or nm }
            if hit(who) then
                n = n + 1
                local r = playerRow(who, true)
                r.LayoutOrder = n
            end
        end
        if n == 0 then
            if not S.friendsTried then loadFriends(buildPlayers) end
            if q ~= "" then
                hintMsg = "no one here matches " .. S.pQuery
            elseif S.friendsFailed and not S.friendBusy then
                for _, pp in ipairs(Players:GetPlayers()) do
                    n = n + 1
                    local r = playerRow(pp)
                    r.LayoutOrder = n
                end
                hintMsg = "could not read your friend list - showing this server"
            elseif S.friendBusy then
                hintMsg = "loading your friends..."
            else
                hintMsg = "no friends to show yet - press refresh"
            end
        end
    else
        for _, p in ipairs(Players:GetPlayers()) do
            if hit(p) then
                n = n + 1
                local r = playerRow(p)
                r.LayoutOrder = n
            end
        end
        if n == 0 and q ~= "" then
            hintMsg = "no one here matches " .. S.pQuery
        end
    end
    if hintMsg then
        local hint = Instance.new("TextLabel")
        hint.Name = "PHint"
        hint.Size = UDim2.new(1, 0, 0, 34)
        hint.BackgroundTransparency = 1
        hint.Font = Enum.Font.Gotham
        hint.TextSize = 13
        hint.TextXAlignment = Enum.TextXAlignment.Left
        hint.TextColor3 = CLR.muted
        hint.Text = hintMsg
        hint.Parent = B.pScroll
    end
end

-- player name search ------------------------------------------------
S.pQuery = S.pQuery or ""

U.pSearch = Instance.new("TextBox")
U.pSearch.Name = "PSearch"
U.pSearch.Size = UDim2.new(1, -36, 0, 28)
U.pSearch.Position = UDim2.fromOffset(0, 32)
U.pSearch.BackgroundColor3 = CLR.card
U.pSearch.BackgroundTransparency = 0.05
U.pSearch.BorderSizePixel = 0
U.pSearch.Font = Enum.Font.GothamBold
U.pSearch.TextSize = 14
U.pSearch.TextColor3 = Color3.fromRGB(255, 255, 255)
U.pSearch.PlaceholderColor3 = Color3.fromRGB(226, 220, 242)
U.pSearch.PlaceholderText = "search players by name..."
U.pSearch.Text = S.pQuery
U.pSearch.ClearTextOnFocus = false
U.pSearch.TextXAlignment = Enum.TextXAlignment.Left
U.pSearch.Parent = U.playersPage
corner(U.pSearch, 8)
table.insert(S.themedLines, stroke(U.pSearch, CLR.line, 1))
pad(U.pSearch, 10, 0, 8, 0)

U.pClear = Instance.new("TextButton")
U.pClear.Name = "PClear"
U.pClear.Size = UDim2.fromOffset(28, 28)
U.pClear.Position = UDim2.new(1, -28, 0, 32)
U.pClear.BackgroundColor3 = CLR.card
U.pClear.BackgroundTransparency = 0.05
U.pClear.BorderSizePixel = 0
U.pClear.AutoButtonColor = false
U.pClear.Font = Enum.Font.GothamBold
U.pClear.TextSize = 14
U.pClear.TextColor3 = CLR.txt
U.pClear.Text = "x"
U.pClear.Parent = U.playersPage
corner(U.pClear, 8)
table.insert(S.themedLines, stroke(U.pClear, CLR.line, 1))

U.pSearch:GetPropertyChangedSignal("Text"):Connect(function()
    S.pQuery = U.pSearch.Text or ""
    buildPlayers()
end)

U.pClear.MouseButton1Click:Connect(function()
    U.pSearch.Text = ""
    S.pQuery = ""
    buildPlayers()
end)

B.reloadFriends = function()
    S.friends = {}
    S.friendDisp = {}
    S.friendsTried = false
    S.friendsFailed = false
    S.friendBusy = false
    S.presence = {}
    S.presenceById = {}
    S.presenceReady = false
    buildPlayers()
    loadFriends(buildPlayers)
    task.spawn(function()
        task.wait(0.2)
        S.presenceBusy = true
        loadPresence(function()
            S.presenceBusy = false
            if S.pTab == "friends" then buildPlayers() end
        end)
    end)
end

selectPTab = function(mode)
    S.pTab = mode
    paintTabs(B.pSwitch, mode)
    if mode == "friends" then
        S.friends = S.friends or {}
        if not S.friendsTried then loadFriends(buildPlayers) end
        if not S.presenceReady and not S.presenceBusy then
            S.presenceBusy = true
            task.delay(10, function() S.presenceBusy = false end)
            task.spawn(function()
                loadPresence(function()
                    S.presenceBusy = false
                    if S.pTab == "friends" then buildPlayers() end
                end)
            end)
        end
        buildPlayers()
        sweepFriends()
        return
    end
    buildPlayers()
end

sweepFriends = function()
    if S.sweeping then return end
    S.sweeping = true
    S.friends = S.friends or {}
    -- watchdog: never leave the guard stuck on if the loop dies
    task.delay(8, function() S.sweeping = false end)
    task.spawn(function()
        local found = false
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LP and not S.friends[p.UserId] then
                local ok, yes = pcall(function() return LP:IsFriendsWith(tonumber(p.UserId)) end)
                if ok and yes then
                    S.friends[p.UserId] = p.Name
                    found = true
                end
                task.wait(0.04)
            end
        end
        S.sweeping = false
        if S.pTab == "friends" then buildPlayers() end
    end)
end

Players.PlayerAdded:Connect(function() task.wait(0.5) buildPlayers() end)
Players.PlayerRemoving:Connect(function(p)
    if B.spyTarget == p then stopSpy() end
    if B.shadowTarget == p then stopShadow() end
    if B.mv[p] then mvDrop(p, true) end
    if B.espSolo[p] then soloESP(p, false) end
    task.wait(0.2)
    buildPlayers()
end)

-- SETTINGS page -----------------------------------------------------
B.settingsPage = newPage("settings")

B.settingsBox = Instance.new("ScrollingFrame")
B.settingsBox.Name = "Box"
B.settingsBox.Size = UDim2.new(1, 0, 1, 0)
B.settingsBox.BackgroundTransparency = 1
B.settingsBox.BorderSizePixel = 0
B.settingsBox.ScrollBarThickness = 3
B.settingsBox.ScrollBarImageColor3 = CLR.line
B.settingsBox.CanvasSize = UDim2.new(0, 0, 0, 0)
B.settingsBox.AutomaticCanvasSize = Enum.AutomaticSize.Y
B.settingsBox.Parent = B.settingsPage
pad(B.settingsBox, 0, 0, 6, 20)

B.sList = list(B.settingsBox, 7)
B.sList.SortOrder = Enum.SortOrder.LayoutOrder

B.settingsSeq = 0
B.settingsBox.ChildAdded:Connect(function(ch)
    B.settingsSeq = B.settingsSeq + 1
    ch.LayoutOrder = B.settingsSeq
end)
function settingsNext()
    S.order = S.order + 1
    return S.order
end

heading = function(text, parent)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, 0, 0, 16)
    l.BackgroundTransparency = 1
    l.Font = Enum.Font.GothamBold
    l.TextSize = 11
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.TextColor3 = CLR.muted
    l.Text = string.upper(text)
    l.Parent = parent or B.settingsBox
    return l
end

local applyTheme

-- repaint every element still wearing the previous accent, so nothing is left behind
function retintAll(oldC, newC)
    local roots = { B.gui, B.profGui }
    for _, root in ipairs(roots) do
        if root then
            local scan = { root }
            while #scan > 0 do
                local ob = table.remove(scan)
                for _, ch in ipairs(ob:GetChildren()) do table.insert(scan, ch) end
                if not ob:GetAttribute("dnxFixed") then
                    pcall(function()
                        if ob:IsA("GuiObject") then
                            if ob.BackgroundColor3 == oldC then ob.BackgroundColor3 = newC end
                            if ob.BorderSizePixel > 0 and ob.BorderColor3 == oldC then ob.BorderColor3 = newC end
                        end
                        if ob:IsA("TextLabel") or ob:IsA("TextButton") or ob:IsA("TextBox") then
                            if ob.TextColor3 == oldC then ob.TextColor3 = newC end
                            if ob.TextStrokeColor3 == oldC then ob.TextStrokeColor3 = newC end
                        end
                        if ob:IsA("UISTroke") and ob.Color == oldC then ob.Color = newC end
                        if (ob:IsA("ImageLabel") or ob:IsA("ImageButton")) and ob.ImageColor3 == oldC then ob.ImageColor3 = newC end
                    end)
                end
            end
        end
    end
end

-- a strip that runs black -> every hue -> white; drag it to pick any colour
-- Deliberately pure RGB and never derived from the theme: nothing about the
-- current accent may bleed into a strip, or all three sliders show a different
-- ramp and the theme slider looks like it edits the other two.
S.rampCol = function(f)
    f = math.clamp(f, 0, 1)
    if f <= 0.08 then
        local k = f / 0.08
        return Color3.fromRGB(255 * k, 0, 0)
    end
    if f >= 0.78 then
        return Color3.fromHSV(1, math.clamp(1 - (f - 0.78) / 0.22, 0, 1), 1)
    end
    return Color3.fromHSV(math.clamp((f - 0.08) / 0.70, 0, 1), 1, 1)
end

-- The same hue travel, pulled right down so the strip only offers shades that
-- make sense as a panel background. Still pure RGB, still theme-independent:
-- black at the left, dim hues through the middle, a soft grey at the right.
S.rampColDark = function(f)
    f = math.clamp(f, 0, 1)
    if f <= 0.08 then
        local k = f / 0.08
        return Color3.fromRGB(128 * k, 23 * k, 23 * k)
    end
    if f >= 0.78 then
        local k = math.clamp((f - 0.78) / 0.22, 0, 1)
        return Color3.fromHSV(1, 0.82 * (1 - k), 0.50 + 0.24 * k)
    end
    return Color3.fromHSV(math.clamp((f - 0.08) / 0.70, 0, 1), 0.82, 0.50)
end

S.rampSeq = function(ramp)
    local fn = ramp or S.rampCol
    local keys = {}
    for i = 0, 18 do
        local t = i / 18
        table.insert(keys, ColorSequenceKeypoint.new(t, fn(t)))
    end
    return ColorSequence.new(keys)
end

S.nearestF = function(col, ramp)
    local fn = ramp or S.rampCol
    local best, bd = 0.86, math.huge
    for i = 0, 100 do
        local f = i / 100
        local c = fn(f)
        local d = (c.R - col.R) ^ 2 + (c.G - col.G) ^ 2 + (c.B - col.B) ^ 2
        if d < bd then bd = d; best = f end
    end
    return best
end

S.mkSlider = function(host, apply, ramp)
    local rf = ramp or S.rampCol
    local bar = Instance.new("Frame")
    bar.Size = UDim2.new(1, -10, 0, 22)
    bar.Position = UDim2.new(0, 5, 0, 0)
    bar.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    bar.BorderSizePixel = 0
    bar.Parent = host
    corner(bar, 7)
    table.insert(S.themedLines, stroke(bar, CLR.line, 1))

    local grad = Instance.new("UIGradient")
    grad.Color = S.rampSeq(rf)
    grad.Parent = bar
    S.rampFix = S.rampFix or {}
    table.insert(S.rampFix, { g = grad, r = rf })

    local knob = Instance.new("Frame")
    knob.Size = UDim2.fromOffset(10, 26)
    knob.Position = UDim2.new(0, -5, 0, -2)
    knob.BackgroundColor3 = CLR.pink
    knob.BorderSizePixel = 0
    knob.Parent = host
    corner(knob, 4)
    local knobStroke = stroke(knob, CLR.pink, 2)
    table.insert(S.themedLines, knobStroke)
    S.tints[knob] = function()
        knob.BackgroundColor3 = CLR.pink
        knobStroke.Color = CLR.pink
    end

    local self = { f = 0.6 }
    local dragging = false
    local function place(f)
        f = math.clamp(f, 0, 1)
        self.f = f
        knob.Position = UDim2.new(f, 5 - f * 10, 0, -2)
    end
    local function fromX(x)
        place((x - bar.AbsolutePosition.X) / math.max(bar.AbsoluteSize.X, 1))
        apply(rf(self.f))
    end
    bar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            S.dragging = true
            fromX(input.Position.X)
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            fromX(input.Position.X)
        end
    end)
    UIS.InputEnded:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
            dragging = false
            S.dragging = false
            if S.saveSettings then S.saveSettings() end
        end
    end)
    self.set = place
    place(0.6)
    return self
end

heading("appearance")

styleRow = card("Theme colour", "pink", function()
    local idx = (styleRow:GetAttribute("i") or 1) + 1
    if idx > #B.ACCENTS then idx = 1 end
    styleRow:SetAttribute("i", idx)
    applyTheme(idx)
end, nil, nil, nil, B.settingsBox)

B.themeSliderBox = Instance.new("Frame")
B.themeSliderBox.Size = UDim2.new(1, 0, 0, 32)
B.themeSliderBox.BackgroundTransparency = 1
B.themeSliderBox.Parent = B.settingsBox

roundRow = card("Corners", "rounded", function()
    local on = not roundRow:GetAttribute("on")
    roundRow:SetAttribute("on", on)
    local r = on and 9 or 0
    for _, d in ipairs(U.win:GetDescendants()) do
        if d:IsA("UICorner") and d.Parent and d.Parent:IsA("GuiObject") then
            d.CornerRadius = UDim.new(0, r)
        end
    end
    mark(roundRow, on and "rounded" or "square", on)
end, nil, nil, nil, B.settingsBox)

heading("window background")

B.bgGrid = Instance.new("Frame")
B.bgGrid.Size = UDim2.new(1, 0, 0, 80)
B.bgGrid.BackgroundTransparency = 1

B.bgSliderBox = Instance.new("Frame")
B.bgSliderBox.Size = UDim2.new(1, 0, 0, 32)
B.bgSliderBox.BackgroundTransparency = 1
B.bgSliderBox.Parent = B.settingsBox

bgLayout = Instance.new("UIGridLayout")
bgLayout.CellSize = UDim2.fromOffset(34, 34)
bgLayout.CellPadding = UDim2.fromOffset(6, 6)
bgLayout.FillDirection = Enum.FillDirection.Horizontal
bgLayout.FillDirectionMaxCells = 6
bgLayout.SortOrder = Enum.SortOrder.LayoutOrder
bgLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
bgLayout.Parent = B.bgGrid

B.bgNow = Instance.new("TextLabel")
B.bgNow.Size = UDim2.new(1, 0, 0, 14)
B.bgNow.BackgroundTransparency = 1
B.bgNow.Font = Enum.Font.Gotham
B.bgNow.TextSize = 11
B.bgNow.TextXAlignment = Enum.TextXAlignment.Left
B.bgNow.TextColor3 = CLR.muted
B.bgNow.Text = "now #09090c"
B.bgNow.Parent = B.settingsBox

heading("glow lines")

B.lineGrid = Instance.new("Frame")
B.lineGrid.Size = UDim2.new(1, 0, 0, 80)
B.lineGrid.BackgroundTransparency = 1

B.lineSliderBox = Instance.new("Frame")
B.lineSliderBox.Size = UDim2.new(1, 0, 0, 32)
B.lineSliderBox.BackgroundTransparency = 1
B.lineSliderBox.Parent = B.settingsBox

lineLayout = Instance.new("UIGridLayout")
lineLayout.CellSize = UDim2.fromOffset(34, 34)
lineLayout.CellPadding = UDim2.fromOffset(6, 6)
lineLayout.FillDirection = Enum.FillDirection.Horizontal
lineLayout.FillDirectionMaxCells = 6
lineLayout.SortOrder = Enum.SortOrder.LayoutOrder
lineLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
lineLayout.Parent = B.lineGrid

B.lineNow = Instance.new("TextLabel")
B.lineNow.Size = UDim2.new(1, 0, 0, 14)
B.lineNow.BackgroundTransparency = 1
B.lineNow.Font = Enum.Font.Gotham
B.lineNow.TextSize = 11
B.lineNow.TextXAlignment = Enum.TextXAlignment.Left
B.lineNow.TextColor3 = CLR.muted
B.lineNow.Text = "now #ff2e48"
B.lineNow.Parent = B.settingsBox

function hexOf(col)
    return string.format("#%02x%02x%02x", math.floor(col.R * 255), math.floor(col.G * 255), math.floor(col.B * 255))
end

function fitGrid(host, layout, n)
    local rows = math.max(1, math.ceil(n / layout.FillDirectionMaxCells))
    host.Size = UDim2.new(1, 0, 0, rows * 40)
end

-- Cards must not follow the accent: the theme colour is for icons and window
-- borders only, so every panel tone is derived from the background instead.
function cardFor(col)
    return col:Lerp(Color3.fromRGB(255, 255, 255), 0.085)
end

S.paintCards = function()
    local c = cardFor(CLR.bg)
    CLR.card = c
    for _, ob in ipairs(S.themed) do
        if ob.Parent then
            ob.BackgroundColor3 = c
            ob.BackgroundTransparency = 0.15
        end
    end
    for _, hc in ipairs(S.hoverCards) do
        if hc.Parent then
            hc.BackgroundColor3 = c
            hc.BackgroundTransparency = 0.02
        end
    end
    if B.hexBg then B.hexBg.BackgroundColor3 = c end
    if B.keyPill then B.keyPill.BackgroundColor3 = c end
    if profPanel then
        profPanel.BackgroundColor3 = CLR.bg
        profPanel.BackgroundTransparency = 0
    end
    if S.switchPaint then
        local keep = {}
        for _, fn in ipairs(S.switchPaint) do
            local ok, alive = pcall(fn)
            if ok and alive then table.insert(keep, fn) end
        end
        S.switchPaint = keep
    end
end

function bgShade()
    return (CLR.bg or Color3.fromRGB(10, 8, 14)):Lerp(Color3.fromRGB(0, 0, 0), 0.45)
end

-- every ui box gets a soft outline in a shaded tone of the window
-- background; boxes that already carry an accent border are left alone
function shadeSweep()
    for _, root in ipairs({ U.win, profPanel }) do
        if root then
            for _, d in ipairs(root:GetDescendants()) do
                if d:IsA("GuiObject") and d:GetAttribute("dnxShade") ~= true then
                    d:SetAttribute("dnxShade", true)
                    local bt = d.BackgroundTransparency
                    if bt ~= nil and bt < 0.99 and d.BorderSizePixel == 0 and not d:FindFirstChildOfClass("UIStroke") then
                        local s = Instance.new("UIStroke")
                        s.Name = "Shade"
                        s.Color = bgShade()
                        s.Thickness = 1
                        s.Transparency = 0.2
                        s.Parent = d
                        table.insert(S.shadeStrokes, s)
                    end
                end
            end
        end
    end
    local keep = {}
    for _, s in ipairs(S.shadeStrokes) do
        if s.Parent then table.insert(keep, s) end
    end
    S.shadeStrokes = keep
end

function applyBackground(col)
    CLR.bg = col
    S.paintCards()
    paintFades()
    for _, st in ipairs(S.shadeStrokes or {}) do
        if st.Parent then st.Color = bgShade() end
    end
    if B.bubbleGui then pcall(bubblePaint) end
    U.win.BackgroundColor3 = col
    B.shadow.BackgroundColor3 = col
    B.grad.BackgroundColor3 = col
    U.header.BackgroundColor3 = col
    B.bgNow.Text = "now " .. hexOf(col)
    if S.bgSlider then S.bgSlider.set(S.nearestF(col, S.rampColDark)) end
    if S.saveSettings then S.saveSettings() end
end

function applyLines(col)
    S.linePicked = true
    recolourHex(col)
    B.lineNow.Text = "now " .. hexOf(col)
    if S.lineSlider then S.lineSlider.set(S.nearestF(col)) end
    if S.saveSettings then S.saveSettings() end
end

S.themeSlider = S.mkSlider(B.themeSliderBox, function(col) applyTheme(nil, col) end)
S.bgSlider = S.mkSlider(B.bgSliderBox, applyBackground, S.rampColDark)
S.lineSlider = S.mkSlider(B.lineSliderBox, applyLines)

S.bgSwatches = {}
S.lineSwatches = {}

function swatch(host, layout, arr, col, applyFn)
    local b = Instance.new("TextButton")
    b.Size = UDim2.fromOffset(34, 34)
    b.BackgroundColor3 = col
    b.BorderSizePixel = 0
    b.AutoButtonColor = false
    b.Text = ""
    b.LayoutOrder = #arr + 1
    b.Parent = host
    b:SetAttribute("dnxFixed", true)
    corner(b, 8)
    local st = stroke(b, CLR.line, 1)
    b.MouseButton1Click:Connect(function()
        applyFn(col)
        for _, o in ipairs(arr) do
            if o.st.Parent then o.st.Color = CLR.line end
        end
        st.Color = CLR.txt
    end)
    table.insert(arr, { b = b, st = st, col = col })
    fitGrid(host, layout, #arr)
    return b
end

S.bgCols = {
    { 14, 12, 20 }, { 34, 8, 12 }, { 8, 14, 28 }, { 10, 26, 18 },
    { 18, 18, 20 }, { 26, 12, 38 }, { 24, 26, 32 }, { 28, 20, 16 },
    { 22, 26, 14 }, { 10, 18, 34 }, { 24, 14, 26 }, { 210, 205, 190 },
}

S.lineCols = {
    { 255, 46, 72 }, { 255, 132, 44 }, { 255, 196, 64 }, { 128, 232, 96 },
    { 60, 224, 168 }, { 64, 206, 255 }, { 76, 140, 255 }, { 168, 106, 255 },
    { 255, 92, 206 }, { 240, 240, 245 },
}

S.usedBg = {}
S.usedLn = {}

for _, c in ipairs(S.bgCols) do
    swatch(B.bgGrid, bgLayout, S.bgSwatches, Color3.fromRGB(c[1], c[2], c[3]), applyBackground)
end

for _, c in ipairs(S.lineCols) do
    swatch(B.lineGrid, lineLayout, S.lineSwatches, Color3.fromRGB(c[1], c[2], c[3]), applyLines)
end

B.bgGrid.Visible = false
B.lineGrid.Visible = false

function addBgHex(hex)
    local col = S.parseHex(hex)
    if col then swatch(B.bgGrid, bgLayout, S.bgSwatches, col, applyBackground) end
end

function addLnHex(hex)
    local col = S.parseHex(hex)
    if col then swatch(B.lineGrid, lineLayout, S.lineSwatches, col, applyLines) end
end

S.restoreLook = function()
    -- the zoom card used to be called "zoom x2": carry a star or a bound
    -- key over to the new name so nothing gets left behind
    pcall(function()
        if B.hotkeys and B.hotkeys["zoom x2"] then
            if not B.hotkeys["zoom"] then B.hotkeys["zoom"] = B.hotkeys["zoom x2"] end
            B.hotkeys["zoom x2"] = nil
            if repaintHotkeys then pcall(repaintHotkeys) end
        end
        if B.favorites and B.favorites["zoom x2"] then
            B.favorites["zoom"] = true
            B.favorites["zoom x2"] = nil
            if rebuildFavorites then task.defer(function() pcall(rebuildFavorites) end) end
        end
    end)
    local wx, wy = S.splitPos(S.saved.win)
    if wx and wy then
        U.win.Position = UDim2.fromOffset(math.clamp(wx, -200, 2200), math.clamp(wy, 0, 1400))
    end
    local px, py = S.splitPos(S.saved.prof)
    if px and py then S.profPos = Vector2.new(px, py) end
    for _, hex in ipairs(S.extraBg) do addBgHex(hex) end
    for _, hex in ipairs(S.extraLn) do addLnHex(hex) end
    local bg = S.parseHex(S.saved.bg)
    if bg then applyBackground(bg) end
    local ln = S.parseHex(S.saved.line)
    if ln then applyLines(ln) end
    S.applyScale(math.clamp(tonumber(S.saved.scale) or 2, 1, 3))
    for _, arr in ipairs({ S.bgSwatches, S.lineSwatches }) do
        for _, o in ipairs(arr) do
            if o.st.Parent then o.st.Color = CLR.line end
        end
    end
    if S.saved.freecam == "1" then
        task.delay(2, function() pcall(function() if B.fcToggle then B.fcToggle() end end) end)
    end
    local zm = tonumber(S.saved.zoomm)
    if zm and B.zoomStops then
        local best = B.zoomStops[1]
        for _, v in ipairs(B.zoomStops) do
            if math.abs(v - zm) < math.abs(best - zm) then best = v end
        end
        B.zoomMult = best
        pcall(zoomPaint)
    end
    if S.saved.zoom == "1" then
        task.delay(2, function()
            pcall(function()
                setZoomX2(true)
                if zoomRow then
                    zoomRow:SetAttribute("on", true)
                    mark(zoomRow, "ON", true)
                end
            end)
        end)
    end
end

heading("add your own colour")

B.hexRow = Instance.new("Frame")
B.hexRow.Size = UDim2.new(1, 0, 0, 30)
B.hexRow.BackgroundTransparency = 1
B.hexRow.Parent = B.settingsBox

B.hexBox = Instance.new("TextBox")
B.hexBox.Size = UDim2.new(1, -170, 1, 0)
B.hexBox.BackgroundColor3 = CLR.card
B.hexBox.BackgroundTransparency = 0.2
B.hexBox.BorderSizePixel = 0
B.hexBox.Font = Enum.Font.Gotham
B.hexBox.TextSize = 11
B.hexBox.TextColor3 = CLR.txt
B.hexBox.PlaceholderColor3 = Color3.fromRGB(204, 198, 222)
B.hexBox.PlaceholderText = "#ff2e48"
B.hexBox.Text = ""
B.hexBox.ClearTextOnFocus = false
B.hexBox.TextXAlignment = Enum.TextXAlignment.Left
B.hexBox.Parent = B.hexRow
corner(B.hexBox, 8)
pad(B.hexBox, 10, 0, 8, 0)

B.hexBg = Instance.new("TextButton")
B.hexBg.Size = UDim2.fromOffset(78, 30)
B.hexBg.Position = UDim2.new(1, -166, 0, 0)
B.hexBg.BackgroundColor3 = CLR.card
B.hexBg.BorderSizePixel = 0
B.hexBg.AutoButtonColor = false
B.hexBg.Font = Enum.Font.GothamBold
B.hexBg.TextSize = 11
B.hexBg.TextColor3 = CLR.txt
B.hexBg.Text = "to background"
B.hexBg.Parent = B.hexRow
corner(B.hexBg, 8)
stroke(B.hexBg, CLR.line, 1)

B.hexLine = Instance.new("TextButton")
B.hexLine.Size = UDim2.fromOffset(80, 30)
B.hexLine.Position = UDim2.new(1, -84, 0, 0)
B.hexLine.BackgroundColor3 = CLR.pink
B.hexLine.BorderSizePixel = 0
B.hexLine.AutoButtonColor = false
B.hexLine.Font = Enum.Font.GothamBold
B.hexLine.TextSize = 11
B.hexLine.TextColor3 = Color3.fromRGB(24, 18, 30)
B.hexLine.Text = "to lines"
B.hexLine.Parent = B.hexRow
corner(B.hexLine, 8)
S.tints[B.hexBg] = function()
    B.hexBg.BackgroundColor3 = CLR.card
    B.hexBg.TextColor3 = CLR.txt
end
S.tints[B.hexLine] = function()
    B.hexLine.BackgroundColor3 = CLR.pink
    local r, g, b = CLR.pink.R, CLR.pink.G, CLR.pink.B
    B.hexLine.TextColor3 = ((r + g + b) / 3 > 0.55) and Color3.fromRGB(24, 18, 30) or Color3.fromRGB(255, 255, 255)
end

function applyHex(toLines)
    local raw = string.gsub(B.hexBox.Text, "#", "")
    if #raw ~= 6 then
        B.hexBox.Text = ""
        B.hexBox.PlaceholderText = "needs 6 characters"
        return
    end
    local r = tonumber(string.sub(raw, 1, 2), 16)
    local g = tonumber(string.sub(raw, 3, 4), 16)
    local b = tonumber(string.sub(raw, 5, 6), 16)
    if not r or not g or not b then
        B.hexBox.Text = ""
        B.hexBox.PlaceholderText = "not a valid colour"
        return
    end
    local col = Color3.fromRGB(r, g, b)
    local sw
    if toLines then
        sw = swatch(B.lineGrid, lineLayout, S.lineSwatches, col, applyLines)
        applyLines(col)
    else
        sw = swatch(B.bgGrid, bgLayout, S.bgSwatches, col, applyBackground)
        applyBackground(col)
    end
    for _, o in ipairs(toLines and S.lineSwatches or S.bgSwatches) do
        if o.st.Parent then o.st.Color = CLR.line end
    end
    local kept = S.fmtHex(col)
    if kept then
        local store = toLines and S.extraLn or S.extraBg
        local seen = false
        for _, h in ipairs(store) do
            if h == kept then seen = true end
        end
        if not seen and #store < 24 then table.insert(store, kept) end
    end
    if S.saveSettings then S.saveSettings() end
    B.hexBox.Text = ""
end

B.hexLine.MouseButton1Click:Connect(function() applyHex(true) end)
B.hexBg.MouseButton1Click:Connect(function() applyHex(false) end)
B.hexBox.FocusLost:Connect(function() applyHex(false) end)

U.hexHint = Instance.new("TextLabel")
U.hexHint.Size = UDim2.new(1, 0, 0, 24)
U.hexHint.BackgroundTransparency = 1
U.hexHint.Font = Enum.Font.Gotham
U.hexHint.TextSize = 11
U.hexHint.TextXAlignment = Enum.TextXAlignment.Left
U.hexHint.TextWrapped = true
U.hexHint.TextColor3 = CLR.muted
U.hexHint.Text = "type a hex, then pick which group it joins. it is kept as a swatch, even after rejoining."
U.hexHint.Parent = B.settingsBox

applyTheme = function(idx, col)
    local a
    if typeof(col) == "Color3" then
        idx = 0
        a = {
            (S.fmtHex(col) or "custom"),
            col,
            col:Lerp(Color3.fromRGB(10, 8, 14), 0.68),
            col:Lerp(Color3.fromRGB(58, 50, 66), 0.45),
            col:Lerp(Color3.fromRGB(14, 11, 18), 0.86),
        }
    else
        a = B.ACCENTS[idx]
    end
    if not a then return end
    S.themeHex = S.fmtHex(a[2])
    if S.themeSlider then S.themeSlider.set(S.nearestF(a[2])) end
    -- A single previous-accent sweep leaves anything that was painted two
    -- switches ago still sitting on that old colour. Keep a short history and
    -- convert every accent ever applied, not just the last one.
    S.accentSeen = S.accentSeen or {}
    table.insert(S.accentSeen, a[2])
    if #S.accentSeen > 14 then table.remove(S.accentSeen, 1) end
    for _, oldA in ipairs(S.accentSeen) do
        if oldA ~= a[2] then retintAll(oldA, a[2]) end
    end
    B.lastAccent = a[2]
    CLR.pink = a[2]
    CLR.pinkDim = a[3]
    CLR.line = a[4]

    for _, st in ipairs(S.themedLines) do
        if st.Parent then st.Color = CLR.line end
    end

    -- every strip is rebuilt from its own fixed RGB ramp no matter what the
    -- accent is (bright for theme and lines, dark for the background); only the
    -- border and the knob of each slider are allowed to follow the theme
    if S.rampFix then
        local keepRamp = {}
        for _, e in ipairs(S.rampFix) do
            if e.g.Parent then
                e.g.Color = S.rampSeq(e.r)
                table.insert(keepRamp, e)
            end
        end
        S.rampFix = keepRamp
    end

    U.win.BackgroundColor3 = CLR.bg
    B.shadow.BackgroundColor3 = CLR.bg
    B.grad.BackgroundColor3 = CLR.bg
    B.side.BackgroundColor3 = CLR.sidebg
    U.header.BackgroundColor3 = CLR.bg

    B.logo.BackgroundColor3 = CLR.pink
    B.logoText.TextColor3 = CLR.pink
    B.hexLine.BackgroundColor3 = CLR.pink
    B.winStroke.Color = CLR.pink
    if B.profStroke then B.profStroke.Color = CLR.pink end
    B.dot.BackgroundColor3 = CLR.green
    if B.logoStroke then B.logoStroke.Color = CLR.pink end
    for ob, fn in pairs(S.tints) do
        if ob.Parent then fn() else S.tints[ob] = nil end
    end
    for id, list in pairs(S.emotePaints or {}) do
        local keep = {}
        for _, fn in ipairs(list) do
            local ok, alive = pcall(fn)
            if ok and alive then table.insert(keep, fn) end
        end
        S.emotePaints[id] = keep
    end
    if repaintHotkeys then pcall(repaintHotkeys) end
    if espPaint then pcall(espPaint) end
    if styleRow then mark(styleRow, a[1], true) end
    if idx ~= 0 then S.themeIdx = idx end
    if S.saveSettings then S.saveSettings() end
end

heading("shortcut")

U.keyBox = Instance.new("Frame")
U.keyBox.Size = UDim2.new(1, 0, 0, 28)
U.keyBox.BackgroundColor3 = CLR.card
U.keyBox.BackgroundTransparency = 0.2
U.keyBox.BorderSizePixel = 0
U.keyBox.Parent = B.settingsBox
corner(U.keyBox, 8)
stroke(U.keyBox, CLR.line, 1)
pad(U.keyBox, 12, 0, 12, 0)

U.keyBoxText = Instance.new("TextLabel")
U.keyBoxText.Size = UDim2.new(1, 0, 1, 0)
U.keyBoxText.BackgroundTransparency = 1
U.keyBoxText.Font = Enum.Font.Gotham
U.keyBoxText.TextSize = 11
U.keyBoxText.TextXAlignment = Enum.TextXAlignment.Left
U.keyBoxText.TextColor3 = CLR.muted
U.keyBoxText.Text = "click, then press a key"
U.keyBoxText.Parent = U.keyBox

function bindToggle(code)
    if _G.dragon0nxKeyConn then pcall(function() _G.dragon0nxKeyConn:Disconnect() end) end
    U.keyBoxText.Text = "hide window: " .. code.Name
    U.keyBoxText.TextColor3 = CLR.pink
    _G.dragon0nxKeyConn = UIS.InputBegan:Connect(function(input, proc)
        if proc then return end
        if input.KeyCode == code and S.authOK then U.win.Visible = not U.win.Visible end
    end)
end

U.keyBox.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        local mode = true
        local waitConn
        waitConn = UIS.InputBegan:Connect(function(k, proc)
            if proc or mode then
                mode = false
                return
            end
            if k.KeyCode then
                bindToggle(k.KeyCode)
                waitConn:Disconnect()
            end
        end)
    end
end)

heading("server")

U.srvBar = Instance.new("Frame")
U.srvBar.Size = UDim2.new(1, 0, 0, 26)
U.srvBar.BackgroundTransparency = 1
U.srvBar.Parent = B.settingsBox
list(U.srvBar, 6, true)

S.srvTab = "all"
B.srvSwitch = {}
for _, def in ipairs({ { "all", "all servers" }, { "friends", "friends' servers" } }) do
    btn = tabBtn(U.srvBar, def[2])
    B.srvSwitch[def[1]] = btn
    S.tints[btn] = function() paintTabs(B.srvSwitch, S.srvTab) end
    btn.MouseButton1Click:Connect(function()
        S.srvTab = def[1]
        paintTabs(B.srvSwitch, def[1])
        if B.refreshServers then B.refreshServers() end
    end)
end
paintTabs(B.srvSwitch, S.srvTab)

U.serverHead = Instance.new("TextLabel")
U.serverHead.Size = UDim2.new(1, 0, 0, 20)
U.serverHead.BackgroundTransparency = 1
U.serverHead.Font = Enum.Font.Gotham
U.serverHead.TextSize = 11
U.serverHead.TextXAlignment = Enum.TextXAlignment.Left
U.serverHead.TextColor3 = CLR.muted
U.serverHead.Text = "reading current server..."
U.serverHead.Parent = B.settingsBox

U.serverRefresh = Instance.new("TextButton")
U.serverRefresh.Size = UDim2.new(1, 0, 0, 28)
U.serverRefresh.BackgroundColor3 = CLR.card
U.serverRefresh.BackgroundTransparency = 0.15
U.serverRefresh.BorderSizePixel = 0
U.serverRefresh.AutoButtonColor = false
U.serverRefresh.Font = Enum.Font.GothamBold
U.serverRefresh.TextSize = 11
U.serverRefresh.TextColor3 = CLR.txt
U.serverRefresh.Text = "refresh server list"
U.serverRefresh.Parent = B.settingsBox
corner(U.serverRefresh, 8)
table.insert(S.themed, U.serverRefresh)
table.insert(S.themedLines, stroke(U.serverRefresh, CLR.line, 1))

B.rejoinBusy = false
B.joinBusy = false
function joinServerId(gid, label)
    if type(gid) ~= "string" or gid == "" then
        say("no server found for them")
        return
    end
    local short = string.sub(gid, 1, 8)
    say("joining " .. (label or short) .. "...", true)
    B.joinBusy = true
    task.spawn(function()
        pcall(function() queue_on_teleport(S.loadLine or "") end)
        local function attempt()
            return pcall(function()
                B.TS:TeleportToPlaceInstance(game.PlaceId, gid, LP)
            end)
        end
        local ok = attempt()
        if not ok then
            task.wait(1)
            ok = attempt()
        end
        if not ok then say("could not join that server - try again", true) end
        task.delay(4, function() B.joinBusy = false end)
    end)
end
B.joinFriend = function(gid)
    joinServerId(gid, "their server")
end

B.rejoin = function()
    if B.rejoinBusy then return end
    B.rejoinBusy = true
    local TS = game:GetService("TeleportService")
    say("rejoining this server...", true)
    task.spawn(function()
        pcall(function() queue_on_teleport(S.loadLine or "") end)
        local function attempt()
            return pcall(function()
                if game.JobId == nil or game.JobId == "" then error("no server id") end
                TS:TeleportToPlaceInstance(game.PlaceId, game.JobId, LP)
            end)
        end
        local ok = attempt()
        if not ok then
            say("rejoin refused - trying again", true)
            task.wait(1)
            ok = attempt()
        end
        if not ok then
            say("could not rejoin this server", true)
        end
        task.delay(2, function() B.rejoinBusy = false end)
    end)
end
pcall(function()
    game:GetService("TeleportService").TeleportInitFailed:Connect(function(_, _, msg)
        if B.rejoinBusy then say("rejoin failed: " .. tostring(msg), false)
        elseif B.joinBusy then say("could not join that server - try again", false) end
    end)
end)

U.rejoin = Instance.new("TextButton")
U.rejoin.Size = UDim2.new(1, 0, 0, 28)
U.rejoin.BackgroundColor3 = CLR.card
U.rejoin.BackgroundTransparency = 0.15
U.rejoin.BorderSizePixel = 0
U.rejoin.AutoButtonColor = false
U.rejoin.Font = Enum.Font.GothamBold
U.rejoin.TextSize = 11
U.rejoin.TextColor3 = CLR.txt
U.rejoin.Text = "rejoin this server"
U.rejoin.Parent = B.settingsBox
corner(U.rejoin, 8)
table.insert(S.themed, U.rejoin)
table.insert(S.themedLines, stroke(U.rejoin, CLR.line, 1))
U.rejoin.MouseButton1Click:Connect(function() B.rejoin() end)

U.serverBox = Instance.new("Frame")
U.serverBox.Size = UDim2.new(1, 0, 0, 0)
U.serverBox.AutomaticSize = Enum.AutomaticSize.Y
U.serverBox.BackgroundTransparency = 1
U.serverBox.Parent = B.settingsBox
list(U.serverBox, 5)

function serverRow(label, sub, joinFn, btnText)
    local r = Instance.new("Frame")
    r.Size = UDim2.new(1, 0, 0, 38)
    r.BackgroundColor3 = CLR.card
    r.BackgroundTransparency = 0.05
    r.BorderSizePixel = 0
    r.Parent = U.serverBox
    corner(r, 8)
    table.insert(S.themed, r)
    table.insert(S.themedLines, stroke(r, CLR.line, 1))

    local t = Instance.new("TextLabel")
    t.Size = UDim2.new(1, -84, 0, 14)
    t.Position = UDim2.fromOffset(12, 5)
    t.BackgroundTransparency = 1
    t.Font = Enum.Font.GothamBold
    t.TextSize = 11
    t.TextXAlignment = Enum.TextXAlignment.Left
    t.TextColor3 = CLR.txt
    t.Text = label
    t.Parent = r

    local st = Instance.new("TextLabel")
    st.Size = UDim2.new(1, -84, 0, 12)
    st.Position = UDim2.fromOffset(12, 20)
    st.BackgroundTransparency = 1
    st.Font = Enum.Font.Gotham
    st.TextSize = 11
    st.TextXAlignment = Enum.TextXAlignment.Left
    st.TextColor3 = CLR.muted
    st.Text = sub
    st.Parent = r

    local b = Instance.new("TextButton")
    b.Size = UDim2.fromOffset(62, 24)
    b.Position = UDim2.new(1, -70, 0, 7)
    b.BackgroundColor3 = CLR.panel
    b.BackgroundTransparency = 0.15
    b.BorderSizePixel = 0
    b.AutoButtonColor = false
    b.Font = Enum.Font.GothamBold
    b.TextSize = 11
    b.TextColor3 = CLR.txt
    b.Text = btnText or "join"
    b.Parent = r
    corner(b, 6)
    table.insert(S.themed, b)
    b.MouseButton1Click:Connect(joinFn)
end

B.TS = game:GetService("TeleportService")

B.serverAll = {}
B.serverShown = 15

function clearServerBox()
    for _, ch in ipairs(U.serverBox:GetChildren()) do
        if ch:IsA("Frame") or ch:IsA("TextButton") then ch:Destroy() end
    end
end

-- builds the shown list from a servers payload; returns how many servers
-- were skipped because they are full
function buildServerList(list)
    B.serverAll = {}
    local fullCount = 0
    local wantFriends = S.srvTab == "friends"
    for _, srv in ipairs(list) do
        -- strict: any server with no free slot at all is dropped
        local full = (type(srv.playing) == "number" and type(srv.maxPlayers) == "number"
            and srv.playing >= srv.maxPlayers)
        if full then
            fullCount = fullCount + 1
        elseif srv.id ~= game.JobId then
            if wantFriends then
                local who = friendIn(srv)
                if who then
                    srv.who = who
                    table.insert(B.serverAll, srv)
                end
            else
                table.insert(B.serverAll, srv)
            end
        end
    end
    -- biggest first: most players at the top, then the larger server,
    -- then by server id so the order never shuffles between loads
    table.sort(B.serverAll, function(a, b)
        local ap = (type(a.playing) == "number") and a.playing or -1
        local bp = (type(b.playing) == "number") and b.playing or -1
        if ap ~= bp then return ap > bp end
        local am = (type(a.maxPlayers) == "number") and a.maxPlayers or 0
        local bm = (type(b.maxPlayers) == "number") and b.maxPlayers or 0
        if am ~= bm then return am > bm end
        return tostring(a.id) < tostring(b.id)
    end)
    return fullCount
end

-- when the list comes back empty, say exactly why instead of one line
-- that covers both a broken load and a full place
function showServerReason(list, fullCount)
    clearServerBox()
    local here = #Players:GetPlayers()
    serverRow("this server", here .. " player" .. (here == 1 and "" or "s") .. "  -  you are here", function()
        B.rejoin()
    end, "rejoin")
    local txt
    if #list == 0 then
        txt = "no other servers found for this place"
    elseif S.srvTab == "friends" then
        if S.friendsFailed or not S.friends or not next(S.friends) then
            txt = "could not read your friends list - tap retry"
        elseif S.presenceOk == false then
            txt = "could not read where your friends are - tap retry"
        elseif fullCount > 0 and fullCount >= (#list - 1) then
            txt = "all servers are full right now"
        else
            txt = "no friends in other servers right now"
        end
    else
        if fullCount > 0 and fullCount >= (#list - 1) then
            txt = "all servers are full right now"
        else
            txt = "no other servers found for this place"
        end
    end
    U.serverHead.Text = txt
end

function showServerList(list)
    local fullCount = buildServerList(list)
    if #B.serverAll == 0 then
        showServerReason(list, fullCount)
        return
    end
    renderServers()
end

function renderServers()
    clearServerBox()
    local tag = string.sub(game.JobId, 1, 8)
    local here = #Players:GetPlayers()
    serverRow("this server", here .. " player" .. (here == 1 and "" or "s") .. "  -  you are here", function()
        B.rejoin()
    end, "rejoin")

    local total = #B.serverAll
    local upto = math.min(B.serverShown, total)
    for i = 1, upto do
        local srv = B.serverAll[i]
        local id = srv.id
        local short = string.sub(id, 1, 8)
        serverRow(srv.who and ("friend: " .. srv.who) or ("server " .. short), (srv.playing or 0) .. " / " .. (srv.maxPlayers or 0) .. " players", function()
            joinServerId(id, short)
        end)
    end

    if upto < total then
        local more = Instance.new("TextButton")
        more.Size = UDim2.new(1, 0, 0, 28)
        more.BackgroundColor3 = CLR.card
        more.BackgroundTransparency = 0.15
        more.BorderSizePixel = 0
        more.AutoButtonColor = false
        more.Font = Enum.Font.GothamBold
        more.TextSize = 11
        more.TextColor3 = CLR.txt
        more.Text = "more  (" .. (total - upto) .. " left)"
        more.Parent = U.serverBox
        corner(more, 8)
        table.insert(S.themed, more)
        table.insert(S.themedLines, stroke(more, CLR.line, 1))
        more.MouseButton1Click:Connect(function()
            B.serverShown = B.serverShown + 15
            renderServers()
        end)
    end

    U.serverHead.Text = "current server " .. tag .. "  -  " .. total .. " found"
end

function refreshServers()
    B.serverAll = {}
    B.serverShown = 15
    clearServerBox()
    local tag = string.sub(game.JobId, 1, 8)
    B.srvGen = (B.srvGen or 0) + 1
    local gen = B.srvGen
    local tabNow = S.srvTab
    local wantFriends = tabNow == "friends"
    B.srvLastList = nil
    U.serverHead.Text = "current server " .. tag .. "  -  loading list..."

    if wantFriends then
        -- friends and presence now load beside the server list instead of
        -- in front of it; the list is re-checked the moment they arrive
        if not S.friendBusy and not next(S.friends or {}) then loadFriends() end
        S.presence = S.presence or {}
        S.presenceById = S.presenceById or {}
        S.presenceReady = false
        S.presenceOk = false
        task.spawn(function()
            local guard = 0
            while S.friendBusy and guard < 100 do guard = guard + 1; task.wait(0.25) end
            if gen ~= B.srvGen or S.srvTab ~= "friends" then return end
            task.spawn(loadPresence)
            local g2 = 0
            while not S.presenceReady and g2 < 100 do g2 = g2 + 1; task.wait(0.25) end
            if gen ~= B.srvGen or S.srvTab ~= "friends" then return end
            if B.srvLastList then showServerList(B.srvLastList) end
        end)
    end

    task.spawn(function()
        -- the server list takes the PLACE id (a universe id is refused with
        -- 400 "the place is invalid"), it wants a logged-in caller (403
        -- without the login cookie) and it only allows a few asks a minute
        -- (429) - so: place id only, cookie first, and a 429 waits on the
        -- same address instead of rushing on to the next one.
        local pid = game.PlaceId
        local base = "https://games.roblox.com/v1/games/" .. tostring(pid)
        local mirror = "https://games.roproxy.com/v1/games/" .. tostring(pid)
        local tries = {
            { u = base .. "/servers/Public?sortOrder=Asc&limit=100", auth = true, tag = "list roblox +cookie" },
            { u = base .. "/servers/0?limit=100&excludeFullGames=false", auth = true, tag = "servers/0 roblox +cookie" },
            { u = base .. "/servers/Public?sortOrder=Asc&limit=100", auth = false, tag = "list roblox" },
            { u = mirror .. "/servers/Public?sortOrder=Asc&limit=100", auth = false, tag = "list mirror" },
            { u = mirror .. "/servers/0?limit=100&excludeFullGames=false", auth = false, tag = "servers/0 mirror" },
        }
        local total = #tries
        B.srvCache = B.srvCache or {}
        local ck = tostring(pid)
        local cached = B.srvCache[ck]
        local data = nil
        local lastCode = nil
        local lastTry = nil
        local codeN = {}
        if cached and cached.d and (os.clock() - cached.t) < 60 then
            data = cached.d
        else
            local reqs = 0
            local waits = { 5, 9 }
            for i, tr in ipairs(tries) do
                if gen ~= B.srvGen then return end
                if reqs >= 12 then break end
                U.serverHead.Text = "current server " .. tag .. "  -  trying server list " .. i .. "/" .. total .. "..."
                local n429 = 0
                while true do
                    reqs = reqs + 1
                    local body, code = profWaitGet(tr.u, tr.auth, 10)
                    lastCode = code
                    lastTry = tr.tag
                    if code then codeN[tostring(code)] = (codeN[tostring(code)] or 0) + 1 end
                    if type(body) == "table" and type(body.data) == "table" then
                        data = body
                        break
                    end
                    if code == 429 and n429 < 2 and reqs < 12 then
                        -- rate limited: wait on THIS address, then ask again
                        n429 = n429 + 1
                        local w = waits[n429] or 9
                        U.serverHead.Text = "current server " .. tag .. "  -  roblox busy, waiting " .. tostring(w) .. "s..."
                        local t0 = os.clock()
                        while (os.clock() - t0) < w do
                            if gen ~= B.srvGen then return end
                            task.wait(0.1)
                        end
                        if gen ~= B.srvGen then return end
                        U.serverHead.Text = "current server " .. tag .. "  -  trying server list " .. i .. "/" .. total .. "..."
                    else
                        break
                    end
                end
                if data then break end
                task.wait(0.4)
            end
            if data then B.srvCache[ck] = { d = data, t = os.clock() } end
        end
        if gen ~= B.srvGen or S.srvTab ~= tabNow then return end
        if not data or type(data.data) ~= "table" then
            local old = cached and cached.d and cached.d.data
            if type(old) == "table" and #old > 0 then
                B.srvLastList = old
                showServerList(old)
                U.serverHead.Text = "current server " .. tag .. "  -  old list - roblox busy"
                return
            end
            clearServerBox()
            local parts = {}
            for c, n in pairs(codeN) do table.insert(parts, tostring(c) .. " x" .. tostring(n)) end
            table.sort(parts)
            U.serverHead.Text = "server list failed"
                .. (#parts > 0 and (" (status " .. table.concat(parts, ", ") .. ")") or " (roblox did not answer)")
                .. (lastTry and (" - last try: " .. lastTry) or "")
            local rb = Instance.new("TextButton")
            rb.Size = UDim2.new(1, 0, 0, 28)
            rb.BackgroundColor3 = CLR.card
            rb.BackgroundTransparency = 0.15
            rb.BorderSizePixel = 0
            rb.AutoButtonColor = false
            rb.Font = Enum.Font.GothamBold
            rb.TextSize = 11
            rb.TextColor3 = CLR.txt
            rb.Text = "retry"
            rb.Parent = U.serverBox
            corner(rb, 8)
            table.insert(S.themed, rb)
            table.insert(S.themedLines, stroke(rb, CLR.line, 1))
            rb.MouseButton1Click:Connect(refreshServers)
            return
        end
        B.srvLastList = data.data
        showServerList(data.data)
    end)
end
B.refreshServers = refreshServers
U.serverRefresh.MouseButton1Click:Connect(refreshServers)

heading("window")

U.hideBtn = Instance.new("TextButton")
U.hideBtn.Size = UDim2.new(1, 0, 0, 30)
U.hideBtn.BackgroundColor3 = CLR.card
U.hideBtn.BackgroundTransparency = 0.2
U.hideBtn.BorderSizePixel = 0
U.hideBtn.AutoButtonColor = false
U.hideBtn.Font = Enum.Font.Gotham
U.hideBtn.TextSize = 11
U.hideBtn.TextColor3 = CLR.txt
U.hideBtn.Text = "hide window"
U.hideBtn.Parent = B.settingsBox
corner(U.hideBtn, 8)
stroke(U.hideBtn, CLR.line, 1)
U.hideBtn.MouseButton1Click:Connect(function() U.win.Visible = false end)

U.scaleText = Instance.new("TextLabel")
U.scaleText.Size = UDim2.new(1, 0, 0, 14)
U.scaleText.BackgroundTransparency = 1
U.scaleText.Font = Enum.Font.GothamBold
U.scaleText.TextSize = 11
U.scaleText.TextXAlignment = Enum.TextXAlignment.Left
U.scaleText.TextColor3 = CLR.muted
U.scaleText.Text = "UI SCALE"
U.scaleText.Parent = B.settingsBox

U.scaleRow = Instance.new("Frame")
U.scaleRow.Size = UDim2.new(1, 0, 0, 28)
U.scaleRow.BackgroundTransparency = 1
U.scaleRow.Parent = B.settingsBox
U.scaleList = list(U.scaleRow, 6, true)

S.scaleVals = { { "s", 0.85 }, { "m", 1 }, { "l", 1.15 } }

S.applyScale = function(idx)
    local entry = S.scaleVals[idx] or S.scaleVals[2]
    S.scaleIdx = idx
    U.win.Size = UDim2.fromOffset(math.floor(560 * entry[2]), math.floor(560 * entry[2]))
end

for si, entry in ipairs(S.scaleVals) do
    b = Instance.new("TextButton")
    b.Size = UDim2.fromOffset(44, 28)
    b.BackgroundColor3 = CLR.card
    b.BackgroundTransparency = 0.2
    b.BorderSizePixel = 0
    b.AutoButtonColor = false
    b.Font = Enum.Font.GothamBold
    b.TextSize = 11
    b.TextColor3 = CLR.txt
    b.Text = entry[1]
    b.Parent = U.scaleRow
    corner(b, 7)
    stroke(b, CLR.line, 1)
    b.MouseButton1Click:Connect(function()
        S.applyScale(si)
        S.saveSettings()
    end)
end


-- low-end mode: slower ESP paint and slower invisible/animation re-checks
B.lowEnd = false
S.lowFile = "dragon0nx_lowend.txt"
do
    local ok, v = pcall(function() return readfile(S.lowFile) end)
    if ok and type(v) == "string" and string.find(v, "1") then B.lowEnd = true end
end

U.lowText = Instance.new("TextLabel")
U.lowText.Size = UDim2.new(1, 0, 0, 14)
U.lowText.BackgroundTransparency = 1
U.lowText.Font = Enum.Font.GothamBold
U.lowText.TextSize = 11
U.lowText.TextXAlignment = Enum.TextXAlignment.Left
U.lowText.TextColor3 = CLR.muted
U.lowText.Text = "LOW-END MODE"
U.lowText.Parent = B.settingsBox

U.lowBtn = Instance.new("TextButton")
U.lowBtn.Size = UDim2.new(1, 0, 0, 30)
U.lowBtn.BackgroundColor3 = CLR.card
U.lowBtn.BackgroundTransparency = 0.2
U.lowBtn.BorderSizePixel = 0
U.lowBtn.AutoButtonColor = false
U.lowBtn.Font = Enum.Font.GothamBold
U.lowBtn.TextSize = 11
U.lowBtn.TextColor3 = CLR.pink
U.lowBtn.Text = "low-end mode  -  " .. (B.lowEnd and "on" or "off")
U.lowBtn.Parent = B.settingsBox
corner(U.lowBtn, 8)
stroke(U.lowBtn, CLR.line, 1)
U.lowBtn.MouseButton1Click:Connect(function()
    B.lowEnd = not B.lowEnd
    U.lowBtn.Text = "low-end mode  -  " .. (B.lowEnd and "on" or "off")
    pcall(function() writefile(S.lowFile, B.lowEnd and "1" or "0") end)
end)

-- outsider view: hide everything only this client can see, so whatever is left
-- on screen is exactly what every other player gets
B.outsider = false
S.outsiderLoop = nil
S.outsideFile = "dragon0nx_outsider.txt"

function S.outsiderApply()
    local hide = B.outsider
    if ghost then
        for _, d in ipairs(ghost:GetDescendants()) do
            if d:IsA("BasePart") then
                pcall(function() d.LocalTransparencyModifier = hide and 1 or 0 end)
            end
        end
    end
    for _, rec in ipairs(B.clones or {}) do
        if rec and rec.m then
            for _, d in ipairs(rec.m:GetDescendants()) do
                if d:IsA("BasePart") then
                    pcall(function() d.LocalTransparencyModifier = hide and 1 or 0 end)
                end
            end
        end
    end
    if B.bubbleGui then
        pcall(function() B.bubbleGui.Enabled = (not hide) and B.bubbleOn end)
    end
end

function S.outsiderSet(on)
    B.outsider = on
    if U.outBtn then
        U.outBtn.Text = "outsider view  -  " .. (on and "on" or "off")
        U.outBtn.TextColor3 = on and CLR.pink or CLR.txt
    end
    if B.ver then
        B.ver.Text = "script engine  " .. string.char(183) .. "  " .. HUB_VER
            .. (on and "  " .. string.char(183) .. "  OUTSIDER VIEW"
                or "  " .. string.char(183) .. "  Dragon0nx_ on discord")
    end
    pcall(S.outsiderApply)
    if on and not S.outsiderLoop then
        S.outsiderLoop = task.spawn(function()
            while B.outsider do
                pcall(S.outsiderApply)
                task.wait(0.2)
            end
            S.outsiderLoop = nil
        end)
    end
    pcall(function() writefile(S.outsideFile, on and "1" or "0") end)
end

U.outText = Instance.new("TextLabel")
U.outText.Size = UDim2.new(1, 0, 0, 14)
U.outText.BackgroundTransparency = 1
U.outText.Font = Enum.Font.GothamBold
U.outText.TextSize = 11
U.outText.TextXAlignment = Enum.TextXAlignment.Left
U.outText.TextColor3 = CLR.muted
U.outText.Text = "OUTSIDER VIEW"
U.outText.Parent = B.settingsBox

U.outBtn = Instance.new("TextButton")
U.outBtn.Size = UDim2.new(1, 0, 0, 30)
U.outBtn.BackgroundColor3 = CLR.card
U.outBtn.BackgroundTransparency = 0.2
U.outBtn.BorderSizePixel = 0
U.outBtn.AutoButtonColor = false
U.outBtn.Font = Enum.Font.GothamBold
U.outBtn.TextSize = 11
U.outBtn.TextColor3 = CLR.txt
U.outBtn.Text = "outsider view  -  off"
U.outBtn.Parent = B.settingsBox
corner(U.outBtn, 8)
stroke(U.outBtn, CLR.line, 1)
U.outBtn.MouseButton1Click:Connect(function()
    S.outsiderSet(not B.outsider)
end)

do
    local ok, v = pcall(function() return readfile(S.outsideFile) end)
    if ok and type(v) == "string" and string.find(v, "1") then S.outsiderSet(true) end
end


U.plateText = Instance.new("TextLabel")
U.plateText.Size = UDim2.new(1, 0, 0, 14)
U.plateText.BackgroundTransparency = 1
U.plateText.Font = Enum.Font.GothamBold
U.plateText.TextSize = 11
U.plateText.TextXAlignment = Enum.TextXAlignment.Left
U.plateText.TextColor3 = CLR.muted
U.plateText.Text = "NAME PLATE"
U.plateText.Parent = B.settingsBox

U.plateBtn = Instance.new("TextButton")
U.plateBtn.Size = UDim2.new(1, 0, 0, 30)
U.plateBtn.BackgroundColor3 = CLR.card
U.plateBtn.BackgroundTransparency = 0.2
U.plateBtn.BorderSizePixel = 0
U.plateBtn.AutoButtonColor = false
U.plateBtn.Font = Enum.Font.GothamBold
U.plateBtn.TextSize = 11
U.plateBtn.TextColor3 = CLR.pink
U.plateBtn.Text = "name plate  -  shown"
U.plateBtn.Parent = B.settingsBox
corner(U.plateBtn, 8)
stroke(U.plateBtn, CLR.line, 1)
S.tints[U.plateBtn] = function()
    U.plateBtn.TextColor3 = B.bubbleOn and CLR.pink or CLR.txt
end
U.plateBtn.MouseButton1Click:Connect(function()
    if S.setBubbleOn then S.setBubbleOn(not B.bubbleOn, true) end
end)

U.bubText = Instance.new("TextLabel")
U.bubText.Size = UDim2.new(1, 0, 0, 14)
U.bubText.BackgroundTransparency = 1
U.bubText.Font = Enum.Font.GothamBold
U.bubText.TextSize = 11
U.bubText.TextXAlignment = Enum.TextXAlignment.Left
U.bubText.TextColor3 = CLR.muted
U.bubText.Text = "NAME BUBBLE SIZE"
U.bubText.Parent = B.settingsBox

U.bubRow = Instance.new("Frame")
U.bubRow.Size = UDim2.new(1, 0, 0, 28)
U.bubRow.BackgroundTransparency = 1
U.bubRow.Parent = B.settingsBox
U.bubList = list(U.bubRow, 6, true)

B.bubNames = { "small", "medium", "big" }
for bi, bent in ipairs(S.bubSizes) do
    bash = Instance.new("TextButton")
    bash.Size = UDim2.fromOffset(64, 28)
    bash.BackgroundColor3 = CLR.card
    bash.BackgroundTransparency = 0.2
    bash.BorderSizePixel = 0
    bash.AutoButtonColor = false
    bash.Font = Enum.Font.GothamBold
    bash.TextSize = 11
    bash.TextColor3 = CLR.txt
    bash.Text = B.bubNames[bi] or "?"
    bash.Parent = U.bubRow
    corner(bash, 7)
    stroke(bash, CLR.line, 1)
    bash.MouseButton1Click:Connect(function()
        bubSetSize(bi, true)
    end)
end

U.saveBtn = Instance.new("TextButton")
U.saveBtn.Size = UDim2.new(1, 0, 0, 26)
U.saveBtn.BackgroundColor3 = CLR.pinkDim
U.saveBtn.BorderSizePixel = 0
U.saveBtn.AutoButtonColor = false
U.saveBtn.Font = Enum.Font.GothamBold
U.saveBtn.TextSize = 11
U.saveBtn.TextColor3 = CLR.pink
U.saveBtn.Text = "save everything now"
U.saveBtn.Parent = B.settingsBox
corner(U.saveBtn, 7)
S.tints[U.saveBtn] = function()
    U.saveBtn.BackgroundColor3 = CLR.pinkDim
    U.saveBtn.TextColor3 = CLR.pink
end
U.saveBtn.MouseButton1Click:Connect(function()
    S.saveSettings()
    say("saved", true)
end)

-- search ------------------------------------------------------------
U.searchBox:GetPropertyChangedSignal("Text"):Connect(function()
    local q = string.lower(U.searchBox.Text)
    for _, entry in ipairs(S.commandCards) do
        if q == "" then
            entry.row.Visible = true
        elseif string.find(entry.name, q, 1, true) then
            entry.row.Visible = true
        else
            entry.row.Visible = false
        end
    end
end)

-- drag --------------------------------------------------------------
U.dragging = false
U.dragStart = nil
U.startPos = nil
U.win.Active = true
U.header.Active = true
U.dragLayer = Instance.new("TextButton")
U.dragLayer.Name = "DragLayer"
U.dragLayer.Size = UDim2.new(1, -108, 1, 0)
U.dragLayer.BackgroundTransparency = 1
U.dragLayer.Text = ""
U.dragLayer.ZIndex = 4
U.dragLayer.AutoButtonColor = false
U.dragLayer.Parent = U.header

function beginDrag(mx, my)
    U.dragging = true
    U.dragStart = Vector2.new(mx, my)
    U.startPos = U.win.Position
end

function moveDrag()
    local m = UIS:GetMouseLocation()
    local d = m - U.dragStart
    U.win.Position = UDim2.fromOffset(U.startPos.X.Offset + d.X, U.startPos.Y.Offset + d.Y)
end

U.dragLayer.MouseButton1Down:Connect(function()
    local m = UIS:GetMouseLocation()
    beginDrag(m.X, m.Y)
end)

-- fallback: only when the press missed both the drag layer and the buttons
U.header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        local abs = input.Position
        local topLeft = U.win.AbsolutePosition
        local rel = abs - topLeft
        if rel.X > U.win.AbsoluteSize.X - 108 then return end
        local m = UIS:GetMouseLocation()
        beginDrag(m.X, m.Y)
    end
end)

UIS.InputChanged:Connect(function(input)
    if U.dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        moveDrag()
    end
end)
UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        if U.dragging then S.saveSettings() end
        U.dragging = false
    end
end)

-- keybind -----------------------------------------------------------
S.hideKey = Enum.KeyCode.J
function keyMatches(input)
    if input.UserInputType == Enum.UserInputType.Keyboard or input.UserInputType == Enum.UserInputType.Key then
        return input.KeyCode == S.hideKey
    end
    return false
end
if _G.dragon0nxKeyConn then
    pcall(function() _G.dragon0nxKeyConn:Disconnect() end)
end
_G.dragon0nxKeyConn = UIS.InputBegan:Connect(function(input, processed)
    if processed or B.capturing then return end
    if keyMatches(input) and not S.locked and S.authOK then
        U.win.Visible = not U.win.Visible
    end
end)

-- per-card hotkeys ---------------------------------------------------
if _G.dragon0nxHotkeyConn then
    pcall(function() _G.dragon0nxHotkeyConn:Disconnect() end)
end
_G.dragon0nxHotkeyConn = UIS.InputBegan:Connect(function(input, processed)
    if processed or B.capturing then return end
    if input.UserInputType ~= Enum.UserInputType.Keyboard then return end
    if input.KeyCode == S.hideKey then return end
    if not S.authOK then return end
    local code = input.KeyCode
    for key, bound in pairs(B.hotkeys) do
        if bound == code then
            local fn = S.cardActions[key]
            if fn then
                local ok, err = pcall(fn)
                if not ok then say("hotkey error: " .. tostring(err)) end
            end
            return
        end
    end
end)

B.minBtn.MouseButton1Click:Connect(function()
    S.saveSettings()
    U.win.Visible = false
end)
B.closeBtn.MouseButton1Click:Connect(function()
    S.saveSettings()
    stopFly()
    clearAirPad()
    U.win.Visible = false
end)
-- BindToClose only exists on the server; calling it from a LocalScript throws and
-- used to kill the whole rest of the file, which is why nothing ever got saved.
pcall(function()
    game:BindToClose(function()
        pcall(S.saveSettings)
    end)
end)
task.spawn(function()
    while true do
        task.wait(4)
        if S.booted then pcall(shadeSweep) end
        if S.booted and U.win and S.saveSettings then pcall(S.saveSettings) end
    end
end)

-- WAYPOINTS page ----------------------------------------------------
-- save the spot you are standing on under a name, jump back to it later and
-- delete it when you are done. every game keeps its own list, and the list
-- lives in the same settings file as the rest of the hub so it is still
-- there after a respawn, a rejoin or a reload.
B.wps = {}
B.wpPage = newPage("waypoints")

B.wpBox = Instance.new("ScrollingFrame")
B.wpBox.Name = "Box"
B.wpBox.Size = UDim2.new(1, 0, 1, 0)
B.wpBox.BackgroundTransparency = 1
B.wpBox.BorderSizePixel = 0
B.wpBox.ScrollBarThickness = 3
B.wpBox.ScrollBarImageColor3 = CLR.line
B.wpBox.CanvasSize = UDim2.new(0, 0, 0, 0)
B.wpBox.AutomaticCanvasSize = Enum.AutomaticSize.Y
B.wpBox.Parent = B.wpPage
pad(B.wpBox, 0, 0, 6, 20)
list(B.wpBox, 7)

heading("save this spot", B.wpBox)

B.wpRow = Instance.new("Frame")
B.wpRow.Size = UDim2.new(1, 0, 0, 32)
B.wpRow.BackgroundTransparency = 1
B.wpRow.Parent = B.wpBox

B.wpName = Instance.new("TextBox")
B.wpName.Size = UDim2.new(1, -110, 1, 0)
B.wpName.BackgroundColor3 = CLR.card
B.wpName.BackgroundTransparency = 0.2
B.wpName.BorderSizePixel = 0
B.wpName.Font = Enum.Font.Gotham
B.wpName.TextSize = 12
B.wpName.TextColor3 = CLR.txt
B.wpName.PlaceholderColor3 = Color3.fromRGB(204, 198, 222)
B.wpName.PlaceholderText = "name this spot..."
B.wpName.Text = ""
B.wpName.ClearTextOnFocus = false
B.wpName.TextXAlignment = Enum.TextXAlignment.Left
B.wpName.Parent = B.wpRow
corner(B.wpName, 8)
pad(B.wpName, 10, 0, 8, 0)
table.insert(S.themed, B.wpName)

B.wpSave = Instance.new("TextButton")
B.wpSave.Size = UDim2.fromOffset(100, 32)
B.wpSave.Position = UDim2.new(1, -100, 0, 0)
B.wpSave.BackgroundColor3 = CLR.card
B.wpSave.BackgroundTransparency = 0.15
B.wpSave.BorderSizePixel = 0
B.wpSave.AutoButtonColor = false
B.wpSave.Font = Enum.Font.GothamBold
B.wpSave.TextSize = 11
B.wpSave.TextColor3 = CLR.txt
B.wpSave.Text = "save spot"
B.wpSave.Parent = B.wpRow
corner(B.wpSave, 8)
table.insert(S.themed, B.wpSave)
table.insert(S.themedLines, stroke(B.wpSave, CLR.line, 1))

heading("your waypoints", B.wpBox)

B.wpNote = Instance.new("TextLabel")
B.wpNote.Size = UDim2.new(1, 0, 0, 32)
B.wpNote.BackgroundTransparency = 1
B.wpNote.Font = Enum.Font.Gotham
B.wpNote.TextSize = 11
B.wpNote.TextWrapped = true
B.wpNote.TextXAlignment = Enum.TextXAlignment.Left
B.wpNote.TextYAlignment = Enum.TextYAlignment.Top
B.wpNote.TextColor3 = CLR.muted
B.wpNote.Text = "no waypoints in this game yet - stand where you want to go, type a name above and press save spot"
B.wpNote.Parent = B.wpBox

B.wpList = Instance.new("Frame")
B.wpList.Size = UDim2.new(1, 0, 0, 0)
B.wpList.AutomaticSize = Enum.AutomaticSize.Y
B.wpList.BackgroundTransparency = 1
B.wpList.BorderSizePixel = 0
B.wpList.Parent = B.wpBox
list(B.wpList, 6)

function wpHere()
    local out = {}
    for _, w in ipairs(B.wps) do
        if w.p == nil or w.p == game.PlaceId then table.insert(out, w) end
    end
    return out
end

function wpSaveLine()
    if not B.wps or #B.wps == 0 then return "" end
    local out = {}
    for _, w in ipairs(B.wps) do
        table.insert(out, {
            n = tostring(w.n or "waypoint"),
            p = tonumber(w.p) or game.PlaceId,
            x = math.floor((tonumber(w.x) or 0) * 100) / 100,
            y = math.floor((tonumber(w.y) or 0) * 100) / 100,
            z = math.floor((tonumber(w.z) or 0) * 100) / 100,
            r = math.floor((tonumber(w.r) or 0) * 1000) / 1000,
        })
    end
    local ok, s = pcall(function() return B.HS:JSONEncode(out) end)
    if ok and type(s) == "string" then return s end
    return ""
end

function wpLoad()
    B.wps = {}
    local raw = S.saved and S.saved.wps
    if not raw or raw == "" then return end
    local ok, arr = pcall(function() return B.HS:JSONDecode(raw) end)
    if not ok or type(arr) ~= "table" then return end
    for _, e in ipairs(arr) do
        if type(e) == "table" then
            local x, y, z = tonumber(e.x), tonumber(e.y), tonumber(e.z)
            if x and y and z then
                local nm = tostring(e.n or "waypoint")
                nm = string.gsub(nm, "[%c]", " ")
                if #nm > 22 then nm = string.sub(nm, 1, 22) end
                table.insert(B.wps, {
                    n = nm, p = tonumber(e.p) or game.PlaceId,
                    x = x, y = y, z = z, r = tonumber(e.r) or 0,
                })
            end
        end
    end
end

function wpPruneThemed()
    for i = #S.themed, 1, -1 do
        local v = S.themed[i]
        if typeof(v) == "Instance" and v.Parent == nil then table.remove(S.themed, i) end
    end
    for i = #S.themedLines, 1, -1 do
        local v = S.themedLines[i]
        if typeof(v) == "Instance" and v.Parent == nil then table.remove(S.themedLines, i) end
    end
end

function wpRefresh()
    for _, ch in ipairs(B.wpList:GetChildren()) do
        if not ch:IsA("UIListLayout") then ch:Destroy() end
    end
    pcall(wpPruneThemed)
    local here = wpHere()
    B.wpNote.Visible = (#here == 0)
    for _, w in ipairs(here) do
        local row = Instance.new("Frame")
        row.Size = UDim2.new(1, 0, 0, 38)
        row.BackgroundColor3 = CLR.card
        row.BackgroundTransparency = 0.15
        row.BorderSizePixel = 0
        row.Parent = B.wpList
        corner(row, 8)
        table.insert(S.themed, row)
        table.insert(S.themedLines, stroke(row, CLR.line, 1))

        local nl = Instance.new("TextLabel")
        nl.Size = UDim2.new(1, -140, 0, 16)
        nl.Position = UDim2.fromOffset(12, 3)
        nl.BackgroundTransparency = 1
        nl.Font = Enum.Font.GothamBold
        nl.TextSize = 12
        nl.TextXAlignment = Enum.TextXAlignment.Left
        nl.TextColor3 = CLR.txt
        nl.TextTruncate = Enum.TextTruncate.AtEnd
        nl.Text = tostring(w.n)
        nl.Parent = row

        local cl = Instance.new("TextLabel")
        cl.Size = UDim2.new(1, -140, 0, 14)
        cl.Position = UDim2.fromOffset(12, 19)
        cl.BackgroundTransparency = 1
        cl.Font = Enum.Font.Gotham
        cl.TextSize = 10
        cl.TextXAlignment = Enum.TextXAlignment.Left
        cl.TextColor3 = CLR.muted
        cl.Text = "x " .. tostring(math.floor(w.x + 0.5)) .. "   y " .. tostring(math.floor(w.y + 0.5)) .. "   z " .. tostring(math.floor(w.z + 0.5))
        cl.Parent = row

        local tp = Instance.new("TextButton")
        tp.Size = UDim2.fromOffset(56, 28)
        tp.Position = UDim2.new(1, -126, 0, 5)
        tp.BackgroundColor3 = CLR.card
        tp.BackgroundTransparency = 0.05
        tp.BorderSizePixel = 0
        tp.AutoButtonColor = false
        tp.Font = Enum.Font.GothamBold
        tp.TextSize = 11
        tp.TextColor3 = CLR.txt
        tp.Text = "tp"
        tp.Parent = row
        corner(tp, 7)
        table.insert(S.themed, tp)
        table.insert(S.themedLines, stroke(tp, CLR.line, 1))
        tp.MouseButton1Click:Connect(function() wpGo(w) end)

        local del = Instance.new("TextButton")
        del.Size = UDim2.fromOffset(64, 28)
        del.Position = UDim2.new(1, -66, 0, 5)
        del.BackgroundColor3 = CLR.card
        del.BackgroundTransparency = 0.05
        del.BorderSizePixel = 0
        del.AutoButtonColor = false
        del.Font = Enum.Font.GothamBold
        del.TextSize = 11
        del.TextColor3 = CLR.muted
        del.Text = "delete"
        del.Parent = row
        corner(del, 7)
        table.insert(S.themed, del)
        table.insert(S.themedLines, stroke(del, CLR.line, 1))
        local armed = false
        del.MouseButton1Click:Connect(function()
            if not armed then
                armed = true
                del.Text = "sure?"
                del.TextColor3 = CLR.red
                task.delay(3, function()
                    if armed and del.Parent then
                        armed = false
                        del.Text = "delete"
                        del.TextColor3 = CLR.muted
                    end
                end)
                return
            end
            wpDelete(w)
        end)
    end
end

function wpAdd(rawName)
    local c = LP.Character
    local root = c and c:FindFirstChild("HumanoidRootPart")
    if not root then say("no character", false) return end
    if #B.wps >= 40 then say("waypoint list is full (40)", false) return end
    local nm = tostring(rawName or "")
    nm = string.gsub(nm, "[%c]", " ")
    nm = string.match(nm, "^%s*(.-)%s*$") or ""
    if #nm > 22 then nm = string.sub(nm, 1, 22) end
    if nm == "" then
        local used = {}
        for _, w in ipairs(B.wps) do used[string.lower(tostring(w.n or ""))] = true end
        local k = 1
        while used["waypoint " .. tostring(k)] do k = k + 1 end
        nm = "waypoint " .. tostring(k)
    end
    local x, y, z = root.Position.X, root.Position.Y, root.Position.Z
    if B.invisActive then
        y = B.invisBaseY or ((B.invisHoldY or y) + (B.INV_DEPTH or 0))
    end
    local lk = root.CFrame.LookVector
    local yaw = 0
    if lk.X * lk.X + lk.Z * lk.Z > 0.0001 then yaw = math.atan2(-lk.X, -lk.Z) end
    table.insert(B.wps, { n = nm, p = game.PlaceId, x = x, y = y, z = z, r = yaw })
    B.wpName.Text = ""
    if S.saveSettings then pcall(S.saveSettings) end
    pcall(wpRefresh)
    say("saved waypoint: " .. nm, true)
end

function wpGo(w)
    if not w then return end
    local c = LP.Character
    local root = c and c:FindFirstChild("HumanoidRootPart")
    if not root then say("no character", false) return end
    -- remember every cheat that is on, so each one can go straight back on
    -- at the spot we land on instead of being left switched off
    local wasInvis = B.invisActive and true or false
    local wasFly = S.flying and true or false
    local wasSpy = B.spyTarget
    local wasMv = {}
    for p, st in pairs(B.mv or {}) do
        table.insert(wasMv, { p = p, kind = st.kind })
    end
    -- the hooks that pin the body do not survive a jump, so let each of
    -- them put the body back down first and then move to the saved spot
    if wasSpy then pcall(stopSpy, false) end
    if B.invisActive then pcall(function() setInvisible(false) end) end
    if S.flying then pcall(stopFly) end
    if B.mvClear then pcall(B.mvClear) end
    c = LP.Character
    root = c and c:FindFirstChild("HumanoidRootPart")
    if not root then say("no character", false) return end
    local cf = CFrame.new(w.x, w.y, w.z) * CFrame.Angles(0, tonumber(w.r) or 0, 0)
    local moved = false
    if c.PivotTo then moved = pcall(function() c:PivotTo(cf) end) end
    if not moved then moved = pcall(function() root.CFrame = cf end) end
    if moved then
        pcall(function()
            root.AssemblyLinearVelocity = Vector3.zero
            root.AssemblyAngularVelocity = Vector3.zero
        end)
        -- everything that was on goes straight back on at the new spot:
        -- orbit / sit / scare / backpack first, then spy, then invisible,
        -- and the fly card last so the new body is the one that flies
        if #wasMv > 0 then
            for _, e in ipairs(wasMv) do pcall(mvStart, e.p, e.kind, true) end
        elseif wasSpy then
            pcall(startSpy, wasSpy)
        elseif wasInvis then
            pcall(setInvisible, true)
        end
        if wasFly then pcall(startFly) end
    end
    say(moved and ("teleported to " .. tostring(w.n)) or "teleport failed - try again", moved)
end

function wpDelete(w)
    for i, v in ipairs(B.wps) do
        if v == w then table.remove(B.wps, i) break end
    end
    if S.saveSettings then pcall(S.saveSettings) end
    pcall(wpRefresh)
    say("waypoint deleted", true)
end

B.wpSave.MouseButton1Click:Connect(function() wpAdd(B.wpName.Text) end)
B.wpName.FocusLost:Connect(function(enter)
    if enter then wpAdd(B.wpName.Text) end
end)

wpLoad()
pcall(wpRefresh)

-- the list is rebuilt every time the tab is opened, so a spot added or
-- deleted from anywhere else (or in another game) never shows stale rows
local wpShowPage = showPage
function showPage(name)
    wpShowPage(name)
    if name == "waypoints" then pcall(wpRefresh) end
end

-- DEV page (owner only) ---------------------------------------------
S.peers = {}
S.peerRows = {}

if S.owner then
    devPage = newPage("dev")
    devBox = Instance.new("ScrollingFrame")
    devBox.Size = UDim2.new(1, 0, 1, 0)
    devBox.BackgroundTransparency = 1
    devBox.BorderSizePixel = 0
    devBox.ScrollBarThickness = 3
    devBox.ScrollBarImageColor3 = CLR.line
    devBox.CanvasSize = UDim2.new(0, 0, 0, 0)
    devBox.AutomaticCanvasSize = Enum.AutomaticSize.Y
    devBox.Parent = devPage
    pad(devBox, 0, 0, 6, 0)
    list(devBox, 7)
    S.devBox = devBox

    -- approval list: everyone else waits here for the dev's check mark
    S.authWrap = Instance.new("Frame")
    S.authWrap.Size = UDim2.new(1, 0, 0, 0)
    S.authWrap.AutomaticSize = Enum.AutomaticSize.Y
    S.authWrap.BackgroundTransparency = 1
    S.authWrap.BorderSizePixel = 0
    S.authWrap.Parent = devBox
    list(S.authWrap, 6)

    S.authDevNote = Instance.new("TextLabel")
    S.authDevNote.Size = UDim2.new(1, 0, 0, 16)
    S.authDevNote.BackgroundTransparency = 1
    S.authDevNote.Font = Enum.Font.Gotham
    S.authDevNote.TextSize = 11
    S.authDevNote.TextXAlignment = Enum.TextXAlignment.Left
    S.authDevNote.TextColor3 = CLR.muted
    S.authDevNote.Text = "checking who is asking..."
    S.authDevNote.Parent = devBox

    heading("other hub users", devBox)
    S.devNote = Instance.new("TextLabel")
    S.devNote.Size = UDim2.new(1, 0, 0, 16)
    S.devNote.BackgroundTransparency = 1
    S.devNote.Font = Enum.Font.Gotham
    S.devNote.TextSize = 11
    S.devNote.TextXAlignment = Enum.TextXAlignment.Left
    S.devNote.TextColor3 = CLR.muted
    S.devNote.Text = "scanning this server..."
    S.devNote.Parent = devBox

    S.devList = Instance.new("Frame")
    S.devList.Size = UDim2.new(1, 0, 0, 0)
    S.devList.AutomaticSize = Enum.AutomaticSize.Y
    S.devList.BackgroundTransparency = 1
    S.devList.BorderSizePixel = 0
    S.devList.Parent = devBox
    list(S.devList, 6)

    S.devVerdict = {}

    -- an answer is repeated a few times, because one chat line can be missed
    S.devTell = function(plr, tag)
        task.spawn(function()
            for _ = 1, 3 do
                if S.broadcast then pcall(S.broadcast, tag .. tostring(plr.UserId)) end
                task.wait(1.5)
            end
        end)
    end

    S.devLetIn = function(plr)
        local id = tostring(plr.UserId)
        S.devVerdict[id] = "o"
        S.authStatus = S.authStatus or {}
        S.authStatus[id] = "o"
        S.devTell(plr, ".d0nxok ")
        S.devTell(plr, ".d0nxon ")
        if S.authPush then pcall(S.authPush, id, "o") end
        pcall(say, "let " .. tostring(plr.DisplayName) .. " in", true)
        if S.rebuildDev then pcall(S.rebuildDev) end
    end

    S.devBlock = function(plr)
        local id = tostring(plr.UserId)
        S.devVerdict[id] = "x"
        S.authStatus = S.authStatus or {}
        S.authStatus[id] = "x"
        S.devTell(plr, ".d0nxno ")
        if S.authPush then pcall(S.authPush, id, "x") end
        pcall(say, "blocked " .. tostring(plr.DisplayName), false)
        if S.rebuildDev then pcall(S.rebuildDev) end
    end

    S.rebuildDev = function()
        for _, r in ipairs(S.peerRows) do pcall(function() r:Destroy() end) end
        S.peerRows = {}
        local found = {}
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LP then table.insert(found, plr) end
        end
        table.sort(found, function(a, b)
            local av = S.devVerdict[tostring(a.UserId)]
            local bv = S.devVerdict[tostring(b.UserId)]
            if av ~= bv then return av == "o" end
            return string.lower(a.Name) < string.lower(b.Name)
        end)
        for _, plr in ipairs(found) do
            local id = tostring(plr.UserId)
            local v = S.devVerdict[id]
            local row = Instance.new("Frame")
            row.Size = UDim2.new(1, 0, 0, 40)
            row.BackgroundColor3 = CLR.card
            row.BackgroundTransparency = 0.15
            row.BorderSizePixel = 0
            row.Parent = S.devList
            corner(row, 7)
            if v == "o" then stroke(row, CLR.green, 1) else stroke(row, CLR.line, 1) end
            table.insert(S.peerRows, row)

            local nm = Instance.new("TextLabel")
            nm.Size = UDim2.new(1, -172, 0, 15)
            nm.Position = UDim2.fromOffset(10, 4)
            nm.BackgroundTransparency = 1
            nm.Font = Enum.Font.GothamBold
            nm.TextSize = 12
            nm.TextXAlignment = Enum.TextXAlignment.Left
            nm.TextTruncate = Enum.TextTruncate.AtEnd
            nm.TextColor3 = CLR.txt
            nm.Text = tostring(plr.DisplayName) .. "  (@" .. tostring(plr.Name) .. ")"
            nm.Parent = row

            local sub = Instance.new("TextLabel")
            sub.Size = UDim2.new(1, -172, 0, 12)
            sub.Position = UDim2.fromOffset(10, 21)
            sub.BackgroundTransparency = 1
            sub.Font = Enum.Font.Gotham
            sub.TextSize = 11
            sub.TextXAlignment = Enum.TextXAlignment.Left
            sub.TextTruncate = Enum.TextTruncate.AtEnd
            sub.Parent = row
            if v == "o" then
                sub.Text = "✓ allowed - can use the script"
                sub.TextColor3 = CLR.green
            elseif v == "x" then
                sub.Text = "✗ blocked - waiting box stays shut"
                sub.TextColor3 = CLR.red
            elseif S.peers[plr] then
                sub.Text = "hub is running - waiting for your answer"
                sub.TextColor3 = CLR.txt
            else
                sub.Text = "in this server - running the hub?"
                sub.TextColor3 = CLR.muted
            end

            local function devBtn(txt, w, off, col, fn)
                local b = Instance.new("TextButton")
                b.Size = UDim2.fromOffset(w, 26)
                b.Position = UDim2.new(1, off, 0, 7)
                b.BackgroundColor3 = CLR.card
                b.BackgroundTransparency = 0.35
                b.BorderSizePixel = 0
                b.AutoButtonColor = false
                b.Font = Enum.Font.GothamBold
                b.TextSize = 12
                b.TextColor3 = col
                b.Text = txt
                b.Parent = row
                corner(b, 6)
                stroke(b, CLR.line, 1)
                b.MouseButton1Click:Connect(fn)
                return b
            end

            devBtn("view", 42, -164, CLR.txt, function() openProfile(plr) end)
            devBtn("✓", 30, -118, CLR.green, function() S.devLetIn(plr) end)
            devBtn("✗", 30, -84, CLR.red, function() S.devBlock(plr) end)
        end
        if #found == 0 then
            S.devNote.Text = "you are alone in this server"
        else
            local nAllowed, nBlocked = 0, 0
            for _, plr in ipairs(found) do
                local v = S.devVerdict[tostring(plr.UserId)]
                if v == "o" then nAllowed = nAllowed + 1 elseif v == "x" then nBlocked = nBlocked + 1 end
            end
            S.devNote.Text = #found .. " other player(s) here  -  " .. nAllowed .. " let in  -  " .. nBlocked .. " blocked"
        end
    end

    U.devRefresh = Instance.new("TextButton")
    U.devRefresh.Size = UDim2.new(1, 0, 0, 28)
    U.devRefresh.BackgroundColor3 = CLR.card
    U.devRefresh.BackgroundTransparency = 0.2
    U.devRefresh.BorderSizePixel = 0
    U.devRefresh.AutoButtonColor = false
    U.devRefresh.Font = Enum.Font.GothamBold
    U.devRefresh.TextSize = 11
    U.devRefresh.TextColor3 = CLR.txt
    U.devRefresh.Text = "scan again"
    U.devRefresh.Parent = devBox
    corner(U.devRefresh, 7)
    stroke(U.devRefresh, CLR.line, 1)
    U.devRefresh.MouseButton1Click:Connect(function()
        if S.broadcast then S.broadcast(".d0nx " .. tostring(LP.UserId)) end
        if S.rebuildDev then S.rebuildDev() end
        task.spawn(function()
            if S.authFetch then
                local okf, fres = pcall(S.authFetch)
                if okf and fres and S.authDraw then pcall(S.authDraw) end
            end
            if S.rebuildDev then pcall(S.rebuildDev) end
        end)
    end)

    heading("restore everyone", devBox)
    U.devOn = Instance.new("TextButton")
    U.devOn.Size = UDim2.new(1, 0, 0, 28)
    U.devOn.BackgroundColor3 = CLR.card
    U.devOn.BackgroundTransparency = 0.2
    U.devOn.BorderSizePixel = 0
    U.devOn.AutoButtonColor = false
    U.devOn.Font = Enum.Font.GothamBold
    U.devOn.TextSize = 11
    U.devOn.TextColor3 = CLR.txt
    U.devOn.Text = "let everyone back in"
    U.devOn.Parent = devBox
    corner(U.devOn, 7)
    stroke(U.devOn, CLR.line, 1)
    U.devOn.MouseButton1Click:Connect(function()
        for plr in pairs(S.peers) do
            if plr and plr.Parent then
                S.broadcast(".d0nxon " .. tostring(plr.UserId))
            end
        end
        say("restored", true)
    end)
end

-- presence ----------------------------------------------------------
S.broadcast = function(tag)
    pcall(function() LP:Chat(tag) end)
end

S.onChat = function(plr, msg)
    local m = string.lower(msg)
    if string.sub(m, 1, 8) == ".d0nxoff" then
        local id = string.sub(m, 9)
        if id == tostring(LP.UserId) and not S.owner then
            S.locked = true
            U.win.Visible = false
            if S.authDeny then pcall(S.authDeny) end
            say("disabled by dev")
        end
        return
    end
    if string.sub(m, 1, 7) == ".d0nxok" then
        local id = string.sub(m, 8)
        if id == tostring(LP.UserId) and not S.owner then
            S.locked = false
            if S.authGrant then pcall(S.authGrant) end
        end
        return
    end
    if string.sub(m, 1, 7) == ".d0nxno" then
        local id = string.sub(m, 8)
        if id == tostring(LP.UserId) and not S.owner then
            if S.authDeny then pcall(S.authDeny) end
        end
        return
    end
    if string.sub(m, 1, 7) == ".d0nxon" then
        local id = string.sub(m, 8)
        if id == tostring(LP.UserId) and not S.owner then
            S.locked = false
            if S.authGrant then pcall(S.authGrant) end
        end
        return
    end
    if string.sub(m, 1, 5) ~= ".d0nx" then return end
    if plr == LP then return end
    S.peers[plr] = true
    if S.owner and S.rebuildDev then S.rebuildDev() end
end

for _, plr in ipairs(Players:GetPlayers()) do
    plr.Chatted:Connect(S.onChat)
end
Players.PlayerAdded:Connect(function(plr)
    plr.Chatted:Connect(S.onChat)
    if S.rebuildDev then pcall(S.rebuildDev) end
end)
Players.PlayerRemoving:Connect(function(plr)
    S.peers[plr] = nil
    if S.rebuildDev then pcall(S.rebuildDev) end
end)

task.spawn(function()
    while true do
        if S.owner and U.devBox and U.devBox.Parent and U.devBox.Parent.Visible and U.win.Visible then
            if S.broadcast then pcall(S.broadcast, ".d0nx " .. tostring(LP.UserId)) end
            if S.rebuildDev then pcall(S.rebuildDev) end
        end
        task.wait(9)
    end
end)

-- AUTH (dev-approved whitelist) --------------------------------------
-- Everyone except the dev starts on a black box and waits for the dev
-- to press the check mark in the DEV tab. The shared list lives in a
-- small public JSON store (mantledb.sh) that both clients can reach.
S.authRoot = "https://mantledb.sh/v2"
S.authNS = "dragon0nx-hub"
S.authOK = S.owner and true or false
S.authUsers = {}
S.authStatus = {}
S.authRows = {}

S.authHttp = function(method, url, body)
    if method == "GET" then
        url = url .. (string.find(url, "?", 1, true) and "&" or "?") .. "cb=" .. tostring(os.time()) .. tostring(math.random(100, 999))
    end
    local fn = (syn and syn.request) or (http and http.request) or http_request or request
    if fn then
        local ok, r = pcall(fn, {
            Url = url,
            Method = method,
            Body = body and B.HS:JSONEncode(body) or nil,
            Headers = { ["Content-Type"] = "application/json", ["Accept"] = "application/json" },
        })
        if ok and type(r) == "table" and type(r.Body) == "string" and #r.Body > 0 then
            return r.Body
        end
    end
    if method == "GET" then
        local ok, raw = pcall(function() return game:HttpGet(url) end)
        if ok and type(raw) == "string" and #raw > 0 then return raw end
    end
    return nil
end

S.authDecode = function(raw)
    if type(raw) ~= "string" or #raw == 0 then return nil end
    local ok, d = pcall(function() return B.HS:JSONDecode(raw) end)
    if ok and type(d) == "table" then return d end
    return nil
end

-- the export reply can arrive in a few shapes; pull out path -> record
S.authNorm = function(d)
    local map = {}
    if type(d) ~= "table" then return map end
    local cand = d
    if type(d.entries) == "table" then cand = d.entries end
    for k, v in pairs(cand) do
        if type(k) == "string" and type(v) == "table" then map[k] = v end
    end
    for _, it in ipairs(cand) do
        if type(it) == "table" and type(it.path) == "string" then
            local rec = it.data or it.value or it.json or it
            if type(rec) == "string" then rec = S.authDecode(rec) end
            if type(rec) == "table" then map[it.path] = rec end
        end
    end
    return map
end

S.authFace = function(main, sub, col)
    if not S.lockFrame then return end
    if main and S.lockStat then
        S.lockStat.Text = main
        S.lockStat.TextColor3 = col or CLR.txt
    end
    if sub and S.lockSub then S.lockSub.Text = sub end
end

S.authBuildLock = function()
    local lk = Instance.new("Frame")
    lk.Name = "ApprovalBox"
    lk.Size = UDim2.fromOffset(306, 172)
    lk.Position = UDim2.new(0.5, -153, 0.5, -86)
    lk.BackgroundColor3 = CLR.bg
    lk.BorderSizePixel = 0
    lk.Active = true
    lk.Parent = B.gui
    corner(lk, 12)
    stroke(lk, CLR.pink, 1)

    local logo = Instance.new("Frame")
    logo.Size = UDim2.fromOffset(34, 34)
    logo.Position = UDim2.fromOffset(16, 14)
    logo.BackgroundTransparency = 1
    logo.BorderSizePixel = 0
    logo.Parent = lk
    corner(logo, 8)
    stroke(logo, CLR.pink, 1)

    local dl = Instance.new("TextLabel")
    dl.Size = UDim2.new(1, 0, 1, 0)
    dl.BackgroundTransparency = 1
    dl.Font = Enum.Font.GothamBold
    dl.TextSize = 18
    dl.TextColor3 = CLR.pink
    dl.Text = "o"
    dl.Parent = logo

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, -70, 0, 18)
    title.Position = UDim2.fromOffset(60, 14)
    title.BackgroundTransparency = 1
    title.Font = Enum.Font.GothamBold
    title.TextSize = 14
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.TextColor3 = CLR.txt
    title.Text = "Onyx"
    title.Parent = lk

    local who = Instance.new("TextLabel")
    who.Size = UDim2.new(1, -70, 0, 14)
    who.Position = UDim2.fromOffset(60, 33)
    who.BackgroundTransparency = 1
    who.Font = Enum.Font.Gotham
    who.TextSize = 11
    who.TextXAlignment = Enum.TextXAlignment.Left
    who.TextColor3 = CLR.muted
    who.Text = "@" .. tostring(LP.Name)
    who.Parent = lk

    S.lockStat = Instance.new("TextLabel")
    S.lockStat.Size = UDim2.new(1, -32, 0, 40)
    S.lockStat.Position = UDim2.fromOffset(16, 62)
    S.lockStat.BackgroundTransparency = 1
    S.lockStat.Font = Enum.Font.GothamBold
    S.lockStat.TextSize = 12
    S.lockStat.TextWrapped = true
    S.lockStat.TextXAlignment = Enum.TextXAlignment.Left
    S.lockStat.TextYAlignment = Enum.TextYAlignment.Top
    S.lockStat.TextColor3 = CLR.txt
    S.lockStat.Text = "waiting for Onyx to let you in..."
    S.lockStat.Parent = lk

    S.lockSub = Instance.new("TextLabel")
    S.lockSub.Size = UDim2.new(1, -32, 0, 34)
    S.lockSub.Position = UDim2.fromOffset(16, 112)
    S.lockSub.BackgroundTransparency = 1
    S.lockSub.Font = Enum.Font.Gotham
    S.lockSub.TextSize = 11
    S.lockSub.TextWrapped = true
    S.lockSub.TextXAlignment = Enum.TextXAlignment.Left
    S.lockSub.TextYAlignment = Enum.TextYAlignment.Top
    S.lockSub.TextColor3 = CLR.muted
    S.lockSub.Text = "this box unlocks the second they press the check mark in the DEV tab"
    S.lockSub.Parent = lk

    S.lockFrame = lk
end

S.authBeat = function()
    if S.owner then return end
    S.authHttp("POST", S.authRoot .. "/" .. S.authNS .. "/users/" .. tostring(LP.UserId), {
        n = tostring(LP.DisplayName or LP.Name),
        u = tostring(LP.Name),
        t = os.time(),
    })
end

S.authPoll = function()
    if S.owner then return end
    local d = S.authDecode(S.authHttp("GET", S.authRoot .. "/" .. S.authNS .. "/status"))
    if not d then
        if not S.authOK then
            S.authFace("waiting for Onyx to let you in...", "approval list is not answering - still trying", CLR.txt)
        end
        return
    end
    local st = d[tostring(LP.UserId)]
    if st == "o" then
        if not S.authOK then
            if S.authGrant then pcall(S.authGrant) else
                S.authOK = true
                if S.lockFrame then S.lockFrame.Visible = false end
                if U.win then U.win.Visible = true end
            end
        end
    elseif st == "x" then
        if S.authOK then
            S.authOK = false
            if U.win then U.win.Visible = false end
            pcall(function() if profPanel then profPanel.Visible = false end end)
            S.authFace("Onyx has taken it away", "ask them for access again - this box checks on its own", CLR.red)
            print("dragon0nx: access taken away")
        else
            S.authFace("not accepted", "Onyx has not let you in - still watching for the check mark", CLR.red)
        end
    else
        if not S.authOK then
            S.authFace("waiting for Onyx to let you in...", "this box unlocks the second they press the check mark", CLR.txt)
        end
    end
end

S.authGrant = function()
    local first = not S.authOK
    S.authOK = true
    S.locked = false
    if S.lockFrame then S.lockFrame.Visible = false end
    if U.win then U.win.Visible = true end
    if first then
        pcall(say, "approved - welcome", true)
        print("dragon0nx: approved - the menu is open")
    end
end

S.authDeny = function()
    S.authOK = false
    S.locked = true
    if U.win then U.win.Visible = false end
    if not S.lockFrame then
        if S.authBuildLock then pcall(S.authBuildLock) end
    end
    if S.lockFrame then S.lockFrame.Visible = true end
    S.authFace("not accepted", "Onyx has not let you in - still watching for the check mark", CLR.red)
end

S.authStart = function()
    if S.owner then return end
    S.authBuildLock()
    if U.win then U.win.Visible = false end
    task.spawn(function()
        S.authBeat()
        if S.broadcast then pcall(S.broadcast, ".d0nx " .. tostring(LP.UserId)) end
        S.authPoll()
        local n = 0
        while true do
            n = n + 1
            if S.authOK then
                task.wait(25)
                if S.broadcast then pcall(S.broadcast, ".d0nx " .. tostring(LP.UserId)) end
                if n % 2 == 0 then S.authBeat() end
                S.authPoll()
            else
                task.wait(n <= 10 and 5 or 15)
                if S.broadcast then pcall(S.broadcast, ".d0nx " .. tostring(LP.UserId)) end
                if n % 2 == 0 then S.authBeat() end
                S.authPoll()
            end
        end
    end)
end

S.authPush = function(id, v)
    S.authStatus = S.authStatus or {}
    S.authStatus[tostring(id)] = v
    local body = {}
    for k, x in pairs(S.authStatus) do
        if type(k) == "string" and (x == "o" or x == "x") then body[k] = x end
    end
    S.authHttp("POST", S.authRoot .. "/" .. S.authNS .. "/status", body)
end

S.authMark = function(id, v)
    if S.devVerdict then S.devVerdict[tostring(id)] = v end
    if S.rebuildDev then pcall(S.rebuildDev) end
    for _, u in ipairs(S.authUsers or {}) do
        if u.id == id then u.s = v end
    end
    if S.authDraw then S.authDraw() end
end

S.authAgo = function(t)
    if not t or t <= 0 then return "never seen" end
    local d = math.max(0, os.time() - t)
    if d < 100 then return "online now" end
    if d < 3600 then return "last seen " .. math.floor(d / 60) .. "m ago" end
    if d < 86400 then return "last seen " .. math.floor(d / 3600) .. "h ago" end
    return "last seen " .. math.floor(d / 86400) .. "d ago"
end

S.authFetch = function()
    if not S.owner then return false end
    local map = nil
    local d = S.authDecode(S.authHttp("GET", S.authRoot .. "/export/" .. S.authNS))
    if d then map = S.authNorm(d) end
    if map == nil then
        local ld = S.authDecode(S.authHttp("GET", S.authRoot .. "/list/" .. S.authNS))
        if ld and type(ld.entries) == "table" then
            map = {}
            for _, it in ipairs(ld.entries) do
                local pth = type(it) == "table" and it.path or nil
                if pth == "status" then
                    local sd = S.authDecode(S.authHttp("GET", S.authRoot .. "/" .. S.authNS .. "/status"))
                    if sd then map.status = sd end
                elseif pth and string.find(pth, "^users/") then
                    local ud = S.authDecode(S.authHttp("GET", S.authRoot .. "/" .. S.authNS .. "/" .. pth))
                    if ud then map[pth] = ud end
                end
            end
        end
    end
    if map == nil then
        if S.authDevNote then S.authDevNote.Text = "no answer from the approval list - retrying" end
        return false
    end
    local st = map.status
    if type(st) ~= "table" then st = {} end
    local statuses = {}
    for k, v in pairs(st) do
        if v == "o" or v == "x" then statuses[tostring(k)] = v end
    end
    S.authStatus = statuses
    local out = {}
    for pth, rec in pairs(map) do
        local id = string.match(pth, "^users/(%d+)$")
        if id and type(rec) == "table" then
            table.insert(out, {
                id = id,
                n = tostring(rec.n or rec.u or ("user " .. id)),
                u = tostring(rec.u or ""),
                t = tonumber(rec.t) or 0,
                s = statuses[id] or "w",
            })
        end
    end
    table.sort(out, function(a, b) return (a.t or 0) > (b.t or 0) end)
    S.authUsers = out
    return true
end

S.authDraw = function()
    local wrap = S.authWrap
    if not wrap then return end
    for _, r in ipairs(S.authRows or {}) do pcall(function() r:Destroy() end) end
    S.authRows = {}
    local function keep(ob) table.insert(S.authRows, ob) return ob end

    local waits, onl, off, nos = {}, {}, {}, {}
    for _, u in ipairs(S.authUsers or {}) do
        if u.s == "o" then
            if S.authAgo(u.t) == "online now" then table.insert(onl, u)
            else table.insert(off, u) end
        elseif u.s == "x" then table.insert(nos, u)
        else table.insert(waits, u) end
    end

    local function rowFor(u, kind)
        local row = Instance.new("Frame")
        row.Size = UDim2.new(1, 0, 0, 36)
        row.BackgroundColor3 = CLR.card
        row.BackgroundTransparency = 0.15
        row.BorderSizePixel = 0
        row.Parent = wrap
        corner(row, 7)
        stroke(row, CLR.line, 1)
        keep(row)

        local nm = Instance.new("TextLabel")
        nm.Size = UDim2.new(1, -118, 0, 15)
        nm.Position = UDim2.fromOffset(10, 3)
        nm.BackgroundTransparency = 1
        nm.Font = Enum.Font.GothamBold
        nm.TextSize = 11
        nm.TextXAlignment = Enum.TextXAlignment.Left
        nm.TextColor3 = CLR.txt
        nm.TextTruncate = Enum.TextTruncate.AtEnd
        nm.Text = u.n .. (u.u ~= "" and (" (@" .. u.u .. ")") or "")
        nm.Parent = row

        local sub = Instance.new("TextLabel")
        sub.Size = UDim2.new(1, -118, 0, 12)
        sub.Position = UDim2.fromOffset(10, 19)
        sub.BackgroundTransparency = 1
        sub.Font = Enum.Font.Gotham
        sub.TextSize = 11
        sub.TextXAlignment = Enum.TextXAlignment.Left
        sub.TextColor3 = CLR.muted
        sub.Parent = row

        local function mkBtn(txt, w, off, col, fn)
            local b = Instance.new("TextButton")
            b.Size = UDim2.fromOffset(w, 36)
            b.Position = UDim2.new(1, off, 0, 0)
            b.BackgroundTransparency = 1
            b.BorderSizePixel = 0
            b.AutoButtonColor = false
            b.Font = Enum.Font.GothamBold
            b.TextSize = 11
            b.TextColor3 = col
            b.Text = txt
            b.Parent = row
            b.MouseButton1Click:Connect(fn)
            return b
        end

        if kind == "wait" then
            sub.Text = "wants in - waiting for your answer"
            mkBtn("✓ let in", 52, -100, CLR.green, function()
                S.authPush(u.id, "o"); S.authMark(u.id, "o")
            end)
            mkBtn("✗ no", 42, -46, CLR.red, function()
                S.authPush(u.id, "x"); S.authMark(u.id, "x")
            end)
        elseif kind == "on" then
            sub.Text = "online now - using the script"
            sub.TextColor3 = CLR.green
            mkBtn("take away", 66, -70, CLR.red, function()
                S.authPush(u.id, "x"); S.authMark(u.id, "x")
            end)
        elseif kind == "off" then
            sub.Text = S.authAgo(u.t) .. " - not running the script"
            mkBtn("take away", 66, -70, CLR.red, function()
                S.authPush(u.id, "x"); S.authMark(u.id, "x")
            end)
        else
            sub.Text = "blocked by you"
            mkBtn("let in", 48, -52, CLR.green, function()
                S.authPush(u.id, "o"); S.authMark(u.id, "o")
            end)
        end
        return row
    end

    if #waits > 0 then
        keep(heading("asking to join", wrap))
        for _, u in ipairs(waits) do rowFor(u, "wait") end
    end
    if #onl > 0 then
        keep(heading("online now", wrap))
        for _, u in ipairs(onl) do rowFor(u, "on") end
    end
    if #off > 0 then
        keep(heading("offline", wrap))
        for _, u in ipairs(off) do rowFor(u, "off") end
    end
    if #nos > 0 then
        keep(heading("blocked by you", wrap))
        for _, u in ipairs(nos) do rowFor(u, "no") end
    end
    if S.authDevNote then
        if #waits + #onl + #off + #nos == 0 then
            S.authDevNote.Text = "no one has opened the script yet"
        else
            S.authDevNote.Text = #waits .. " waiting  -  " .. #onl .. " online  -  " .. #off .. " offline  -  " .. #nos .. " blocked"
        end
    end
end

if S.owner then
    task.spawn(function()
        while true do
            local vis = U.devBox and U.devBox.Parent and U.devBox.Parent.Visible and U.win.Visible
            if vis then
                if S.authFetch then
                    local okf, fres = pcall(S.authFetch)
                    if okf and fres then pcall(S.authDraw) end
                end
            end
            task.wait(4)
        end
    end)
else
    S.authStart()
end

-- boot --------------------------------------------------------------
function boot()
    if U.win then U.win.Visible = true end
    STAGE = "boot: favorites"
    pcall(showPage, "favorites")
    pcall(rebuildFavorites)
    S.themeIdx = math.clamp(tonumber(S.saved.theme) or 1, 1, #B.ACCENTS)
    applyTheme(S.themeIdx)
    local savedTheme = S.parseHex(S.saved.themehex)
    if savedTheme then applyTheme(nil, savedTheme) end
    S.themeSlider.set(S.nearestF(CLR.pink))
    S.bgSlider.set(S.nearestF(CLR.bg, S.rampColDark))
    S.lineSlider.set(S.nearestF(CLR.hexline))
    S.restoreLook()
    S.paintCards()
    pcall(shadeSweep)
    local bidx = 2
    for bkey, bent in ipairs(S.bubSizes) do
        if bent[1] == S.saved.bubsize then bidx = bkey end
    end
    bubSetSize(bidx, false)
    if bubbleRow and S.setBubbleOn then
        S.setBubbleOn(S.saved.bubble ~= "0", false)
    end
    if plateRow and S.setPlates then
        S.setPlates(S.saved.plates ~= "0", false)
    end
    if faceRow and S.setFaceMe then
        S.setFaceMe(S.saved.faceme == "1", false)
    end
    S.booted = true
    if next(S.saved) then print("dragon0nx: settings restored from disk") end
    STAGE = "boot: players"
    pcall(buildPlayers)
    STAGE = "boot: apply"
    pcall(applyAll)
    STAGE = "boot done"
end

booted, bootErr = pcall(boot)
if not booted then
    warn("dragon0nx: startup problem at [" .. tostring(STAGE) .. "] - " .. tostring(bootErr))
end
if S.owner and U.win then U.win.Visible = true end
S.booted = true
pcall(function()
    if not B.hitboxOn then setHitbox(false) else pcall(applyHitbox) end
end)

LP.CharacterAdded:Connect(function()
    task.wait(1.2)
    B.wornTryOn = nil
    pcall(applyAll)
    pcall(applyHitbox)
    pcall(function()
        local rh = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
        if rh then rh.AutoRotate = true end
    end)
    if B.zoomOn then pcall(setZoomX2, true) end
    if NOFLY then pcall(stopFly) end
    if S.booted and S.saveSettings then pcall(S.saveSettings) end
end)
LP.CharacterRemoving:Connect(function()
    if S.booted and S.saveSettings then pcall(S.saveSettings) end
end)
Players.PlayerRemoving:Connect(function()
    if S.booted and S.saveSettings then pcall(S.saveSettings) end
end)

pcall(warn300)
print("dragon0nx hub " .. HUB_VER .. " loaded  -  press J")
end, function(e) return tostring(e) .. "\n" .. debug.traceback("", 2) end)
if not LOADOK then
    warn("dragon0nx: LOAD ERROR at [" .. tostring(STAGE) .. "] - " .. tostring(LOADERR))
    pcall(function()
        local g = Instance.new("ScreenGui")
        g.Name = "dragon0nxLoadError"
        g.ResetOnSpawn = false
        g.DisplayOrder = 999999
        g.Parent = game.CoreGui
        local f = Instance.new("Frame")
        f.Size = UDim2.fromOffset(440, 170)
        f.Position = UDim2.fromOffset(24, 24)
        f.BackgroundColor3 = Color3.fromRGB(10, 10, 12)
        f.BorderSizePixel = 0
        f.Parent = g
        local t = Instance.new("TextLabel")
        t.Size = UDim2.new(1, -20, 1, -20)
        t.Position = UDim2.fromOffset(10, 10)
        t.BackgroundTransparency = 1
        t.Font = Enum.Font.Code
        t.TextSize = 12
        t.TextWrapped = true
        t.TextXAlignment = Enum.TextXAlignment.Left
        t.TextYAlignment = Enum.TextYAlignment.Top
        t.TextColor3 = Color3.fromRGB(255, 130, 130)
        t.Text = "dragon0nx " .. tostring(HUB_VER) .. " failed while: " .. tostring(STAGE) .. "\n\n" .. tostring(LOADERR)
        t.Parent = f
    end)
end
