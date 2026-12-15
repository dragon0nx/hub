-- dragon0nx hub | press J to open/close
local UIS = game:GetService("UserInputService")

if game.CoreGui:FindFirstChild("dragon0nxHub") then
    game.CoreGui.dragon0nxHub:Destroy()
end
if _G.dragon0nxKeyConn then
    _G.dragon0nxKeyConn:Disconnect()
end

local BG = Color3.fromRGB(14, 12, 20)
local PANEL = Color3.fromRGB(22, 18, 30)
local CARD = Color3.fromRGB(30, 25, 40)
local LINE = Color3.fromRGB(58, 42, 76)
local PINK = Color3.fromRGB(233, 137, 206)
local PINK_DIM = Color3.fromRGB(70, 35, 66)
local TXT = Color3.fromRGB(238, 234, 245)
local MUTED = Color3.fromRGB(140, 130, 158)
local ARROW = "  >  "

local HEX = "data:image/jpeg;base64,/9j/4AAQSkZJRgABAQAAAQABAAD/2wBDABMNDhEODBMRDxEVFBMXHTAfHRoaHToqLCMwRT1JR0Q9Q0FMVm1dTFFoUkFDX4JgaHF1e3x7SlyGkIV3j214e3b/2wBDARQVFR0ZHTgfHzh2T0NPdnZ2dnZ2dnZ2dnZ2dnZ2dnZ2dnZ2dnZ2dnZ2dnZ2dnZ2dnZ2dnZ2dnZ2dnZ2dnZ2dnb/wAARCAC+AL4DASIAAhEBAxEB/8QAGAABAQEBAQAAAAAAAAAAAAAAAAECAwb/xAAnEAEBAAEEAgICAgIDAAAAAAAAARECITFRQWEScSKBMqEDkRNisf/EABYBAQEBAAAAAAAAAAAAAAAAAAABAv/EAB0RAQEBAAMAAwEAAAAAAAAAAAABEQIhMRJBUWH/2gAMAwEAAhEDEQA/APGgAAQFTyoAB6AhcigkDgzAKE7UDONOPN5QvoyLokUEQVACqgH6MgARf0AIpzQD0Ya06cy45gsmoinAgEhgEkUgCeVLMmIDWizTfleZx9spxVF3rEoqYEAwTeAIqAC4TgFQqwDHsip5BTg/ROQN+z7UwAJKt44BPOy79mFA1Yztx4Qu1P0Lbt1Lwb9xrb4+6gWYz9qtiSiCedi0A3IqUAE5BTjYIBknakAL2qXfYFzO052itaJLqxdpfIsm3EFsstl5gIzNtqq2GPQtS6bLvyNarm583lCHL3pEalxqmOUwH0unTmW+IyXjYC3pE9NJzuIIuE9AJVKBgip3gFJdzcnAGPtZAzgFOIfR5mQaurOMzNkw1oumap8pt3nhkTGpzu6urTdOqy+Ea135aNPc2+4x+XUIcpJei73E8GPZp49qrLPF+1NXCb9f2Bdkk2LzMqDNmwqeQEvLTMA/acXdpLAMqhAU4qpOwXJN7npUu1yDRZmBep5AlzFm5NlFmAXsC+9s38bnxT5RZvc/6URnm+orUmZe5uyLZiWZjOdlvrkxgRLSTZbwkBEu1aZ5oByqX0ASNXVLpx8NP3ugt6WW6eLZ9JL3yHkNrSXfY37Jtb2IuJ0WY3iluICiSXHJc4BrRqs3lxlbqt5uUExr5XzTGJOhqbf478t5eIxc9/0ReU8rWm/H8uuPtf8Al1+v9RzlucVTN9Jz5cZnGmq3VvWVZmcKzbvdVnndbnAImEnSpeQVLcG55BTTjfNx+k54AW+tycBxQUvZmE3v0C5vRzZLsFmZ7BoSbwt29i4S4tmMxc+ibQEa138seJtGWrc6c+YzmdpGufupq4z0s352+0szd+BUNWnjeWekLxsZC/wZzjZbUEMpO1TigqWZVKBSBAUnaYWApxfsM7zyClqY+zi5BoRQJcqzje3gx7oLzfRskuyg6fz/AMf/AG0f+OZNV03OnlMe0jXK7n6W4+0xs1+Px3/l2yqWYWIrPIipzT9kAwl2aS0E+2kJQVPJkgLv6J5C9gqyZ27ZyZ3CN658dVmm5k800avjqzZPTIi73sUTPg+UVC/y2M3r+yKCTm5VLtuZgFSW4LvsAXIICpeTJOwM+k8ql9AoigE6DkFPKYJtsCl7C0FM7Jgs6BZsIATpU5piAc1Um2wBQtTAKkMAAJzQVKqALjBpuLnAKm/aicCKVMrOwDyqUFGfkZzsCw3UAnAmcJ8gWm/onagnkKZAFktlx4mUAScKbfsEMhyD/9k="

