-- dragon0nx hub | UI shell only, no cheats wired yet
-- Load with: loadstring / paste, then Execute. Press J to toggle.

local UIS = game:GetService("UserInputService")

if game.CoreGui:FindFirstChild("dragon0nxHub") then
    game.CoreGui.dragon0nxHub:Destroy()
end
if _G.dragon0nxKeyConn then
    _G.dragon0nxKeyConn:Disconnect()
end

-- palette
local BG        = Color3.fromRGB(14, 12, 20)
local PANEL     = Color3.fromRGB(22, 18, 30)
local CARD      = Color3.fromRGB(30, 25, 40)
local LINE      = Color3.fromRGB(58, 42, 76)
local PINK      = Color3.fromRGB(233, 137, 206)
local PINK_DIM  = Color3.fromRGB(70, 35, 66)
local TXT       = Color3.fromRGB(238, 234, 245)
local MUTED     = Color3.fromRGB(140, 130, 158)

local gui = Instance.new("ScreenGui")
gui.Name = "dragon0nxHub"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.DisplayOrder = 999
gui.Parent = game.CoreGui

local win = Instance.new("Frame")
win.Size = UDim2.fromOffset(660, 700)
win.Position = UDim2.fromOffset(90, 50)
win.BackgroundColor3 = BG
win.BorderSizePixel = 0
win.Active = true
win.ClipsDescendants = true
win.Parent = gui

local stroke = Instance.new("UIStroke")
stroke.Color = LINE
stroke.Thickness = 1
stroke.Parent = win

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = win

local function new(class, props, parent)
    local o = Instance.new(class)
    for k, v in pairs(props) do
        o[k] = v
    end
    o.Parent = parent
    return o
end

-- ===== sidebar =====
local side = new("Frame", {
    Size = UDim2.new(0, 190, 1, 0),
    BackgroundTransparency = 1,
    Parent = win,
})

new("TextLabel", {
    Size = UDim2.new(1, -32, 0, 40),
    Position = UDim2.fromOffset(16, 22),
    BackgroundTransparency = 1,
    Font = Enum.Font.GothamBold,
    TextSize = 20,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextColor3 = TXT,
    Text = "dragon0nx",
    Parent = side,
})

new("TextLabel", {
    Size = UDim2.new(1, -32, 0, 18),
    Position = UDim2.fromOffset(16, 60),
    BackgroundTransparency = 1,
    Font = Enum.Font.Gotham,
    TextSize = 11,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextColor3 = MUTED,
    Text = "mic up hub v1.0",
    Parent = side,
})

local navList = new("Frame", {
    Size = UDim2.new(1, -24, 0, 280),
    Position = UDim2.fromOffset(12, 92),
    BackgroundTransparency = 1,
    Parent = side,
})

local navLayout = new("UIListLayout", {
    Padding = UDim.new(0, 4),
    SortOrder = Enum.SortOrder.LayoutOrder,
    Parent = navList,
})

new("TextLabel", {
    Size = UDim2.new(1, 0, 0, 12),
    Position = UDim2.fromOffset(16, 390),
    BackgroundTransparency = 1,
    Font = Enum.Font.Gotham,
    TextSize = 10,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextColor3 = MUTED,
    Text = "settings",
    Parent = side,
})

-- ===== header / title =====
local header = new("Frame", {
    Size = UDim2.new(1, 0, 0, 44),
    BackgroundTransparency = 1,
    Parent = win,
})

local crumb = new("Frame", {
    Size = UDim2.fromOffset(210, 16),
    Position = UDim2.fromOffset(214, 14),
    BackgroundTransparency = 1,
    Parent = win,
})

new("TextLabel", {
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundTransparency = 1,
    Font = Enum.Font.Gotham,
    TextSize = 11,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextColor3 = MUTED,
    Text = "dragon0nx  ›  commands",
    Parent = crumb,
})

local headTitle = new("TextLabel", {
    Size = UDim2.fromOffset(320, 26),
    Position = UDim2.fromOffset(224, 34),
    BackgroundTransparency = 1,
    Font = Enum.Font.GothamBold,
    TextSize = 19,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextColor3 = TXT,
    Text = "commands",
    Parent = win,
})

