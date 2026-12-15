-- dragon0nx hub v1.2  |  press J to open / close
local UIS = game:GetService("UserInputService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LP = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local Lighting = game:GetService("Lighting")

if game.CoreGui:FindFirstChild("dragon0nxHub") then
    game.CoreGui.dragon0nxHub:Destroy()
end
if _G.dragon0nxKeyConn then
    _G.dragon0nxKeyConn:Disconnect()
end
if workspace:FindFirstChild("dragon0nxAirPad") then
    workspace.dragon0nxAirPad:Destroy()
end

local BG = Color3.fromRGB(9, 9, 12)
local SIDEBG = Color3.fromRGB(12, 12, 16)
local SIDEBG = Color3.fromRGB(12, 12, 16)
local PANEL = Color3.fromRGB(15, 15, 20)
local CARD = Color3.fromRGB(23, 22, 30)
local LINE = Color3.fromRGB(47, 43, 58)
local PINK = Color3.fromRGB(240, 140, 208)
local PINK_DIM = Color3.fromRGB(58, 30, 54)
local TXT = Color3.fromRGB(245, 242, 250)
local MUTED = Color3.fromRGB(137, 131, 151)
local HEXLINE = Color3.fromRGB(255, 46, 72)
local GREEN = Color3.fromRGB(126, 220, 158)
local RED = Color3.fromRGB(240, 118, 118)

local HEX = "data:image/jpeg;base64,/9j/4AAQSkZJRgABAQAAAQABAAD/2wBDABMNDhEODBMRDxEVFBMXHTAfHRoaHToqLCMwRT1JR0Q9Q0FMVm1dTFFoUkFDX4JgaHF1e3x7SlyGkIV3j214e3b/2wBDARQVFR0ZHTgfHzh2T0NPdnZ2dnZ2dnZ2dnZ2dnZ2dnZ2dnZ2dnZ2dnZ2dnZ2dnZ2dnZ2dnZ2dnZ2dnZ2dnZ2dnb/wAARCAC+AL4DASIAAhEBAxEB/8QAGAABAQEBAQAAAAAAAAAAAAAAAAECAwb/xAAnEAEBAAEEAgICAgIDAAAAAAAAARECITFRQWEScSKBMqEDkRNisf/EABYBAQEBAAAAAAAAAAAAAAAAAAABAv/EAB0RAQEBAAMAAwEAAAAAAAAAAAABEQIhMRJBUWH/2gAMAwEAAhEDEQA/APGgAAQFTyoAB6AhcigkDgzAKE7UDONOPN5QvoyLokUEQVACqgH6MgARf0AIpzQD0Ya06cy45gsmoinAgEhgEkUgCeVLMmIDWizTfleZx9spxVF3rEoqYEAwTeAIqAC4TgFQqwDHsip5BTg/ROQN+z7UwAJKt44BPOy79mFA1Yztx4Qu1P0Lbt1Lwb9xrb4+6gWYz9qtiSiCedi0A3IqUAE5BTjYIBknakAL2qXfYFzO052itaJLqxdpfIsm3EFsstl5gIzNtqq2GPQtS6bLvyNarm583lCHL3pEalxqmOUwH0unTmW+IyXjYC3pE9NJzuIIuE9AJVKBgip3gFJdzcnAGPtZAzgFOIfR5mQaurOMzNkw1oumap8pt3nhkTGpzu6urTdOqy+Ea135aNPc2+4x+XUIcpJei73E8GPZp49qrLPF+1NXCb9f2Bdkk2LzMqDNmwqeQEvLTMA/acXdpLAMqhAU4qpOwXJN7npUu1yDRZmBep5AlzFm5NlFmAXsC+9s38bnxT5RZvc/6URnm+orUmZe5uyLZiWZjOdlvrkxgRLSTZbwkBEu1aZ5oByqX0ASNXVLpx8NP3ugt6WW6eLZ9JL3yHkNrSXfY37Jtb2IuJ0WY3iluICiSXHJc4BrRqs3lxlbqt5uUExr5XzTGJOhqbf478t5eIxc9/0ReU8rWm/H8uuPtf8X/l1+v9RzlucVTN9Jz5cZnGmq3VvWVZmcKzbvdVnndbnAImEnSpeQVLcG55BTTjfNx+k54AW+tycBxQUvZmE3v0C5vRzZLsFmZ7BoSbwt29i4S4tmMxc+ibQEa138seJtGWrc6c+YzmdpGufupq4z0s352+0szd+BUNWnjeWekLxsZC/wZzjZbUEMpO1TigqWZVKBSBAUnaYWApxfsM7zyClqY+zi5BoRQJcqzje3gx7oLzfRskuyg6fz/AMf/AG0f+OZNV03OnlMe0jXK7n6W4+0xs1+Px3/l2yqWYWIrPIipzT9kAwl2aS0E+2kJQVPJkgLv6J5C9gqyZ27ZyZ3CN658dVmm5k800avjqzZPTIi73sUTPg+UVC/y2M3r+yKCTm5VLtuZgFSW4LvsAXIICpeTJOwM+k8ql9AoigE6DkFPKYJtsCl7C0FM7Jgs6BZsIATpU5piAc1Um2wBQtTAKkMAAJzQVKqALjBpuLnAKm/aicCKVMrOwDyqUFGfkZzsCw3UAnAmcJ8gWm/onagnkKZAFktlx4mUAScKbfsEMhyD/9k="

local ACCENTS = {
    { "pink",   Color3.fromRGB(233, 137, 206), Color3.fromRGB(74, 38, 70),  Color3.fromRGB(74, 44, 74),  Color3.fromRGB(30, 22, 32) },
    { "blue",   Color3.fromRGB(116, 182, 255), Color3.fromRGB(28, 50, 78),  Color3.fromRGB(36, 54, 82),  Color3.fromRGB(18, 26, 38) },
    { "green",  Color3.fromRGB(126, 220, 158), Color3.fromRGB(26, 64, 42),  Color3.fromRGB(34, 66, 50),  Color3.fromRGB(17, 30, 24) },
    { "amber",  Color3.fromRGB(240, 168, 98),  Color3.fromRGB(76, 48, 22),  Color3.fromRGB(74, 54, 34),  Color3.fromRGB(32, 25, 18) },
    { "violet", Color3.fromRGB(196, 148, 255), Color3.fromRGB(54, 32, 80),  Color3.fromRGB(54, 42, 80),  Color3.fromRGB(26, 21, 38) },
    { "red",    Color3.fromRGB(255, 104, 122), Color3.fromRGB(78, 26, 36),  Color3.fromRGB(74, 38, 44),  Color3.fromRGB(32, 19, 24) },
}

local ARROW = "  >  "
local PAD = Instance.new("UIPadding")
local WARNED = false
local hoverCards = {}

local function warn300()
    if WARNED then return end
    WARNED = true
    warn("dragon0nx hub: for the background image to work, Potassium settings > Editor > RichText/image must be ON")
end

local function corner(parent, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius)
    c.Parent = parent
    return c
end

local function stroke(parent, col, thick)
    local s = Instance.new("UIStroke")
    s.Color = col or LINE
    s.Thickness = thick or 1
    s.Parent = parent
    return s
end

local function list(parent, gap, horizontal)
    local l = Instance.new("UIListLayout")
    l.Padding = UDim.new(0, gap or 6)
    if horizontal then
        l.FillDirection = Enum.FillDirection.Horizontal
    end
    l.Parent = parent
    return l
end

local function list(parent, gap, horizontal)
    local l = Instance.new("UIListLayout")
    l.Padding = UDim.new(0, gap or 6)
    if horizontal then
        l.FillDirection = Enum.FillDirection.Horizontal
    end
    l.Parent = parent
    return l
end

local function pad(obj, l, t, r, b)
    local p = Instance.new("UIPadding")
    p.PaddingLeft = UDim.new(0, l or 0)
    p.PaddingTop = UDim.new(0, t or 0)
    p.PaddingRight = UDim.new(0, r or 0)
    p.PaddingBottom = UDim.new(0, b or 0)
    p.Parent = obj
    return p
end

-- root ---------------------------------------------------------------
local gui = Instance.new("ScreenGui")
gui.Name = "dragon0nxHub"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.DisplayOrder = 999
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = game.CoreGui

local glow = Instance.new("ImageLabel")
glow.Name = "Glow"
glow.Size = UDim2.new(0, 120, 0, 120)
glow.Position = UDim2.new(0, -30, 0, -30)
glow.BackgroundTransparency = 1
glow.Image = HEX
glow.ImageTransparency = 1
glow.Parent = gui

local win = Instance.new("Frame")
win.Name = "Window"
win.Size = UDim2.fromOffset(560, 560)
win.Position = UDim2.fromOffset(70, 70)
win.BackgroundColor3 = BG
win.BackgroundTransparency = 0
win.BorderSizePixel = 0
win.Active = true
win.ClipsDescendants = true
win.Parent = gui
corner(win, 12)

local shadow = Instance.new("Frame")
shadow.Size = UDim2.new(1, 0, 1, 0)
shadow.BackgroundColor3 = BG
shadow.BackgroundTransparency = 0
shadow.BorderSizePixel = 0
shadow.Parent = win
corner(shadow, 12)
local shadowStroke = stroke(shadow, Color3.fromRGB(0, 0, 0), 1)
shadowStroke.Transparency = 0.55

local grad = Instance.new("Frame")
grad.Name = "Veil"
grad.Size = UDim2.new(1, 0, 1, 0)
grad.BackgroundColor3 = Color3.fromRGB(4, 4, 6)
grad.BackgroundTransparency = 0.25
grad.BorderSizePixel = 0
grad.Parent = win
corner(grad, 12)

-- honeycomb background ----------------------------------------------
local hexLayer = Instance.new("Frame")
hexLayer.Name = "Background"
hexLayer.Size = UDim2.new(1, 0, 1, 0)
hexLayer.BackgroundTransparency = 1
hexLayer.BorderSizePixel = 0
hexLayer.ClipsDescendants = true
hexLayer.ZIndex = 1
hexLayer.Parent = win
corner(hexLayer, 12)

local hexBars = {}
local themed = {}
local themedLines = {}

local function hexEdge(cx, cy, len, deg)
    local b = Instance.new("Frame")
    b.Size = UDim2.fromOffset(len, 1)
    b.AnchorPoint = Vector2.new(0.5, 0.5)
    b.Position = UDim2.fromOffset(math.floor(cx + 0.5), math.floor(cy + 0.5))
    b.Rotation = deg
    b.BackgroundColor3 = HEXLINE
    b.BorderSizePixel = 0
    b.BackgroundTransparency = 0.3
    b.ZIndex = 1
    b.Parent = hexLayer
    table.insert(hexBars, b)
end

local function hexCell(cx, cy, r, seed)
    for i = 0, 5 do
        local a = math.rad(30 + 60 * i)
        local b = math.rad(30 + 60 * (i + 1))
        local x1, y1 = cx + r * math.cos(a), cy + r * math.sin(a)
        local x2, y2 = cx + r * math.cos(b), cy + r * math.sin(b)
        hexEdge((x1 + x2) / 2, (y1 + y2) / 2, r, (30 + 60 * i) + 60)
    end
end

local function buildHexes()
    local r = 33
    local stepX, stepY = r * 1.75, r * 1.5
    local row = 0
    local y = -10
    while y < 600 do
        local col = 0
        local x = -10 + (row % 2 == 1 and stepX / 2 or 0)
        while x < 600 do
            if (row * 7 + col * 5) % 10 < 4 then
                hexCell(x, y, r, row * col)
            end
            x = x + stepX
            col = col + 1
        end
        y = y + stepY
        row = row + 1
    end
end
buildHexes()

local function recolourHex(col)
    for _, b in ipairs(hexBars) do
        b.BackgroundColor3 = col
    end
end

local winStroke = stroke(win, LINE, 1)

-- header -------------------------------------------------------------
local header = Instance.new("Frame")
header.Name = "Header"
header.Size = UDim2.new(1, 0, 0, 44)
header.BackgroundTransparency = 1
header.Parent = win

local logo = Instance.new("Frame")
logo.Size = UDim2.fromOffset(24, 24)
logo.Position = UDim2.fromOffset(16, 10)
logo.BackgroundColor3 = PINK
logo.BackgroundTransparency = 0.82
logo.BorderSizePixel = 0
logo.Parent = header
logo.ZIndex = 5
corner(logo, 7)
stroke(logo, PINK, 1)

local logoText = Instance.new("TextLabel")
logoText.Size = UDim2.new(1, 0, 1, 0)
logoText.BackgroundTransparency = 1
logoText.Font = Enum.Font.GothamBold
logoText.TextSize = 12
logoText.TextColor3 = PINK
logoText.Text = "d"
logoText.Parent = logo
logoText.ZIndex = 6

local brand = Instance.new("TextLabel")
brand.Size = UDim2.new(0, 150, 0, 16)
brand.Position = UDim2.fromOffset(50, 8)
brand.BackgroundTransparency = 1
brand.Font = Enum.Font.GothamBold
brand.TextSize = 13
brand.TextXAlignment = Enum.TextXAlignment.Left
brand.TextColor3 = TXT
brand.Text = "dragon0nx"
brand.Parent = header
brand.ZIndex = 5

local ver = Instance.new("TextLabel")
ver.Size = UDim2.new(0, 150, 0, 12)
ver.Position = UDim2.fromOffset(50, 24)
ver.BackgroundTransparency = 1
ver.Font = Enum.Font.Gotham
ver.TextSize = 10
ver.TextXAlignment = Enum.TextXAlignment.Left
ver.TextColor3 = MUTED
ver.Text = "mic up  ·  v1.2"
ver.Parent = header
ver.ZIndex = 5

local dot = Instance.new("Frame")
dot.Size = UDim2.fromOffset(6, 6)
dot.Position = UDim2.new(1, -142, 0, 19)
dot.BackgroundColor3 = GREEN
dot.BorderSizePixel = 0
dot.Parent = header
dot.ZIndex = 5
corner(dot, 3)

local dotLabel = Instance.new("TextLabel")
dotLabel.Size = UDim2.fromOffset(60, 12)
dotLabel.Position = UDim2.new(1, -132, 0, 16)
dotLabel.BackgroundTransparency = 1
dotLabel.Font = Enum.Font.Gotham
dotLabel.TextSize = 10
dotLabel.TextXAlignment = Enum.TextXAlignment.Left
dotLabel.TextColor3 = MUTED
dotLabel.Text = "attached"
dotLabel.Parent = header
dotLabel.ZIndex = 5

local function winBtn(x, label)
    local b = Instance.new("TextButton")
    b.Size = UDim2.fromOffset(26, 26)
    b.Position = UDim2.new(1, x, 0, 9)
    b.BackgroundColor3 = CARD
    b.BackgroundTransparency = 0.35
    b.BorderSizePixel = 0
    b.AutoButtonColor = false
    b.Font = Enum.Font.GothamBold
    b.TextSize = 13
    b.TextColor3 = MUTED
    b.Text = label
    b.ZIndex = 6
    b.Parent = header
    corner(b, 7)
    b.MouseEnter:Connect(function() b.TextColor3 = TXT; b.BackgroundTransparency = 0.1 end)
    b.MouseLeave:Connect(function() b.TextColor3 = MUTED; b.BackgroundTransparency = 0.35 end)
    return b
end

local minBtn = winBtn(-72, "_")
local closeBtn = winBtn(-42, "X")
closeBtn.MouseEnter:Connect(function() closeBtn.TextColor3 = RED end)

-- shortcut pill
local keyPill = Instance.new("TextLabel")
keyPill.Size = UDim2.fromOffset(46, 18)
keyPill.Position = UDim2.new(1, -40, 1, -26)
keyPill.BackgroundColor3 = CARD
keyPill.BackgroundTransparency = 0.2
keyPill.BorderSizePixel = 0
keyPill.Font = Enum.Font.GothamBold
keyPill.TextSize = 9
keyPill.TextColor3 = MUTED
keyPill.Text = "J HIDE"
keyPill.Parent = win
corner(keyPill, 6)
stroke(keyPill, LINE, 1)

-- sidebar ------------------------------------------------------------
local side = Instance.new("Frame")
side.Name = "Sidebar"
side.Size = UDim2.new(0, 152, 1, -44)
side.Position = UDim2.fromOffset(0, 44)
side.BackgroundColor3 = PANEL
side.BackgroundTransparency = 0.05
side.BorderSizePixel = 0
side.Parent = win

local sidePad = pad(side, 10, 12, 10, 12)

local navHolder = Instance.new("Frame")
navHolder.Size = UDim2.new(1, 0, 1, 0)
navHolder.BackgroundTransparency = 1
navHolder.Parent = side

local navList = list(navHolder, 4)

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.new(1, -152, 1, -44)
main.Position = UDim2.fromOffset(152, 44)
main.BackgroundTransparency = 1
main.Parent = win
pad(main, 14, 4, 14, 10)

local crumb = Instance.new("TextLabel")
crumb.Size = UDim2.new(1, 0, 0, 14)
crumb.BackgroundTransparency = 1
crumb.Font = Enum.Font.Gotham
crumb.TextSize = 10
crumb.TextXAlignment = Enum.TextXAlignment.Left
crumb.TextColor3 = MUTED
crumb.Text = "dragon0nx" .. ARROW .. "home"
crumb.Parent = main

local pageTitle = Instance.new("TextLabel")
pageTitle.Size = UDim2.new(1, 0, 0, 22)
pageTitle.BackgroundTransparency = 1
pageTitle.Font = Enum.Font.GothamBold
pageTitle.TextSize = 16
pageTitle.TextXAlignment = Enum.TextXAlignment.Left
pageTitle.TextColor3 = TXT
pageTitle.Text = "home"
pageTitle.Parent = main

local searchBox = Instance.new("TextBox")
searchBox.Name = "Search"
searchBox.Size = UDim2.new(1, 0, 0, 30)
searchBox.Position = UDim2.fromOffset(0, 26)
searchBox.BackgroundColor3 = CARD
searchBox.BackgroundTransparency = 0.02
searchBox.BorderSizePixel = 0
searchBox.Font = Enum.Font.Gotham
searchBox.TextSize = 12
searchBox.TextColor3 = TXT
searchBox.PlaceholderColor3 = MUTED
searchBox.PlaceholderText = "search commands..."
searchBox.Text = ""
searchBox.ClearTextOnFocus = false
searchBox.TextXAlignment = Enum.TextXAlignment.Left
searchBox.Parent = main
corner(searchBox, 8)
stroke(searchBox, LINE, 1)
pad(searchBox, 10, 0, 8, 0)

-- chip filters -------------------------------------------------------
local chipsRow = Instance.new("Frame")
chipsRow.Name = "Chips"
chipsRow.Size = UDim2.new(1, 0, 0, 22)
chipsRow.Position = UDim2.fromOffset(0, 62)
chipsRow.BackgroundTransparency = 1
chipsRow.Parent = main
local chipList = list(chipsRow, 5, true)

local chipNames = { "favorites", "all", "movement", "character", "visuals" }
local chipButtons = {}

local function selectChip(name)
    for k, c in pairs(chipButtons) do
        if k == name then
            c.BackgroundColor3 = PINK_DIM
            c.TextColor3 = PINK
        else
            c.BackgroundColor3 = CARD
            c.TextColor3 = MUTED
        end
    end
end

for i = 1, #chipNames do
    local cname = chipNames[i]
    local c = Instance.new("TextButton")
    c.Size = UDim2.new(0, 0, 1, 0)
    c.AutomaticSize = Enum.AutomaticSize.X
    c.BackgroundColor3 = CARD
    c.BackgroundTransparency = 0.02
    c.BorderSizePixel = 0
    c.AutoButtonColor = false
    c.Font = Enum.Font.GothamBold
    c.TextSize = 10
    c.TextColor3 = MUTED
    c.Text = cname
    c.LayoutOrder = i
    c.Parent = chipsRow
    corner(c, 11)
    pad(c, 12, 0, 12, 0)
    chipButtons[cname] = c
    table.insert(themed, c)
    c.MouseButton1Click:Connect(function() selectChip(cname) end)
end

local body = Instance.new("ScrollingFrame")
body.Name = "Body"
body.Size = UDim2.new(1, 0, 1, -96)
body.Position = UDim2.fromOffset(0, 90)
body.BackgroundTransparency = 1
body.BorderSizePixel = 0
body.ScrollBarThickness = 3
body.ScrollBarImageColor3 = LINE
body.CanvasSize = UDim2.new(0, 0, 0, 0)
body.AutomaticCanvasSize = Enum.AutomaticSize.Y
body.Parent = main
pad(body, 0, 0, 6, 0)

local bodyList = list(body, 7)
bodyList.SortOrder = Enum.SortOrder.LayoutOrder

local order = 0
local commandCards = {}

local function section(text)
    order = order + 1
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, 0, 0, 16)
    l.BackgroundTransparency = 1
    l.Font = Enum.Font.GothamBold
    l.TextSize = 9
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.TextColor3 = MUTED
    l.Text = string.upper(text)
    l.LayoutOrder = order
    l.Parent = body
    return l
