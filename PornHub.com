--[[
⠀⠀⠀⠀⠀⢀⣴⣿⣿⣿⣿⣿⣿⣦⡀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⣼⣿⣿⣟⣻⣿⡏⠻⣿⣿⣦⡀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⣼⣿⣿⣿⢿⣿⣿⠗⠀⢹⣿⣿⣟⡄⠀⠀⠀⠀⠀
⠀⠀⠀⢰⣿⣿⣇⣻⡮⢟⠛⠛⠛⣻⣿⣿⣿⠘⡀⠀⠀⠀⠀
⠀⠀⠀⢸⣿⣿⡿⣷⡰⠀⠀⣀⢉⣸⣿⣿⣿⡶⠁⠀⠀⠀⠀
⠀⠀⠀⢸⣿⣿⣽⣶⣦⡀⢾⣏⠐⣿⣿⣿⠿⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠈⢟⡿⠿⠟⠿⣙⡄⠈⠓⡄⠉⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⢰⠃⠀⠀⠀⠈⠉⡖⠀⡟⠢⡄⠀⡀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⢸⠀⠀⠀⢢⠀⢀⡆⠀⡇⠀⠈⠢⡈⠠⠀⠀⠀⠀
⠀⠀⠀⠀⠘⡆⠀⠀⠈⣧⢸⠀⠀⡇⠢⡀⠀⠈⠦⡇⠀⠀⠀
⠀⠀⠀⠀⠀⠹⡆⠀⠀⢨⠃⠀⠀⣇⠀⠈⠢⠀⠀⠈⢢⠀⠀
⠀⠀⠀⠀⠀⠀⠑⡀⠀⠇⠀⠀⠀⡇⠳⡀⠀⢱⠀⠀⠀⢳⡀
⠀⠀⠀⠀⠀⠀⠀⠱⣾⠀⠀⠀⠀⡇⠀⠑⡀⡸⠄⠀⠀⣜⢘
⠀⠀⠀⠀⠀⠀⠀⠀⠙⣄⠀⠀⣰⢀⣤⡤⠼⣧⣤⣤⡾⠟⠁
⠀⠀⠀⠀⠀⠀⠀⠀⢀⣼⠑⠒⠉⠉⠁⠀⢠⠀⣽⠁⠀⠀⠀
⠀⠀⠀⠀⠀⢀⡠⠔⠉⠈⠣⠀⠀⠀⠀⠀⠀⣰⡏⠀⠀⠀⠀
⠀⠀⠀⢠⡖⠋⠀⠀⠀⠀⠀⠀⠀⠀⠀⠆⠀⡇⠃⠀⠀⠀⠀
⠀⠀⣴⠛⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀⡜⠀⢀⠃⠃⠀⠀⠀⠀
⠀⡼⠃⣸⡉⠢⠀⠀⢆⠀⠀⠀⠀⠀⠁⠀⠼⣦⡆⠀⠀⠀⠀
⢰⠁⠀⠏⡇⠀⠈⠐⢬⣄⠀⠀⠀⠀⠀⢀⣼⢿⠅⠀⠀⠀⠀
⢸⠀⢠⢀⠁⠀⠀⠀⠀⢇⠈⠁⢒⠖⠊⠉⠀⠘⡆⠀⠀⠀⠀
⢸⠀⡜⡘⠀⠀⠀⠀⠀⠘⣦⠔⠁⠀⠀⠀⠀⠀⠸⡄⠀⠀
]]

if not game:IsLoaded() then game.Loaded:Wait() end

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local TextService = game:GetService("TextService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
while not player do
    task.wait()
    player = Players.LocalPlayer
end
local playerGui = player:WaitForChild("PlayerGui")

for _, name in ipairs({ "DestroyaHub", "EfrenHub" }) do
    local old = playerGui:FindFirstChild(name)
    if old then old:Destroy() end
end
pcall(function()
    local core = game:GetService("CoreGui")
    for _, name in ipairs({ "DestroyaHub", "EfrenHub" }) do
        local c = core:FindFirstChild(name)
        if c then c:Destroy() end
    end
end)
pcall(function() RunService:UnbindFromRenderStep("DestroyaCam") end)

local Screen = Instance.new("ScreenGui")
Screen.Name = "DestroyaHub"
Screen.ResetOnSpawn = false
Screen.IgnoreGuiInset = true
Screen.DisplayOrder = 100000
Screen.Enabled = true
Screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local function montar()
    local ok = pcall(function() Screen.Parent = playerGui end)
    if not ok or not Screen.Parent then
        task.wait(0.15)
        pcall(function() Screen.Parent = playerGui end)
    end
end
montar()

local Err = Instance.new("TextLabel")
Err.Size = UDim2.fromOffset(520, 200)
Err.Position = UDim2.new(0.5, -260, 0, 70)
Err.BackgroundColor3 = Color3.fromRGB(30, 20, 56)
Err.BorderSizePixel = 0
Err.TextColor3 = Color3.new(1, 1, 1)
Err.TextSize = 12
Err.Font = Enum.Font.Code
Err.TextWrapped = true
Err.TextXAlignment = Enum.TextXAlignment.Left
Err.TextYAlignment = Enum.TextYAlignment.Top
Err.Visible = false
Err.ZIndex = 5001
Err.Parent = Screen

local CONFIG = {
    ESP_MAX = 170, ESP_TICK = 0.12, MAX_TARGETS = 8,
    CAZA_RANGO = 70, CAZA_ESPERA = 30,
    SLIDE_FUERZA = 95, SLIDE_CADA = 0.7,
    WALL_RADIUS = 170, WALL_ALPHA = 0.62, VEL_DEF = 22,
    GOLD_RANGE = 20, CELL_H = 34,
    IMG_FONDO = "rbxassetid://120892572572124",
    IMG_BOTON = "rbxassetid://116179836990585",
}

local function pickFont(name, fallback)
    local ok, f = pcall(function() return Enum.Font[name] end)
    return (ok and f) or fallback
end

local F = {
    title = pickFont("Creepster", Enum.Font.GothamBlack),
    head = pickFont("Oswald", Enum.Font.GothamBold),
    section = pickFont("Michroma", Enum.Font.GothamBold),
    body = Enum.Font.GothamMedium,
}

local C = {
    White = Color3.fromRGB(238, 255, 244),
    Gray = Color3.fromRGB(158, 184, 172),
    Acc = Color3.fromRGB(60, 255, 132),
    Acc2 = Color3.fromRGB(162, 122, 255),
    Dark = Color3.fromRGB(8, 14, 16),
    Panel = Color3.fromRGB(14, 22, 26),
    Row = Color3.fromRGB(40, 58, 54),
    Off = Color3.fromRGB(66, 82, 78),
    Tab = Color3.fromRGB(18, 28, 32),
    Negro = Color3.fromRGB(9, 10, 12),
    Verde = Color3.fromRGB(26, 168, 92),
    Oro = Color3.fromRGB(255, 206, 92),
    OroClaro = Color3.fromRGB(255, 236, 170),
}

local TINTE = { Acc = 1, Acc2 = 2 }
local tintes = {}
local UI = { open = true, anim = true }
local S = {
    esp = false, modo = 0, objetivo = nil, infJump = false, noclip = false,
    slide = false, walls = false, noche = false,
    ignorarAliados = true, punto = nil, velocidad = CONFIG.VEL_DEF,
    slideFuerza = CONFIG.SLIDE_FUERZA, slideCada = CONFIG.SLIDE_CADA,
}

local setNoclip, setWalls, setModo
local conns = {}

local function track(c)
    conns[#conns + 1] = c
    return c
end

local function bind(obj, prop, key)
    obj[prop] = C[key]
    local g = TINTE[key]
    if g then tintes[#tintes + 1] = { obj, prop, g } end
    return obj
end

local function tween(obj, props, time, style, dir)
    local t = TweenService:Create(obj,
        TweenInfo.new(time or 0.2, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out), props)
    t:Play()
    return t
end

local function corner(obj, r)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, r or 8)
    c.Parent = obj
    return c
end

local function stroke(obj, key, thickness, transparency)
    local s = Instance.new("UIStroke")
    s.Thickness = thickness or 1
    s.Transparency = transparency or 0
    s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    s.Parent = obj
    if key then bind(s, "Color", key) end
    return s
end

local function plain(parent, text, size, font, color, pos, sz, alignX)
    local l = Instance.new("TextLabel")
    l.BackgroundTransparency = 1
    l.Text = text
    l.TextSize = size
    l.Font = font
    l.TextColor3 = color
    l.TextXAlignment = alignX or Enum.TextXAlignment.Left
    if pos then l.Position = pos end
    if sz then l.Size = sz end
    l.Parent = parent
    return l
end

local function mkLabel(parent, text, size, font, key, pos, sz, alignX)
    local l = plain(parent, text, size, font, C[key], pos, sz, alignX)
    bind(l, "TextColor3", key)
    return l
end

local function isPointer(input)
    return input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseButton1
end

local orderN = 0
local function nextOrder()
    orderN += 1
    return orderN
end

local function safe(fn, label)
    return function(...)
        local ok, err = pcall(fn, ...)
        if not ok then warn("[DestroyaHub] " .. tostring(label) .. ": " .. tostring(err)) end
    end
end

local activeDrag, activeInput, activeEnd
local function endDrag()
    if not activeDrag then return end
    local fin = activeEnd
    activeDrag, activeInput, activeEnd = nil, nil, nil
    if UI.setScrollLock then UI.setScrollLock(false) end
    if fin then pcall(fin) end
end
local function beginDrag(input, handler, lockScroll, onEnd)
    endDrag()
    activeDrag, activeInput, activeEnd = handler, input, onEnd
    if lockScroll and UI.setScrollLock then UI.setScrollLock(true) end
end
track(UserInputService.InputChanged:Connect(function(input)
    if activeDrag and (input == activeInput or input.UserInputType == Enum.UserInputType.MouseMovement) then
        if not pcall(activeDrag, input) then endDrag() end
    end
end))
track(UserInputService.InputEnded:Connect(function(input)
    if activeDrag and (input == activeInput or input.UserInputType == Enum.UserInputType.MouseButton1) then
        endDrag()
    end
end))

local lastToast
local function notify(text)
    if lastToast and lastToast.Parent then lastToast:Destroy() end
    local toast = Instance.new("Frame")
    lastToast = toast
    toast.AnchorPoint = Vector2.new(0.5, 1)
    toast.Size = UDim2.fromOffset(270, 30)
    toast.Position = UDim2.new(0.5, 0, 1, 14)
    toast.BackgroundColor3 = Color3.fromRGB(12, 22, 20)
    toast.BorderSizePixel = 0
    toast.ZIndex = 30
    toast.Parent = Screen
    corner(toast, 9)
    stroke(toast, "Acc", 1.2, 0.15)
    local l = plain(toast, text, 12, F.head, C.White, UDim2.fromOffset(12, 0), UDim2.new(1, -18, 1, 0))
    l.ZIndex = 31
    tween(toast, { Position = UDim2.new(0.5, 0, 1, -16) }, 0.35, Enum.EasingStyle.Back)
    task.delay(2.2, function()
        if toast.Parent then
            tween(toast, { Position = UDim2.new(0.5, 0, 1, 44) }, 0.25)
            task.delay(0.28, function() toast:Destroy() end)
        end
    end)
end

local RIVALS_ID = 6035872082
local RIVALS_PLACE = 17625359962
local enRivals = (game.GameId == RIVALS_ID or game.PlaceId == RIVALS_PLACE)

local BASE_W, BASE_H, HEADER_H = 640, 330, 48
local HOME = UDim2.fromScale(0.5, 0.5)

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.AnchorPoint = Vector2.new(0.5, 0.5)
Main.Size = UDim2.fromOffset(BASE_W, BASE_H)
Main.Position = HOME
Main.BackgroundColor3 = Color3.fromRGB(10, 14, 18)
Main.BorderSizePixel = 0
Main.ClipsDescendants = true
Main.Visible = true
Main.Parent = Screen
corner(Main, 14)
stroke(Main, "Acc", 1.6, 0.05)

local Backdrop = Instance.new("ImageLabel")
Backdrop.Size = UDim2.fromScale(1, 1)
Backdrop.BackgroundColor3 = Color3.fromRGB(16, 22, 28)
Backdrop.BorderSizePixel = 0
Backdrop.Image = CONFIG.IMG_FONDO
Backdrop.ImageColor3 = Color3.fromRGB(255, 255, 255)
Backdrop.ImageTransparency = 0
Backdrop.ScaleType = Enum.ScaleType.Crop
Backdrop.ZIndex = 0
Backdrop.Parent = Main
corner(Backdrop, 14)

local Velo = Instance.new("Frame")
Velo.Size = UDim2.fromScale(1, 1)
Velo.BackgroundColor3 = Color3.fromRGB(6, 12, 14)
Velo.BackgroundTransparency = 0.55
Velo.BorderSizePixel = 0
Velo.ZIndex = 1
Velo.Parent = Main
corner(Velo, 14)
local veloGrad = Instance.new("UIGradient")
veloGrad.Rotation = 90
veloGrad.Transparency = NumberSequence.new(0.35, 0.8)
veloGrad.Parent = Velo

local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, HEADER_H)
Header.BackgroundColor3 = Color3.new(1, 1, 1)
Header.BackgroundTransparency = 0.55
Header.BorderSizePixel = 0
Header.ZIndex = 2
Header.Parent = Main
corner(Header, 14)

local hGrad = Instance.new("UIGradient")
hGrad.Color = ColorSequence.new(Color3.fromRGB(18, 74, 52), Color3.fromRGB(12, 14, 26))
hGrad.Transparency = NumberSequence.new(0.4, 0.88)
hGrad.Parent = Header

local blood = Instance.new("Frame")
blood.Position = UDim2.new(0, 0, 1, -2)
blood.Size = UDim2.new(1, 0, 0, 2)
blood.BorderSizePixel = 0
blood.ZIndex = 3
blood.Parent = Header
bind(blood, "BackgroundColor3", "Acc")
local bg = Instance.new("UIGradient")
bg.Transparency = NumberSequence.new(0.05, 1)
bg.Parent = blood

local TX, TY = 36, 3
local TITULO = "Undetected Destroya hub"
local titleW = TextService:GetTextSize(TITULO, 19, F.title, Vector2.new(600, 40)).X

local TitleShadow = plain(Header, TITULO, 19, F.title, Color3.new(0, 0, 0),
    UDim2.fromOffset(TX + 2, TY + 2), UDim2.fromOffset(titleW + 24, 24))
TitleShadow.TextTransparency = 0.4
TitleShadow.ZIndex = 3

local Title = plain(Header, TITULO, 19, F.title, Color3.new(1, 1, 1),
    UDim2.fromOffset(TX, TY), UDim2.fromOffset(titleW + 24, 24))
Title.ZIndex = 4

local TitleGrad = Instance.new("UIGradient")
TitleGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(120, 255, 178)),
    ColorSequenceKeypoint.new(0.34, Color3.fromRGB(40, 190, 110)),
    ColorSequenceKeypoint.new(0.47, Color3.new(1, 1, 1)),
    ColorSequenceKeypoint.new(0.53, Color3.new(1, 1, 1)),
    ColorSequenceKeypoint.new(0.66, Color3.fromRGB(150, 120, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(120, 90, 230)),
})
TitleGrad.Offset = Vector2.new(-0.35, 0)
TitleGrad.Parent = Title

