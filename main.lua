
--========================================
--          KIRILL HUB V4.2
--          KIRILL SCRIPTS
--========================================

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local Player = Players.LocalPlayer
local KEY = "joinggkirillscripts"

local Purple = Color3.fromRGB(160, 90, 255)
local Dark = Color3.fromRGB(15, 11, 25)
local Panel = Color3.fromRGB(30, 22, 45)
local Red = Color3.fromRGB(255, 0, 0)

local Unlocked = false
local ESPEnabled = false
local Noclip = false
local Names = false
local Speed = 16

local Gui = Instance.new("ScreenGui")
Gui.Name = "KirillHub"
Gui.ResetOnSpawn = false
Gui.Parent = Player:WaitForChild("PlayerGui")

local function Corner(obj)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 10)
    c.Parent = obj
end

local function Stroke(obj, color)
    local s = Instance.new("UIStroke")
    s.Color = color or Purple
    s.Thickness = 1.5
    s.Parent = obj
end

local function MakeFrame(name, size, pos)
    local f = Instance.new("Frame")
    f.Name = name
    f.Size = size
    f.Position = pos
    f.BackgroundColor3 = Dark
    f.BorderSizePixel = 0
    f.Parent = Gui
    Corner(f)
    Stroke(f)
    return f
end

local function Label(parent, text, y, height)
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

local function Button(parent, text, y, callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0.88,0,0,38)
    b.Position = UDim2.new(0.06,0,0,y)
    b.BackgroundColor3 = Panel
    b.Text = text
    b.TextColor3 = Color3.new(1,1,1)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 13
    b.Parent = parent
    Corner(b)
    Stroke(b)
    b.MouseButton1Click:Connect(callback)
    return b
end

-- KEY SYSTEM

local KeyFrame = MakeFrame(
    "KeySystem",
    UDim2.fromOffset(310,220),
    UDim2.new(0.5,-155,0.5,-110)
)

Label(KeyFrame,"✦ KIRILL HUB ✦",12,35)
Label(KeyFrame,"KIRILL SCRIPTS • V4.2",48,25)

local KeyBox = Instance.new("TextBox")
KeyBox.Size = UDim2.new(0.84,0,0,38)
KeyBox.Position = UDim2.new(0.08,0,0,85)
KeyBox.PlaceholderText = "Enter access key..."
KeyBox.Text = ""
KeyBox.BackgroundColor3 = Panel
KeyBox.TextColor3 = Color3.new(1,1,1)
KeyBox.Parent = KeyFrame
Corner(KeyBox)

local Status = Label(KeyFrame,"WAITING FOR KEY...",170,25)

-- MAIN HUB

local Main = MakeFrame(
    "MainHub",
    UDim2.fromOffset(310,470),
    UDim2.new(0.5,-155,0.5,-235)
)

Main.Visible = false

Label(Main,"✦ KIRILL HUB ✦",10,35)
Label(Main,"KIRILL SCRIPTS • V4.2",42,25)

-- SPEED SLIDER

local SpeedLabel = Label(Main,"WALKSPEED: 16",80,30)

local Bar = Instance.new("Frame")
Bar.Size = UDim2.new(0.84,0,0,10)
Bar.Position = UDim2.new(0.08,0,0,120)
Bar.BackgroundColor3 = Panel
Bar.Parent = Main
Corner(Bar)

local Fill = Instance.new("Frame")
Fill.Size = UDim2.new(16/200,0,1,0)
Fill.BackgroundColor3 = Purple
Fill.Parent = Bar
Corner(Fill)

local Knob = Instance.new("Frame")
Knob.Size = UDim2.fromOffset(18,18)
Knob.Position = UDim2.new(16/200,-9,0.5,-9)
Knob.BackgroundColor3 = Color3.new(1,1,1)
Knob.Parent = Bar
Corner(Knob)

local Dragging = false

local function SetSpeed(x)
    local percent = math.clamp(
        (x-Bar.AbsolutePosition.X)/Bar.AbsoluteSize.X,
        0,1
    )

    Speed = math.clamp(
        math.floor(percent*200+0.5),1,200
    )

    Fill.Size = UDim2.new(percent,0,1,0)
    Knob.Position = UDim2.new(percent,-9,0.5,-9)

    SpeedLabel.Text = "WALKSPEED: "..Speed

    local char = Player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")

    if hum then
        hum.WalkSpeed = Speed
    end
end

Bar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        Dragging = true
        SetSpeed(input.Position.X)
    end
end)

UIS.InputChanged:Connect(function(input)
    if Dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        SetSpeed(input.Position.X)
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        Dragging = false
    end
end)

