
-- SHADOW HUB
-- Roblox Studio / LocalScript

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer

local KEY = "SHADOW-2026"
local unlocked = false

local gui = Instance.new("ScreenGui")
gui.Name = "ShadowHub"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(280, 340)
frame.Position = UDim2.new(0.5, -140, 0.5, -170)
frame.BackgroundColor3 = Color3.fromRGB(22, 18, 35)
frame.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = frame

local function label(text, y)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, 0, 0, 40)
    l.Position = UDim2.fromOffset(0, y)
    l.BackgroundTransparency = 1
    l.Text = text
    l.TextColor3 = Color3.new(1,1,1)
    l.TextSize = 20
    l.Font = Enum.Font.GothamBold
    l.Parent = frame
    return l
end

label("SHADOW HUB", 5)

local keyBox = Instance.new("TextBox")
keyBox.Size = UDim2.new(0.8, 0, 0, 35)
keyBox.Position = UDim2.new(0.1, 0, 0, 55)
keyBox.PlaceholderText = "Enter key..."
keyBox.Text = ""
keyBox.Parent = frame

local keyButton = Instance.new("TextButton")
keyButton.Size = UDim2.new(0.8, 0, 0, 35)
keyButton.Position = UDim2.new(0.1, 0, 0, 95)
keyButton.Text = "UNLOCK"
keyButton.Parent = frame

local status = label("LOCKED", 130)

local function button(text, y, callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0.8, 0, 0, 32)
    b.Position = UDim2.new(0.1, 0, 0, y)
    b.Text = text
    b.Parent = frame
    b.MouseButton1Click:Connect(callback)
    return b
end

local speed = 16
local noclip = false
local showNames = false

keyButton.MouseButton1Click:Connect(function()
    if keyBox.Text == KEY then
        unlocked = true
        status.Text = "UNLOCKED"
    else
        status.Text = "WRONG KEY"
    end
end)

button("Speed +10", 180, function()
    if not unlocked then return end
    speed = math.clamp(speed + 10, 1, 200)
    local char = player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then hum.WalkSpeed = speed end
end)

button("Speed -10", 218, function()
    if not unlocked then return end
    speed = math.clamp(speed - 10, 1, 200)
    local char = player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then hum.WalkSpeed = speed end
end)

button("Noclip: ON/OFF", 256, function()
    if not unlocked then return end
    noclip = not noclip
end)

RunService.Stepped:Connect(function()
    if not unlocked or not noclip then return end
    local char = player.Character
    if char then
        for _, part in ipairs(char:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end
end)

button("Show Nickname: ON/OFF", 294, function()
    if not unlocked then return end
    showNames = not showNames
    for _, p in ipairs(Players:GetPlayers()) do
        local char = p.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then
            hum.DisplayDistanceType = showNames
                and Enum.HumanoidDisplayDistanceType.Viewer
                or Enum.HumanoidDisplayDistanceType.None
        end
    end
end)