end

local function tile(name, parentFrame, clickFn)
    order = order + 1
    local b = Instance.new("TextButton")
    b.Name = name
    b.Size = UDim2.new(0.5, -4, 0, 54)
    b.BackgroundColor3 = CARD
    b.BackgroundTransparency = 0.15
    b.BorderSizePixel = 0
    b.AutoButtonColor = false
    b.Font = Enum.Font.GothamBold
    b.TextSize = 12
    b.TextColor3 = TXT
    b.Text = name
    b.LayoutOrder = order
    b.Parent = parentFrame
    corner(b, 9)
    stroke(b, LINE, 1)
    table.insert(hoverCards, b)
    b.MouseEnter:Connect(function()
        b.BackgroundColor3 = PINK
        b.BackgroundTransparency = 0.62
    end)
    b.MouseLeave:Connect(function()
        b.BackgroundColor3 = CARD
        b.BackgroundTransparency = 0.15
    end)
    b.MouseButton1Click:Connect(function() clickFn(name) end)
    table.insert(themed, b)
    return b
end

local firstRun = false
local favorites = {}
local cardRows = {}
local rebuildFavorites
local cardActions = {}
local cardMeta = {}
local mirrors = {}
local cardMeta = {}
local mirrors = {}

local function card(name, state, onclick, isValue, label, def, parent, favMode)
    local key = string.lower(name)
    order = order + 1
    local row = Instance.new("Frame")
    row.Name = name
    row.Size = UDim2.new(1, 0, 0, isValue and 76 or 46)
    row.BackgroundColor3 = CARD
    row.BackgroundTransparency = 0.02
    row.BorderSizePixel = 0
    row.LayoutOrder = order
    row.Parent = parent or body
    corner(row, 9)
    local s = stroke(row, LINE, 1)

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
        if not favMode then
        table.insert(commandCards, { row = row, name = key })
        cardActions[key] = onclick
        cardMeta[key] = { name = name, isValue = isValue, label = label, def = def }
        cardRows[key] = row
    end
        cardActions[key] = onclick
        cardMeta[key] = { name = name, isValue = isValue, label = label, def = def }
        cardRows[key] = row
    end
    table.insert(themed, row)
    table.insert(themedLines, s)
    table.insert(hoverCards, row)
    hit.MouseEnter:Connect(function()
        row.BackgroundColor3 = PINK
        row.BackgroundTransparency = 0.62
    end)
    hit.MouseLeave:Connect(function()
        row.BackgroundColor3 = CARD
        row.BackgroundTransparency = 0.02
    end)

    local nameLbl = Instance.new("TextLabel")
    nameLbl.Size = UDim2.new(1, -110, 0, 14)
    nameLbl.Position = UDim2.fromOffset(12, 8)
    nameLbl.BackgroundTransparency = 1
    nameLbl.Font = Enum.Font.GothamBold
    nameLbl.TextSize = 12
    nameLbl.TextXAlignment = Enum.TextXAlignment.Left
    nameLbl.TextColor3 = TXT
    nameLbl.Text = name
    nameLbl.ZIndex = 2
    nameLbl.Parent = row

    local stateLbl = Instance.new("TextLabel")
    stateLbl.Name = "State"
    stateLbl.Size = UDim2.new(1, -110, 0, 12)
    stateLbl.Position = UDim2.fromOffset(12, 23)
    stateLbl.BackgroundTransparency = 1
    stateLbl.Font = Enum.Font.Gotham
    stateLbl.TextSize = 10
    stateLbl.TextXAlignment = Enum.TextXAlignment.Left
    stateLbl.TextColor3 = MUTED
    stateLbl.Text = state
    stateLbl.ZIndex = 2
    stateLbl.Parent = row

    local dots = Instance.new("TextButton")
    dots.Size = UDim2.fromOffset(24, 22)
    dots.Position = UDim2.new(1, -34, 0, 12)
    dots.BackgroundColor3 = PANEL
    dots.BackgroundTransparency = 0.2
    dots.BorderSizePixel = 0
    dots.AutoButtonColor = false
    dots.Font = Enum.Font.GothamBold
    dots.TextSize = 11
    dots.TextColor3 = TXT
    dots.Text = "..."
    dots.ZIndex = 4
    dots.Parent = row
    corner(dots, 6)
    table.insert(themed, dots)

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
        subLbl.TextSize = 10
        subLbl.TextXAlignment = Enum.TextXAlignment.Left
        subLbl.TextColor3 = MUTED
        subLbl.Text = label or name
        subLbl.Parent = subRow

        box = Instance.new("TextBox")
        box.Name = "Value"
        box.Size = UDim2.fromOffset(58, 22)
        box.Position = UDim2.new(1, -118, 0, 0)
        box.BackgroundColor3 = PANEL
        box.BackgroundTransparency = 0.15
        box.BorderSizePixel = 0
        box.Font = Enum.Font.Gotham
        box.TextSize = 10
        box.TextColor3 = TXT
        box.Text = tostring(def)
        box.ClearTextOnFocus = false
        box.ZIndex = 5
        box.Parent = subRow
        corner(box, 6)
        table.insert(themed, box)
        table.insert(themedLines, stroke(box, LINE, 1))

        local reset = Instance.new("TextButton")
        reset.Size = UDim2.fromOffset(54, 22)
        reset.Position = UDim2.new(1, -56, 0, 0)
        reset.BackgroundColor3 = PANEL
        reset.BackgroundTransparency = 0.15
        reset.BorderSizePixel = 0
        reset.AutoButtonColor = false
        reset.Font = Enum.Font.GothamBold
        reset.TextSize = 9
        reset.TextColor3 = MUTED
        reset.Text = "RESET"
        reset.ZIndex = 5
        reset.Parent = subRow
        corner(reset, 6)
        table.insert(themed, reset)
        table.insert(themedLines, stroke(reset, LINE, 1))
        reset.MouseButton1Click:Connect(function()
            box.Text = tostring(def)
        end)
    end

    if onclick then
        dots.MouseButton1Click:Connect(onclick)
        hit.MouseButton1Click:Connect(onclick)
        if isValue then
            box:GetPropertyChangedSignal("Text"):Connect(function()
                if firstRun then return end
                onclick()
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
    star.TextColor3 = TXT
    star.Text = "★"
    star.ZIndex = 4
    star.Parent = row

    local function paintStar()
        star.TextColor3 = favorites[key] and PINK or TXT
        star.TextTransparency = favorites[key] and 0 or 0.35
    end
    paintStar()
    if favMode then
        mirrors[key] = mirrors[key] or {}
        table.insert(mirrors[key], row)
    end
    star.MouseButton1Click:Connect(function()
        favorites[key] = (not favorites[key]) and true or nil
        paintStar()
        rebuildFavorites()
    end)

    return row
end

local function mark(row, text, on)
    local lbl = row:FindFirstChild("State")
    if lbl then
        lbl.Text = text
        lbl.TextColor3 = on and PINK or MUTED
    end
    local list = mirrors[string.lower(row.Name)]
    if list then
        for _, m in ipairs(list) do
            local ml = m:FindFirstChild("State")
            if ml then
                ml.Text = text
                ml.TextColor3 = on and PINK or MUTED
            end
        end
    end
end

-- status line helpers
local statusLabel
local function say(msg, good)
    if statusLabel then
        statusLabel.Text = msg
        statusLabel.TextColor3 = good and GREEN or RED
    end
end

local function valueOf(row)
    local box = row and row:FindFirstChild("Value", true)
    if box then
        local n = tonumber(box.Text)
        if n then return n end
    end
    return nil
end

-- fly ---------------------------------------------------------------
local flying = false
local flySpeed = 60
local flyKeys = {}
local flyConn, flyBV, flyBG

local function stopFly()
    flying = false
    if flyConn then flyConn:Disconnect() flyConn = nil end
    if flyBV then flyBV:Destroy() flyBV = nil end
    if flyBG then flyBG:Destroy() flyBG = nil end
    local c = LP.Character
    if c then
        local h = c:FindFirstChildOfClass("Humanoid")
        if h then h.PlatformStand = false end
    end
end

local function startFly()
    local c = LP.Character
    if not c then return end
    local root = c:FindFirstChild("HumanoidRootPart")
    local hum = c:FindFirstChildOfClass("Humanoid")
    if not root or not hum then return end
    flying = true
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
        if not flying then return end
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
            flyBV.Velocity = dir.Unit * flySpeed
            flyBG.CFrame = CFrame.new(root.Position, root.Position + Camera.CFrame.LookVector)
        else
            flyBV.Velocity = Vector3.zero
        end
    end)