local gui = Instance.new("ScreenGui")
gui.Name = "dragon0nxHub"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Parent = game.CoreGui

local win = Instance.new("Frame")
win.Name = "Window"
win.Size = UDim2.fromOffset(520, 520)
win.Position = UDim2.fromOffset(60, 80)
win.BackgroundColor3 = BG
win.BorderSizePixel = 0
win.Active = true
win.ClipsDescendants = true
win.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 8)
corner.Parent = win

local bgImage = Instance.new("ImageLabel")
bgImage.Name = "Background"
bgImage.Size = UDim2.new(1, 0, 1, 0)
bgImage.BackgroundTransparency = 1
bgImage.Image = HEX
bgImage.ImageColor3 = Color3.fromRGB(255, 255, 255)
bgImage.ScaleType = Enum.ScaleType.Tile
bgImage.TileSize = UDim2.fromOffset(150, 150)
bgImage.Parent = win

local bgTint = Instance.new("Frame")
bgTint.Name = "Tint"
bgTint.Size = UDim2.new(1, 0, 1, 0)
bgTint.BackgroundColor3 = BG
bgTint.BackgroundTransparency = 0.25
bgTint.BorderSizePixel = 0
bgTint.Parent = win

local stroke = Instance.new("UIStroke")
stroke.Color = LINE
stroke.Thickness = 1
stroke.Parent = win

local header = Instance.new("Frame")
header.Name = "Header"
header.Size = UDim2.new(1, 0, 0, 44)
header.BackgroundTransparency = 1
header.Parent = win

local side = Instance.new("Frame")
side.Name = "Sidebar"
side.Size = UDim2.new(0, 150, 1, -44)
side.Position = UDim2.fromOffset(0, 44)
side.BackgroundColor3 = PANEL
side.BackgroundTransparency = 0.35
side.BorderSizePixel = 0
side.Parent = win

local brand = Instance.new("TextLabel")
brand.Size = UDim2.new(1, -16, 0, 24)
brand.Position = UDim2.fromOffset(14, 10)
brand.BackgroundTransparency = 1
brand.Font = Enum.Font.GothamBold
brand.TextSize = 16
brand.TextXAlignment = Enum.TextXAlignment.Left
brand.TextColor3 = PINK
brand.Text = "dragon0nx"
brand.Parent = side

local ver = Instance.new("TextLabel")
ver.Size = UDim2.new(1, -16, 0, 14)
ver.Position = UDim2.fromOffset(14, 34)
ver.BackgroundTransparency = 1
ver.Font = Enum.Font.Gotham
ver.TextSize = 11
ver.TextXAlignment = Enum.TextXAlignment.Left
ver.TextColor3 = MUTED
ver.Text = "mic up hub v1.1"
ver.Parent = side

local navHolder = Instance.new("Frame")
navHolder.Size = UDim2.new(1, 0, 1, -60)
navHolder.Position = UDim2.fromOffset(0, 58)
navHolder.BackgroundTransparency = 1
navHolder.Parent = side

local navList = Instance.new("UIListLayout")
navList.Padding = UDim.new(0, 2)
navList.Parent = navHolder

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.new(1, -150, 1, -44)
main.Position = UDim2.fromOffset(150, 44)
main.BackgroundTransparency = 1
main.Parent = win

local crumb = Instance.new("TextLabel")
crumb.Size = UDim2.new(1, -24, 0, 14)
crumb.Position = UDim2.fromOffset(14, 6)
crumb.BackgroundTransparency = 1
crumb.Font = Enum.Font.Gotham
crumb.TextSize = 11
crumb.TextXAlignment = Enum.TextXAlignment.Left
crumb.TextColor3 = MUTED
crumb.Text = "dragon0nx" .. ARROW .. "commands"
crumb.Parent = main

