--====================================================
-- 1336Cheat FINAL | ALL FEATURES | ROUND UI ONLY
--====================================================

-- SERVICES
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local Camera = workspace.CurrentCamera
local plr = Players.LocalPlayer

-- SETTINGS
local LED = Color3.fromRGB(0,120,255)
local MENU_KEY = Enum.KeyCode.F2
local FLY_KEY = Enum.KeyCode.F

-- STATES
local blurEnabled = false
local notificationsEnabled = true
local fovEnabled = false
local tracersEnabled = false
local espEnabled = false

-- ADMINS
local Admins = {[plr.Name]=true}

-- BLUR
local blur = Instance.new("BlurEffect", Lighting)
blur.Size = 0

-- GUI
local gui = Instance.new("ScreenGui", plr.PlayerGui)
gui.ResetOnSpawn = false

--====================================================
-- MAIN FRAME
--====================================================
local main = Instance.new("Frame", gui)
main.Size = UDim2.new(0,900,0,550)
main.Position = UDim2.new(0.5,-450,0.5,-275)
main.BackgroundColor3 = Color3.fromRGB(0,0,0)
main.Visible = false
main.Active = true
main.Draggable = true

Instance.new("UICorner", main).CornerRadius = UDim.new(0,20)
local mainStroke = Instance.new("UIStroke", main)
mainStroke.Color = LED
mainStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
mainStroke.LineJoinMode = Enum.LineJoinMode.Round
mainStroke.Thickness = 3

-- TITLE
local title = Instance.new("TextLabel", main)
title.Size = UDim2.new(1,0,0,60)
title.BackgroundTransparency = 1
title.Text = "1336Cheat"
title.Font = Enum.Font.GothamBlack
title.TextSize = 28
title.TextColor3 = LED

--====================================================
-- FPS WIDGET
--====================================================
local fps = Instance.new("Frame", gui)
fps.Size = UDim2.new(0,520,0,36)
fps.Position = UDim2.new(1,-530,0,10)
fps.BackgroundColor3 = Color3.fromRGB(0,0,0)
Instance.new("UICorner", fps).CornerRadius = UDim.new(0,12)

local fpsStroke = Instance.new("UIStroke", fps)
fpsStroke.Color = LED
fpsStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
fpsStroke.LineJoinMode = Enum.LineJoinMode.Round

local fpsLabel = Instance.new("TextLabel", fps)
fpsLabel.Size = UDim2.new(1,0,1,0)
fpsLabel.BackgroundTransparency = 1
fpsLabel.Font = Enum.Font.GothamBold
fpsLabel.TextSize = 14
fpsLabel.TextColor3 = LED

local frames,last = 0,tick()
RunService.RenderStepped:Connect(function()
	frames+=1
	if tick()-last>=1 then
		fpsLabel.Text="1336Cheat | FPS "..frames.." | Cracked By Emir777"
		frames=0
		last=tick()
	end
end)

local function toggleMenu()
	main.Visible = not main.Visible
	if blurEnabled then
		blur.Size = main.Visible and 20 or 0
	end
end

fps.InputBegan:Connect(function(i)
	if i.UserInputType==Enum.UserInputType.MouseButton1 then toggleMenu() end
end)

UIS.InputBegan:Connect(function(i,gp)
	if gp then return end
	if i.KeyCode==MENU_KEY then toggleMenu() end
end)

--====================================================
-- SIDEBAR + TABS
--====================================================
local sidebar = Instance.new("Frame", main)
sidebar.Size = UDim2.new(0,180,1,0)
sidebar.BackgroundColor3 = Color3.fromRGB(0,0,0)
Instance.new("UICorner", sidebar).CornerRadius = UDim.new(0,20)

local content = Instance.new("Frame", main)
content.Position = UDim2.new(0,180,0,60)
content.Size = UDim2.new(1,-180,1,-60)
content.BackgroundTransparency = 1

local function newTab()
	local f = Instance.new("Frame", content)
	f.Size = UDim2.new(1,0,1,0)
	f.BackgroundTransparency = 1
	f.Visible = false
	return f
end

local Tabs = {
	Main = newTab(),
	Movement = newTab(),
	ESP = newTab(),
	Teleport = newTab(),
	Settings = newTab(),
	Credits = newTab()
}
Tabs.Main.Visible = true