end

-- noclip ------------------------------------------------------------
local noclipConn

local function setNoclip(on)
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

-- invisible ---------------------------------------------------------
local invisConn, invisBase, invisActive = nil, nil, false

local function clearInvisible()
    if invisConn then invisConn:Disconnect() invisConn = nil end
    local c = LP.Character
    local hum = c and c:FindFirstChildOfClass("Humanoid")
    if hum then hum.CameraOffset = Vector3.zero end
    local root = c and c:FindFirstChild("HumanoidRootPart")
    local rj = root and root:FindFirstChild("RootJoint")
    if rj and invisBase then rj.C0 = invisBase end
    invisBase = nil
end

local function setInvisible(on)
    invisActive = on
    clearInvisible()
    if not on then return end
    local c = LP.Character
    local hum = c and c:FindFirstChildOfClass("Humanoid")
    local root = c and c:FindFirstChild("HumanoidRootPart")
    local rj = root and root:FindFirstChild("RootJoint")
    if not rj then
        invisActive = false
        say("no character")
        return
    end
    invisBase = rj.C0
    if hum then hum.CameraOffset = Vector3.new(0, 5.5, 0) end
    local t = 0
    invisConn = RunService.RenderStepped:Connect(function(dt)
        t = t + dt
        rj.C0 = invisBase * CFrame.new(0, -5.5, 0) * CFrame.Angles(0, t * 1.1, 0)
    end)
