
--================================================
-- HK HUB V2.0 | DARK RED MOBILE
--================================================

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local old = PlayerGui:FindFirstChild("HK HUB")
if old then old:Destroy() end

local GUI = Instance.new("ScreenGui")
GUI.Name = "HK HUB"
GUI.ResetOnSpawn = false
GUI.Parent = PlayerGui

local function corner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius)
    c.Parent = obj
end

local function stroke(obj)
    local s = Instance.new("UIStroke")
    s.Color = Color3.fromRGB(190, 20, 35)
    s.Thickness = 1.5
    s.Parent = obj
end

local Open = Instance.new("TextButton")
Open.Size = UDim2.fromOffset(55,55)
Open.Position = UDim2.new(0,20,0.4,0)
Open.BackgroundColor3 = Color3.fromRGB(130,0,0)
Open.Text = "HK"
Open.TextColor3 = Color3.new(1,1,1)
Open.TextSize = 22
Open.Font = Enum.Font.GothamBold
Open.Parent = GUI
corner(Open,30)
stroke(Open)

local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(310,390)
Main.Position = UDim2.new(0.5,-155,0.5,-195)
Main.BackgroundColor3 = Color3.fromRGB(22,22,26)
Main.Visible = false
Main.Parent = GUI
corner(Main,12)
stroke(Main)

local Header = Instance.new("TextLabel")
Header.Size = UDim2.new(1,-50,0,45)
Header.Position = UDim2.fromOffset(12,0)
Header.BackgroundTransparency = 1
Header.Text = "HK HUB V2.0"
Header.TextColor3 = Color3.new(1,1,1)
Header.TextSize = 19
Header.Font = Enum.Font.GothamBold
Header.TextXAlignment = Enum.TextXAlignment.Left
Header.Parent = Main

local Close = Instance.new("TextButton")
Close.Size = UDim2.fromOffset(35,35)
Close.Position = UDim2.new(1,-42,0,5)
Close.Text = "X"
Close.TextColor3 = Color3.new(1,1,1)
Close.BackgroundColor3 = Color3.fromRGB(150,0,0)
Close.Parent = Main
corner(Close,8)

local Page = Instance.new("Frame")
Page.Size = UDim2.new(1,-20,1,-105)
Page.Position = UDim2.fromOffset(10,52)
Page.BackgroundColor3 = Color3.fromRGB(30,30,35)
Page.Parent = Main
corner(Page,8)

local Info = Instance.new("TextLabel")
Info.Size = UDim2.new(1,-20,1,-20)
Info.Position = UDim2.fromOffset(10,10)
Info.BackgroundTransparency = 1
Info.TextColor3 = Color3.new(1,1,1)
Info.TextSize = 15
Info.Font = Enum.Font.Gotham
Info.TextWrapped = true
Info.TextXAlignment = Enum.TextXAlignment.Left
Info.TextYAlignment = Enum.TextYAlignment.Top
Info.Parent = Page

local Status = Instance.new("TextLabel")
Status.Size = UDim2.new(1,-20,0,30)
Status.Position = UDim2.new(0,10,1,-40)
Status.BackgroundTransparency = 1
Status.Text = "HK HUB READY"
Status.TextColor3 = Color3.fromRGB(255,90,90)
Status.TextSize = 12
Status.Font = Enum.Font.GothamBold
Status.Parent = Main

local function show(text)
    Info.Text = text
end

local function playerInfo()
    local char = Player.Character
    if not char then
        show("Character not loaded")
        return
    end

    local hum = char:FindFirstChildOfClass("Humanoid")
    local level = "Not available"

    local leaderstats = Player:FindFirstChild("leaderstats")
    if leaderstats then
        local lv = leaderstats:FindFirstChild("Level")
        if lv then level = tostring(lv.Value) end
    end

    show(
        "PLAYER INFO\n\n" ..
        "Name: " .. Player.Name .. "\n\n" ..
        "Display: " .. Player.DisplayName .. "\n\n" ..
        "Level: " .. level .. "\n\n" ..
        "Health: " .. (hum and math.floor(hum.Health) or 0) .. "\n\n" ..
        "Max Health: " .. (hum and math.floor(hum.MaxHealth) or 0) .. "\n\n" ..
        "Walk Speed: " .. (hum and hum.WalkSpeed or 0)
    )
end

local function button(name, y, callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0,145,0,38)
    b.Position = UDim2.fromOffset(
        (y % 2 == 0) and 8 or 157,
        0
    )
    b.BackgroundColor3 = Color3.fromRGB(65,20,25)
    b.Text = name
    b.TextColor3 = Color3.new(1,1,1)
    b.TextSize = 12
    b.Font = Enum.Font.GothamBold
    b.Parent = Main
    corner(b,7)
    stroke(b)
    b.MouseButton1Click:Connect(callback)
end

-- Hai cot nut chuc nang
local names = {
    "MAIN",
    "PLAYER INFO",
    "AUTO FARM",
    "AUTO QUEST",
    "ESP",
    "TELEPORT",
    "SETTINGS"
}

local function setStatus(msg)
    Status.Text = msg
end

local function makeButton(name, index)
    local b = Instance.new("TextButton")
    local col = (index-1)%2
    local row = math.floor((index-1)/2)

    b.Size = UDim2.fromOffset(145,35)
    b.Position = UDim2.fromOffset(8+col*150, 52+row*42)
    b.BackgroundColor3 = Color3.fromRGB(65,20,25)
    b.Text = name
    b.TextColor3 = Color3.new(1,1,1)
    b.TextSize = 12
    b.Font = Enum.Font.GothamBold
    b.Parent = Main
    corner(b,7)
    stroke(b)

    b.MouseButton1Click:Connect(function()
        if name == "MAIN" then
            show("WELCOME TO HK HUB\n\nVersion 2.0\nDark Red Edition\n\nSelect a feature below.")
            setStatus("HOME")
        elseif name == "PLAYER INFO" then
            playerInfo()
            setStatus("PLAYER INFO")
        elseif name == "SETTINGS" then
            show("SETTINGS\n\nTap HK button to hide or show the hub.\n\nClose button hides the window.")
            setStatus("SETTINGS")
        else
            show(name .. "\n\nThis feature is not implemented yet.")
            setStatus(name .. " UNAVAILABLE")
        end
    end)
end

for i,name in ipairs(names) do
    makeButton(name,i)
end

Open.MouseButton1Click:Connect(function()
    Main.Visible = not Main.Visible
end)

Close.MouseButton1Click:Connect(function()
    Main.Visible = false
end)

show("WELCOME TO HK HUB\n\nVersion 2.0\n\nSelect a feature below.")

print("HK HUB V2.0 loaded!")