local pageTitle = Instance.new("TextLabel")
pageTitle.Size = UDim2.new(1, -70, 0, 22)
pageTitle.Position = UDim2.fromOffset(14, 20)
pageTitle.BackgroundTransparency = 1
pageTitle.Font = Enum.Font.GothamBold
pageTitle.TextSize = 15
pageTitle.TextXAlignment = Enum.TextXAlignment.Left
pageTitle.TextColor3 = TXT
pageTitle.Text = "commands"
pageTitle.Parent = main

local function winBtn(x, label)
    local b = Instance.new("TextButton")
    b.Size = UDim2.fromOffset(24, 24)
    b.Position = UDim2.new(1, x, 0, 18)
    b.BackgroundTransparency = 1
    b.Font = Enum.Font.GothamBold
    b.TextSize = 14
    b.TextColor3 = MUTED
    b.Text = label
    b.Parent = main
    return b
end

local minBtn = winBtn(-58, "_")
minBtn.MouseButton1Click:Connect(function() win.Visible = false end)
local closeBtn = winBtn(-30, "X")
closeBtn.MouseButton1Click:Connect(function() win.Visible = false end)

local searchBox = Instance.new("TextBox")
searchBox.Name = "Search"
searchBox.Size = UDim2.new(1, -28, 0, 28)
searchBox.Position = UDim2.fromOffset(14, 50)
searchBox.BackgroundColor3 = CARD
searchBox.BackgroundTransparency = 0.15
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

local sbCorner = Instance.new("UICorner")
sbCorner.CornerRadius = UDim.new(0, 6)
sbCorner.Parent = searchBox

local body = Instance.new("ScrollingFrame")
body.Name = "Body"
body.Size = UDim2.new(1, -14, 1, -100)
body.Position = UDim2.fromOffset(14, 88)
body.BackgroundTransparency = 1
body.BorderSizePixel = 0
body.ScrollBarThickness = 4
body.ScrollBarImageColor3 = LINE
body.CanvasSize = UDim2.new(0, 0, 0, 0)
body.AutomaticCanvasSize = Enum.AutomaticSize.Y
body.Parent = main

local bodyList = Instance.new("UIListLayout")
bodyList.Padding = UDim.new(0, 6)
bodyList.SortOrder = Enum.SortOrder.LayoutOrder
bodyList.Parent = body

local order = 0
local commandCards = {}

local function label(text)
    order = order + 1
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, -8, 0, 16)
    l.BackgroundTransparency = 1
    l.Font = Enum.Font.GothamBold
    l.TextSize = 10
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.TextColor3 = MUTED
    l.Text = string.upper(text)
    l.LayoutOrder = order
    l.Parent = body
    return l
end

local function setState(row, text, on)
    local lbl = row:FindFirstChild("State")
    if lbl then
        lbl.Text = text
        lbl.TextColor3 = on and PINK or MUTED
    end
end