end

local function humanoid()
    local c = LP.Character
    return c and c:FindFirstChildOfClass("Humanoid")
end

local function applySpeed(v)
    local h = humanoid()
    if h then h.WalkSpeed = v end
end

local function applyJump(v)
    local h = humanoid()
    if h then h.JumpPower = v end
end

local function applyHeight(v)
    local h = humanoid()
    if h then h.HipHeight = v end
end

local function applyGravity(v)
    workspace.Gravity = v
end

local speedValue = 16
local jumpValue = 50
local heightValue = 2
local gravityValue = 196.2

local function applyAll()
    applySpeed(speedValue)
    applyJump(jumpValue)
    applyHeight(heightValue)
end

LP.CharacterAdded:Connect(function(c)
    c:WaitForChild("Humanoid")
    task.wait(0.4)
    applyAll()
    if invisActive then setInvisible(true) end
    if flying then
        stopFly()
        startFly()
    end
end)

-- teleport ----------------------------------------------------------
local function teleportTo(target)
    local c = LP.Character
    local root = c and c:FindFirstChild("HumanoidRootPart")
    if not root then say("no character") return end
    if typeof(target) == "Vector3" then
        root.CFrame = CFrame.new(target + Vector3.new(0, 3, 0))
    else
        root.CFrame = target + Vector3.new(0, 3, 0)
    end
    say("teleported", true)
