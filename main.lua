--========================================
--          KIRILL HUB V5.6
--          KIRILL SCRIPTS
--========================================

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local Player = Players.LocalPlayer
local KEY = "kirilldisplay7"

local Purple = Color3.fromRGB(160,90,255)
local Dark = Color3.fromRGB(15,11,25)
local Panel = Color3.fromRGB(30,22,45)
local Red = Color3.fromRGB(255,0,0)

local ESPEnabled = false
local Names = false
local TrackerEnabled = false
local HitboxViewerEnabled = false
local NoclipEnabled = false
local SpeedEnabled = false
local Speed = 16

local FlyEnabled = false
local FlySpeed = 50
local FlyBV = nil
local FlyBG = nil

local NameObjects = {}
local ESPObjects = {}
local TrackerObjects = {}
local HitboxObjects = {}
local HitboxConnections = {}
local SavedCanCollide = {}

local BodyPartNames = {
	Head = true,
	Torso = true,
	UpperTorso = true,
	LowerTorso = true,
	["Left Arm"] = true,
	["Right Arm"] = true,
	["Left Leg"] = true,
	["Right Leg"] = true,
	LeftUpperArm = true,
	LeftLowerArm = true,
	LeftHand = true,
	RightUpperArm = true,
	RightLowerArm = true,
	RightHand = true,
	LeftUpperLeg = true,
	LeftLowerLeg = true,
	LeftFoot = true,
	RightUpperLeg = true,
	RightLowerLeg = true,
	RightFoot = true,
}

--========================================
-- GUI
--========================================

local Gui = Instance.new("ScreenGui")
Gui.Name = "KirillHub"
Gui.ResetOnSpawn = false
Gui.IgnoreGuiInset = true
Gui.Parent = Player:WaitForChild("PlayerGui")

local function Corner(obj,r)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0,r or 10)
	c.Parent = obj
end

local function Stroke(obj,color,thickness)
	local s = Instance.new("UIStroke")
	s.Color = color or Purple
	s.Thickness = thickness or 1.5
	s.Parent = obj
end

local function Label(parent,text,y,height,size,color)
	local l = Instance.new("TextLabel")
	l.Size = UDim2.new(1,-20,0,height or 30)
	l.Position = UDim2.fromOffset(10,y)
	l.BackgroundTransparency = 1
	l.Text = text
	l.TextColor3 = color or Color3.new(1,1,1)
	l.Font = Enum.Font.GothamBold
	l.TextSize = size or 14
	l.Parent = parent
	return l
end

local function Button(parent,text,y,callback,widthScale,height)
	local b = Instance.new("TextButton")
	local w = widthScale or 0.88
	b.Size = UDim2.new(w,0,0,height or 38)
	b.Position = UDim2.new((1 - w)/2,0,0,y)
	b.BackgroundColor3 = Panel
	b.Text = text
	b.TextColor3 = Color3.new(1,1,1)
	b.Font = Enum.Font.GothamBold
	b.TextSize = 13
	b.Parent = parent
	Corner(b,10)
	Stroke(b,Purple,1.2)
	b.MouseButton1Click:Connect(callback)
	return b
end

--========================================
-- PORTRAIT KEY WINDOW
--========================================

local KeyFrame = Instance.new("Frame")
KeyFrame.Size = UDim2.fromOffset(250,360)
KeyFrame.Position = UDim2.new(0.5,-125,0.5,-180)
KeyFrame.BackgroundColor3 = Dark
KeyFrame.Parent = Gui

Corner(KeyFrame,16)
Stroke(KeyFrame,Purple,2)

local KeyScale = Instance.new("UIScale")
KeyScale.Parent = KeyFrame

Label(KeyFrame,"KIRILL HUB",26,34,17)
Label(KeyFrame,"KIRILL SCRIPTS • V5.6",60,24,12,Color3.fromRGB(220,215,240))

local KeyBox = Instance.new("TextBox")
KeyBox.Size = UDim2.new(0.84,0,0,42)
KeyBox.Position = UDim2.new(0.08,0,0,122)
KeyBox.PlaceholderText = "Enter access key..."
KeyBox.Text = ""
KeyBox.ClearTextOnFocus = false
KeyBox.BackgroundColor3 = Panel
KeyBox.TextColor3 = Color3.fromRGB(220,215,235)
KeyBox.PlaceholderColor3 = Color3.fromRGB(165,160,185)
KeyBox.Font = Enum.Font.GothamMedium
KeyBox.TextSize = 14
KeyBox.Parent = KeyFrame
Corner(KeyBox,10)
Stroke(KeyBox,Purple,1)

