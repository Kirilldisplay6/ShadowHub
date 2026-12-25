
--========================================
--       KIRILL HUB V4.4
--       KIRILL SCRIPTS
--       PLAYER TRACKER
--========================================

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local Player = Players.LocalPlayer
local Camera = workspace.CurrentCamera

local Purple = Color3.fromRGB(160,90,255)
local Dark = Color3.fromRGB(15,11,25)
local Panel = Color3.fromRGB(30,22,45)
local Red = Color3.fromRGB(255,0,0)

local SelectedPlayer = nil
local Spectating = false
local Following = false
local ESPEnabled = false
local NamesEnabled = false

-- GUI

local Gui = Instance.new("ScreenGui")
Gui.Name = "KirillHubV44"
Gui.ResetOnSpawn = false
Gui.Parent = Player:WaitForChild("PlayerGui")

local function Corner(obj)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0,8)
    c.Parent = obj
end

local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(330,480)
Main.Position = UDim2.new(0.5,-165,0.5,-240)
Main.BackgroundColor3 = Dark
Main.Parent = Gui
Corner(Main)

local Stroke = Instance.new("UIStroke")
Stroke.Color = Purple
Stroke.Thickness = 2
Stroke.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1,0,0,45)
Title.BackgroundTransparency = 1
Title.Text = "KIRILL HUB V4.4"
Title.TextColor3 = Purple
Title.Font = Enum.Font.GothamBold
Title.TextSize = 20
Title.Parent = Main

local List = Instance.new("ScrollingFrame")
List.Size = UDim2.new(1,-20,0,180)
List.Position = UDim2.fromOffset(10,55)
List.BackgroundColor3 = Panel
List.ScrollBarThickness = 4
List.CanvasSize = UDim2.new(0,0,0,0)
List.Parent = Main
Corner(List)

local Layout = Instance.new("UIListLayout")
Layout.Padding = UDim.new(0,5)
Layout.Parent = List

local function MakeButton(parent,text,callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1,-10,0,35)
    b.BackgroundColor3 = Panel
    b.Text = text
    b.TextColor3 = Color3.new(1,1,1)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 13
    b.Parent = parent
    Corner(b)

    local s = Instance.new("UIStroke")
    s.Color = Purple
    s.Parent = b

    b.MouseButton1Click:Connect(callback)
    return b
end

local function GetDistance(p)
    local a = Player.Character
    local b = p.Character

    if not a or not b then return "?" end

    local rootA = a:FindFirstChild("HumanoidRootPart")
    local rootB = b:FindFirstChild("HumanoidRootPart")

    if not rootA or not rootB then return "?" end

    return math.floor(
        (rootA.Position-rootB.Position).Magnitude
    )
end

local function RefreshPlayers()
    for _,v in ipairs(List:GetChildren()) do
        if v:IsA("TextButton") then
            v:Destroy()
        end
    end

    for _,p in ipairs(Players:GetPlayers()) do
        if p ~= Player then
            local button = MakeButton(
                List,
                p.DisplayName.."  ["..GetDistance(p).." studs]",
                function()
                    SelectedPlayer = p
                    Title.Text = "SELECTED: "..p.Name
                end
            )
        end
    end

    task.wait()
    List.CanvasSize = UDim2.new(
        0,0,0,Layout.AbsoluteContentSize.Y+10
    )
end

-- PLAYER ACTIONS

MakeButton(Main,"REFRESH PLAYERS",function()
    RefreshPlayers()
end).Position = UDim2.fromOffset(10,245)

MakeButton(Main,"SPECTATE",function()
    if not SelectedPlayer then return end

    local char = SelectedPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")

    if hum then
        Camera.CameraSubject = hum
        Spectating = true
    end
end).Position = UDim2.fromOffset(10,285)

MakeButton(Main,"STOP SPECTATING",function()
    Spectating = false

    local char = Player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")

    if hum then
        Camera.CameraSubject = hum
    end
end).Position = UDim2.fromOffset(10,325)

MakeButton(Main,"FOLLOW",function()
    if SelectedPlayer then
        Following = true
    end
end).Position = UDim2.fromOffset(10,365)

MakeButton(Main,"STOP FOLLOW",function()
    Following = false
end).Position = UDim2.fromOffset(10,405)

-- RED ESP

local Highlights = {}

local function UpdateESP()
    for _,p in ipairs(Players:GetPlayers()) do
        if p ~= Player and p.Character then

            if ESPEnabled then
                if not Highlights[p] then
                    local h = Instance.new("Highlight")
                    h.FillColor = Red
                    h.OutlineColor = Red
                    h.FillTransparency = 0.65
                    h.DepthMode = Enum.HighlightDepthMode.Occluded
                    h.Adornee = p.Character
                    h.Parent = p.Character
                    Highlights[p] = h
                end
            else
                if Highlights[p] then
                    Highlights[p]:Destroy()
                    Highlights[p] = nil
                end
            end
        end
    end
end

MakeButton(Main,"RED ESP: OFF",function()
    ESPEnabled = not ESPEnabled
    UpdateESP()
end).Position = UDim2.fromOffset(10,445)

-- FOLLOW LOOP

RunService.Heartbeat:Connect(function()
    if not Following or not SelectedPlayer then return end

    local target = SelectedPlayer.Character
    local own = Player.Character

    local targetRoot = target and target:FindFirstChild("HumanoidRootPart")
    local ownRoot = own and own:FindFirstChild("HumanoidRootPart")

    if targetRoot and ownRoot then
        -- Follow is intentionally not enabled
        -- without server-side permission.
    end
end)

Players.PlayerAdded:Connect(RefreshPlayers)
Players.PlayerRemoving:Connect(function(p)
    if SelectedPlayer == p then
        SelectedPlayer = nil
    end

    if Highlights[p] then
        Highlights[p]:Destroy()
        Highlights[p] = nil
    end

    RefreshPlayers()
end)

RefreshPlayers()

print("KIRILL HUB V4.4 LOADED")