end

local landing = {}

local function setClickTP(on)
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
        table.insert(landing, conn)
    else
        for _, c in ipairs(landing) do c:Disconnect() end
        landing = {}
    end
end

-- air walk ----------------------------------------------------------
local airPad, airConn

local function clearAirPad()
    if airConn then airConn:Disconnect() airConn = nil end
    if airPad then airPad:Destroy() airPad = nil end
    local stray = workspace:FindFirstChild("dragon0nxAirPad")
    if stray then stray:Destroy() end
end

local function setAirWalk(on)
    clearAirPad()
    if not on then
        workspace.Gravity = gravityValue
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

-- visuals -----------------------------------------------------------
local brightConn
local oldBright

local function setBright(on)
    if on then
        oldBright = Lighting.Brightness
        Lighting.Brightness = 3
        Lighting.ClockTime = 14
        brightConn = RunService.Stepped:Connect(function()
            if Lighting.Brightness < 2 then Lighting.Brightness = 3 end
        end)
    else
        if brightConn then brightConn:Disconnect() brightConn = nil end
        if oldBright then Lighting.Brightness = oldBright end
    end
end

local espParts = {}
local espConn

local function clearESP()
    for _, guiObj in ipairs(espParts) do
        if guiObj then guiObj:Destroy() end
    end
    espParts = {}
    if espConn then espConn:Disconnect() espConn = nil end
end

local function highlight(player)
    local c = player.Character
    local h = c and c:FindFirstChildOfClass("Humanoid")
    if not h or h.Health <= 0 then return end
    local hl = Instance.new("Highlight")
    hl.FillColor = PINK
    hl.OutlineColor = Color3.new(1, 1, 1)
    hl.FillTransparency = 0.6
    hl.Parent = c
    table.insert(espParts, hl)
end

local function setESP(on)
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

-- pages -------------------------------------------------------------
local pages = { "favorites", "movement", "character", "visuals", "players", "settings" }
local pageViews = {}
local navRows = {}

local function showPage(name)
    for k, view in pairs(pageViews) do
        view.Visible = (k == name)
    end
    for k, btn in pairs(navRows) do
        if k == name then
            btn.BackgroundColor3 = PINK_DIM
            btn.BackgroundTransparency = 0.25
            btn.TextColor3 = PINK
        else
            btn.BackgroundColor3 = PANEL
            btn.BackgroundTransparency = 0.05
            btn.TextColor3 = MUTED
        end
    end
    pageTitle.Text = name
    crumb.Text = "dragon0nx" .. ARROW .. name
    local isCmd = (name == "movement" or name == "character" or name == "visuals")
    searchBox.Visible = isCmd
    chipsRow.Visible = isCmd
    body.Visible = isCmd
end

for i = 1, #pages do
    local pname = pages[i]
    local ICON = {
        favorites = "*", movement = "~", character = "@",
        visuals = "*", players = "o", settings = "=",
    }
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, 0, 0, 30)
    b.BackgroundColor3 = PANEL
    b.BackgroundTransparency = 0.05
    b.BorderSizePixel = 0
    b.AutoButtonColor = false
    b.Font = Enum.Font.GothamBold
    b.TextSize = 11
    b.TextXAlignment = Enum.TextXAlignment.Left
    b.TextColor3 = MUTED
    b.Text = " " .. (ICON[pname] or ">") .. "   " .. string.upper(pname)
    b.LayoutOrder = i
    b.Parent = navHolder
    navRows[pname] = b
    corner(b, 7)
    pad(b, 10, 0, 10, 0)
    b.MouseEnter:Connect(function()
        if pageTitle.Text ~= pname then b.TextColor3 = TXT end
    end)
    b.MouseLeave:Connect(function()
        if pageTitle.Text ~= pname then b.TextColor3 = MUTED end
    end)
    b.MouseButton1Click:Connect(function() showPage(pname) end)
end

local function newPage(name)
    local page = Instance.new("Frame")
    page.Name = name
    page.Size = UDim2.new(1, 0, 1, -50)
    page.Position = UDim2.fromOffset(0, 50)
    page.BackgroundTransparency = 1
    page.Visible = false
    page.Parent = main
    pageViews[name] = page
    return page
end

-- HOME page ---------------------------------------------------------
local homePage = newPage("favorites")
local homeList = list(homePage, 8)

local homeScroller = Instance.new("ScrollingFrame")
homeScroller.Size = UDim2.new(1, 0, 1, -70)
homeScroller.BackgroundTransparency = 1
homeScroller.BorderSizePixel = 0
homeScroller.ScrollBarThickness = 3
homeScroller.ScrollBarImageColor3 = LINE
homeScroller.CanvasSize = UDim2.new(0, 0, 0, 0)
homeScroller.AutomaticCanvasSize = Enum.AutomaticSize.Y
homeScroller.Parent = homePage
pad(homeScroller, 0, 0, 6, 0)

local homeInner = list(homeScroller, 6)

local titleBox = Instance.new("Frame")
titleBox.Size = UDim2.new(1, 0, 0, 58)
titleBox.BackgroundColor3 = CARD
titleBox.BackgroundTransparency = 0.35
titleBox.BorderSizePixel = 0
titleBox.Parent = homeScroller
corner(titleBox, 10)
stroke(titleBox, LINE, 1)
pad(titleBox, 14, 8, 14, 8)

local welcome = Instance.new("TextLabel")
welcome.Size = UDim2.new(1, 0, 0, 22)
welcome.BackgroundTransparency = 1
welcome.Font = Enum.Font.GothamBold
welcome.TextSize = 15
welcome.TextXAlignment = Enum.TextXAlignment.Left
welcome.TextColor3 = TXT
welcome.Text = "dragon0nx hub"
welcome.Parent = titleBox

local sub = Instance.new("TextLabel")
sub.Size = UDim2.new(1, 0, 0, 16)
sub.Position = UDim2.fromOffset(0, 22)
sub.BackgroundTransparency = 1
sub.Font = Enum.Font.Gotham
sub.TextSize = 10
sub.TextXAlignment = Enum.TextXAlignment.Left
sub.TextColor3 = MUTED
sub.Text = "built for mic up  ·  press J to hide"
sub.Parent = titleBox