local close = new("TextButton", {
    Size = UDim2.fromOffset(26, 26),
    Position = UDim2.new(1, -38, 0, 16),
    BackgroundTransparency = 1,
    Font = Enum.Font.GothamBold,
    TextSize = 15,
    TextColor3 = MUTED,
    Text = "X",
    Parent = win,
})

new("TextButton", {
    Size = UDim2.fromOffset(26, 26),
    Position = UDim2.new(1, -70, 0, 16),
    BackgroundTransparency = 1,
    Font = Enum.Font.GothamBold,
    TextSize = 15,
    TextColor3 = MUTED,
    Text = "_",
    Parent = win,
}).MouseButton1Click:Connect(function()
    gui.Enabled = false
end)

local headLine = new("Frame", {
    Size = UDim2.new(1, -206, 0, 1),
    Position = UDim2.fromOffset(206, 66),
    BackgroundColor3 = LINE,
    BorderSizePixel = 0,
    Parent = win,
})

-- ===== search =====
local searchBox = new("Frame", {
    Size = UDim2.new(0, 430, 0, 38),
    Position = UDim2.fromOffset(210, 78),
    BackgroundColor3 = PANEL,
    Parent = win,
})

new("UICorner", { CornerRadius = UDim.new(0, 8), Parent = searchBox })
local sbStroke = new("UIStroke", { Color = LINE, Thickness = 1, Parent = searchBox })

new("TextLabel", {
    Size = UDim2.fromOffset(30, 38),
    BackgroundTransparency = 1,
    Font = Enum.Font.GothamBold,
    TextSize = 14,
    TextColor3 = MUTED,
    Text = "o",
    Parent = searchBox,
})

local search = new("TextBox", {
    Size = UDim2.new(1, -36, 1, 0),
    Position = UDim2.fromOffset(30, 0),
    BackgroundTransparency = 1,
    Font = Enum.Font.Gotham,
    TextSize = 13,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextColor3 = TXT,
    PlaceholderText = "search commands...",
    PlaceholderColor3 = MUTED,
    Text = "",
    ClearTextOnFocus = false,
    Parent = searchBox,
})

-- ===== filter chips =====
local chips = new("Frame", {
    Size = UDim2.new(0, 430, 0, 30),
    Position = UDim2.fromOffset(210, 126),
    BackgroundTransparency = 1,
    Parent = win,
})

local chipLayout = new("UIListLayout", {
    FillDirection = Enum.FillDirection.Horizontal,
    Padding = UDim.new(0, 6),
    SortOrder = Enum.SortOrder.LayoutOrder,
    Parent = chips,
})

-- ===== scroll body =====
local body = new("ScrollingFrame", {
    Size = UDim2.new(0, 442, 1, -230),
    Position = UDim2.fromOffset(204, 164),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 4,
    ScrollBarImageColor3 = PINK_DIM,
    CanvasSize = UDim2.new(0, 0, 0, 0),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    ScrollingDirection = Enum.ScrollingDirection.Y,
    Parent = win,
})

local bodyLayout = new("UIListLayout", {
    Padding = UDim.new(0, 8),
    SortOrder = Enum.SortOrder.LayoutOrder,
    Parent = body,
})

-- ===== helpers =====
local activeNav
local activeChip

local function styleChip(btn, on)
    if on then
        btn.BackgroundColor3 = PINK_DIM
        btn.TextColor3 = TXT
    else
        btn.BackgroundColor3 = PANEL
        btn.TextColor3 = MUTED
    end
end

local NODES = {}

local function buildNav(label, key)
    local btn = new("TextButton", {
        Size = UDim2.new(1, 0, 0, 36),
        BackgroundColor3 = PANEL,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Font = Enum.Font.GothamMedium,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextColor3 = MUTED,
        Text = "   " .. label,
        Parent = navList,
    })
    new("UICorner", { CornerRadius = UDim.new(0, 7), Parent = btn })
    NODES[key] = btn
    return btn
end

