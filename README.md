
--================================================
-- -- HK HUB MOBILE | DARK EDITION | DARK EDITION
-- Version: 1.0
--================================================

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- Remove old GUI
local old = PlayerGui:FindFirstChild("NPHKHUB")
if old then old:Destroy() end

-- Colors
local BG = Color3.fromRGB(15,15,18)
local PANEL = Color3.fromRGB(27,27,32)
local RED = Color3.fromRGB(200,35,45)
local WHITE = Color3.fromRGB(255,255,255)
local GRAY = Color3.fromRGB(160,160,165)

-- Screen GUI
local GUI = Instance.new("ScreenGui")
GUI.Name = "GUI.Name = "HK HUB""
GUI.ResetOnSpawn = false
GUI.DisplayOrder = 999
GUI.Parent = PlayerGui

local function Corner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0,radius)
    c.Parent = obj
end

-- Floating Button
local Open = Instance.new("TextButton")
Open.Size = UDim2.fromOffset(55,55)
Open.Position = UDim2.new(0,15,0.5,-25)
Open.BackgroundColor3 = RED
Open.Text = "N"
Open.TextColor3 = WHITE
Open.TextSize = 25
Open.Font = Enum.Font.GothamBold
Open.Parent = GUI
Corner(Open,50)

-- Main Window
local Main = Instance.new("Frame")
Main.Size = UDim2.new(0.92,0,0.72,0)
Main.Position = UDim2.new(0.04,0,0.14,0)
Main.BackgroundColor3 = BG
Main.Visible = false
Main.Parent = GUI
Corner(Main,14)

local Stroke = Instance.new("UIStroke")
Stroke.Color = RED
Stroke.Thickness = 2
Stroke.Parent = Main

local Header = Instance.new("Frame")
Header.Size = UDim2.new(1,0,0,55)
Header.BackgroundColor3 = PANEL
Header.Parent = Main
Corner(Header,12)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1,-100,1,0)
Title.Position = UDim2.fromOffset(15,0)
Title.BackgroundTransparency = 1
Title.Text = "HK HUB""
Title.TextColor3 = RED
Title.TextSize = 23
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local Close = Instance.new("TextButton")
Close.Size = UDim2.fromOffset(40,40)
Close.Position = UDim2.new(1,-48,0,7)
Close.BackgroundColor3 = RED
Close.Text = "X"
Close.TextColor3 = WHITE
Close.Font = Enum.Font.GothamBold
Close.TextSize = 18
Close.Parent = Header
Corner(Close,9)

Open.Activated:Connect(function()
    Main.Visible = not Main.Visible
end)

Close.Activated:Connect(function()
    Main.Visible = false
end)

-- Drag support
local dragging = false
local dragStart
local startPos

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = Main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging then
        if input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseMovement then
            local delta = input.Position - dragStart
            Main.Position = UDim2.new(
                startPos.X.Scale,
                startPos.X.Offset + delta.X,
                startPos.Y.Scale,
                startPos.Y.Offset + delta.Y
            )
        end
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

-- Content
local Body = Instance.new("ScrollingFrame")
Body.Position = UDim2.fromOffset(12,65)
Body.Size = UDim2.new(1,-24,1,-78)
Body.BackgroundColor3 = PANEL
Body.BorderSizePixel = 0
Body.ScrollBarThickness = 4
Body.AutomaticCanvasSize = Enum.AutomaticSize.Y
Body.CanvasSize = UDim2.new(0,0,0,0)
Body.Parent = Main
Corner(Body,10)

local Layout = Instance.new("UIListLayout")
Layout.Padding = UDim.new(0,9)
Layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
Layout.Parent = Body

local Padding = Instance.new("UIPadding")
Padding.PaddingTop = UDim.new(0,10)
Padding.PaddingBottom = UDim.new(0,10)
Padding.Parent = Body

local function Section(name)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.94,0,0,35)
    label.BackgroundTransparency = 1
    label.Text = "  "..name
    label.TextColor3 = RED
    label.TextSize = 17
    label.Font = Enum.Font.GothamBold
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = Body
end

local function Button(name, callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0.94,0,0,48)
    b.BackgroundColor3 = BG
    b.Text = name
    b.TextColor3 = WHITE
    b.TextSize = 15
    b.Font = Enum.Font.GothamBold
    b.Parent = Body
    Corner(b,9)
    b.Activated:Connect(callback)
    return b
end

local function Toggle(name)
    local enabled = false
    local b = Button(name.." [OFF]",function()
        enabled = not enabled
        b.Text = name..(enabled and " [ON]" or " [OFF]")
        b.BackgroundColor3 = enabled and RED or BG
    end)
end

-- MAIN
Section("MAIN")
Button("Welcome to NPHKHUB",function() end)
Button("Mobile Edition v1.0",function() end)

-- FARM
Section("FARM")
Toggle("Auto Farm - Demo")
Toggle("Auto Quest - Demo")

-- PLAYER
Section("PLAYER")
Toggle("ESP - Demo")
Toggle("Player Info")

-- TELEPORT
Section("TELEPORT")
Button("Teleport Manager - Demo",function() end)

-- SETTINGS
Section("SETTINGS")
Toggle("Notifications")
Button("Close HUB",function()
    Main.Visible = false
end)

print("NPHKHUB Mobile Loaded!")