local TitleStroke = Instance.new("UIStroke")
TitleStroke.Color = Color3.fromRGB(200, 255, 220)
TitleStroke.Thickness = 1.2
TitleStroke.Transparency = 0.35
TitleStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
TitleStroke.Parent = Title

TweenService:Create(TitleGrad, TweenInfo.new(1.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
    { Offset = Vector2.new(1.35, 0) }):Play()

local Sub = plain(Header, "Made By i`m", 9, F.section, C.Acc2,
    UDim2.fromOffset(TX + 1, 27), UDim2.fromOffset(titleW + 24, 12))
Sub.ZIndex = 4

local underline = Instance.new("Frame")
underline.Position = UDim2.fromOffset(TX, 42)
underline.Size = UDim2.fromOffset(titleW * 0.9, 2)
underline.Rotation = -0.6
underline.BorderSizePixel = 0
underline.ZIndex = 4
underline.Parent = Header
bind(underline, "BackgroundColor3", "Acc")

local function iconButton(kind, pos, bgColor)
    local b = Instance.new("TextButton")
    b.Size = UDim2.fromOffset(26, 26)
    b.Position = pos
    b.BackgroundColor3 = bgColor
    b.Text = ""
    b.AutoButtonColor = false
    b.ZIndex = 5
    b.Parent = Header
    corner(b, 8)
    local function glyph(w, rot)
        local f = Instance.new("Frame")
        f.AnchorPoint = Vector2.new(0.5, 0.5)
        f.Position = UDim2.fromScale(0.5, 0.5)
        f.Size = UDim2.fromOffset(w, 2)
        f.Rotation = rot
        f.BackgroundColor3 = Color3.fromRGB(240, 255, 246)
        f.BorderSizePixel = 0
        f.ZIndex = 6
        f.Parent = b
        corner(f, 1)
    end
    if kind == "x" then
        glyph(13, 45)
        glyph(13, -45)
    else
        glyph(12, 0)
    end
    return b
end

local DestroyBtn = iconButton("x", UDim2.new(1, -68, 0, 13), Color3.fromRGB(26, 96, 62))
local HideBtn = iconButton("minus", UDim2.new(1, -38, 0, 13), Color3.fromRGB(34, 44, 52))

local DragZone = Instance.new("Frame")
DragZone.Position = UDim2.fromOffset(46, 0)
DragZone.Size = UDim2.new(1, -112, 1, 0)
DragZone.BackgroundTransparency = 1
DragZone.ZIndex = 5
DragZone.Parent = Header
DragZone.InputBegan:Connect(function(input)
    if isPointer(input) then
        local startPos, startMouse = Main.Position, input.Position
        beginDrag(input, function(i)
            local d = i.Position - startMouse
            Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X,
                startPos.Y.Scale, startPos.Y.Offset + d.Y)
        end)
    end
end)

local TabBar = Instance.new("Frame")
TabBar.Position = UDim2.fromOffset(8, HEADER_H + 8)
TabBar.Size = UDim2.new(1, -16, 0, 26)
TabBar.BackgroundTransparency = 0.55
TabBar.BorderSizePixel = 0
TabBar.ZIndex = 2
TabBar.Parent = Main
bind(TabBar, "BackgroundColor3", "Tab")
corner(TabBar, 9)
stroke(TabBar, "Acc", 1, 0.7)

local TabScroll = Instance.new("ScrollingFrame")
TabScroll.Size = UDim2.fromScale(1, 1)
TabScroll.BackgroundTransparency = 1
TabScroll.BorderSizePixel = 0
TabScroll.ScrollBarThickness = 0
TabScroll.ScrollingDirection = Enum.ScrollingDirection.X
TabScroll.CanvasSize = UDim2.new()
TabScroll.ZIndex = 2
TabScroll.Parent = TabBar

local TabIndicator = Instance.new("Frame")
TabIndicator.Size = UDim2.fromOffset(0, 22)
TabIndicator.Position = UDim2.fromOffset(3, 2)
TabIndicator.BorderSizePixel = 0
TabIndicator.ZIndex = 1
TabIndicator.Parent = TabScroll
bind(TabIndicator, "BackgroundColor3", "Acc")
corner(TabIndicator, 7)

local Content = Instance.new("Frame")
Content.Position = UDim2.fromOffset(8, HEADER_H + 42)
Content.Size = UDim2.new(1, -16, 1, -(HEADER_H + 42 + 24))
Content.BackgroundTransparency = 0.78
Content.BorderSizePixel = 0
Content.ZIndex = 2
Content.Parent = Main
bind(Content, "BackgroundColor3", "Panel")
corner(Content, 12)
stroke(Content, "Acc", 1, 0.75)