local Status = Label(KeyFrame,"WAITING FOR KEY...",250,28,12,Color3.fromRGB(220,215,235))

--========================================
-- PORTRAIT MAIN WINDOW
--========================================

local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(265,730)
Main.Position = UDim2.new(0.5,-132,0.5,-365)
Main.BackgroundColor3 = Dark
Main.Visible = false
Main.Parent = Gui

Corner(Main,16)
Stroke(Main,Purple,2)

local MainScale = Instance.new("UIScale")
MainScale.Parent = Main

local UserScale = 1
local function RefreshPortraitScale()
	local cam = workspace.CurrentCamera
	if not cam then return end
	local vp = cam.ViewportSize
	local fitY = (vp.Y * 0.92) / 730
	local fitX = (vp.X * 0.92) / 265
	local autoScale = math.clamp(math.min(fitX, fitY), 0.55, 1.15)
	MainScale.Scale = autoScale * UserScale

	local keyFitY = (vp.Y * 0.85) / 360
	local keyFitX = (vp.X * 0.88) / 250
	KeyScale.Scale = math.clamp(math.min(keyFitX, keyFitY), 0.6, 1.15)
end

RefreshPortraitScale()
if workspace.CurrentCamera then
	workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(RefreshPortraitScale)
end

Label(Main,"KIRILL HUB",38,34,16)
Label(Main,"KIRILL SCRIPTS • V5.6",68,24,12,Color3.fromRGB(220,215,240))

--========================================
-- THREE DOTS
--========================================

local Dots = Instance.new("Frame")
Dots.Size = UDim2.fromOffset(96,28)
Dots.Position = UDim2.new(1,-104,0,6)
Dots.BackgroundTransparency = 1
Dots.Parent = Main

local function MakeDot(color,x)
	local b = Instance.new("TextButton")
	b.Size = UDim2.fromOffset(22,22)
	b.Position = UDim2.fromOffset(x,3)
	b.BackgroundColor3 = color
	b.Text = ""
	b.Parent = Dots
	Corner(b,50)
	return b
end

local GreenDot = MakeDot(Color3.fromRGB(0,220,80),0)
local YellowDot = MakeDot(Color3.fromRGB(255,210,0),34)
local RedDot = MakeDot(Color3.fromRGB(255,40,40),68)

--========================================
-- FLOATING BUTTON
--========================================

local FloatButton = Instance.new("TextButton")
FloatButton.Size = UDim2.fromOffset(115,45)
FloatButton.Position = UDim2.new(0,16,0.5,0)
FloatButton.BackgroundColor3 = Dark
FloatButton.Text = "KIRILL HUB"
FloatButton.TextColor3 = Color3.new(1,1,1)
FloatButton.Font = Enum.Font.GothamBold
FloatButton.TextSize = 13
FloatButton.Visible = false
FloatButton.Parent = Gui

Corner(FloatButton)
Stroke(FloatButton)

FloatButton.MouseButton1Click:Connect(function()
	Main.Visible = true
	FloatButton.Visible = false
end)

--========================================
-- WINDOW CONTROLS
--========================================

local Small = false

GreenDot.MouseButton1Click:Connect(function()
	Small = not Small
	UserScale = Small and 0.78 or 1
	RefreshPortraitScale()
end)

YellowDot.MouseButton1Click:Connect(function()
	Main.Visible = false
	FloatButton.Visible = true
end)

local Confirm = Instance.new("Frame")
Confirm.Size = UDim2.fromOffset(250,150)
Confirm.Position = UDim2.new(0.5,-125,0.5,-75)
Confirm.BackgroundColor3 = Dark
Confirm.Visible = false
Confirm.Parent = Gui

Corner(Confirm)
Stroke(Confirm,Red)

Label(Confirm,"CLOSE KIRILL HUB?",12,30)
Label(Confirm,"Are you sure you want to close?",45,30,12)

local Yes = Instance.new("TextButton")
Yes.Size = UDim2.fromOffset(96,35)
Yes.Position = UDim2.fromOffset(18,95)
Yes.BackgroundColor3 = Color3.fromRGB(180,25,35)
Yes.Text = "YES"
Yes.TextColor3 = Color3.new(1,1,1)
Yes.Font = Enum.Font.GothamBold
Yes.TextSize = 13
Yes.Parent = Confirm
Corner(Yes)

