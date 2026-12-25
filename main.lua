
--========================================
--          KIRILL HUB V4.5
--          KIRILL SCRIPTS
--          KEY SYSTEM + PLAYER TRACKER
--========================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local Player = Players.LocalPlayer
local Camera = workspace.CurrentCamera

local KEY = "joinggkirillscripts"

local Purple = Color3.fromRGB(160,90,255)
local Dark = Color3.fromRGB(15,11,25)
local Panel = Color3.fromRGB(30,22,45)
local Red = Color3.fromRGB(255,0,0)

local Unlocked = false
local SelectedPlayer = nil
local ESPEnabled = false
local Spectating = false

local Gui = Instance.new("ScreenGui")
Gui.Name = "KirillHub"
Gui.ResetOnSpawn = false
Gui.Parent = Player:WaitForChild("PlayerGui")

local function Corner(obj)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0,9)
    c.Parent = obj
end

local function Stroke(obj,color)
    local s = Instance.new("UIStroke")
    s.Color = color or Purple
    s.Thickness = 1.5
    s.Parent = obj
end

local function Label(parent,text,y,height)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1,-20,0,height or 30)
    l.Position = UDim2.fromOffset(10,y)
    l.BackgroundTransparency = 1
    l.Text = text
    l.TextColor3 = Color3.new(1,1,1)
    l.Font = Enum.Font.GothamBold
    l.TextSize = 14
    l.Parent = parent
    return l
end

local function Button(parent,text,y,callback)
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

-- KEY WINDOW

local KeyFrame = Instance.new("Frame")
KeyFrame.Size = UDim2.fromOffset(310,220)
KeyFrame.Position = UDim2.new(0.5,-155,0.5,-110)
KeyFrame.BackgroundColor3 = Dark
KeyFrame.Parent = Gui
Corner(KeyFrame)
Stroke(KeyFrame)

Label(KeyFrame,"KIRILL HUB",12,35)
Label(KeyFrame,"KIRILL SCRIPTS • V4.5",48,25)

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

-- MAIN WINDOW (LOCKED)

local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(310,430)
Main.Position = UDim2.new(0.5,-155,0.5,-215)
Main.BackgroundColor3 = Dark
Main.Visible = false
Main.Parent = Gui
Corner(Main)
Stroke(Main)

Label(Main,"KIRILL HUB",15,35)
Label(Main,"KIRILL SCRIPTS • V4.5",48,25)

-- PLAYER TRACKER WINDOW

local Tracker = Instance.new("Frame")
Tracker.Size = UDim2.fromOffset(310,430)
Tracker.Position = UDim2.new(0.5,-155,0.5,-215)
Tracker.BackgroundColor3 = Dark
Tracker.Visible = false
Tracker.Parent = Gui
Corner(Tracker)
Stroke(Tracker)

Label(Tracker,"PLAYER TRACKER",10,35)

local List = Instance.new("ScrollingFrame")
List.Size = UDim2.new(1,-20,0,190)
List.Position = UDim2.fromOffset(10,55)
List.BackgroundColor3 = Panel
List.ScrollBarThickness = 4
List.CanvasSize = UDim2.new(0,0,0,0)
List.Parent = Tracker
Corner(List)

local Layout = Instance.new("UIListLayout")
Layout.Padding = UDim.new(0,5)
Layout.Parent = List

local SelectedLabel = Label(Tracker,"SELECTED: NONE",255,25)

local function MakePlayerButton(text,callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1,-10,0,35)
    b.BackgroundColor3 = Panel
    b.Text = text
    b.TextColor3 = Color3.new(1,1,1)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 12
    b.Parent = List
    Corner(b)
    b.MouseButton1Click:Connect(callback)
end

local function GetDistance(p)
    local a = Player.Character
    local b = p.Character
    local rootA = a and a:FindFirstChild("HumanoidRootPart")
    local rootB = b and b:FindFirstChild("HumanoidRootPart")

    if not rootA or not rootB then
        return "?"
    end

    return tostring(math.floor(
        (rootA.Position-rootB.Position).Magnitude
    ))
end

local function RefreshPlayers()
    for _,v in ipairs(List:GetChildren()) do
        if v:IsA("TextButton") then
            v:Destroy()
        end
    end

    for _,p in ipairs(Players:GetPlayers()) do
        if p ~= Player then
            MakePlayerButton(
                p.DisplayName.."  ["..GetDistance(p).." studs]",
                function()
                    SelectedPlayer = p
                    SelectedLabel.Text = "SELECTED: "..p.Name
                end
            )
        end
    end

    task.wait()
    List.CanvasSize = UDim2.new(
        0,0,0,Layout.AbsoluteContentSize.Y+10
    )
end

-- TRACKER ACTIONS

Button(Tracker,"REFRESH PLAYERS",290,function()
    RefreshPlayers()
end)

Button(Tracker,"SPECTATE",335,function()
    if not SelectedPlayer then return end

    local char = SelectedPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")

    if hum then
        Camera.CameraSubject = hum
        Spectating = true
    end
end)

Button(Tracker,"STOP SPECTATING",380,function()
    Spectating = false

    local char = Player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")

    if hum then
        Camera.CameraSubject = hum
    end
end)

-- MAIN MENU

Button(Main,"PLAYER TRACKER",105,function()
    Main.Visible = false
    Tracker.Visible = true
    RefreshPlayers()
end)

Button(Main,"RED ESP: OFF",155,function()
    ESPEnabled = not ESPEnabled
    UpdateESP()
end)

Button(Main,"CLOSE TRACKER",205,function()
    Tracker.Visible = false
    Main.Visible = true
end)

-- ESP

local Highlights = {}

function UpdateESP()
    for _,p in ipairs(Players:GetPlayers()) do
        if p ~= Player then
            if ESPEnabled and p.Character then
                if not Highlights[p] then
                    local h = Instance.new("Highlight")
                    h.Name = "KirillRedESP"
                    h.Adornee = p.Character
                    h.FillColor = Red
                    h.OutlineColor = Red
                    h.FillTransparency = 0.65
                    h.OutlineTransparency = 0
                    h.Parent = p.Character
                    Highlights[p] = h
                end
            elseif Highlights[p] then
                Highlights[p]:Destroy()
                Highlights[p] = nil
            end
        end
    end
end

-- KEY CHECK

Button(KeyFrame,"UNLOCK HUB",130,function()
    if KeyBox.Text == KEY then
        Unlocked = true
        KeyFrame.Visible = false
        Main.Visible = true
        RefreshPlayers()
        UpdateESP()
    else
        Status.Text = "INCORRECT KEY!"
        Status.TextColor3 = Red
    end
end)

-- PLAYER UPDATES

Players.PlayerAdded:Connect(function(p)
    task.wait(1)
    if Unlocked then
        RefreshPlayers()
        UpdateESP()
    end
end)

Players.PlayerRemoving:Connect(function(p)
    if SelectedPlayer == p then
        SelectedPlayer = nil
        SelectedLabel.Text = "SELECTED: NONE"
    end

    if Highlights[p] then
        Highlights[p]:Destroy()
        Highlights[p] = nil
    end

    if Unlocked then
        RefreshPlayers()
    end
end)

print("KIRILL HUB V4.5 LOADED")