-- NOCLIP

local NoclipButton

NoclipButton = Button(Main,"NOCLIP: OFF",155,function()
    Noclip = not Noclip
    NoclipButton.Text = Noclip and "NOCLIP: ON" or "NOCLIP: OFF"
end)

-- SHOW NICKNAMES

local NameObjects = {}

local function RemoveName(p)
    if NameObjects[p] then
        NameObjects[p]:Destroy()
        NameObjects[p] = nil
    end
end

local function AddName(p)
    if p == Player then return end

    local char = p.Character
    local head = char and char:FindFirstChild("Head")

    if not head then return end

    RemoveName(p)

    local billboard = Instance.new("BillboardGui")
    billboard.Name = "KirillNickname"
    billboard.Adornee = head
    billboard.Size = UDim2.fromOffset(220,40)
    billboard.StudsOffset = Vector3.new(0,3,0)
    billboard.AlwaysOnTop = true
    billboard.MaxDistance = 500

    local text = Instance.new("TextLabel")
    text.Size = UDim2.fromScale(1,1)
    text.BackgroundTransparency = 1
    text.Text = p.DisplayName .. " (@" .. p.Name .. ")"
    text.TextColor3 = Color3.new(1,1,1)
    text.TextStrokeColor3 = Color3.new(0,0,0)
    text.TextStrokeTransparency = 0
    text.Font = Enum.Font.GothamBold
    text.TextSize = 14
    text.Parent = billboard

    billboard.Parent = head
    NameObjects[p] = billboard
end

local function UpdateNames()
    for _,p in ipairs(Players:GetPlayers()) do
        if Names then
            AddName(p)
        else
            RemoveName(p)
        end
    end
end

local NameButton

NameButton = Button(Main,"SHOW NICKNAMES: OFF",205,function()
    Names = not Names

    NameButton.Text = Names
        and "SHOW NICKNAMES: ON"
        or "SHOW NICKNAMES: OFF"

    UpdateNames()
end)

-- RED ESP

local ESPObjects = {}

local function RemoveESP(p)
    if ESPObjects[p] then
        ESPObjects[p]:Destroy()
        ESPObjects[p] = nil
    end
end

local function AddESP(p)
    if p == Player then return end

    local char = p.Character
    if not char then return end

    RemoveESP(p)

    local highlight = Instance.new("Highlight")
    highlight.Name = "KirillRedESP"
    highlight.Adornee = char
    highlight.FillColor = Red
    highlight.FillTransparency = 0.65
    highlight.OutlineColor = Red
    highlight.OutlineTransparency = 0
    highlight.DepthMode = Enum.HighlightDepthMode.Occluded
    highlight.Parent = char

    ESPObjects[p] = highlight
end

local function UpdateESP()
    for _,p in ipairs(Players:GetPlayers()) do
        if ESPEnabled then
            AddESP(p)
        else
            RemoveESP(p)
        end
    end
end

local ESPButton

ESPButton = Button(Main,"RED ESP: OFF",255,function()
    ESPEnabled = not ESPEnabled

    ESPButton.Text = ESPEnabled
        and "RED ESP: ON"
        or "RED ESP: OFF"

    UpdateESP()
end)

-- PLAYER UPDATES

local function SetupPlayer(p)
    if p == Player then return end

    p.CharacterAdded:Connect(function()
        task.wait(1)

        if ESPEnabled then
            AddESP(p)
        end

        if Names then
            AddName(p)
        end
    end)

    if p.Character then
        if ESPEnabled then AddESP(p) end
        if Names then AddName(p) end
    end
end

for _,p in ipairs(Players:GetPlayers()) do
    SetupPlayer(p)
end

Players.PlayerAdded:Connect(SetupPlayer)

Players.PlayerRemoving:Connect(function(p)
    RemoveESP(p)
    RemoveName(p)
end)

-- KEY CHECK

Button(KeyFrame,"UNLOCK HUB",130,function()
    if KeyBox.Text == KEY then
        Unlocked = true
        KeyFrame.Visible = false
        Main.Visible = true
        UpdateESP()
        UpdateNames()
    else
        Status.Text = "INCORRECT KEY!"
        Status.TextColor3 = Color3.fromRGB(255,70,90)
    end
end)

-- NOCLIP FOR OWN GAME

RunService.Stepped:Connect(function()
    if not Unlocked or not Noclip then return end

    local char = Player.Character

    if char then
        for _,part in ipairs(char:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end
end)

Label(Main,"KIRILL HUB • KIRILL SCRIPTS",425,25)

print("KIRILL HUB V4.2 LOADED")
