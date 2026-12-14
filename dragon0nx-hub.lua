-- dragon0nx hub | UI only, no cheats wired yet
-- Press J to open/close. Drag by the dark strip at the top.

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
win.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 8)
corner.Parent = win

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
side.BorderSizePixel = 0
side.Parent = win

local brand = Instance.new("TextLabel")
brand.Name = "Brand"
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
ver.Text = "mic up hub v1.0"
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
pageTitle.Name = "PageTitle"
pageTitle.Size = UDim2.new(1, -70, 0, 22)
pageTitle.Position = UDim2.fromOffset(14, 20)
pageTitle.BackgroundTransparency = 1
pageTitle.Font = Enum.Font.GothamBold
pageTitle.TextSize = 15
pageTitle.TextXAlignment = Enum.TextXAlignment.Left
pageTitle.TextColor3 = TXT
pageTitle.Text = "commands"
pageTitle.Parent = main

local minBtn = Instance.new("TextButton")
minBtn.Size = UDim2.fromOffset(24, 24)
minBtn.Position = UDim2.new(1, -58, 0, 18)
minBtn.BackgroundTransparency = 1
minBtn.Font = Enum.Font.GothamBold
minBtn.TextSize = 14
minBtn.TextColor3 = MUTED
minBtn.Text = "_"
minBtn.Parent = main
minBtn.MouseButton1Click:Connect(function()
    win.Visible = false
end)

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.fromOffset(24, 24)
closeBtn.Position = UDim2.new(1, -30, 0, 18)
closeBtn.BackgroundTransparency = 1
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 14
closeBtn.TextColor3 = MUTED
closeBtn.Text = "X"
closeBtn.Parent = main
closeBtn.MouseButton1Click:Connect(function()
    win.Visible = false
end)

local searchBox = Instance.new("TextBox")
searchBox.Name = "Search"
searchBox.Size = UDim2.new(1, -28, 0, 28)
searchBox.Position = UDim2.fromOffset(14, 50)
searchBox.BackgroundColor3 = CARD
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
body.Size = UDim2.new(1, -14, 1, -140)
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

local function addCard(name, state, working, onclick)
    order = order + 1
    local row = Instance.new("Frame")
    row.Name = name
    row.Size = UDim2.new(1, -8, 0, 36)
    row.BackgroundColor3 = CARD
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

    row.InputBegan:Connect(function(input)
        if onclick and input.UserInputType == Enum.UserInputType.MouseButton1 then
            onclick()
        end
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

-- commands page
addCard("Dash", "202", true)
local noclipRow = addCard("Noclip", "Disabled", false, function()
    setNoclip(not noclipOn)
    local lbl = noclipRow and noclipRow:FindFirstChildOfClass("TextLabel")
    for _, l in ipairs(noclipRow:GetChildren()) do
        if l:IsA("TextLabel") and l.Text == "Disabled" or (l:IsA("TextLabel") and l.Text == "Enabled") then
            lbl = l
        end
    end
    if lbl then
        lbl.Text = noclipOn and "Enabled" or "Disabled"
        lbl.TextColor3 = noclipOn and PINK or MUTED
    end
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

-- sidebar nav
local pages = { "commands", "players", "emotes", "larp", "way points", "servers", "settings" }
local navRows = {}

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
        for k, other in pairs(navRows) do
            if k == pname then
                other.BackgroundColor3 = PINK_DIM
                other.TextColor3 = PINK
            else
                other.BackgroundColor3 = PANEL
                other.TextColor3 = MUTED
            end
        end
        pageTitle.Text = pname
        crumb.Text = "dragon0nx" .. ARROW .. pname
    end)
end

navRows["commands"].BackgroundColor3 = PINK_DIM
navRows["commands"].TextColor3 = PINK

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