local function addCard(name, state, working, onclick)
    order = order + 1
    local row = Instance.new("Frame")
    row.Name = name
    row.Size = UDim2.new(1, -8, 0, 36)
    row.BackgroundColor3 = CARD
    row.BackgroundTransparency = 0.15
    row.BorderSizePixel = 0
    row.LayoutOrder = order
    row.Parent = body
    table.insert(commandCards, { row = row, name = string.lower(name) })

    local rc = Instance.new("UICorner")
    rc.CornerRadius = UDim.new(0, 6)
    rc.Parent = row

    local rs = Instance.new("UIStroke")
    rs.Color = LINE
    rs.Thickness = 1
    rs.Parent = row

    local nameLbl = Instance.new("TextLabel")
    nameLbl.Size = UDim2.new(1, -110, 1, 0)
    nameLbl.Position = UDim2.fromOffset(12, 0)
    nameLbl.BackgroundTransparency = 1
    nameLbl.Font = Enum.Font.Gotham
    nameLbl.TextSize = 13
    nameLbl.TextXAlignment = Enum.TextXAlignment.Left
    nameLbl.TextColor3 = TXT
    nameLbl.Text = name
    nameLbl.Parent = row

    local stateLbl = Instance.new("TextLabel")
    stateLbl.Name = "State"
    stateLbl.Size = UDim2.fromOffset(60, 14)
    stateLbl.Position = UDim2.new(1, -96, 0, 11)
    stateLbl.BackgroundTransparency = 1
    stateLbl.Font = Enum.Font.Gotham
    stateLbl.TextSize = 11
    stateLbl.TextXAlignment = Enum.TextXAlignment.Right
    stateLbl.TextColor3 = working and PINK or MUTED
    stateLbl.Text = state
    stateLbl.Parent = row

    local dots = Instance.new("TextButton")
    dots.Size = UDim2.fromOffset(26, 20)
    dots.Position = UDim2.new(1, -34, 0, 8)
    dots.BackgroundColor3 = PANEL
    dots.BorderSizePixel = 0
    dots.Font = Enum.Font.GothamBold
    dots.TextSize = 12
    dots.TextColor3 = TXT
    dots.Text = "..."
    dots.Parent = row

    local dc = Instance.new("UICorner")
    dc.CornerRadius = UDim.new(0, 5)
    dc.Parent = dots

    if onclick then
        dots.MouseButton1Click:Connect(onclick)
        row.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                onclick()
            end
        end)
    end

    local star = Instance.new("TextButton")
    star.Size = UDim2.fromOffset(20, 20)
    star.Position = UDim2.new(1, -62, 0, 8)
    star.BackgroundTransparency = 1
    star.Font = Enum.Font.GothamBold
    star.TextSize = 14
    star.TextColor3 = LINE
    star.Text = "*"
    star.Parent = row

    local starred = false
    star.MouseButton1Click:Connect(function()
        starred = not starred
        star.TextColor3 = starred and PINK or LINE
    end)

    return row
end

-- noclip
local Players = game:GetService("Players")
local LP = Players.LocalPlayer
local RunService = game:GetService("RunService")
local noclipOn = false
local noclipConn = nil

local function setNoclip(on)
    noclipOn = on
    if noclipConn then
        noclipConn:Disconnect()
        noclipConn = nil
    end
    if not on then
        local c = LP.Character
        if c then
            for _, part in ipairs(c:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = true
                end
            end
        end
        return
    end
    noclipConn = RunService.Stepped:Connect(function()
        local c = LP.Character
        if not c then return end
        for _, part in ipairs(c:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end)
end

addCard("Dash", "202", true)
local noclipRow = addCard("Noclip", "Disabled", false, function()
    setNoclip(not noclipOn)
    setState(noclipRow, noclipOn and "Enabled" or "Disabled", noclipOn)
end)
addCard("Click TP", "Disabled", false)
addCard("Air Walk", "Enabled", false)
label("character")
addCard("Invisible", "Disabled", false)
addCard("Anti Ragdoll", "Disabled", false)
addCard("Walk Speed", "16", false)
addCard("Jump Power", "50", false)
label("visuals")
addCard("Fullbright", "Disabled", false)
addCard("ESP Players", "Disabled", false)
label("teleport")
addCard("Room Spawn", "Disabled", false)

-- pages
local pages = { "commands", "players", "emotes", "larp", "way points", "servers", "settings" }
local pageViews = {}
local navRows = {}

local function showPage(name)
    for k, view in pairs(pageViews) do
        view.Visible = (k == name)
    end
    for k, btn in pairs(navRows) do
        if k == name then
            btn.BackgroundColor3 = PINK_DIM
            btn.TextColor3 = PINK
        else
            btn.BackgroundColor3 = PANEL
            btn.TextColor3 = MUTED
        end
    end
    pageTitle.Text = name
    crumb.Text = "dragon0nx" .. ARROW .. name
    searchBox.Visible = (name == "commands")
    body.Visible = (name == "commands")
end

for i = 1, #pages do
    local pname = pages[i]
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -16, 0, 26)
    b.Position = UDim2.fromOffset(8, 0)
    b.BackgroundColor3 = PANEL
    b.BorderSizePixel = 0
    b.Font = Enum.Font.Gotham
    b.TextSize = 12
    b.TextXAlignment = Enum.TextXAlignment.Left
    b.TextColor3 = MUTED
    b.Text = string.upper(pname)
    b.LayoutOrder = i
    b.Parent = navHolder
    navRows[pname] = b
    b.MouseButton1Click:Connect(function()
        showPage(pname)
    end)
end

-- settings page
local settingsPage = Instance.new("Frame")
settingsPage.Name = "Settings"
settingsPage.Size = UDim2.new(1, -14, 1, -88)
settingsPage.Position = UDim2.fromOffset(14, 52)
settingsPage.BackgroundTransparency = 1
settingsPage.Visible = false
settingsPage.Parent = main
pageViews["settings"] = settingsPage

local settingsList = Instance.new("UIListLayout")
settingsList.Padding = UDim.new(0, 8)
settingsList.Parent = settingsPage

local function heading(text)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, 0, 0, 16)
    l.BackgroundTransparency = 1
    l.Font = Enum.Font.GothamBold
    l.TextSize = 10
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.TextColor3 = MUTED
    l.Text = string.upper(text)
    l.Parent = settingsPage
    return l