local No = Instance.new("TextButton")
No.Size = UDim2.fromOffset(96,35)
No.Position = UDim2.fromOffset(136,95)
No.BackgroundColor3 = Panel
No.Text = "NO"
No.TextColor3 = Color3.new(1,1,1)
No.Font = Enum.Font.GothamBold
No.TextSize = 13
No.Parent = Confirm
Corner(No)

RedDot.MouseButton1Click:Connect(function()
	Confirm.Visible = true
end)

No.MouseButton1Click:Connect(function()
	Confirm.Visible = false
end)

Yes.MouseButton1Click:Connect(function()
	Gui:Destroy()
end)

--========================================
-- WALKSPEED BUTTON + SLIDER
--========================================

local SpeedSliderHolder = Instance.new("Frame")
SpeedSliderHolder.Size = UDim2.new(1,0,0,58)
SpeedSliderHolder.Position = UDim2.fromOffset(0,155)
SpeedSliderHolder.BackgroundTransparency = 1
SpeedSliderHolder.Visible = false
SpeedSliderHolder.Parent = Main

local SpeedLabel = Label(SpeedSliderHolder,"WALKSPEED: 16",0,25)

local Bar = Instance.new("Frame")
Bar.Size = UDim2.new(0.84,0,0,10)
Bar.Position = UDim2.new(0.08,0,0,34)
Bar.BackgroundColor3 = Panel
Bar.Parent = SpeedSliderHolder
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

local function ApplySpeed()
	local character = Player.Character
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")

	if humanoid then
		humanoid.WalkSpeed = SpeedEnabled and Speed or 16
	end
end

local function SetSpeed(x)
	local percent = math.clamp(
		(x-Bar.AbsolutePosition.X)/Bar.AbsoluteSize.X,
		0,1
	)

	Speed = math.clamp(math.floor(percent*200+0.5),1,200)

	Fill.Size = UDim2.new(percent,0,1,0)
	Knob.Position = UDim2.new(percent,-9,0.5,-9)

	SpeedLabel.Text = "WALKSPEED: "..Speed
	if SpeedEnabled then
		ApplySpeed()
	end
end

local SpeedButton
SpeedButton = Button(Main,"SPEED: OFF",110,function()
	SpeedEnabled = not SpeedEnabled
	SpeedButton.Text = SpeedEnabled and "SPEED: ON" or "SPEED: OFF"
	SpeedSliderHolder.Visible = SpeedEnabled
	ApplySpeed()
end)

