
-- SHADOW HUB v3.0
-- KIRILL SCRIPTS

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local Player = Players.LocalPlayer
local KEY = "joinggkirillscripts"

local Purple = Color3.fromRGB(160, 90, 255)
local Dark = Color3.fromRGB(15, 11, 25)
local Panel = Color3.fromRGB(30, 22, 45)

local unlocked = false
local noclip = false
local speed = 16

local Gui = Instance.new("ScreenGui")
Gui.Name = "ShadowHub"
Gui.ResetOnSpawn = false
Gui.Parent = Player:WaitForChild("PlayerGui")

local function corner(obj)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 12)
    c.Parent = obj
end

local function stroke(obj)
    local s = Instance.new("UIStroke")
    s.Color = Purple
    s.Thickness = 1.5
    s.Parent = obj
end

local function label(parent, text, y, height)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, -20, 0, height or 30)
    l.Position = UDim2.fromOffset(10, y)
    l.BackgroundTransparency = 1
    l.Text = text
    l.TextColor3 = Color3.new(1,1,1)
    l.Font = Enum.Font.GothamBold
    l.TextSize = 15
    l.Parent = parent
    return l
end

local function window(name, height)
    local f = Instance.new("Frame")
    f.Name = name
    f.Size = UDim2.fromOffset(310, height)
    f.Position = UDim2.new(0.5,-155,0.5,-height/2)
    f.BackgroundColor3 = Dark
    f.BorderSizePixel = 0
    f.Parent = Gui
    corner(f)
    stroke(f)
    return f
end

local function button(parent, text, y, callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0.88,0,0,38)
    b.Position = UDim2.new(0.06,0,0,y)
    b.BackgroundColor3 = Panel
    b.Text = text
    b.TextColor3 = Color3.new(1,1,1)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 13
    b.Parent = parent
    corner(b)
    stroke(b)
    b.MouseButton1Click:Connect(callback)
    return b
end

-- KEY WINDOW
local KeyFrame = window("KeySystem",220)

label(KeyFrame,"✦ SHADOW HUB ✦",12,35)
label(KeyFrame,"KIRILL SCRIPTS • KEY SYSTEM",48,25)

local KeyBox = Instance.new("TextBox")
KeyBox.Size = UDim2.new(0.84,0,0,38)
KeyBox.Position = UDim2.new(0.08,0,0,85)
KeyBox.PlaceholderText = "Enter access key..."
KeyBox.Text = ""
KeyBox.BackgroundColor3 = Panel
KeyBox.TextColor3 = Color3.new(1,1,1)
KeyBox.Parent = KeyFrame
corner(KeyBox)

local Status = label(KeyFrame,"WAITING FOR KEY...",170,25)

-- MAIN WINDOW
local Main = window("MainHub",390)
Main.Visible = false

label(Main,"✦ SHADOW HUB ✦",10,35)
label(Main,"KIRILL SCRIPTS • V3.0",42,25)

local SpeedLabel = label(Main,"WALKSPEED: 16",82,30)

-- SPEED SLIDER
local Bar = Instance.new("Frame")
Bar.Size = UDim2.new(0.84,0,0,10)
Bar.Position = UDim2.new(0.08,0,0,125)
Bar.BackgroundColor3 = Panel
Bar.Parent = Main
corner(Bar)

local Fill = Instance.new("Frame")
Fill.Size = UDim2.new(16/200,0,1,0)
Fill.BackgroundColor3 = Purple
Fill.Parent = Bar
corner(Fill)

local Knob = Instance.new("Frame")
Knob.Size = UDim2.fromOffset(18,18)
Knob.Position = UDim2.new(16/200,-9,0.5,-9)
Knob.BackgroundColor3 = Color3.new(1,1,1)
Knob.Parent = Bar
corner(Knob)

local dragging = false

local function setSpeed(x)
    local percent = math.clamp(
        (x-Bar.AbsolutePosition.X)/Bar.AbsoluteSize.X,
        0,1
    )

    speed = math.clamp(math.floor(percent*200+0.5),1,200)

    Fill.Size = UDim2.new(percent,0,1,0)
    Knob.Position = UDim2.new(percent,-9,0.5,-9)
    SpeedLabel.Text = "WALKSPEED: "..speed

    local char = Player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then hum.WalkSpeed = speed end
end

Bar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        setSpeed(input.Position.X)
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        setSpeed(input.Position.X)
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

local NoclipButton
local Names = false

NoclipButton = button(Main,"NOCLIP: OFF",165,function()
    noclip = not noclip
    NoclipButton.Text = noclip and "NOCLIP: ON" or "NOCLIP: OFF"
end)

local NameButton
NameButton = button(Main,"SHOW NICKNAMES: OFF",215,function()
    Names = not Names
    NameButton.Text = Names and "SHOW NICKNAMES: ON" or "SHOW NICKNAMES: OFF"

    for _,p in ipairs(Players:GetPlayers()) do
        local char = p.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then
            hum.DisplayDistanceType = Names
                and Enum.HumanoidDisplayDistanceType.Viewer
                or Enum.HumanoidDisplayDistanceType.None
        end
    end
end)

-- KEY CHECK
button(KeyFrame,"UNLOCK HUB",130,function()
    if KeyBox.Text == KEY then
        unlocked = true
        KeyFrame.Visible = false
        Main.Visible = true
    else
        Status.Text = "INCORRECT KEY!"
        Status.TextColor3 = Color3.fromRGB(255,70,90)
    end
end)

-- NOCLIP FOR OWN GAME
RunService.Stepped:Connect(function()
    if not unlocked or not noclip then return end

    local char = Player.Character
    if char then
        for _,part in ipairs(char:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end
end)

label(Main,"SHADOW HUB • KIRILL SCRIPTS",345,25)