local Status = plain(Main, "", 9, F.body, C.Gray,
    UDim2.new(0, 12, 1, -21), UDim2.fromOffset(330, 12))
Status.ZIndex = 3
UI.setStatus = function(t)
    if t == Status.Text then return end
    Status.Text = t
end

local Author = plain(Main, "i`m", 8, F.body, C.Gray,
    UDim2.new(1, -10, 1, -13), UDim2.fromOffset(60, 8), Enum.TextXAlignment.Right)
Author.AnchorPoint = Vector2.new(1, 0)
Author.ZIndex = 3

local TabButtons, Pages, tabOrder = {}, {}, {}
local CurrentPage

local function moveIndicator(animated)
    local b = TabButtons[CurrentPage]
    if not b then return end
    if animated then
        tween(TabIndicator, { Position = b.Position, Size = b.Size }, 0.3, Enum.EasingStyle.Quint)
    else
        TabIndicator.Position = b.Position
        TabIndicator.Size = b.Size
    end
end

local function paintTabs(animated)
    for name, b in pairs(TabButtons) do
        local col = (name == CurrentPage) and C.Dark or C.Gray
        if animated then tween(b, { TextColor3 = col }, 0.22) else b.TextColor3 = col end
    end
    moveIndicator(animated)
end

local function layoutTabs()
    local n = #tabOrder
    if n == 0 then return end
    local gap = 3
    local w = math.max(70, (BASE_W - 16 - 6 - gap * (n - 1)) / n)
    for i, name in ipairs(tabOrder) do
        local b = TabButtons[name]
        b.Size = UDim2.fromOffset(w, 22)
        b.Position = UDim2.fromOffset(3 + (i - 1) * (w + gap), 2)
    end
    TabScroll.CanvasSize = UDim2.fromOffset(6 + n * (w + gap), 0)
    moveIndicator(false)
end

local function showPage(name)
    if CurrentPage == name then return end
    CurrentPage = name
    for pageName, page in pairs(Pages) do
        local vis = pageName == name
        page.Visible = vis
        if vis then
            page.Position = UDim2.fromOffset(0, 14)
            tween(page, { Position = UDim2.fromOffset(0, 0) }, 0.28, Enum.EasingStyle.Quint)
        end
    end
    paintTabs(true)
end

local function addTab(name)
    local b = Instance.new("TextButton")
    b.Name = name
    b.Text = string.upper(name)
    b.TextSize = 10
    b.Font = F.head
    b.BackgroundTransparency = 1
    b.AutoButtonColor = false
    b.BorderSizePixel = 0
    b.ZIndex = 3
    b.Parent = TabScroll
    TabButtons[name] = b
    tabOrder[#tabOrder + 1] = name

    local page = Instance.new("ScrollingFrame")
    page.Name = name
    page.Size = UDim2.fromScale(1, 1)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 3
    page.CanvasSize = UDim2.new()
    page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    page.Visible = false
    page.ZIndex = 2
    page.Parent = Content
    bind(page, "ScrollBarImageColor3", "Acc")

    local pad = Instance.new("UIPadding")
    pad.PaddingTop = UDim.new(0, 10)
    pad.PaddingBottom = UDim.new(0, 12)
    pad.PaddingLeft = UDim.new(0, 8)
    pad.PaddingRight = UDim.new(0, 8)
    pad.Parent = page

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 12)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Parent = page

    Pages[name] = page
    b.Activated:Connect(function() showPage(name) end)
    layoutTabs()
    paintTabs(false)
    return page
end

UI.setScrollLock = function(lock)
    for _, p in pairs(Pages) do p.ScrollingEnabled = not lock end
end

local function createSection(page, text)
    local h = Instance.new("Frame")
    h.Size = UDim2.new(1, -4, 0, 24)
    h.BackgroundTransparency = 0.82
    h.LayoutOrder = nextOrder()
    h.Parent = page
    bind(h, "BackgroundColor3", "Tab")
    corner(h, 7)
    stroke(h, "Acc", 1, 0.55)

    local barF = Instance.new("Frame")
    barF.Position = UDim2.fromOffset(4, 6)
    barF.Size = UDim2.fromOffset(3, 12)
    barF.BorderSizePixel = 0
    barF.Parent = h
    bind(barF, "BackgroundColor3", "Acc")
    corner(barF, 2)

    local up = string.upper(text)
    mkLabel(h, up, 10, F.section, "Acc", UDim2.fromOffset(13, 7), UDim2.fromOffset(320, 12))
    local w = TextService:GetTextSize(up, 10, F.section, Vector2.new(600, 20)).X
    local line = Instance.new("Frame")
    line.Position = UDim2.fromOffset(13 + w + 10, 11)
    line.Size = UDim2.new(1, -(13 + w + 10) - 8, 0, 1)
    line.BorderSizePixel = 0
    line.Parent = h
    bind(line, "BackgroundColor3", "Acc")
end

local function barraChica(parent, min, max, default, fmt, callback)
    local cb = callback and safe(callback, "barra")
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, -4, 0, 14)
    row.BackgroundTransparency = 1
    row.LayoutOrder = nextOrder()
    row.Parent = parent

    local valueL = mkLabel(row, "", 9, F.head, "Acc", UDim2.new(0.62, 0, 0, 0),
        UDim2.new(0.38, 0, 0, 11), Enum.TextXAlignment.Right)

    local barF = Instance.new("Frame")
    barF.AnchorPoint = Vector2.new(0, 0.5)
    barF.Position = UDim2.new(0, 4, 0.5, 0)
    barF.Size = UDim2.new(0.6, -10, 0, 3)
    barF.BackgroundTransparency = 0.4
    barF.BorderSizePixel = 0
    barF.Parent = row
    bind(barF, "BackgroundColor3", "Off")
    corner(barF, 2)

    local fill = Instance.new("Frame")
    fill.Size = UDim2.fromScale(0, 1)
    fill.BorderSizePixel = 0
    fill.Parent = barF
    bind(fill, "BackgroundColor3", "Acc")
    corner(fill, 2)

    local knob = Instance.new("Frame")
    knob.AnchorPoint = Vector2.new(0.5, 0.5)
    knob.Size = UDim2.fromOffset(8, 8)
    knob.BorderSizePixel = 0
    knob.Parent = barF
    bind(knob, "BackgroundColor3", "Acc")
    corner(knob, 4)

    local function setRatio(r)
        r = math.clamp(r, 0, 1)
        fill.Size = UDim2.fromScale(r, 1)
        knob.Position = UDim2.fromScale(r, 0.5)
        local value = min + (max - min) * r
        valueL.Text = fmt(value)
        if cb then cb(value) end
    end

    local function fromInput(input)
        local w = barF.AbsoluteSize.X
        if w > 0 then setRatio((input.Position.X - barF.AbsolutePosition.X) / w) end
    end

    barF.InputBegan:Connect(function(input)
        if isPointer(input) then
            fromInput(input)
            beginDrag(input, fromInput, true)
        end
    end)

    setRatio((default - min) / (max - min))
    return row
end