local function homeSection(text)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, 0, 0, 16)
    l.BackgroundTransparency = 1
    l.Font = Enum.Font.GothamBold
    l.TextSize = 9
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.TextColor3 = MUTED
    l.Text = string.upper(text)
    l.Parent = homeScroller
    return l
end

local function tileRow()
    local holder = Instance.new("Frame")
    holder.Size = UDim2.new(1, 0, 0, 54)
    holder.BackgroundTransparency = 1
    holder.Parent = homeScroller
    local layout = Instance.new("UIListLayout")
    layout.FillDirection = Enum.FillDirection.Horizontal
    layout.Padding = UDim.new(0, 8)
    layout.Parent = holder
    return holder
end

local nocRow, ctRow, airRow

homeSection("favorites")

local favHolder = Instance.new("Frame")
favHolder.Size = UDim2.new(1, 0, 0, 0)
favHolder.AutomaticSize = Enum.AutomaticSize.Y
favHolder.BackgroundTransparency = 1
favHolder.Parent = homeScroller
local favList = Instance.new("UIListLayout")
favList.Padding = UDim.new(0, 6)
favList.SortOrder = Enum.SortOrder.LayoutOrder
favList.Parent = favHolder

rebuildFavorites = function()
    for k in pairs(mirrors) do mirrors[k] = {} end
    for _, ch in ipairs(favHolder:GetChildren()) do
        if ch:IsA("Frame") or ch:IsA("TextButton") or ch:IsA("TextLabel") then ch:Destroy() end
    end
    local any = false
    for key, meta in pairs(cardMeta) do
        if favorites[key] and cardActions[key] then
            any = true
            local src = cardRows[key]
            local st = "OFF"
            if src then
                local l = src:FindFirstChild("State")
                if l then st = l.Text end
            end
            card(meta.name, st, cardActions[key], meta.isValue, meta.label, meta.def, favHolder, true)
        end
    end
    if not any then
        local e = Instance.new("TextLabel")
        e.Size = UDim2.new(1, 0, 0, 26)
        e.BackgroundTransparency = 1
        e.Font = Enum.Font.Gotham
        e.TextSize = 10
        e.TextXAlignment = Enum.TextXAlignment.Left
        e.TextColor3 = MUTED
        e.Text = "no favorites yet  -  press the star on any command"
        e.Parent = favHolder
    end
end

homeSection("quick actions")
local rowA = tileRow()
local toggleFly, flyRow, flyTile
flyTile = tile("Fly", rowA, function() toggleFly() end)
tile("Noclip", rowA, function()
    local on = not nocRow:GetAttribute("on")
    nocRow:SetAttribute("on", on)
    setNoclip(on)
    mark(nocRow, on and "ON" or "OFF", on)
    say(on and "noclip on" or "noclip off", on)
end)

homeSection("toolbox")
local rowB = tileRow()
tile("Speed x3", rowB, function()
    speedValue = 90
    applySpeed(speedValue)
    say("speed 90", true)
end)
tile("Reset Physics", rowB, function()
    speedValue = 16
    jumpValue = 50
    heightValue = 2
    applyAll()
    workspace.Gravity = gravityValue
    say("physics reset", true)
end)

local statusBox = Instance.new("Frame")
statusBox.Size = UDim2.new(1, 0, 0, 26)
statusBox.BackgroundColor3 = CARD
statusBox.BackgroundTransparency = 0.35
statusBox.BorderSizePixel = 0
statusBox.Parent = homeScroller
corner(statusBox, 8)
stroke(statusBox, LINE, 1)
pad(statusBox, 12, 0, 12, 0)

statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(1, 0, 1, 0)
statusLabel.BackgroundTransparency = 1
statusLabel.Font = Enum.Font.Gotham
statusLabel.TextSize = 10
statusLabel.TextXAlignment = Enum.TextXAlignment.Left
statusLabel.TextColor3 = MUTED
statusLabel.Text = "ready"
statusLabel.Parent = statusBox

-- COMMAND pages -----------------------------------------------------
local function commandPage(name)
    local page = newPage(name)
    page.Size = UDim2.new(1, 0, 1, -66)
    page.Position = UDim2.fromOffset(0, 62)
    return page
end

commandPage("movement")
commandPage("character")
commandPage("visuals")

-- movement cards
flyRow = card("Fly", "OFF", function() toggleFly() end)

toggleFly = function()
    if flying then
        stopFly()
        mark(flyRow, "OFF", false)
        if flyTile then flyTile.TextColor3 = TXT end
        say("fly off")
    else
        startFly()
        mark(flyRow, "ON", true)
        if flyTile then flyTile.TextColor3 = PINK end
        say("fly on - WASD + space", true)
    end
end

local flySpeedRow = card("Fly Speed", "how fast you move while flying", function()
    local n = valueOf(flySpeedRow)
    if n and n > 0 and n < 2000 then
        flySpeed = n
        if flying and flyBV then flyBV.Velocity = flyBV.Velocity.Unit * n end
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

section("walk")
local speedRow = card("Walk Speed", "16 is normal", function()
    local n = valueOf(speedRow)
    if n and n > 0 and n <= 500 then
        speedValue = n
        applySpeed(n)
        say("walk speed " .. n, true)
    else
        say("use 1 - 500")
    end
end, true, "walkspeed", 16)

local jumpRow = card("Jump Power", "50 is normal", function()
    local n = valueOf(jumpRow)
    if n and n >= 50 and n <= 500 then
        jumpValue = n
        applyJump(n)
        say("jump " .. n, true)
    else
        say("use 50 - 500")
    end
end, true, "jump power", 50)

local gravRow = card("Gravity", "196.2 is normal", function()
    local n = valueOf(gravRow)
    if n and n >= 0 and n <= 500 then
        gravityValue = n
        workspace.Gravity = n
        say("gravity " .. n, true)
    else
        say("use 0 - 500")
    end
end, true, "gravity", 196.2)

-- character cards
local hpRow = card("Hip Height", "lower is closer to the floor", function()
    local n = valueOf(hpRow)
    if n and n >= -10 and n <= 20 then
        heightValue = n
        applyHeight(n)
        say("hip height " .. n, true)
    else
        say("use -10 - 20")
    end
end, true, "hip height", 2)

local invisRow = card("Invisible", "OFF", function()
    local on = invisRow:GetAttribute("on")
    on = not on
    invisRow:SetAttribute("on", on)
    setInvisible(on)
    mark(invisRow, on and "ON" or "OFF", on)
    say(on and "invisible - body is under the map" or "invisible off", on)
end)

local ragRow = card("Anti Ragdoll", "Disabled", function()
    local on = ragRow:GetAttribute("on")
    on = not on
    ragRow:SetAttribute("on", on)
    mark(ragRow, on and "Enabled" or "Disabled", on)
end)

-- visuals cards
local brightRow = card("Fullbright", "OFF", function()
    local on = brightRow:GetAttribute("on")
    on = not on
    brightRow:SetAttribute("on", on)
    setBright(on)
    mark(brightRow, on and "ON" or "OFF", on)
end)

local espRow = card("ESP Players", "OFF", function()
    local on = espRow:GetAttribute("on")
    on = not on
    espRow:SetAttribute("on", on)
    setESP(on)
    mark(espRow, on and "ON" or "OFF", on)
end)


-- visual style ------------------------------------------------------
section("appearance")
local applyTheme

local styleRow = card("Theme colour", "pink", function()
    local idx = (styleRow:GetAttribute("i") or 1) + 1
    if idx > #ACCENTS then idx = 1 end
    styleRow:SetAttribute("i", idx)
    applyTheme(idx)
end)

local roundRow = card("Corners", "rounded", function()
    local on = not roundRow:GetAttribute("on")
    roundRow:SetAttribute("on", on)
    local r = on and 9 or 0
    for _, d in ipairs(body:GetDescendants()) do
        if d:IsA("UICorner") and d.Parent:IsA("GuiObject") then
            d.CornerRadius = UDim.new(0, r)
        end
    end
    mark(roundRow, on and "rounded" or "square", on)
end)

-- PLAYERS page ------------------------------------------------------
local playersPage = newPage("players")
local pList = list(playersPage, 6)

local buildPlayers

local function playerRow(p)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, 36)
    row.BackgroundColor3 = CARD
    row.BackgroundTransparency = 0.15
    row.BorderSizePixel = 0
    row.Parent = playersPage
    corner(row, 8)
    stroke(row, LINE, 1)

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -120, 1, 0)
    lbl.Position = UDim2.fromOffset(12, 0)
    lbl.BackgroundTransparency = 1
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 12
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.TextColor3 = p == LP and PINK or TXT
    lbl.Text = p.DisplayName .. "  (@" .. p.Name .. ")"
    lbl.Parent = row

    if p ~= LP then
        local go = Instance.new("TextButton")
        go.Size = UDim2.fromOffset(56, 22)
        go.Position = UDim2.new(1, -66, 0, 7)
        go.BackgroundColor3 = PINK
        go.BorderSizePixel = 0
        go.AutoButtonColor = false
        go.Font = Enum.Font.GothamBold
        go.TextSize = 10
        go.TextColor3 = Color3.fromRGB(24, 18, 30)
        go.Text = "tp"
        go.Parent = row
        corner(go, 6)
        go.MouseButton1Click:Connect(function()
            local c = p.Character
            local root = c and c:FindFirstChild("HumanoidRootPart")
            if root then teleportTo(root.CFrame) else say("no character") end
        end)
    end
    return row