Bar.InputBegan:Connect(function(input)
	if not SpeedEnabled then return end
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

--========================================
-- FLY + FLY SPEED SLIDER
--========================================

local FlySliderHolder = Instance.new("Frame")
FlySliderHolder.Size = UDim2.new(1,0,0,58)
FlySliderHolder.Position = UDim2.fromOffset(0,270)
FlySliderHolder.BackgroundTransparency = 1
FlySliderHolder.Visible = false
FlySliderHolder.Parent = Main

local FlySpeedLabel = Label(FlySliderHolder,"FLY SPEED: 50",0,25)

local FlyBar = Instance.new("Frame")
FlyBar.Size = UDim2.new(0.84,0,0,10)
FlyBar.Position = UDim2.new(0.08,0,0,34)
FlyBar.BackgroundColor3 = Panel
FlyBar.Parent = FlySliderHolder
Corner(FlyBar)

local FlyFill = Instance.new("Frame")
FlyFill.Size = UDim2.new(50/200,0,1,0)
FlyFill.BackgroundColor3 = Purple
FlyFill.Parent = FlyBar
Corner(FlyFill)

local FlyKnob = Instance.new("Frame")
FlyKnob.Size = UDim2.fromOffset(18,18)
FlyKnob.Position = UDim2.new(50/200,-9,0.5,-9)
FlyKnob.BackgroundColor3 = Color3.new(1,1,1)
FlyKnob.Parent = FlyBar
Corner(FlyKnob)

local FlyDragging = false

local function StopFly()
	if FlyBV then
		FlyBV:Destroy()
		FlyBV = nil
	end
	if FlyBG then
		FlyBG:Destroy()
		FlyBG = nil
	end
	local char = Player.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if hum then
		hum.PlatformStand = false
	end
end

local function StartFly()
	StopFly()
	local char = Player.Character
	local root = char and char:FindFirstChild("HumanoidRootPart")
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if not root or not hum then return end

	hum.PlatformStand = true

	FlyBV = Instance.new("BodyVelocity")
	FlyBV.Name = "KirillFlyVelocity"
	FlyBV.MaxForce = Vector3.new(1e5,1e5,1e5)
	FlyBV.Velocity = Vector3.zero
	FlyBV.Parent = root

	FlyBG = Instance.new("BodyGyro")
	FlyBG.Name = "KirillFlyGyro"
	FlyBG.MaxTorque = Vector3.new(1e5,1e5,1e5)
	FlyBG.P = 3000
	FlyBG.CFrame = root.CFrame
	FlyBG.Parent = root
end

local function SetFlySpeed(x)
	local percent = math.clamp(
		(x - FlyBar.AbsolutePosition.X)/FlyBar.AbsoluteSize.X,
		0,1
	)
	FlySpeed = math.clamp(math.floor(percent*200 + 0.5),1,200)
	FlyFill.Size = UDim2.new(percent,0,1,0)
	FlyKnob.Position = UDim2.new(percent,-9,0.5,-9)
	FlySpeedLabel.Text = "FLY SPEED: "..FlySpeed
end

local FlyButton
FlyButton = Button(Main,"FLY: OFF",225,function()
	FlyEnabled = not FlyEnabled
	FlyButton.Text = FlyEnabled and "FLY: ON" or "FLY: OFF"
	FlySliderHolder.Visible = FlyEnabled
	if FlyEnabled then
		StartFly()
	else
		StopFly()
	end
end)

FlyBar.InputBegan:Connect(function(input)
	if not FlyEnabled then return end
	if input.UserInputType == Enum.UserInputType.MouseButton1
		or input.UserInputType == Enum.UserInputType.Touch then
		FlyDragging = true
		SetFlySpeed(input.Position.X)
	end
end)

UIS.InputChanged:Connect(function(input)
	if FlyDragging and (
		input.UserInputType == Enum.UserInputType.MouseMovement
		or input.UserInputType == Enum.UserInputType.Touch
		) then
		SetFlySpeed(input.Position.X)
	end
end)

UIS.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1
		or input.UserInputType == Enum.UserInputType.Touch then
		FlyDragging = false
	end
end)

--========================================
-- NOCLIP
--========================================

local function RestoreNoclip()
	for part, canCollide in pairs(SavedCanCollide) do
		if part and part.Parent then
			part.CanCollide = canCollide
		end
	end
	table.clear(SavedCanCollide)
end

local function ApplyNoclip()
	local character = Player.Character
	if not character then return end

	for _, desc in ipairs(character:GetDescendants()) do
		if desc:IsA("BasePart") then
			if SavedCanCollide[desc] == nil then
				SavedCanCollide[desc] = desc.CanCollide
			end
			desc.CanCollide = false
		end
	end
end

local NoclipButton
NoclipButton = Button(Main,"NOCLIP: OFF",340,function()
	NoclipEnabled = not NoclipEnabled
	NoclipButton.Text = NoclipEnabled and "NOCLIP: ON" or "NOCLIP: OFF"
	if NoclipEnabled then
		ApplyNoclip()
	else
		RestoreNoclip()
	end
end)

Player.CharacterAdded:Connect(function()
	table.clear(SavedCanCollide)
	StopFly()
	task.wait(0.5)
	if SpeedEnabled then
		ApplySpeed()
	end
	if NoclipEnabled then
		ApplyNoclip()
	end
	if FlyEnabled then
		StartFly()
	end
end)

--========================================
-- NICKNAMES
--========================================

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
	billboard.AlwaysOnTop = false
	billboard.MaxDistance = 500

	local text = Instance.new("TextLabel")
	text.Size = UDim2.fromScale(1,1)
	text.BackgroundTransparency = 1
	text.Text = p.DisplayName.." (@"..p.Name..")"
	text.TextColor3 = Color3.new(1,1,1)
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

NameButton = Button(Main,"SHOW NICKNAMES: OFF",390,function()
	Names = not Names
	NameButton.Text = Names and "SHOW NICKNAMES: ON" or "SHOW NICKNAMES: OFF"
	UpdateNames()
end)

--========================================
-- RED ESP
--========================================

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

ESPButton = Button(Main,"RED ESP: OFF",440,function()
	ESPEnabled = not ESPEnabled
	ESPButton.Text = ESPEnabled and "RED ESP: ON" or "RED ESP: OFF"
	UpdateESP()
end)