local function tabBtn(text,y,tab)
	local b = Instance.new("TextButton", sidebar)
	b.Size = UDim2.new(1,0,0,40)
	b.Position = UDim2.new(0,0,0,y)
	b.Text = text
	b.Font = Enum.Font.Gotham
	b.TextSize = 14
	b.TextColor3 = Color3.new(1,1,1)
	b.BackgroundColor3 = Color3.fromRGB(0,0,0)
	Instance.new("UICorner", b).CornerRadius = UDim.new(0,12)
	b.MouseButton1Click:Connect(function()
		for _,t in pairs(Tabs) do t.Visible=false end
		tab.Visible=true
	end)
end

tabBtn("Main",80,Tabs.Main)
tabBtn("Movement",130,Tabs.Movement)
tabBtn("ESP",180,Tabs.ESP)
tabBtn("Teleport",230,Tabs.Teleport)
tabBtn("Settings",280,Tabs.Settings)
tabBtn("Credits",330,Tabs.Credits)

--====================================================
-- BUTTON HELPER
--====================================================
local function btn(parent,y,text,cb)
	local b=Instance.new("TextButton",parent)
	b.Size=UDim2.new(0,260,0,36)
	b.Position=UDim2.new(0,20,0,y)
	b.Text=text
	b.Font=Enum.Font.Gotham
	b.TextSize=14
	b.TextColor3=Color3.new(1,1,1)
	b.BackgroundColor3=Color3.fromRGB(20,20,20)
	Instance.new("UICorner",b).CornerRadius=UDim.new(0,10)
	b.MouseButton1Click:Connect(cb)
	return y+42
end

--====================================================
-- HUMANOID
--====================================================
local hum
local function getHum()
	hum = plr.Character and plr.Character:FindFirstChild("Humanoid")
end
plr.CharacterAdded:Connect(getHum)
getHum()

--====================================================
-- MAIN TAB (Speed + Fly)
--====================================================
local y=20
local speedOn=false
y=btn(Tabs.Main,y,"Speed Hack",function()
	speedOn=not speedOn
	if hum then hum.WalkSpeed=speedOn and 50 or 16 end
end)

-- FLY
local flying=false
local flySpeed=80
local bv,bg

local function startFly()
	local hrp=plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
	if not hrp then return end
	bv=Instance.new("BodyVelocity",hrp)
	bv.MaxForce=Vector3.new(9e9,9e9,9e9)
	bg=Instance.new("BodyGyro",hrp)
	bg.MaxTorque=Vector3.new(9e9,9e9,9e9)
end

local function stopFly()
	if bv then bv:Destroy() end
	if bg then bg:Destroy() end
end

y=btn(Tabs.Main,y,"Fly (F)",function()
	flying=not flying
	if flying then startFly() else stopFly() end
end)

y=btn(Tabs.Main,y,"Fly Speed +",function() flySpeed+=20 end)
y=btn(Tabs.Main,y,"Fly Speed -",function() flySpeed=math.max(20,flySpeed-20) end)

UIS.InputBegan:Connect(function(i,gp)
	if gp then return end
	if i.KeyCode==FLY_KEY then
		flying=not flying
		if flying then startFly() else stopFly() end
	end
end)

RunService.RenderStepped:Connect(function()
	if flying and bv and bg then
		bv.Velocity=Camera.CFrame.LookVector*flySpeed
		bg.CFrame=Camera.CFrame
	end
end)

--====================================================
-- MOVEMENT TAB
--====================================================
local ym=20
ym=btn(Tabs.Movement,ym,"WalkSpeed Boost",function()
	if hum then hum.WalkSpeed=60 end
end)
ym=btn(Tabs.Movement,ym,"JumpPower Boost",function()
	if hum then hum.JumpPower=120 end
end)

--====================================================
-- ESP TAB (BASIC)
--====================================================
local ye=20
ye=btn(Tabs.ESP,ye,"ESP (Names)",function() espEnabled=not espEnabled end)
ye=btn(Tabs.ESP,ye,"Tracers",function() tracersEnabled=not tracersEnabled end)
ye=btn(Tabs.ESP,ye,"FOV Circle",function() fovEnabled=not fovEnabled end)