end

buildPlayers = function()
    for _, child in ipairs(playersPage:GetChildren()) do
        if child:IsA("Frame") then child:Destroy() end
    end
    for _, p in ipairs(Players:GetPlayers()) do playerRow(p) end
end

Players.PlayerAdded:Connect(function() task.wait(0.5) buildPlayers() end)
Players.PlayerRemoving:Connect(function() task.wait(0.2) buildPlayers() end)

-- SETTINGS page -----------------------------------------------------
local settingsPage = newPage("settings")
local sList = list(settingsPage, 7)

local function heading(text)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, 0, 0, 16)
    l.BackgroundTransparency = 1
    l.Font = Enum.Font.GothamBold
    l.TextSize = 9
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.TextColor3 = MUTED
    l.Text = string.upper(text)
    l.Parent = settingsPage
    return l
end

heading("background colour")

local swatchRow = Instance.new("Frame")
swatchRow.Size = UDim2.new(1, 0, 0, 42)
swatchRow.BackgroundTransparency = 1
swatchRow.Parent = settingsPage

local currentSwatch = Instance.new("TextLabel")
currentSwatch.Size = UDim2.new(0, 120, 1, 0)
currentSwatch.BackgroundColor3 = BG
currentSwatch.BorderSizePixel = 0
currentSwatch.Font = Enum.Font.GothamBold
currentSwatch.TextSize = 10
currentSwatch.TextColor3 = TXT
currentSwatch.Text = "current"
currentSwatch.Parent = swatchRow
corner(currentSwatch, 8)
stroke(currentSwatch, LINE, 1)

local presets = {
    { name = "void", r = 14, g = 12, b = 20 },
    { name = "blood", r = 34, g = 8, b = 12 },
    { name = "abyss", r = 8, g = 14, b = 28 },
    { name = "forest", r = 10, g = 26, b = 18 },
    { name = "coal", r = 18, g = 18, b = 20 },
    { name = "royal", r = 26, g = 12, b = 38 },
    { name = "bone", r = 210, g = 205, b = 190 },
}

local presetHolder = Instance.new("Frame")
presetHolder.Size = UDim2.new(1, -130, 1, 0)
presetHolder.Position = UDim2.fromOffset(130, 0)
presetHolder.BackgroundTransparency = 1
presetHolder.Parent = swatchRow

local presetList = list(presetHolder, 5, true)

local function applyBackground(col)
    BG = col
    win.BackgroundColor3 = col
    recolourHex(col)
    grad.BackgroundColor3 = col
    currentSwatch.BackgroundColor3 = col
    local r = math.floor(col.R * 255)
    local g = math.floor(col.G * 255)
    local b = math.floor(col.B * 255)
    currentSwatch.Text = r .. ", " .. g .. ", " .. b
end

for _, p in ipairs(presets) do
    local sw = Instance.new("TextButton")
    sw.Size = UDim2.fromOffset(34, 34)
    sw.BackgroundColor3 = Color3.fromRGB(p.r, p.g, p.b)
    sw.BorderSizePixel = 0
    sw.AutoButtonColor = false
    sw.Font = Enum.Font.Gotham
    sw.TextSize = 8
    sw.TextColor3 = Color3.new(1, 1, 1)
    sw.Text = p.name
    sw.Parent = presetHolder
    corner(sw, 8)
    stroke(sw, LINE, 1)
    sw.MouseButton1Click:Connect(function()
        applyBackground(Color3.fromRGB(p.r, p.g, p.b))
    end)
end

heading("custom hex")

local hexRow = Instance.new("Frame")
hexRow.Size = UDim2.new(1, 0, 0, 30)
hexRow.BackgroundTransparency = 1
hexRow.Parent = settingsPage

local hexBox = Instance.new("TextBox")
hexBox.Size = UDim2.new(1, -76, 1, 0)
hexBox.BackgroundColor3 = CARD
hexBox.BackgroundTransparency = 0.2
hexBox.BorderSizePixel = 0
hexBox.Font = Enum.Font.Gotham
hexBox.TextSize = 11
hexBox.TextColor3 = TXT
hexBox.PlaceholderColor3 = MUTED
hexBox.PlaceholderText = "#0e0c14"
hexBox.Text = ""
hexBox.ClearTextOnFocus = false
hexBox.TextXAlignment = Enum.TextXAlignment.Left
hexBox.Parent = hexRow
corner(hexBox, 8)
pad(hexBox, 10, 0, 8, 0)

local hexApply = Instance.new("TextButton")
hexApply.Size = UDim2.fromOffset(66, 30)
hexApply.Position = UDim2.new(1, -66, 0, 0)
hexApply.BackgroundColor3 = PINK
hexApply.BorderSizePixel = 0
hexApply.AutoButtonColor = false
hexApply.Font = Enum.Font.GothamBold
hexApply.TextSize = 10
hexApply.TextColor3 = Color3.fromRGB(24, 18, 30)
hexApply.Text = "apply"
hexApply.Parent = hexRow
corner(hexApply, 8)

local function applyHex()
    local raw = string.gsub(hexBox.Text, "#", "")
    if #raw ~= 6 then
        hexBox.Text = ""
        hexBox.PlaceholderText = "needs 6 characters"
        return
    end
    local r = tonumber(string.sub(raw, 1, 2), 16)
    local g = tonumber(string.sub(raw, 3, 4), 16)
    local b = tonumber(string.sub(raw, 5, 6), 16)
    if not r or not g or not b then
        hexBox.Text = ""
        hexBox.PlaceholderText = "not a valid colour"
        return
    end
    applyBackground(Color3.fromRGB(r, g, b))
end

hexApply.MouseButton1Click:Connect(applyHex)
hexBox.FocusLost:Connect(applyHex)