end

heading("background colour")

local currentSwatch = Instance.new("TextLabel")
currentSwatch.Size = UDim2.new(1, 0, 0, 40)
currentSwatch.BackgroundColor3 = BG
currentSwatch.BorderSizePixel = 0
currentSwatch.Font = Enum.Font.GothamBold
currentSwatch.TextSize = 11
currentSwatch.TextColor3 = TXT
currentSwatch.Text = "current: 14, 12, 20"
currentSwatch.Parent = settingsPage

local csCorner = Instance.new("UICorner")
csCorner.CornerRadius = UDim.new(0, 6)
csCorner.Parent = currentSwatch

local csStroke = Instance.new("UIStroke")
csStroke.Color = LINE
csStroke.Thickness = 1
csStroke.Parent = currentSwatch

local presets = {
    { name = "void", r = 14, g = 12, b = 20 },
    { name = "blood", r = 30, g = 8, b = 10 },
    { name = "abyss", r = 8, g = 14, b = 28 },
    { name = "forest", r = 10, g = 24, b = 16 },
    { name = "coal", r = 18, g = 18, b = 18 },
    { name = "royal", r = 26, g = 12, b = 38 },
}

local presetHolder = Instance.new("Frame")
presetHolder.Size = UDim2.new(1, 0, 0, 34)
presetHolder.BackgroundTransparency = 1
presetHolder.Parent = settingsPage

local presetList = Instance.new("UIListLayout")
presetList.FillDirection = Enum.FillDirection.Horizontal
presetList.Padding = UDim.new(0, 6)
presetList.Parent = presetHolder

local function applyBackground(col)
    BG = col
    win.BackgroundColor3 = col
    bgTint.BackgroundColor3 = col
    currentSwatch.BackgroundColor3 = col
    local r = math.floor(col.R * 255)
    local g = math.floor(col.G * 255)
    local b = math.floor(col.B * 255)
    currentSwatch.Text = "current: " .. r .. ", " .. g .. ", " .. b
end

for _, p in ipairs(presets) do
    local swatch = Instance.new("TextButton")
    swatch.Name = p.name
    swatch.Size = UDim2.fromOffset(48, 34)
    swatch.BackgroundColor3 = Color3.fromRGB(p.r, p.g, p.b)
    swatch.BorderSizePixel = 0
    swatch.Font = Enum.Font.Gotham
    swatch.TextSize = 10
    swatch.TextColor3 = TXT
    swatch.Text = p.name
    swatch.Parent = presetHolder

    local pc = Instance.new("UICorner")
    pc.CornerRadius = UDim.new(0, 6)
    pc.Parent = swatch

    local ps = Instance.new("UIStroke")
    ps.Color = LINE
    ps.Thickness = 1
    ps.Parent = swatch

    swatch.MouseButton1Click:Connect(function()
        applyBackground(Color3.fromRGB(p.r, p.g, p.b))
    end)
end

heading("custom hex colour")

local hexBox = Instance.new("TextBox")
hexBox.Size = UDim2.new(1, -70, 0, 30)
hexBox.BackgroundColor3 = CARD
hexBox.BorderSizePixel = 0
hexBox.Font = Enum.Font.Gotham
hexBox.TextSize = 12
hexBox.TextColor3 = TXT
hexBox.PlaceholderColor3 = MUTED
hexBox.PlaceholderText = "#0e0c14"
hexBox.Text = ""
hexBox.ClearTextOnFocus = false
hexBox.TextXAlignment = Enum.TextXAlignment.Left
hexBox.Parent = settingsPage

local hc = Instance.new("UICorner")
hc.CornerRadius = UDim.new(0, 6)
hc.Parent = hexBox