-- FOV VISUAL
local fovGui=Instance.new("ScreenGui",gui)
local fov=Instance.new("Frame",fovGui)
fov.Size=UDim2.new(0,300,0,300)
fov.AnchorPoint=Vector2.new(0.5,0.5)
fov.Position=UDim2.new(0.5,0,0.5,0)
fov.BackgroundTransparency=1
Instance.new("UICorner",fov).CornerRadius=UDim.new(1,0)
local fs2=Instance.new("UIStroke",fov)
fs2.Color=LED
fs2.Thickness=2
fs2.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
fs2.LineJoinMode=Enum.LineJoinMode.Round

RunService.RenderStepped:Connect(function()
	fov.Visible=fovEnabled
end)

--====================================================
-- TELEPORT + SPECTATE
--====================================================
local yt=20
local selectedPlayer=nil
local camBackup=nil

for _,p in pairs(Players:GetPlayers()) do
	if p~=plr then
		yt=btn(Tabs.Teleport,yt,p.Name,function()
			selectedPlayer=p
		end)
	end
end

yt=btn(Tabs.Teleport,yt,"Teleport To Player",function()
	if selectedPlayer and selectedPlayer.Character and selectedPlayer.Character:FindFirstChild("HumanoidRootPart") then
		plr.Character.HumanoidRootPart.CFrame=
			selectedPlayer.Character.HumanoidRootPart.CFrame*CFrame.new(0,0,3)
	end
end)

yt=btn(Tabs.Teleport,yt,"Spectate Player",function()
	if selectedPlayer and selectedPlayer.Character then
		camBackup=Camera.CameraSubject
		Camera.CameraSubject=selectedPlayer.Character:FindFirstChild("Humanoid")
	end
end)

yt=btn(Tabs.Teleport,yt,"Return Camera",function()
	if camBackup then
		Camera.CameraSubject=camBackup
	end
end)

--====================================================
-- SETTINGS TAB
--====================================================
local ys=20
ys=btn(Tabs.Settings,ys,"Toggle Blur",function()
	blurEnabled=not blurEnabled
	blur.Size=blurEnabled and 20 or 0
end)

ys=btn(Tabs.Settings,ys,"Toggle Notifications",function()
	notificationsEnabled=not notificationsEnabled
end)

--====================================================
-- CREDITS (RAINBOW)
--====================================================
local credit=Instance.new("TextLabel",Tabs.Credits)
credit.Size=UDim2.new(1,0,1,0)
credit.BackgroundTransparency=1
credit.Font=Enum.Font.GothamBlack
credit.TextSize=28
credit.Text="Cracked By Emir777"

RunService.RenderStepped:Connect(function()
	credit.TextColor3=Color3.fromHSV((tick()%5)/5,1,1)
end)

--====================================================
-- NOTIFICATIONS
--====================================================
local function notify(text,color)
	if not notificationsEnabled then return end
	local f=Instance.new("Frame",gui)
	f.Size=UDim2.new(0,320,0,60)
	f.Position=UDim2.new(1,340,0,80)
	f.BackgroundColor3=Color3.fromRGB(0,0,0)
	Instance.new("UICorner",f).CornerRadius=UDim.new(0,14)
	local s=Instance.new("UIStroke",f)
	s.Color=color
	s.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
	s.LineJoinMode=Enum.LineJoinMode.Round

	local l=Instance.new("TextLabel",f)
	l.Size=UDim2.new(1,-20,1,0)
	l.Position=UDim2.new(0,10,0,0)
	l.BackgroundTransparency=1
	l.Font=Enum.Font.GothamBold
	l.TextColor3=color
	l.TextWrapped=true
	l.Text=text

	TweenService:Create(f,TweenInfo.new(.3),{Position=UDim2.new(1,-340,0,80)}):Play()
	task.delay(4,function()
		TweenService:Create(f,TweenInfo.new(.3),{Position=UDim2.new(1,340,0,80)}):Play()
		task.delay(.3,function() f:Destroy() end)
	end)
end

Players.PlayerAdded:Connect(function(p)
	if Admins[p.Name] then
		notify("ADMIN JOINED: "..p.Name,Color3.fromRGB(255,80,80))
	else
		notify("Player joined: "..p.Name,LED)
	end
end)

local randomMsgs={
	"1336Cheat loaded",
	"Systems online",
	"ESP module ready",
	"Movement active",
	"Have fun"
}

task.spawn(function()
	while true do
		task.wait(math.random(20,40))
		notify(randomMsgs[math.random(#randomMsgs)],LED)
	end
end)

print("1336Cheat FULL FINAL LOADED")