--========================================
-- PLAYER TRACKER
--========================================

local function RemoveTracker(p)
	if TrackerObjects[p] then
		TrackerObjects[p]:Destroy()
		TrackerObjects[p] = nil
	end
end

local function AddTracker(p)
	if p == Player then return end

	local char = p.Character
	local head = char and char:FindFirstChild("Head")

	if not head then return end

	RemoveTracker(p)

	local billboard = Instance.new("BillboardGui")
	billboard.Name = "KirillDistanceTracker"
	billboard.Adornee = head
	billboard.Size = UDim2.fromOffset(170,35)
	billboard.StudsOffset = Vector3.new(0,1.5,0)
	billboard.AlwaysOnTop = false
	billboard.MaxDistance = 1000

	local text = Instance.new("TextLabel")
	text.Name = "Distance"
	text.Size = UDim2.fromScale(1,1)
	text.BackgroundTransparency = 1
	text.Text = "0 studs"
	text.TextColor3 = Color3.fromRGB(255,80,80)
	text.TextStrokeTransparency = 0
	text.Font = Enum.Font.GothamBold
	text.TextSize = 15
	text.Parent = billboard

	billboard.Parent = head
	TrackerObjects[p] = billboard
end

local function UpdateTracker()
	local myChar = Player.Character
	local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")

	for _,p in ipairs(Players:GetPlayers()) do
		if p ~= Player then
			local char = p.Character
			local root = char and char:FindFirstChild("HumanoidRootPart")

			if TrackerEnabled and myRoot and root then
				if not TrackerObjects[p] then
					AddTracker(p)
				end

				local billboard = TrackerObjects[p]
				local text = billboard and billboard:FindFirstChild("Distance")

				if text then
					local distance = (myRoot.Position-root.Position).Magnitude
					text.Text = math.floor(distance).." studs"
				end
			else
				RemoveTracker(p)
			end
		end
	end
end

local TrackerButton

TrackerButton = Button(Main,"PLAYER TRACKER: OFF",490,function()
	TrackerEnabled = not TrackerEnabled

	TrackerButton.Text = TrackerEnabled
		and "PLAYER TRACKER: ON"
		or "PLAYER TRACKER: OFF"

	if not TrackerEnabled then
		for p in pairs(TrackerObjects) do
			RemoveTracker(p)
		end
	else
		UpdateTracker()
	end
end)

--========================================
-- HITBOX VIEWER (HEAD, TORSO, ARMS, LEGS)
--========================================

local function DisconnectHitboxWatchers(p)
	local conns = HitboxConnections[p]
	if conns then
		for _,conn in ipairs(conns) do
			conn:Disconnect()
		end
		HitboxConnections[p] = nil
	end
end

local function RemoveHitbox(p)
	DisconnectHitboxWatchers(p)

	local boxes = HitboxObjects[p]
	if boxes then
		for _,box in ipairs(boxes) do
			if box and box.Parent then
				box:Destroy()
			end
		end
		HitboxObjects[p] = nil
	end
end

local function AttachBoxToPart(boxes,part)
	if not part:IsA("BasePart") then return end
	if not BodyPartNames[part.Name] then return end
	if part:FindFirstAncestorOfClass("Accessory") then return end

	local box = Instance.new("SelectionBox")
	box.Name = "KirillHitboxViewer"
	box.Adornee = part
	box.Color3 = Red
	box.LineThickness = 0.03
	box.SurfaceTransparency = 0.85
	box.SurfaceColor3 = Red
	box.Parent = Gui

	table.insert(boxes,box)
end

local function AddHitbox(p)
	if p == Player then return end

	local char = p.Character
	if not char then return end

	RemoveHitbox(p)

	local boxes = {}
	for _,desc in ipairs(char:GetDescendants()) do
		AttachBoxToPart(boxes,desc)
	end
	HitboxObjects[p] = boxes

	local addedConn = char.DescendantAdded:Connect(function(desc)
		if not HitboxViewerEnabled then return end
		if desc:IsA("BasePart") then
			AttachBoxToPart(boxes,desc)
		end
	end)

	HitboxConnections[p] = {addedConn}
end

local function UpdateHitboxes()
	for _,p in ipairs(Players:GetPlayers()) do
		if HitboxViewerEnabled then
			AddHitbox(p)
		else
			RemoveHitbox(p)
		end
	end