local hexPad = Instance.new("UIPadding")
hexPad.PaddingLeft = UDim.new(0, 10)
hexPad.Parent = hexBox

local hexApply = Instance.new("TextButton")
hexApply.Size = UDim2.fromOffset(62, 30)
hexApply.BackgroundColor3 = PINK
hexApply.BorderSizePixel = 0
hexApply.Font = Enum.Font.GothamBold
hexApply.TextSize = 11
hexApply.TextColor3 = Color3.fromRGB(20, 16, 26)
hexApply.Text = "apply"
hexApply.Parent = settingsPage

local ha = Instance.new("UICorner")
ha.CornerRadius = UDim.new(0, 6)
ha.Parent = hexApply

-- hex text box and apply button side by side
local hexRow = Instance.new("Frame")
hexRow.Size = UDim2.new(1, 0, 0, 30)
hexRow.BackgroundTransparency = 1
hexRow.Parent = settingsPage
settingsPage.UIListLayout:Add(hexRow)
hexBox.Parent = hexRow
hexApply.Parent = hexRow
hexApply.Position = UDim2.new(1, -62, 0, 0)

local hexHint = Instance.new("TextLabel")
hexHint.Size = UDim2.new(1, 0, 0, 26)
hexHint.BackgroundTransparency = 1
hexHint.Font = Enum.Font.Gotham
hexHint.TextSize = 10
hexHint.TextXAlignment = Enum.TextXAlignment.Left
hexHint.TextWrapped = true
hexHint.TextColor3 = MUTED
hexHint.Text = "type a colour like #ff2d55 or #1b2b3a and press apply. resets when you re-run the script."
hexHint.Parent = settingsPage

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

heading("window")

local hideBtn = Instance.new("TextButton")
hideBtn.Size = UDim2.new(1, 0, 0, 32)
hideBtn.BackgroundColor3 = CARD
hideBtn.BorderSizePixel = 0
hideBtn.Font = Enum.Font.Gotham
hideBtn.TextSize = 12
hideBtn.TextColor3 = TXT
hideBtn.Text = "hide window  (J to reopen)"
hideBtn.Parent = settingsPage

local hb = Instance.new("UICorner")
hb.CornerRadius = UDim.new(0, 6)
hb.Parent = hideBtn

hideBtn.MouseButton1Click:Connect(function()
    win.Visible = false
end)

-- placeholder pages
local function placeholder(pname)
    local page = Instance.new("Frame")
    page.Size = UDim2.new(1, -14, 1, -88)
    page.Position = UDim2.fromOffset(14, 52)
    page.BackgroundTransparency = 1
    page.Visible = false
    page.Parent = main
    pageViews[pname] = page

    local box = Instance.new("Frame")
    box.Size = UDim2.new(1, 0, 0, 90)
    box.BackgroundColor3 = CARD
    box.BackgroundTransparency = 0.2
    box.BorderSizePixel = 0
    box.Parent = page

    local bc = Instance.new("UICorner")
    bc.CornerRadius = UDim.new(0, 6)
    bc.Parent = box

    local bs = Instance.new("UIStroke")
    bs.Color = LINE
    bs.Thickness = 1
    bs.Parent = box

    local t = Instance.new("TextLabel")
    t.Size = UDim2.new(1, -20, 1, 0)
    t.Position = UDim2.fromOffset(10, 0)
    t.BackgroundTransparency = 1
    t.Font = Enum.Font.Gotham
    t.TextSize = 12
    t.TextWrapped = true
    t.TextColor3 = MUTED
    t.Text = string.upper(pname) .. " - not wired up yet. commands and settings work."
    t.Parent = box
end

for _, p in ipairs({ "players", "emotes", "larp", "way points", "servers" }) do
    placeholder(p)
end

showPage("commands")

-- search filter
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

-- drag
local dragging, dragStart, startPos
header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = win.Position
    end
end)
UIS.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        win.Position = UDim2.fromOffset(
            startPos.X.Offset + delta.X,
            startPos.Y.Offset + delta.Y
        )
    end
end)
UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

-- J toggles
_G.dragon0nxKeyConn = UIS.InputBegan:Connect(function(input, processed)
    if processed then return end
    if input.KeyCode == Enum.KeyCode.J then
        win.Visible = not win.Visible
    end
end)

print("dragon0nx hub loaded - press J")