local hexHint = Instance.new("TextLabel")
hexHint.Size = UDim2.new(1, 0, 0, 24)
hexHint.BackgroundTransparency = 1
hexHint.Font = Enum.Font.Gotham
hexHint.TextSize = 9
hexHint.TextXAlignment = Enum.TextXAlignment.Left
hexHint.TextWrapped = true
hexHint.TextColor3 = MUTED
hexHint.Text = "colour resets when you re-run the script."
hexHint.Parent = settingsPage

applyTheme = function(idx)
    local a = ACCENTS[idx]
    if not a then return end
    PINK = a[2]
    PINK_DIM = a[3]
    LINE = a[4]
    CARD = a[5]

    for _, ob in ipairs(themed) do
        if ob.Parent then
            ob.BackgroundColor3 = CARD
            ob.BackgroundTransparency = 0.15
        end
    end
    for _, hc in ipairs(hoverCards) do
        if hc.Parent then
            hc.BackgroundColor3 = CARD
            hc.BackgroundTransparency = 0.02
        end
    end
    for _, st in ipairs(themedLines) do
        if st.Parent then st.Color = LINE end
    end
    for _, bar in ipairs(hexBars) do
        if bar.Parent then bar.BackgroundColor3 = PINK end
    end

    win.BackgroundColor3 = BG
    shadow.BackgroundColor3 = BG
    grad.BackgroundColor3 = BG
    side.BackgroundColor3 = SIDEBG
    header.BackgroundColor3 = BG

    logo.BackgroundColor3 = PINK
    logoText.TextColor3 = PINK
    winStroke.Color = LINE
    keyPill.BackgroundColor3 = CARD
    dot.BackgroundColor3 = GREEN
    if styleRow then mark(styleRow, a[1], true) end
end

heading("shortcut")

local keyBox = Instance.new("Frame")
keyBox.Size = UDim2.new(1, 0, 0, 28)
keyBox.BackgroundColor3 = CARD
keyBox.BackgroundTransparency = 0.2
keyBox.BorderSizePixel = 0
keyBox.Parent = settingsPage
corner(keyBox, 8)
stroke(keyBox, LINE, 1)
pad(keyBox, 12, 0, 12, 0)

local keyBoxText = Instance.new("TextLabel")
keyBoxText.Size = UDim2.new(1, 0, 1, 0)
keyBoxText.BackgroundTransparency = 1
keyBoxText.Font = Enum.Font.Gotham
keyBoxText.TextSize = 10
keyBoxText.TextXAlignment = Enum.TextXAlignment.Left
keyBoxText.TextColor3 = MUTED
keyBoxText.Text = "click, then press a key"
keyBoxText.Parent = keyBox

local function bindToggle(code)
    if _G.dragon0nxKeyConn then _G.dragon0nxKeyConn:Disconnect() end
    keyBoxText.Text = "hide window: " .. code.Name
    keyBoxText.TextColor3 = PINK
    _G.dragon0nxKeyConn = UIS.InputBegan:Connect(function(input, proc)
        if proc then return end
        if input.KeyCode == code then win.Visible = not win.Visible end
    end)
end

keyBox.InputBegan:Connect(function(input)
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

heading("window")

local hideBtn = Instance.new("TextButton")
hideBtn.Size = UDim2.new(1, 0, 0, 30)
hideBtn.BackgroundColor3 = CARD
hideBtn.BackgroundTransparency = 0.2
hideBtn.BorderSizePixel = 0
hideBtn.AutoButtonColor = false
hideBtn.Font = Enum.Font.Gotham
hideBtn.TextSize = 11
hideBtn.TextColor3 = TXT
hideBtn.Text = "hide window"
hideBtn.Parent = settingsPage
corner(hideBtn, 8)
stroke(hideBtn, LINE, 1)
hideBtn.MouseButton1Click:Connect(function() win.Visible = false end)

local scaleText = Instance.new("TextLabel")
scaleText.Size = UDim2.new(1, 0, 0, 14)
scaleText.BackgroundTransparency = 1
scaleText.Font = Enum.Font.GothamBold
scaleText.TextSize = 9
scaleText.TextXAlignment = Enum.TextXAlignment.Left
scaleText.TextColor3 = MUTED
scaleText.Text = "UI SCALE"
scaleText.Parent = settingsPage

local scaleRow = Instance.new("Frame")
scaleRow.Size = UDim2.new(1, 0, 0, 28)
scaleRow.BackgroundTransparency = 1
scaleRow.Parent = settingsPage
local scaleList = list(scaleRow, 6, true)

for _, entry in ipairs({ { "s", 0.85 }, { "m", 1 }, { "l", 1.15 } }) do
    local b = Instance.new("TextButton")
    b.Size = UDim2.fromOffset(44, 28)
    b.BackgroundColor3 = CARD
    b.BackgroundTransparency = 0.2
    b.BorderSizePixel = 0
    b.AutoButtonColor = false
    b.Font = Enum.Font.GothamBold
    b.TextSize = 10
    b.TextColor3 = TXT
    b.Text = entry[1]
    b.Parent = scaleRow
    corner(b, 7)
    stroke(b, LINE, 1)
    b.MouseButton1Click:Connect(function()
        win.Size = UDim2.fromOffset(math.floor(560 * entry[2]), math.floor(560 * entry[2]))
    end)
end

-- search ------------------------------------------------------------
searchBox:GetPropertyChangedSignal("Text"):Connect(function()
    local q = string.lower(searchBox.Text)
    for _, entry in ipairs(commandCards) do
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
local dragging, dragStart, startPos
win.Active = true
header.Active = true
local dragLayer = Instance.new("TextButton")
dragLayer.Name = "DragLayer"
dragLayer.Size = UDim2.new(1, -108, 1, 0)
dragLayer.BackgroundTransparency = 1
dragLayer.Text = ""
dragLayer.ZIndex = 4
dragLayer.AutoButtonColor = false
dragLayer.Parent = header

local function beginDrag(mx, my)
    dragging = true
    dragStart = Vector2.new(mx, my)
    startPos = win.Position
end

local function moveDrag()
    local m = UIS:GetMouseLocation()
    local d = m - dragStart
    win.Position = UDim2.fromOffset(startPos.X.Offset + d.X, startPos.Y.Offset + d.Y)
end

dragLayer.MouseButton1Down:Connect(function()
    local m = UIS:GetMouseLocation()
    beginDrag(m.X, m.Y)
end)

-- fallback: only when the press missed both the drag layer and the buttons
header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        local abs = input.Position
        local topLeft = win.AbsolutePosition
        local rel = abs - topLeft
        if rel.X > win.AbsoluteSize.X - 108 then return end
        local m = UIS:GetMouseLocation()
        beginDrag(m.X, m.Y)
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        moveDrag()
    end
end)
UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
end)

-- keybind -----------------------------------------------------------
local hideKey = Enum.KeyCode.J
local function keyMatches(input)
    if input.UserInputType == Enum.UserInputType.Keyboard or input.UserInputType == Enum.UserInputType.Key then
        return input.KeyCode == hideKey
    end
    return false
end
if _G.dragon0nxKeyConn then
    pcall(function() _G.dragon0nxKeyConn:Disconnect() end)
end
_G.dragon0nxKeyConn = UIS.InputBegan:Connect(function(input, processed)
    if processed then return end
    if keyMatches(input) then
        win.Visible = not win.Visible
    end
end)

minBtn.MouseButton1Click:Connect(function() win.Visible = false end)
closeBtn.MouseButton1Click:Connect(function()
    stopFly()
    clearAirPad()
    win.Visible = false
end)

-- boot --------------------------------------------------------------
showPage("favorites")
rebuildFavorites()
applyTheme(1)
buildPlayers()
applyAll()
LP.CharacterAdded:Connect(function()
    task.wait(1.2)
    applyAll()
    if NOFLY then stopFly() end
end)

warn300()
print("dragon0nx hub loaded  -  press J")