local function setNav(key)
    for k, btn in pairs(NODES) do
        if k == key then
            btn.BackgroundTransparency = 0
            btn.BackgroundColor3 = PINK_DIM
            btn.TextColor3 = TXT
        else
            btn.BackgroundTransparency = 1
            btn.TextColor3 = MUTED
        end
    end
    activeNav = key
    headTitle.Text = key:lower()
end

local function buildChip(label)
    local btn = new("TextButton", {
        Size = UDim2.fromOffset(70, 26),
        BackgroundColor3 = PANEL,
        BorderSizePixel = 0,
        Font = Enum.Font.Gotham,
        TextSize = 11,
        TextColor3 = MUTED,
        Text = label,
        Parent = chips,
    })
    new("UICorner", { CornerRadius = UDim.new(0, 6), Parent = btn })
    return btn
end

local function star(btn)
    local fav = new("TextButton", {
        Size = UDim2.fromOffset(26, 26),
        Position = UDim2.new(1, -34, 0, 12),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        TextSize = 15,
        TextColor3 = MUTED,
        Text = "*",
        Parent = btn,
    })
    local on = false
    fav.MouseButton1Click:Connect(function()
        on = not on
        fav.TextColor3 = on and PINK or MUTED
    end)
    return fav
end

local function buildCard(titleText, subText, isToggle)
    local card = new("TextButton", {
        Size = UDim2.new(1, -8, 0, 58),
        BackgroundColor3 = CARD,
        BorderSizePixel = 0,
        Text = "",
        AutoButtonColor = false,
        Parent = body,
    })
    new("UICorner", { CornerRadius = UDim.new(0, 8), Parent = card })
    new("UIStroke", { Color = LINE, Thickness = 1, Parent = card })

    new("TextLabel", {
        Size = UDim2.new(1, -130, 0, 18),
        Position = UDim2.fromOffset(12, 10),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextColor3 = TXT,
        Text = titleText,
        Parent = card,
    })

    local sub = new("TextLabel", {
        Size = UDim2.new(1, -130, 0, 16),
        Position = UDim2.fromOffset(12, 30),
        BackgroundTransparency = 1,
        Font = Enum.Font.Gotham,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextColor3 = MUTED,
        Text = subText,
        Parent = card,
    })

    local action = new("TextButton", {
        Size = UDim2.fromOffset(34, 24),
        Position = UDim2.new(1, -76, 0, 17),
        BackgroundColor3 = PANEL,
        BorderSizePixel = 0,
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        TextColor3 = MUTED,
        Text = isToggle and "-" or "...",
        Parent = card,
    })
    new("UICorner", { CornerRadius = UDim.new(0, 6), Parent = action })
    new("UIStroke", { Color = LINE, Thickness = 1, Parent = action })

    star(card)

    return card, sub, action
end

local function sectionLabel(text)
    new("TextLabel", {
        Size = UDim2.new(1, -8, 0, 16),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        TextSize = 10,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextColor3 = MUTED,
        Text = text:upper(),
        Parent = body,
    })
end

-- ===== content, crouch into the screenshot's shape =====
local dashCard, dashSub, dashAction = buildCard("Dash", "Dash forward", false)
local dashPowerBox = new("Frame", {
    Size = UDim2.new(1, -8, 0, 46),
    BackgroundTransparency = 1,
    Parent = body,
})
new("TextLabel", {
    Size = UDim2.new(0, 200, 0, 16),
    BackgroundTransparency = 1,
    Font = Enum.Font.Gotham,
    TextSize = 11,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextColor3 = MUTED,
    Text = "Dash Power",
    Parent = dashPowerBox,
})
local powerInput = new("TextBox", {
    Size = UDim2.fromOffset(70, 24),
    Position = UDim2.new(1, -108, 0, -4),
    BackgroundColor3 = PANEL,
    BorderSizePixel = 0,
    Font = Enum.Font.Gotham,
    TextSize = 12,
    TextColor3 = TXT,
    Text = "202",
    Parent = dashPowerBox,
})
new("UICorner", { CornerRadius = UDim.new(0, 6), Parent = powerInput })
new("UIStroke", { Color = LINE, Thickness = 1, Parent = powerInput })
local resetBtn = new("TextButton", {
    Size = UDim2.fromOffset(36, 24),
    Position = UDim2.new(1, -40, 0, -4),
    BackgroundColor3 = PANEL,
    BorderSizePixel = 0,
    Font = Enum.Font.Gotham,
    TextSize = 10,
    TextColor3 = MUTED,
    Text = "Reset",
    Parent = dashPowerBox,
})
new("UICorner", { CornerRadius = UDim.new(0, 6), Parent = resetBtn })