local function createButton(parent, name, desc, callback, slider)
    local cb = callback and safe(callback, name)

    local bloque = Instance.new("Frame")
    bloque.Size = UDim2.new(1, -4, 0, 0)
    bloque.BackgroundTransparency = 1
    bloque.AutomaticSize = Enum.AutomaticSize.Y
    bloque.LayoutOrder = nextOrder()
    bloque.Parent = parent

    local orden = Instance.new("UIListLayout")
    orden.Padding = UDim.new(0, 1)
    orden.SortOrder = Enum.SortOrder.LayoutOrder
    orden.Parent = bloque

    local row = Instance.new("TextButton")
    row.Size = UDim2.new(1, 0, 0, CONFIG.CELL_H)
    row.BackgroundColor3 = C.Negro
    row.BackgroundTransparency = 0
    row.Text = ""
    row.AutoButtonColor = false
    row.LayoutOrder = 1
    row.ZIndex = 2
    row.ClipsDescendants = true
    row.Parent = bloque
    corner(row, 9)

    local brillo = Instance.new("Frame")
    brillo.Size = UDim2.new(0.3, 0, 1, 0)
    brillo.Position = UDim2.new(-0.35, 0, 0, 0)
    brillo.BackgroundColor3 = Color3.new(1, 1, 1)
    brillo.BackgroundTransparency = 1
    brillo.BorderSizePixel = 0
    brillo.ZIndex = 3
    brillo.Parent = row
    local brilloGrad = Instance.new("UIGradient")
    brilloGrad.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.5, 0.45),
        NumberSequenceKeypoint.new(1, 1),
    })
    brilloGrad.Rotation = 15
    brilloGrad.Parent = brillo

    local borde = Instance.new("UIStroke")
    borde.Color = C.Off
    borde.Thickness = 1.2
    borde.Transparency = 0.7
    borde.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    borde.Parent = row

    local glow = Instance.new("UIStroke")
    glow.Color = C.Acc
    glow.Thickness = 3
    glow.Transparency = 1
    glow.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    glow.Parent = row

    local nameL = plain(row, string.upper(name), 11, F.head, C.White,
        UDim2.fromOffset(12, 2), UDim2.new(1, -26, 0, 15))
    nameL.TextTruncate = Enum.TextTruncate.AtEnd
    nameL.ZIndex = 5
    nameL.TextStrokeTransparency = 0.55
    nameL.TextStrokeColor3 = Color3.fromRGB(4, 12, 8)

    local descL = plain(row, desc, 7, F.body, C.Gray,
        UDim2.fromOffset(12, 17), UDim2.new(1, -26, 0, 11))
    descL.TextTruncate = Enum.TextTruncate.AtEnd
    descL.ZIndex = 5
    descL.TextStrokeTransparency = 0.7
    descL.TextStrokeColor3 = Color3.fromRGB(4, 12, 8)

    local pulso
    local enabled = false

    local function aplicar(on)
        row.BackgroundColor3 = on and C.Verde or C.Negro
        borde.Color = on and C.Acc or C.Off
        borde.Transparency = on and 0.12 or 0.7
        if on then
            brillo.Position = UDim2.new(-0.35, 0, 0, 0)
            brillo.BackgroundTransparency = 0.75
            tween(brillo, { Position = UDim2.new(1.05, 0, 0, 0), BackgroundTransparency = 1 }, 0.45,
                Enum.EasingStyle.Quad)
            if pulso then pulso:Cancel() end
            glow.Transparency = 0.2
            pulso = TweenService:Create(glow,
                TweenInfo.new(1.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
                { Transparency = 0.7 })
            pulso:Play()
        else
            if pulso then
                pulso:Cancel()
                pulso = nil
            end
            glow.Transparency = 1
        end
    end
    aplicar(false)

    local api = {}
    function api.Set(v, silent)
        if v == enabled then return end
        enabled = v
        aplicar(enabled)
        if cb and not silent then cb(enabled) end
    end

    row.Activated:Connect(function() api.Set(not enabled) end)

    if slider then
        barraChica(bloque, slider.min, slider.max, slider.default, slider.fmt, slider.cb).LayoutOrder = 2
    end

    return api
end

local function getCamera() return Workspace.CurrentCamera end
local function getParts()
    local char = player.Character
    if not char then return nil end
    return char:FindFirstChild("HumanoidRootPart"), char:FindFirstChildOfClass("Humanoid"), char
end

local ESP_FILL = Color3.fromRGB(40, 255, 130)
local ESP_LINE = Color3.fromRGB(150, 255, 200)
local ESP_DARK = Color3.fromRGB(6, 44, 26)
local ESP_ALIADO = Color3.fromRGB(170, 140, 255)
local espObjects = {}

local function esAliado(plr)
    if not S.ignorarAliados then return false end
    if not plr or plr == player then return false end
    local miTeam = player.Team
    if miTeam and plr.Team == miTeam then return true end
    local a = plr:GetAttribute("Team") or plr:GetAttribute("TeamId")
    local b = player:GetAttribute("Team") or player:GetAttribute("TeamId")
    if a ~= nil and b ~= nil and a == b then return true end
    return false
end

local function removeESP(plr)
    local d = espObjects[plr]
    if d then
        if d.hl then d.hl:Destroy() end
        if d.bb then d.bb:Destroy() end
        espObjects[plr] = nil
    end
end

local function clearESP()
    for plr in pairs(espObjects) do removeESP(plr) end
end

local function applyESP(plr)
    if plr == player then return end
    local char = plr.Character
    if not char then return end
    removeESP(plr)

    local aliado = esAliado(plr)
    local cor = aliado and ESP_ALIADO or ESP_LINE

    local hl = Instance.new("Highlight")
    hl.Adornee = char
    hl.FillColor = aliado and ESP_ALIADO or ESP_FILL
    hl.FillTransparency = 0.15
    hl.OutlineColor = cor
    hl.OutlineTransparency = 0
    hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    hl.Parent = Workspace

    local bb = Instance.new("BillboardGui")
    bb.Size = UDim2.fromOffset(150, 46)
    bb.StudsOffset = Vector3.new(0, 3.1, 0)
    bb.AlwaysOnTop = true
    bb.LightInfluence = 0
    bb.Adornee = char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart")
    bb.Parent = Workspace

    local nameL = plain(bb, string.upper(plr.Name), 14, F.head, cor,
        UDim2.fromOffset(0, 0), UDim2.new(1, 0, 0, 15), Enum.TextXAlignment.Center)
    nameL.TextStrokeTransparency = 0.2
    nameL.TextStrokeColor3 = Color3.new(0, 0, 0)

    local barBack = Instance.new("Frame")
    barBack.AnchorPoint = Vector2.new(0.5, 0)
    barBack.Position = UDim2.new(0.5, 0, 0, 17)
    barBack.Size = UDim2.new(0.9, 0, 0, 13)
    barBack.BackgroundColor3 = ESP_DARK
    barBack.BorderSizePixel = 0
    barBack.Parent = bb
    corner(barBack, 4)

    local fill = Instance.new("Frame")
    fill.Size = UDim2.fromScale(1, 1)
    fill.BackgroundColor3 = aliado and ESP_ALIADO or ESP_FILL
    fill.BorderSizePixel = 0
    fill.Parent = barBack
    corner(fill, 4)

    local hpL = plain(barBack, "", 10, F.head, cor, UDim2.new(), UDim2.fromScale(1, 1),
        Enum.TextXAlignment.Center)
    hpL.ZIndex = 3
    hpL.TextStrokeTransparency = 0.1
    local distL = plain(bb, "", 11, F.head, cor, UDim2.fromOffset(0, 32), UDim2.new(1, 0, 0, 12),
        Enum.TextXAlignment.Center)
    distL.TextStrokeTransparency = 0.2

    espObjects[plr] = {
        hl = hl, bb = bb, fill = fill, hpL = hpL, distL = distL,
        char = char, hp = -1, mx = -1, dist = -1,
    }
end

do
    local acc = 0
    track(RunService.Heartbeat:Connect(function(dt)
        if not S.esp then return end
        acc += dt
        if acc < CONFIG.ESP_TICK then return end
        acc = 0
        pcall(function()
            local lr = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
            if not lr then return end
            local cands = {}
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr ~= player then
                    local char = plr.Character
                    local root = char and char:FindFirstChild("HumanoidRootPart")
                    local hum = char and char:FindFirstChildOfClass("Humanoid")
                    if root and hum and hum.Health > 0 then
                        local dist = math.floor((root.Position - lr.Position).Magnitude + 0.5)
                        if dist <= CONFIG.ESP_MAX then
                            cands[#cands + 1] = { plr = plr, char = char, root = root, hum = hum, dist = dist }
                        end
                    end
                end
            end
            table.sort(cands, function(a, b) return a.dist < b.dist end)
            local shown = {}
            for i = 1, math.min(#cands, CONFIG.MAX_TARGETS) do
                shown[cands[i].plr] = cands[i]
            end
            for plr, d in pairs(espObjects) do
                if not shown[plr] then
                    d.bb.Enabled = false
                    d.hl.Enabled = false
                end
            end
            for plr, c in pairs(shown) do
                local d = espObjects[plr]
                if not d or d.char ~= c.char then
                    applyESP(plr)
                    d = espObjects[plr]
                end
                if d then
                    d.bb.Enabled = true
                    d.hl.Enabled = true
                    local hp = math.max(0, math.floor(c.hum.Health + 0.5))
                    local mx = math.max(1, math.floor(c.hum.MaxHealth + 0.5))
                    if d.hp ~= hp or d.mx ~= mx then
                        d.hp, d.mx = hp, mx
                        d.fill.Size = UDim2.fromScale(math.clamp(hp / mx, 0, 1), 1)
                        d.hpL.Text = hp .. " / " .. mx
                    end
                    if d.dist ~= c.dist then
                        d.dist = c.dist
                        d.distL.Text = c.dist .. " studs"
                    end
                end
            end
        end)
    end))
end

local camHeld, camPrev, camErr = false, nil, 0
local camParams = RaycastParams.new()
camParams.FilterType = Enum.RaycastFilterType.Exclude
camParams.IgnoreWater = true
camParams.RespectCanCollide = true

local lastDir = Vector3.new(0, 0, -1)
local sinObjetivo = 0

local function releaseCamera()
    local cam = getCamera()
    local _, hum = getParts()
    if camHeld and cam then
        cam.CameraType = camPrev or Enum.CameraType.Custom
        if hum then cam.CameraSubject = hum end
    end
    camHeld = false
    if hum then hum.AutoRotate = true end
end

local function cabezaDe(plr)
    local c = plr and plr.Character
    return c and (c:FindFirstChild("Head") or c:FindFirstChild("HumanoidRootPart"))
end

local function vivo(plr)
    local c = plr and plr.Character
    if not c then return nil end
    local h = c:FindFirstChildOfClass("Humanoid")
    if not h or h.Health <= 0 then return nil end
    return c
end

local function distanciaA(plr)
    local root = getParts()
    local c = vivo(plr)
    local r = c and c:FindFirstChild("HumanoidRootPart")
    if not root or not r then return math.huge end
    return (r.Position - root.Position).Magnitude
end

local function enemigo(plr)
    if plr == player then return false end
    if not vivo(plr) then return false end
    return not esAliado(plr)
end

local function masCercano(radio)
    local mejor, mejorD = nil, radio or CONFIG.CAZA_RANGO
    for _, plr in ipairs(Players:GetPlayers()) do
        if enemigo(plr) then
            local d = distanciaA(plr)
            if d <= mejorD then
                mejor, mejorD = plr, d
            end
        end
    end
    return mejor
end

local function camStep(dt)
    if S.modo ~= 1 then
        if camHeld then releaseCamera() end
        return
    end

    local cam = getCamera()
    local root, hum = getParts()
    if not cam or not root then
        if camHeld then releaseCamera() end
        return
    end

    if not S.objetivo or not enemigo(S.objetivo) or distanciaA(S.objetivo) > CONFIG.CAZA_RANGO then
        S.objetivo = masCercano(CONFIG.CAZA_RANGO)
    end

    local tChar = S.objetivo and S.objetivo.Character
    local tRoot = tChar and tChar:FindFirstChild("HumanoidRootPart")
    local tHead = tChar and tChar:FindFirstChild("Head")
    if not tRoot or not tHead then
        sinObjetivo += dt
        UI.setStatus("Aimbot 1: buscando a 70 studs")
        if sinObjetivo >= CONFIG.CAZA_ESPERA then
            setModo(0)
            notify("Aimbot apagado: 30 s sin nadie")
            return
        end
        if camHeld then releaseCamera() end
        return
    end

    sinObjetivo = 0
    UI.setStatus("Aimbot 1: @" .. S.objetivo.Name)

    local flat = Vector3.new(tRoot.Position.X - root.Position.X, 0, tRoot.Position.Z - root.Position.Z)
    local dir
    if flat.Magnitude >= 0.4 then
        dir = flat.Unit
        lastDir = dir
    else
        dir = lastDir
    end

    if not camHeld then
        camHeld = true
        camPrev = cam.CameraType
    end
    if cam.CameraType ~= Enum.CameraType.Scriptable then
        cam.CameraType = Enum.CameraType.Scriptable
    end

    if hum and hum.AutoRotate then hum.AutoRotate = false end
    root.CFrame = CFrame.lookAt(root.Position, root.Position + dir)

    local focus = tHead.Position
    local pivot = root.Position + Vector3.new(0, CONFIG.PIVOT_UP, 0)
    local want = root.Position - dir * CONFIG.CAM_DIST + Vector3.new(0, CONFIG.CAM_UP, 0)

    camParams.FilterDescendantsInstances = { player.Character }
    local delta = want - pivot
    if delta.Magnitude > 0.2 then
        local hit = Workspace:Raycast(pivot, delta, camParams)
        if hit then
            local back = (pivot - hit.Position).Unit
            want = hit.Position + back * 0.35
            if (want - pivot).Magnitude < 1.2 then
                want = pivot + back * 1.2
            end
        end
    end

    cam.CFrame = CFrame.lookAt(want, focus)
end

local function syncBot()
    if UI.aim1 then UI.aim1.Set(S.modo == 1, true) end
    if UI.showCamStop then UI.showCamStop(S.modo == 1) end
    if S.modo == 0 then UI.setStatus("Aimbot desactivado") end
end

setModo = function(n)
    local anterior = S.modo
    S.modo = n
    sinObjetivo = 0

    if n == 1 then
        S.objetivo = masCercano(CONFIG.CAZA_RANGO)
        notify(S.objetivo and ("Objetivo: @" .. S.objetivo.Name) or "Buscando a 70 studs")
    elseif n == 0 then
        if anterior == 1 then pcall(releaseCamera) end
        S.objetivo = nil
    end

    syncBot()
end

RunService:BindToRenderStep("DestroyaCam", Enum.RenderPriority.Last.Value, function(dt)
    local ok, err = pcall(camStep, dt)
    if ok then
        camErr = 0
    else
        camErr += 1
        if camErr == 1 then warn("[DestroyaHub] camara: " .. tostring(err)) end
        if camErr > 40 then
            camErr = 0
            setModo(0)
            notify("Aimbot apagado por un error")
        end
    end
end)

do
    local parts, changed, refreshAt = {}, {}, 0
    setNoclip = function(on)
        S.noclip = on
        if on then refreshAt = 0 end
    end
    track(RunService.Stepped:Connect(function()
        if not S.noclip then
            if next(changed) then
                for p in pairs(changed) do
                    if p.Parent then p.CanCollide = true end
                end
                table.clear(changed)
            end
            return
        end
        local now = os.clock()
        if now >= refreshAt then
            refreshAt = now + 1
            table.clear(parts)
            local char = player.Character
            if char then
                for _, d in ipairs(char:GetDescendants()) do
                    if d:IsA("BasePart") then parts[#parts + 1] = d end
                end
            end
        end
        for i = 1, #parts do
            local p = parts[i]
            if p.Parent and p.CanCollide then
                changed[p] = true
                p.CanCollide = false
            end
        end
    end))
end

track(UserInputService.JumpRequest:Connect(function()
    if S.infJump then
        local _, hum = getParts()
        if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end))

do
    local dashT = 0
    track(RunService.Heartbeat:Connect(function(dt)
        if not S.slide then return end
        local root, hum = getParts()
        if not root or not hum then return end
        if hum.FloorMaterial == Enum.Material.Air then return end
        local md = hum.MoveDirection
        if md.Magnitude < 0.1 then return end
        dashT += dt
        if dashT < S.slideCada then return end
        dashT = 0
        local bv = root:FindFirstChild("DestroyaDash")
        if not bv then
            bv = Instance.new("BodyVelocity")
            bv.Name = "DestroyaDash"
            bv.MaxForce = Vector3.new(1e5, 0, 1e5)
            bv.Parent = root
        end
        bv.Velocity = md.Unit * S.slideFuerza
        task.delay(0.22, function()
            if bv.Parent then bv:Destroy() end
        end)
    end))
end

local function aplicarVelocidad()
    local _, hum = getParts()
    if hum then pcall(function() hum.WalkSpeed = S.velocidad end) end
end

task.spawn(function()
    while Screen.Parent do
        task.wait(0.8)
        local _, hum = getParts()
        if hum and math.abs(hum.WalkSpeed - S.velocidad) > 0.5 then
            pcall(function() hum.WalkSpeed = S.velocidad end)
        end
    end
end)

local function esPiso(part)
    local sz = part.Size
    if sz.Y <= 1.5 and (sz.X >= 8 or sz.Z >= 8) then return true end
    local n = string.lower(part.Name)
    return n:find("floor") or n:find("piso") or n:find("ground") or n:find("suelo")
end

do
    local saved = {}
    local running = false
    local overlap = OverlapParams.new()
    overlap.FilterType = Enum.RaycastFilterType.Exclude
    overlap.MaxParts = 8000

    local function restore(part)
        local t = saved[part]
        if t ~= nil then
            saved[part] = nil
            pcall(function() part.Transparency = t end)
        end
    end

    local function cycle()
        local root, _, char = getParts()
        if not root then return end
        overlap.FilterDescendantsInstances = { char }
        local hits = Workspace:GetPartBoundsInRadius(root.Position, CONFIG.WALL_RADIUS, overlap)
        local seen = {}
        for i = 1, #hits do
            local part = hits[i]
            if part:IsA("BasePart") and part.Parent and not esPiso(part) then
                seen[part] = true
                if saved[part] == nil then
                    local t = part.Transparency
                    if t < 0.6 then
                        saved[part] = t
                        pcall(function() part.Transparency = CONFIG.WALL_ALPHA end)
                    end
                end
            end
        end
        for part in pairs(saved) do
            if not seen[part] then
                if part.Parent then restore(part) else saved[part] = nil end
            end
        end
    end

    setWalls = function(on)
        if on == S.walls then return end
        S.walls = on
        if on then
            if running then return end
            running = true
            task.spawn(function()
                while S.walls and Screen.Parent do
                    pcall(cycle)
                    task.wait(0.5)
                end
                running = false
                for part in pairs(saved) do restore(part) end
            end)
        else
            for part in pairs(saved) do restore(part) end
        end
    end
end

local setNoche
local L_SNAP, skyObj, atmNoche

local SKY_NOCHE = {
    Bk = "rbxassetid://159454299", Dn = "rbxassetid://159454296",
    Ft = "rbxassetid://159454293", Lf = "rbxassetid://159454286",
    Rt = "rbxassetid://159454300", Up = "rbxassetid://159454288",
}

local function guardarLuz()
    if L_SNAP then return end
    L_SNAP = {
        Brightness = Lighting.Brightness, ClockTime = Lighting.ClockTime,
        Ambient = Lighting.Ambient, Outdoor = Lighting.OutdoorAmbient,
        FogEnd = Lighting.FogEnd, FogStart = Lighting.FogStart,
        FogColor = Lighting.FogColor, Sky = Lighting:FindFirstChildOfClass("Sky"),
    }
end

local function restaurarLuz()
    if atmNoche then pcall(function() atmNoche:Destroy() end) atmNoche = nil end
    if skyObj then pcall(function() skyObj:Destroy() end) skyObj = nil end
    if not L_SNAP then return end
    pcall(function()
        Lighting.Brightness, Lighting.ClockTime = L_SNAP.Brightness, L_SNAP.ClockTime
        Lighting.Ambient, Lighting.OutdoorAmbient = L_SNAP.Ambient, L_SNAP.Outdoor
        Lighting.FogEnd, Lighting.FogStart = L_SNAP.FogEnd, L_SNAP.FogStart
        Lighting.FogColor = L_SNAP.FogColor
    end)
    if L_SNAP.Sky and not L_SNAP.Sky.Parent then pcall(function() L_SNAP.Sky.Parent = Lighting end) end
    L_SNAP = nil
end

local function aplicarNoche()
    if not skyObj or not skyObj.Parent then
        local s = Instance.new("Sky")
        for k, v in pairs(SKY_NOCHE) do pcall(function() s[k] = v end) end
        s.Parent = Lighting
        skyObj = s
    end
    if not atmNoche or not atmNoche.Parent then
        local a = Instance.new("Atmosphere")
        a.Density = 0.32
        a.Haze = 1.6
        a.Color = Color3.fromRGB(30, 44, 80)
        a.Decay = Color3.fromRGB(20, 30, 62)
        a.Parent = Lighting
        atmNoche = a
    end
    pcall(function()
        Lighting.Brightness = 1.05
        Lighting.ClockTime = 0
        Lighting.Ambient = Color3.fromRGB(56, 66, 100)
        Lighting.OutdoorAmbient = Color3.fromRGB(32, 42, 74)
        Lighting.FogColor = Color3.fromRGB(12, 18, 34)
        Lighting.FogStart = 260
        Lighting.FogEnd = 1100
    end)
end

setNoche = function(on)
    if on == S.noche then return end
    S.noche = on
    if on then
        guardarLuz()
        aplicarNoche()
    else
        restaurarLuz()
    end
end

task.spawn(function()
    while Screen.Parent do
        task.wait(0.4)
        if S.noche then pcall(aplicarNoche) end
    end
end)

local doradoHL, doradoLuz

local function quitarDorado()
    if doradoHL then pcall(function() doradoHL:Destroy() end) doradoHL = nil end
    if doradoLuz then pcall(function() doradoLuz:Destroy() end) doradoLuz = nil end
end

local function aplicarDorado()
    local char = player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not char or not hum or hum.Health <= 0 then return end
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return end
    if not doradoHL or not doradoHL.Parent then
        doradoHL = Instance.new("Highlight")
        doradoHL.Adornee = char
        doradoHL.FillColor = C.Oro
        doradoHL.FillTransparency = 0.62
        doradoHL.OutlineColor = C.OroClaro
        doradoHL.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        doradoHL.Parent = char
    end
    if not doradoLuz or not doradoLuz.Parent then
        doradoLuz = Instance.new("PointLight")
        doradoLuz.Color = C.OroClaro
        doradoLuz.Range = CONFIG.GOLD_RANGE
        doradoLuz.Brightness = 2.4
        doradoLuz.Parent = root
    end
end

task.defer(aplicarDorado)

local DISCORD_URL = "https://discord.gg/ykHwgmQnD"
local DISCORD_TXT = "discord.gg/ykHwgmQnD"
local etiquetaTxt, etiquetaBB

local function montarEtiqueta()
    local char = player.Character
    local head = char and char:FindFirstChild("Head")
    if not head then return end
    if etiquetaTxt and etiquetaTxt.Parent == head then return end
    local bb = Instance.new("BillboardGui")
    bb.Size = UDim2.fromOffset(300, 34)
    bb.StudsOffset = Vector3.new(0, 2.7, 0)
    bb.AlwaysOnTop = true
    bb.LightInfluence = 0
    bb.Adornee = head
    bb.Parent = head
    etiquetaBB = bb

    plain(bb, DISCORD_TXT, 17, F.head, Color3.fromRGB(6, 18, 12),
        UDim2.fromOffset(2, 2), UDim2.fromScale(1, 1), Enum.TextXAlignment.Center)

    etiquetaTxt = plain(bb, DISCORD_TXT, 17, F.head, C.Acc,
        UDim2.new(), UDim2.fromScale(1, 1), Enum.TextXAlignment.Center)
    etiquetaTxt.TextStrokeColor3 = Color3.fromRGB(6, 18, 12)
    etiquetaTxt.TextStrokeTransparency = 0.4
end

task.defer(montarEtiqueta)
track(player.CharacterAdded:Connect(function()
    task.wait(0.6)
    pcall(montarEtiqueta)
    task.wait(0.4)
    aplicarVelocidad()
    if S.noche then pcall(aplicarNoche) end
    pcall(aplicarDorado)
end))

do
    local t, h = 0, 0
    track(RunService.Heartbeat:Connect(function(dt)
        if not etiquetaTxt or not etiquetaTxt.Parent then return end
        t += dt
        h += dt * 0.16
        if h > 1 then h -= 1 end
        etiquetaTxt.TextColor3 = Color3.fromHSV(h, 0.8, 1)
        local ondas = math.sin(t * 3.4)
        if etiquetaBB then
            etiquetaBB.StudsOffset = Vector3.new(ondas * 0.16, 2.7 + math.abs(ondas) * 0.22, 0)
        end
        etiquetaTxt.TextSize = 17 + math.floor(math.abs(ondas) * 2)
        etiquetaTxt.TextStrokeTransparency = 0.55 - math.abs(ondas) * 0.4
    end))
end

local Unlocker = { activo = false, instalado = false, equipado = {}, favoritos = {} }
local TIPOS_COS = { "Skin", "Wrap", "Charm", "Dance", "Emote", "Finisher", "Arm", "DeathEffect", "KillEffect" }
local TIPOS_INYECTO = { Skin = true, Wrap = true, Charm = true }

local function esCosmetico(cos)
    if not cos then return false end
    for _, t in ipairs(TIPOS_COS) do
        if cos.Type == t then return true end
    end
    return false
end

task.spawn(function()
    local PlayerScripts = player:WaitForChild("PlayerScripts", 60)
    local Controllers = PlayerScripts and PlayerScripts:WaitForChild("Controllers", 60)
    local Modules = ReplicatedStorage:WaitForChild("Modules", 60)
    if not Controllers or not Modules then return end

    local EnumLibrary = require(Modules:WaitForChild("EnumLibrary", 20))
    pcall(function() EnumLibrary:WaitForEnumBuilder() end)
    local CosmeticLibrary = require(Modules:WaitForChild("CosmeticLibrary", 20))
    require(Modules:WaitForChild("ItemLibrary", 20))
    local PlayerDataController = require(Controllers:WaitForChild("PlayerDataController", 20))

    local function refrescar()
        for _, clave in ipairs({ "CosmeticInventory", "WeaponInventory", "FavoritedCosmetics" }) do
            pcall(function() PlayerDataController.CurrentData:Replicate(clave) end)
        end
    end

    local function crearCosmetico(nombre, tipo)
        local base = CosmeticLibrary.Cosmetics[nombre]
        if not base then return nil end
        local id = base.ObjectID or base.Enum
        if not id then
            local ok, valor = pcall(EnumLibrary.ToEnum, EnumLibrary, nombre)
            if ok and valor then id = valor end
        end
        if not id and TIPOS_INYECTO[tipo] then return nil end
        local obj = {}
        for k, v in pairs(base) do obj[k] = v end
        obj.Name = nombre
        obj.Type = base.Type or tipo
        obj.Seed = base.Seed or math.random(1, 1000000)
        obj.ObjectID = id
        obj.Enum = id
        return obj
    end

    local oNormally = CosmeticLibrary.OwnsCosmeticNormally
    CosmeticLibrary.OwnsCosmeticNormally = function(a, b, c, d)
        if not Unlocker.activo then return oNormally(a, b, c, d) end
        local cos = CosmeticLibrary.Cosmetics[c]
        if cos and esCosmetico(cos) then return true end
        return false
    end

    local oUniversally = CosmeticLibrary.OwnsCosmeticUniversally
    CosmeticLibrary.OwnsCosmeticUniversally = function(a, b, c, d)
        if not Unlocker.activo then return oUniversally(a, b, c, d) end
        local cos = CosmeticLibrary.Cosmetics[c]
        if cos and esCosmetico(cos) then return true end
        return false
    end

    local oForWeapon = CosmeticLibrary.OwnsCosmeticForWeapon
    CosmeticLibrary.OwnsCosmeticForWeapon = function(a, b, c, d)
        if not Unlocker.activo then return oForWeapon(a, b, c, d) end
        local cos = CosmeticLibrary.Cosmetics[c]
        if cos and esCosmetico(cos) then return true end
        return false
    end

    local oOwns = CosmeticLibrary.OwnsCosmetic
    CosmeticLibrary.OwnsCosmetic = function(a, b, c, d)
        if not Unlocker.activo then return oOwns(a, b, c, d) end
        if c:find("MISSING_") or c == "Bubble Gun" then return oOwns(a, b, c, d) end
        local cos = CosmeticLibrary.Cosmetics[c]
        if cos and esCosmetico(cos) then return true end
        return oOwns(a, b, c, d)
    end

    local oGet = PlayerDataController.Get
    PlayerDataController.Get = function(a, b)
        if not Unlocker.activo then return oGet(a, b) end
        local real = oGet(a, b)
        if b == "CosmeticInventory" then
            local falso = {}
            if real then
                for nombre, valor in pairs(real) do
                    local cos = CosmeticLibrary.Cosmetics[nombre]
                    if cos and esCosmetico(cos) then falso[nombre] = valor end
                end
            end
            return setmetatable(falso, {
                __index = function(_, nombre)
                    local cos = CosmeticLibrary.Cosmetics[nombre]
                    if cos and esCosmetico(cos) then return true end
                    return nil
                end,
            })
        end
        if b == "FavoritedCosmetics" then
            local falso = real and table.clone(real) or {}
            for arma, lista in pairs(Unlocker.favoritos) do
                falso[arma] = falso[arma] or {}
                for nombre in pairs(lista) do
                    local cos = CosmeticLibrary.Cosmetics[nombre]
                    if cos and esCosmetico(cos) then falso[arma][nombre] = true end
                end
            end
            return falso
        end
        return real
    end

    local oGetWeapon = PlayerDataController.GetWeaponData
    PlayerDataController.GetWeaponData = function(a, b)
        if not Unlocker.activo then return oGetWeapon(a, b) end
        local real = oGetWeapon(a, b)
        if not real then return nil end
        local copia = {}
        for k, v in pairs(real) do copia[k] = v end
        copia.Name = b
        local e = Unlocker.equipado[b]
        if e then
            for tipo, obj in pairs(e) do
                if obj and obj.ObjectID then copia[tipo] = obj end
            end
        end
        return copia
    end

    Unlocker.reforzar = function()
        local n = 0
        task.spawn(function()
            while n < 10 do
                n += 1
                pcall(function() PlayerDataController.CurrentData:Replicate("WeaponInventory") end)
                task.wait(0.15)
            end
        end)
    end

    Unlocker.limpiar = function()
        table.clear(Unlocker.equipado)
        refrescar()
    end

    if hookmetamethod and getnamecallmethod then
        local okHook = pcall(function()
            local Remotes = ReplicatedStorage:FindFirstChild("Remotes")
            local Data = Remotes and Remotes:FindFirstChild("Data")
            local Equip = Data and Data:FindFirstChild("EquipCosmetic")
            local Fav = Data and Data:FindFirstChild("FavoriteCosmetic")
            if not Equip and not Fav then return end

            local original
            original = hookmetamethod(game, "__namecall", function(self, ...)
                if not Unlocker.activo then return original(self, ...) end
                if getnamecallmethod() ~= "FireServer" then return original(self, ...) end
                if self ~= Equip and self ~= Fav then return original(self, ...) end

                local args = { ... }

                if self == Equip then
                    local arma, slot, cosmetico = args[1], args[2], args[3]
                    Unlocker.equipado[arma] = Unlocker.equipado[arma] or {}
                    local tipo = slot
                    if type(slot) ~= "string" then
                        tipo = tostring(slot)
                        pcall(function()
                            local cos = CosmeticLibrary.Cosmetics[cosmetico]
                            if cos and type(cos.Type) == "string" then tipo = cos.Type end
                        end)
                    end

                    if not cosmetico or cosmetico == "None" or cosmetico == "" then
                        Unlocker.equipado[arma][tipo] = nil
                        if tipo ~= slot then Unlocker.equipado[arma][slot] = nil end
                        if not next(Unlocker.equipado[arma]) then Unlocker.equipado[arma] = nil end
                    else
                        local obj = crearCosmetico(cosmetico, tipo)
                        if obj then
                            Unlocker.equipado[arma][tipo] = obj
                            if tipo ~= slot then Unlocker.equipado[arma][slot] = obj end
                        end
                    end

                    task.defer(function() Unlocker.reforzar() end)
                    return original(self, ...)
                end

                local cos = CosmeticLibrary.Cosmetics[args[2]]
                if cos then
                    Unlocker.favoritos[args[1]] = Unlocker.favoritos[args[1]] or {}
                    Unlocker.favoritos[args[1]][args[2]] = args[3] or nil
                    task.spawn(function()
                        pcall(function() PlayerDataController.CurrentData:Replicate("FavoritedCosmetics") end)
                    end)
                end
                return original(self, ...)
            end)
        end)
        if not okHook then warn("[DestroyaHub] hook de equip fallo") end
    end

    local ClientItem
    pcall(function()
        ClientItem = require(PlayerScripts.Modules.ClientReplicatedClasses.ClientFighter.ClientItem)
    end)

    local enCreacion
    if ClientItem and ClientItem._CreateViewModel then
        local oCrear = ClientItem._CreateViewModel
        ClientItem._CreateViewModel = function(self, datos)
            if not Unlocker.activo then return oCrear(self, datos) end
            local nombre = self.Name
            local dueno = self.ClientFighter and self.ClientFighter.Player
            enCreacion = (dueno == player) and nombre or nil
            local e = Unlocker.equipado[nombre]
            if dueno == player and e then
                local clave = self:ToEnum("Data")
                local destino = datos[clave] or datos.Data
                if destino then
                    for tipo, obj in pairs(e) do
                        if obj and obj.ObjectID then
                            local k = self:ToEnum(tipo)
                            if k then destino[k] = obj end
                        end
                    end
                    if e.Skin and e.Skin.Name then destino[self:ToEnum("Name")] = e.Skin.Name end
                end
            end
            local r = oCrear(self, datos)
            enCreacion = nil
            return r
        end
    end

    local nodoViewModel
    pcall(function()
        nodoViewModel = PlayerScripts.Modules.ClientReplicatedClasses.ClientFighter.ClientItem:FindFirstChild("ClientViewModel")
    end)

    if nodoViewModel then
        local okVm = pcall(function()
            local ViewModel = require(nodoViewModel)
            local oNew = ViewModel.new
            ViewModel.new = function(self, args)
                if not Unlocker.activo then return oNew(self, args) end
                local dueno = args.ClientFighter and args.ClientFighter.Player
                local nombre = enCreacion or args.Name
                local e = Unlocker.equipado[nombre]
                if dueno == player and e then
                    local ReplicatedClass = require(ReplicatedStorage.Modules.ReplicatedClass)
                    local clave = ReplicatedClass:ToEnum("Data")
                    self[clave] = self[clave] or {}
                    for tipo, obj in pairs(e) do
                        if obj and obj.ObjectID then
                            local k = ReplicatedClass:ToEnum(tipo)
                            if k then self[clave][k] = obj end
                        end
                    end
                end
                return oNew(self, args)
            end
        end)
        if not okVm then warn("[DestroyaHub] parche de ViewModel fallo") end
    end

    Unlocker.instalado = true
    Unlocker.refrescar = refrescar
    task.wait(1)
    Unlocker.activo = true
    refrescar()
end)

function Unlocker.activar(on)
    if on then
        if not Unlocker.instalado then
            notify("El unlocker esta cargando, espera")
            return false
        end
        Unlocker.activo = true
    else
        Unlocker.activo = false
    end
    if Unlocker.refrescar then pcall(Unlocker.refrescar) end
    return true
end

local TRADUCCION = {
    ["PUNTERIA"] = "AIM", ["JUGADORES"] = "PLAYERS", ["MOVIMIENTO"] = "MOVEMENT",
    ["MUNDO"] = "WORLD", ["PERSONAJE"] = "CHARACTER", ["ENTORNO"] = "ENVIRONMENT",
    ["CREDITOS"] = "CREDITS", ["AVISO"] = "NOTICE", ["VARIOS"] = "MISC",
    ["ESP PLAYER"] = "PLAYER ESP", ["AIMBOT 1"] = "AIMBOT 1",
    ["GUARDAR POSICIÓN"] = "SAVE POSITION", ["VOLVER A POSICIÓN"] = "BACK TO POSITION",
    ["TP AL OBJETIVO"] = "TP TO TARGET", ["TP AL AZAR"] = "RANDOM TP",
    ["NOCLIP"] = "NOCLIP", ["IMPULSO DE DESLIZ"] = "SLIDE BOOST",
    ["INFINITE JUMP"] = "INFINITE JUMP", ["VELOCIDAD"] = "WALK SPEED",
    ["FUERZA"] = "FORCE", ["CADA"] = "EVERY",
    ["CIELO NOCTURNO"] = "NIGHT SKY", ["SKIN UNLOCKER"] = "SKIN UNLOCKER",
    ["RESTAURAR ARMA"] = "RESTORE WEAPON", ["TRANSPARENT WALLS"] = "TRANSPARENT WALLS",
    ["IGNORAR ALIADOS"] = "IGNORE ALLIES", ["TRADUCIR A INGLES"] = "TRANSLATE TO SPANISH",
    ["ANIMACIONES"] = "ANIMATIONS", ["CREDITOS"] = "CREDITS",
    ["Verde, 8 mas cercanos a 170"] = "Green, 8 nearest within 170",
    ["Fija la cabeza a 70 studs"] = "Locks the head within 70 studs",
    ["Guarda tu punto actual"] = "Save your current spot",
    ["Vuelve al punto guardado"] = "Return to the saved spot",
    ["Te pega al objetivo"] = "Snaps you to the target",
    ["Salto aleatorio en el mapa"] = "Random jump on the map",
    ["Atraviesa paredes"] = "Walk through walls",
    ["Salta sin parar"] = "Jump without stopping",
    ["Empuje extra mientras corres"] = "Extra push while running",
    ["Noche estable con estrellas"] = "Stable night with stars",
    ["Skins, envoltorios y amuletos"] = "Skins, wraps and charms",
    ["Borra lo equipado y recarga"] = "Clears equips and reloads",
    ["Todas las estructuras a 170"] = "Every structure within 170",
    ["No apuntar a compañeros"] = "Do not aim at teammates",
    ["Apágalas si hay lag"] = "Turn off if laggy",
    ["Listo."] = "Ready.", ["Fuera de RIVALS"] = "Outside RIVALS",
}

local TRADUCCION_ES = {}
for k, v in pairs(TRADUCCION) do TRADUCCION_ES[v] = k end
local idioma = "es"

local function traducir()
    local mapa = (idioma == "es") and TRADUCCION or TRADUCCION_ES
    idioma = (idioma == "es") and "en" or "es"
    for _, d in ipairs(Screen:GetDescendants()) do
        if d:IsA("TextLabel") or d:IsA("TextButton") then
            local n = mapa[d.Text]
            if n then d.Text = n end
        end
    end
end

local PunPage = addTab("Punteria")
local JugPage = addTab("Jugadores")
local MovPage = addTab("Movimiento")
local MundoPage = addTab("Mundo")
local PerPage = addTab("Personaje")
local EntPage = addTab("Entorno")
local CredPage = addTab("Creditos")

createSection(PunPage, "Punteria")
UI.aim1 = createButton(PunPage, "Aimbot 1", "Fija la cabeza a 70 studs",
    function(v) setModo(v and 1 or 0) end)
UI.ignorarToggle = createButton(PunPage, "Ignorar aliados", "No apuntar a compañeros",
    function(v)
        S.ignorarAliados = v
        if S.esp then
            for _, plr in ipairs(Players:GetPlayers()) do pcall(applyESP, plr) end
        end
    end)
UI.ignorarToggle.Set(true, true)

createSection(JugPage, "Jugadores")
createButton(JugPage, "ESP Player", "Verde, 8 mas cercanos a 170", function(v)
    S.esp = v
    if v then
        for _, plr in ipairs(Players:GetPlayers()) do pcall(applyESP, plr) end
    else
        clearESP()
    end
end)

createSection(MovPage, "Movimiento")
createButton(MovPage, "Velocidad", "Walk speed",
    function(v) S.velocidad = v end,
    { min = 16, max = 120, default = CONFIG.VEL_DEF,
        fmt = function(v) return string.format("%d", math.floor(v + 0.5)) end,
        cb = function(v)
            S.velocidad = v
            aplicarVelocidad()
        end })
createButton(MovPage, "Infinite Jump", "Salta sin parar", function(v) S.infJump = v end)
createButton(MovPage, "Impulso de desliz", "Empuje extra mientras corres",
    function(v) S.slide = v end)
createButton(MovPage, "Fuerza", "Cuanto empuja el impulso",
    function(v) S.slideFuerza = v end,
    { min = 40, max = 300, default = CONFIG.SLIDE_FUERZA,
        fmt = function(v) return string.format("%d", math.floor(v + 0.5)) end,
        cb = function(v) S.slideFuerza = v end }).Set(true, true)
createButton(MovPage, "Cada", "Cada cuantos segundos empuja",
    function(v) S.slideCada = v end,
    { min = 0.2, max = 2, default = CONFIG.SLIDE_CADA,
        fmt = function(v) return string.format("%.1f s", v) end,
        cb = function(v) S.slideCada = v end })

createSection(MundoPage, "Mundo")
createButton(MundoPage, "Guardar posición", "Guarda tu punto actual", function()
    local root = getParts()
    if not root then return end
    S.punto = root.CFrame
    notify("Punto guardado")
end)
createButton(MundoPage, "Volver a posición", "Vuelve al punto guardado", function()
    local root = getParts()
    if not root or not S.punto then return notify("No hay punto guardado") end
    root.CFrame = S.punto + Vector3.new(0, 3, 0)
    notify("De vuelta")
end)
createButton(MundoPage, "TP al objetivo", "Te pega al objetivo", function()
    local root = getParts()
    local head = cabezaDe(S.objetivo or masCercano(CONFIG.CAZA_RANGO))
    if not root or not head then return notify("Sin objetivo") end
    root.CFrame = head.CFrame * CFrame.new(0, -2, -3)
    notify("TP hecho")
end)
createButton(MundoPage, "TP al azar", "Salto aleatorio en el mapa", function()
    local root = getParts()
    if not root then return end
    root.CFrame = CFrame.new(root.Position + Vector3.new(math.random(-60, 60), 8, math.random(-60, 60)))
    notify("TP al azar")
end)
UI.noclipToggle = createButton(MundoPage, "Noclip", "Atraviesa paredes",
    function(v) setNoclip(v) end)

createSection(MundoPage, "Varios")
createButton(MundoPage, "Animaciones", "Apágalas si hay lag", function(v) UI.anim = v end).Set(true, true)
createButton(MundoPage, "Traducir a ingles", "Cambia todo el menú", function() traducir() end)

createSection(PerPage, "Personaje")
UI.unlockToggle = createButton(PerPage, "Skin unlocker", "Skins, envoltorios y amuletos",
    function(v)
        if not Unlocker.activar(v) then
            UI.unlockToggle.Set(not v, true)
            return
        end
        notify(v and "Unlocker activado" or "Unlocker desactivado")
    end)
createButton(PerPage, "Restaurar arma", "Borra lo equipado y recarga", function()
    if Unlocker.limpiar then
        pcall(Unlocker.limpiar)
        notify("Equipamientos limpiados")
    end
end)

createSection(EntPage, "Entorno")
UI.nocheToggle = createButton(EntPage, "Cielo nocturno", "Noche estable con estrellas",
    function(v)
        setNoche(v)
        notify(v and "Cielo nocturno" or "Cielo normal")
    end)
UI.wallsToggle = createButton(EntPage, "Transparent Walls", "Todas las estructuras a 170",
    function(v)
        setWalls(v)
        notify(v and "Paredes transparentes" or "Paredes normales")
    end)

createSection(CredPage, "Creditos")
do
    local txt = plain(CredPage,
        "Hub hecho por i`m. Unnamed Enhancements por SemiLike, base de la camara del aimbot.",
        9, F.body, C.Gray, nil, UDim2.new(1, -4, 0, 40))
    txt.LayoutOrder = nextOrder()
    txt.TextWrapped = true
    txt.TextYAlignment = Enum.TextYAlignment.Top

    local disco = Instance.new("TextButton")
    disco.Size = UDim2.new(1, -4, 0, 24)
    disco.BackgroundTransparency = 1
    disco.Text = DISCORD_TXT
    disco.TextSize = 14
    disco.Font = F.head
    disco.TextColor3 = C.Acc
    disco.AutoButtonColor = false
    disco.BorderSizePixel = 0
    disco.LayoutOrder = nextOrder()
    disco.Parent = CredPage
    bind(disco, "TextColor3", "Acc")
    disco.Activated:Connect(safe(function()
        local ok = pcall(function() setclipboard(DISCORD_URL) end)
        notify(ok and "Discord copiado" or DISCORD_TXT)
    end, "discord"))
end

createSection(CredPage, "Aviso")
do
    local aviso = plain(CredPage,
        "Uso bajo tu responsabilidad. El hub no está detectado por ahora, pero eso no garantiza que tu cuenta quede a salvo: si te graban y suben la prueba, no hay forma de desbanearte. Lo prudente es jugar normal o perder un par de rondas antes de encender todo, para no dejar un historial imposible de explicar.",
        9, F.body, C.Gray, nil, UDim2.new(1, -4, 0, 84))
    aviso.LayoutOrder = nextOrder()
    aviso.TextWrapped = true
    aviso.TextYAlignment = Enum.TextYAlignment.Top
end

showPage("Punteria")
UI.setStatus(enRivals and "Listo." or "Fuera de RIVALS")

local Toggle = Instance.new("TextButton")
Toggle.AnchorPoint = Vector2.new(0, 0.5)
Toggle.Size = UDim2.fromOffset(52, 52)
Toggle.Position = UDim2.new(0, 14, 0.5, -30)
Toggle.BackgroundColor3 = Color3.fromRGB(12, 20, 18)
Toggle.BackgroundTransparency = 0.1
Toggle.Text = ""
Toggle.AutoButtonColor = false
Toggle.ZIndex = 10
Toggle.Parent = Screen
corner(Toggle, 14)
stroke(Toggle, "Acc", 2.2, 0.05)

local art = Instance.new("ImageLabel")
art.Size = UDim2.fromScale(1, 1)
art.BackgroundTransparency = 1
art.Image = CONFIG.IMG_BOTON
art.ImageColor3 = Color3.fromRGB(255, 255, 255)
art.ImageTransparency = 0
art.ScaleType = Enum.ScaleType.Crop
art.ZIndex = 11
art.Parent = Toggle
corner(art, 14)

local dh = plain(Toggle, "DH", 19, F.title, Color3.new(1, 1, 1), UDim2.new(), UDim2.fromScale(1, 1),
    Enum.TextXAlignment.Center)
dh.TextYAlignment = Enum.TextYAlignment.Center
dh.ZIndex = 12
dh.TextStrokeTransparency = 0
dh.TextStrokeColor3 = Color3.fromRGB(6, 20, 12)

local function setOpen(v)
    if v == UI.open then return end
    UI.open = v
    if v then
        Main.Position = HOME
        Main.Visible = true
        Main.Size = UDim2.fromOffset(BASE_W * 0.85, BASE_H * 0.85)
        tween(Main, { Size = UDim2.fromOffset(BASE_W, BASE_H) }, 0.3, Enum.EasingStyle.Back)
    else
        tween(Main, { Size = UDim2.fromOffset(BASE_W * 0.85, BASE_H * 0.85) }, 0.16)
        task.delay(0.18, function()
            if not UI.open then Main.Visible = false end
        end)
    end
end

Toggle.Activated:Connect(function() setOpen(not UI.open) end)
HideBtn.Activated:Connect(function() setOpen(false) end)

local CamStop = Instance.new("TextButton")
CamStop.AnchorPoint = Vector2.new(0, 0.5)
CamStop.Size = UDim2.fromOffset(52, 52)
CamStop.Position = UDim2.new(0, 14, 0.5, 30)
CamStop.BackgroundColor3 = Color3.fromRGB(16, 60, 40)
CamStop.BackgroundTransparency = 0.1
CamStop.Text = ""
CamStop.AutoButtonColor = false
CamStop.Visible = false
CamStop.ZIndex = 10
CamStop.Parent = Screen
corner(CamStop, 14)
stroke(CamStop, "Acc", 2.2, 0.05)

local artB = Instance.new("ImageLabel")
artB.Size = UDim2.fromScale(1, 1)
artB.BackgroundTransparency = 1
artB.Image = CONFIG.IMG_BOTON
artB.ImageColor3 = Color3.fromRGB(255, 255, 255)
artB.ImageTransparency = 0.15
artB.ScaleType = Enum.ScaleType.Crop
artB.ZIndex = 11
artB.Parent = CamStop
corner(artB, 14)

local imb = plain(CamStop, "IMB", 17, F.title, Color3.new(1, 1, 1), UDim2.new(), UDim2.fromScale(1, 1),
    Enum.TextXAlignment.Center)
imb.TextYAlignment = Enum.TextYAlignment.Center
imb.ZIndex = 12
imb.TextStrokeTransparency = 0
imb.TextStrokeColor3 = Color3.fromRGB(6, 20, 12)

local StopScale = Instance.new("UIScale")
StopScale.Parent = CamStop

UI.showCamStop = function(v)
    if v then
        CamStop.Visible = true
        StopScale.Scale = 0.7
        tween(StopScale, { Scale = 1 }, 0.25, Enum.EasingStyle.Back)
    else
        tween(StopScale, { Scale = 0.7 }, 0.15)
        task.delay(0.17, function()
            if S.modo == 0 then CamStop.Visible = false end
        end)
    end
end

CamStop.Activated:Connect(safe(function()
    setModo(0)
    notify("Aimbot desactivado")
end, "camstop"))

do
    local t = 0
    track(RunService.Heartbeat:Connect(function(dt)
        if not UI.open then return end
        t += dt
        local base = 0.34 + 0.05 * (0.5 + 0.5 * math.sin(t * 1.1))
        for i = 1, #tintes do
            local e = tintes[i]
            if e[1].Parent then
                local g = e[3]
                if g == 1 then
                    e[1][e[2]] = Color3.fromHSV(base, 0.82, 1)
                else
                    e[1][e[2]] = Color3.fromHSV(0.74, 0.5, 1)
                end
            end
        end
    end))
end

local closing = false
local function destroyHub()
    if closing then return end
    closing = true
    task.delay(0.2, function()
        if Screen.Parent then Screen:Destroy() end
    end)
end

do
    local confirmUntil = 0
    DestroyBtn.Activated:Connect(safe(function()
        local now = os.clock()
        if now < confirmUntil then
            destroyHub()
            return
        end
        confirmUntil = now + 2.5
        notify("Toca la X otra vez para destruir")
    end, "destruir"))
end

Screen.Destroying:Connect(function()
    S.esp, S.infJump, S.slide = false, false, false
    S.modo, S.objetivo = 0, nil
    pcall(releaseCamera)
    if setNoclip then pcall(function() setNoclip(false) end) end
    if setWalls then pcall(function() setWalls(false) end) end
    pcall(function() setNoche(false) end)
    pcall(quitarDorado)
    pcall(clearESP)
    for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
    pcall(function() RunService:UnbindFromRenderStep("DestroyaCam") end)
end)

notify("Destroya Hub cargado")