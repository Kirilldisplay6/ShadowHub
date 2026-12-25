
--==================================
--       SHADOW HUB v2.0
--       KIRILL SCRIPTS
--==================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local Player = Players.LocalPlayer
local KEY = "joinggkirillscripts"

local Unlocked = false
local Noclip = false
local ESP = false
local Speed = 16

local Purple = Color3.fromRGB(155, 80, 255)
local Dark = Color3.fromRGB(13, 10, 22)
local Panel = Color3.fromRGB(26, 19, 40)

local Gui = Instance.new("ScreenGui")
Gui.Name = "ShadowHub"
Gui.ResetOnSpawn = false
Gui.Parent = Player:WaitForChild("PlayerGui")

local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(310, 440)
Main.Position = UDim2.new(0.5, -155, 0.5, -220)
Main.BackgroundColor3 = Dark
Main.BorderSizePixel = 0
Main.Parent = Gui

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 15)
Corner.Parent = Main

local Stroke = Instance.new("UIStroke")
Stroke.Color = Purple
Stroke.Thickness = 2
Stroke.Parent = Main

local function CreateLabel(text, y, size)
    local L = Instance.new("TextLabel")
    L.Size = UDim2.new(1, -20, 0, 35)
    L.Position = UDim2.fromOffset(10, y)
    L.BackgroundTransparency = 1
    L.Text = text
    L.TextColor3 = Color3.new(1, 1, 1)
    L.Font = Enum.Font.GothamBold
    L.TextSize = size or 17
    L.Parent = Main
    return L
end

CreateLabel("✦ SHADOW HUB ✦", 8, 23)
CreateLabel("KIRILL SCRIPTS • PREMIUM", 42, 11)

local function CreateButton(text, y, callback)
    local B = Instance.new("TextButton")
    B.Size = UDim2.new(0.88, 0, 0, 36)
    B.Position = UDim2.new(0.06, 0, 0, y)
    B.BackgroundColor3 = Panel
    B.TextColor3 = Color3.new(1, 1, 1)
    B.Text = text
    B.Font = Enum.Font.GothamBold
    B.TextSize = 13
    B.Parent = Main

    local C = Instance.new("UICorner")
    C.CornerRadius = UDim.new(0, 8)
    C.Parent = B

    local S = Instance.new("UIStroke")
    S.Color = Purple
    S.Thickness = 1
    S.Parent = B

    B.MouseButton1Click:Connect(callback)
    return B
end

local KeyBox = Instance.new("TextBox")
KeyBox.Size = UDim2.new(0.88, 0, 0, 35)
KeyBox.Position = UDim2.new(0.06, 0, 0, 88)
KeyBox.PlaceholderText = "Enter key..."
KeyBox.Text = ""
KeyBox.BackgroundColor3 = Panel
KeyBox.TextColor3 = Color3.new(1, 1, 1)
KeyBox.Parent = Main

local KeyButton = CreateButton("UNLOCK HUB", 130, function()
    if KeyBox.Text == KEY then
        Unlocked = true
        KeyButton.Text = "UNLOCKED ✓"
    else
        KeyButton.Text = "WRONG KEY"
    end
end)

local Status = CreateLabel("STATUS: LOCKED", 169, 13)

local SpeedLabel = CreateLabel("WALKSPEED: 16", 205, 14)

CreateButton("SPEED +10", 242, function()
    if not Unlocked then return end
    Speed = math.clamp(Speed + 10, 1, 200)

    local Character = Player.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

    if Humanoid then
        Humanoid.WalkSpeed = Speed
    end

    SpeedLabel.Text = "WALKSPEED: " .. Speed
end)

CreateButton("SPEED -10", 284, function()
    if not Unlocked then return end
    Speed = math.clamp(Speed - 10, 1, 200)

    local Character = Player.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

    if Humanoid then
        Humanoid.WalkSpeed = Speed
    end

    SpeedLabel.Text = "WALKSPEED: " .. Speed
end)

local NoclipButton = CreateButton("NOCLIP: OFF", 326, function()
    if not Unlocked then return end
    Noclip = not Noclip
    NoclipButton.Text = Noclip and "NOCLIP: ON" or "NOCLIP: OFF"
end)

RunService.Stepped:Connect(function()
    if not Unlocked or not Noclip then return end

    local Character = Player.Character
    if Character then
        for _, Part in ipairs(Character:GetDescendants()) do
            if Part:IsA("BasePart") then
                Part.CanCollide = false
            end
        end
    end
end)

CreateButton("SHOW NICKNAME: ON/OFF", 368, function()
    if not Unlocked then return end

    ESP = not ESP

    for _, P in ipairs(Players:GetPlayers()) do
        local Character = P.Character
        local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

        if Humanoid then
            Humanoid.DisplayDistanceType = ESP
                and Enum.HumanoidDisplayDistanceType.Viewer
                or Enum.HumanoidDisplayDistanceType.None
        end
    end
end)

CreateLabel("✦ SHADOW HUB v2.0 ✦", 408, 12)

KeyButton.Text = "UNLOCK HUB"
Status.Text = "STATUS: LOCKED"