local track = new("Frame", {
    Size = UDim2.new(1, -20, 0, 3),
    Position = UDim2.fromOffset(10, 28),
    BackgroundColor3 = LINE,
    BorderSizePixel = 0,
    Parent = dashPowerBox,
})
new("Frame", {
    Size = UDim2.new(0.5, 0, 1, 0),
    BackgroundColor3 = PINK,
    BorderSizePixel = 0,
    Parent = track,
})
new("Frame", {
    Size = UDim2.fromOffset(9, 9),
local knob = new("Frame", {
    Size = UDim2.fromOffset(9, 9),
    Position = UDim2.new(0.5, -4, 0, -3),
    BackgroundColor3 = PINK,
    BorderSizePixel = 0,
    Parent = track,
})
knob.Name = "Knob"
new("UICorner", { CornerRadius = UDim.new(1, 0), Parent = track.Knob }) 
        
buildCard("Noclip", "Disabled", true)
buildCard("Click TP", "Disabled", true)
buildCard("Air Walk", "Enabled", true)
sectionLabel("character")
buildCard("Invisible", "Disabled", true)
buildCard("Anti Ragdoll", "Disabled", true)
buildCard("Walk Speed", "Disabled", true)
sectionLabel("visuals")
buildCard("Fullbright", "Disabled", true)
buildCard("ESP Players", "Disabled", true)
sectionLabel("teleport")
buildCard("Lobby", "Teleport", false)
buildCard("Way Point 1", "Teleport", false)
buildCard("Way Point 2", "Teleport", false)

-- ===== nav items =====
local navDefs = {
    { "Commands", "commands" },
    { "Players", "players" },
    { "Emotes", "emotes" },
    { "Larp", "larp" },
    { "Way Points", "way points" },
    { "Servers", "servers" },
    { "Settings", "settings" },
}
for i, def in ipairs(navDefs) do
    local btn = buildNav(def[1], def[2])
    btn.LayoutOrder = i
    btn.MouseButton1Click:Connect(function()
        setNav(def[2])
    end)
end
setNav("commands")

local chipDefs = { "Favorites", "All", "Movement", "Character", "Visuals" }
for i, label in ipairs(chipDefs) do
    local btn = buildChip(label)
    btn.LayoutOrder = i
    styleChip(btn, i == 1)
    activeChip = activeChip or btn
    btn.MouseButton1Click:Connect(function()
        styleChip(activeChip, false)
        styleChip(btn, true)
        activeChip = btn
    end)
end

-- ===== search filter =====
search:GetPropertyChangedSignal("Text"):Connect(function()
    local q = search.Text:lower()
    for _, obj in ipairs(body:GetChildren()) do
        if obj:IsA("TextButton") and obj.Text == "" then
            local nameLabel = obj:FindFirstChildOfClass("TextLabel")
            local name = nameLabel and nameLabel.Text:lower() or ""
            obj.Visible = q == "" or name:find(q, 1, true) ~= nil
        end
    end
end)

-- ===== close / toggle =====
close.MouseButton1Click:Connect(function()
    gui.Enabled = false
end)

_G.dragon0nxKeyConn = UIS.InputBegan:Connect(function(input, processed)
    if processed then return end
    if input.KeyCode == Enum.KeyCode.J then
        gui.Enabled = not gui.Enabled
    end
end)

-- ===== dragging =====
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
        local d = input.Position - dragStart
        win.Position = UDim2.fromOffset(startPos.X.Offset + d.X, startPos.Y.Offset + d.Y)
    end
end)
UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)
