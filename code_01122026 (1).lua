-- ==================================================
--        MENÚ SIMPLE CON IMAGEN DE FONDO
-- ==================================================
if not game:IsLoaded() then game.Loaded:Wait() end
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer
while not player do task.wait() player = Players.LocalPlayer end
local playerGui = player:WaitForChild("PlayerGui")

-- Crear pantalla
local Screen = Instance.new("ScreenGui")
Screen.Name = "MenuSimple"
Screen.ResetOnSpawn = false
Screen.IgnoreGuiInset = true
Screen.Parent = playerGui

-- Marco principal
local Main = Instance.new("Frame")
Main.Name = "Main"
Main.AnchorPoint = Vector2.new(0.5, 0.5)
Main.Size = UDim2.fromOffset(420, 280)
Main.Position = UDim2.fromScale(0.5, 0.5)
Main.BackgroundColor3 = Color3.fromRGB(12, 6, 9)
Main.ClipsDescendants = true
Main.Parent = Screen

-- Esquinas redondeadas
local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 14)
UICorner.Parent = Main

-- ==================================================
--        IMAGEN DE FONDO ← AQUÍ ESTÁ
-- ==================================================
local Fondo = Instance.new("ImageLabel")
Fondo.Name = "Fondo"
Fondo.Size = UDim2.fromScale(1, 1)
Fondo.Position = UDim2.new(0, 0, 0, 0)
Fondo.BackgroundTransparency = 1
Fondo.Image = "rbxassetid://120892572572124"  -- ← TU IMAGEN
Fondo.ImageTransparency = 0.35  -- Ajusta para que se lea bien el texto
Fondo.ScaleType = Enum.ScaleType.Crop
Fondo.ZIndex = 0
Fondo.Parent = Main

-- Capa oscura para que se lea el texto encima
local Sombra = Instance.new("Frame")
Sombra.Size = UDim2.fromScale(1, 1)
Sombra.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Sombra.BackgroundTransparency = 0.5
Sombra.ZIndex = 1
Sombra.Parent = Main

-- ==================================================
--        TÍTULO
-- ==================================================
local Titulo = Instance.new("TextLabel")
Titulo.Name = "Titulo"
Titulo.Size = UDim2.new(1, 0, 0, 50)
Titulo.Position = UDim2.new(0, 0, 0, 0)
Titulo.BackgroundTransparency = 1
Titulo.Text = "MI MENÚ"
Titulo.TextColor3 = Color3.fromRGB(255, 220, 230)
Titulo.TextSize = 22
Titulo.Font = Enum.Font.GothamBold
Titulo.ZIndex = 2
Titulo.Parent = Main

local Subtitulo = Instance.new("TextLabel")
Subtitulo.Size = UDim2.new(1, 0, 0, 20)
Subtitulo.Position = UDim2.new(0, 0, 0, 45)
Subtitulo.BackgroundTransparency = 1
Subtitulo.Text = "Con imagen de fondo"
Subtitulo.TextColor3 = Color3.fromRGB(200, 170, 180)
Subtitulo.TextSize = 11
Subtitulo.Font = Enum.Font.Gotham
Subtitulo.ZIndex = 2
Subtitulo.Parent = Main

-- Línea decorativa
local Linea = Instance.new("Frame")
Linea.Size = UDim2.new(1, -40, 0, 1)
Linea.Position = UDim2.new(0, 20, 0, 75)
Linea.BackgroundColor3 = Color3.fromRGB(180, 40, 80)
Linea.ZIndex = 2
Linea.Parent = Main

-- ==================================================
--        SECCIONES SIMPLES
-- ==================================================
local function crearSeccion(nombre, posY)
    local Seccion = Instance.new("TextButton")
    Seccion.Size = UDim2.new(1, -40, 0, 36)
    Seccion.Position = UDim2.new(0, 20, 0, posY)
    Seccion.BackgroundColor3 = Color3.fromRGB(40, 18, 28)
    Seccion.BackgroundTransparency = 0.4
    Seccion.Text = "  " .. nombre
    Seccion.TextColor3 = Color3.fromRGB(255, 230, 238)
    Seccion.TextSize = 13
    Seccion.Font = Enum.Font.GothamBold
    Seccion.TextXAlignment = Enum.TextXAlignment.Left
    Seccion.ZIndex = 2
    Seccion.AutoButtonColor = false
    Seccion.Parent = Main
    
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 8)
    c.Parent = Seccion
    
    return Seccion
end

-- Agrega o quita secciones aquí
crearSeccion("JUGADORES", 95)
crearSeccion("VISIÓN", 140)
crearSeccion("MOVIMIENTO", 185)

-- ==================================================
--        BOTÓN CERRAR
-- ==================================================
local Cerrar = Instance.new("TextButton")
Cerrar.Size = UDim2.fromOffset(80, 26)
Cerrar.Position = UDim2.new(1, -100, 1, -38)
Cerrar.BackgroundColor3 = Color3.fromRGB(90, 25, 45)
Cerrar.Text = "CERRAR"
Cerrar.TextColor3 = Color3.fromRGB(255, 220, 230)
Cerrar.TextSize = 11
Cerrar.Font = Enum.Font.GothamBold
Cerrar.ZIndex = 3
Cerrar.AutoButtonColor = false
Cerrar.Parent = Main

Instance.new("UICorner", Cerrar).CornerRadius = UDim.new(0, 8)

Cerrar.Activated:Connect(function()
    Screen:Destroy()
end)

-- Animación de entrada
Main.Size = UDim2.fromOffset(0, 0)
TweenService:Create(Main, TweenInfo.new(0.35, Enum.EasingStyle.Back), {
    Size = UDim2.fromOffset(420, 280)
}):Play()