end

local HitboxButton

HitboxButton = Button(Main,"HITBOX VIEWER: OFF",540,function()
	HitboxViewerEnabled = not HitboxViewerEnabled

	HitboxButton.Text = HitboxViewerEnabled
		and "HITBOX VIEWER: ON"
		or "HITBOX VIEWER: OFF"

	UpdateHitboxes()
end)

--========================================
-- PLAYER UPDATES
--========================================

local function SetupPlayer(p)
	if p == Player then return end

	p.CharacterAdded:Connect(function()
		task.wait(1)

		if ESPEnabled then AddESP(p) end
		if Names then AddName(p) end
		if TrackerEnabled then AddTracker(p) end
		if HitboxViewerEnabled then AddHitbox(p) end
	end)

	if p.Character then
		if ESPEnabled then AddESP(p) end
		if Names then AddName(p) end
		if TrackerEnabled then AddTracker(p) end
		if HitboxViewerEnabled then AddHitbox(p) end
	end
end

for _,p in ipairs(Players:GetPlayers()) do
	SetupPlayer(p)
end

Players.PlayerAdded:Connect(SetupPlayer)

Players.PlayerRemoving:Connect(function(p)
	RemoveESP(p)
	RemoveName(p)
	RemoveTracker(p)
	RemoveHitbox(p)
end)

--========================================
-- KEY CHECK
--========================================

Button(KeyFrame,"UNLOCK HUB",184,function()
	if KeyBox.Text == KEY then
		KeyFrame.Visible = false
		Main.Visible = true
		SpeedSliderHolder.Visible = SpeedEnabled
		FlySliderHolder.Visible = FlyEnabled

		UpdateESP()
		UpdateNames()
		UpdateTracker()
		UpdateHitboxes()
		if SpeedEnabled then
			ApplySpeed()
		end
		if NoclipEnabled then
			ApplyNoclip()
		end
		if FlyEnabled then
			StartFly()
		end
	else
		Status.Text = "INCORRECT KEY!"
		Status.TextColor3 = Color3.fromRGB(255,70,90)
	end
end,0.84,42)

--========================================
-- UPDATE LOOP
--========================================

RunService.Stepped:Connect(function()
	if NoclipEnabled then
		ApplyNoclip()
	end
end)

RunService.Heartbeat:Connect(function()
	if TrackerEnabled then
		UpdateTracker()
	end

	if FlyEnabled and FlyBV and FlyBG then
		local char = Player.Character
		local root = char and char:FindFirstChild("HumanoidRootPart")
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		local cam = workspace.CurrentCamera

		if root and hum and cam then
			local moveDir = hum.MoveDirection
			local vel = Vector3.zero

			if moveDir.Magnitude > 0 then
				if UIS.KeyboardEnabled then
					local lookDir = cam.CFrame.LookVector
					local forwardKey = (UIS:IsKeyDown(Enum.KeyCode.W) and 1 or 0) - (UIS:IsKeyDown(Enum.KeyCode.S) and 1 or 0)
					local rightKey = (UIS:IsKeyDown(Enum.KeyCode.D) and 1 or 0) - (UIS:IsKeyDown(Enum.KeyCode.A) and 1 or 0)
					local flyVec = (lookDir * forwardKey + cam.CFrame.RightVector * rightKey)
					if flyVec.Magnitude > 0 then
						vel = flyVec.Unit * FlySpeed
					else
						vel = moveDir.Unit * FlySpeed
					end
				else
					vel = moveDir.Unit * FlySpeed
				end
			end

			FlyBV.Velocity = vel
			FlyBG.CFrame = CFrame.lookAt(root.Position, root.Position + cam.CFrame.LookVector)
		end
	end
end)

--========================================
-- FPS COUNTER
--========================================

local FPSLabel = Label(Main,"FPS: 0",655,25)

local FPSFrames = 0
local LastFPSUpdate = os.clock()

RunService.RenderStepped:Connect(function()
	FPSFrames = FPSFrames + 1

	local CurrentTime = os.clock()

	if CurrentTime - LastFPSUpdate >= 1 then
		FPSLabel.Text = "FPS: "..FPSFrames
		FPSFrames = 0
		LastFPSUpdate = CurrentTime
	end
end)

--========================================
-- FOOTER
--========================================

Label(Main,"KIRILL HUB • V5.6",690,25)
print(" KIRILL HUB V5.6 LOADED")
