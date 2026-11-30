-- Szu | Mobile Controls (Modern)
-- Taruh LocalScript ini di StarterPlayerScripts
-- Nama: Szu

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local character, humanoid, root

local BADGE_ID = 0 -- GANTI DENGAN ID BADGE LO (contoh: 2125412345)
local SPEED_BOOST = 50
local FLY_SPEED = 60

local flying = false
local speedOn = false
local infJump = false
local bodyGyro, bodyVel

-- ==================== GUI ====================
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "Szu"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.new(0, 150, 0, 220)
main.Position = UDim2.new(1, -165, 1, -240)
main.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
main.BackgroundTransparency = 0.1
main.BorderSizePixel = 0
main.Parent = screenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 18)
corner.Parent = main

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(90, 90, 120)
stroke.Thickness = 1.5
stroke.Transparency = 0.35
stroke.Parent = main

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 36)
title.BackgroundTransparency = 1
title.Text = "SZU"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 20
title.Parent = main

local function createButton(text, order)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(1, -18, 0, 40)
	btn.Position = UDim2.new(0, 9, 0, 42 + (order * 46))
	btn.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
	btn.Text = text
	btn.TextColor3 = Color3.fromRGB(255, 255, 255)
	btn.Font = Enum.Font.GothamMedium
	btn.TextSize = 15
	btn.AutoButtonColor = false
	btn.Parent = main

	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, 12)
	c.Parent = btn

	return btn
end

local flyBtn = createButton("FLY", 0)
local speedBtn = createButton("SPEED", 1)
local jumpBtn = createButton("INF JUMP", 2)

local function setActive(btn, active)
	if active then
		btn.BackgroundColor3 = Color3.fromRGB(0, 175, 130)
	else
		btn.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
	end
end

-- ==================== FUNGSI ====================
local function setupCharacter(char)
	character = char
	humanoid = char:WaitForChild("Humanoid")
	root = char:WaitForChild("HumanoidRootPart")

	if speedOn then
		humanoid.WalkSpeed = SPEED_BOOST
	end
end

player.CharacterAdded:Connect(setupCharacter)
if player.Character then
	setupCharacter(player.Character)
end

-- Fly
local function startFly()
	if flying or not root then return end
	flying = true
	setActive(flyBtn, true)

	bodyGyro = Instance.new("BodyGyro")
	bodyGyro.P = 9e4
	bodyGyro.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
	bodyGyro.CFrame = root.CFrame
	bodyGyro.Parent = root

	bodyVel = Instance.new("BodyVelocity")
	bodyVel.Velocity = Vector3.zero
	bodyVel.MaxForce = Vector3.new(9e9, 9e9, 9e9)
	bodyVel.Parent = root

	humanoid.PlatformStand = true

	RunService:BindToRenderStep("SzuFly", Enum.RenderPriority.Character.Value, function()
		if not flying or not root or not humanoid then return end
		local cam = workspace.CurrentCamera
		local dir = Vector3.zero

		-- PC keyboard
		if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir += cam.CFrame.LookVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir -= cam.CFrame.LookVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir -= cam.CFrame.RightVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir += cam.CFrame.RightVector end

		-- Mobile / controller
		local move = humanoid.MoveDirection
		if move.Magnitude > 0.1 then
			dir = (cam.CFrame.LookVector * move.Z) + (cam.CFrame.RightVector * move.X)
			dir = Vector3.new(dir.X, 0, dir.Z)
		end

		if dir.Magnitude > 0 then
			dir = dir.Unit * FLY_SPEED
		end

		bodyVel.Velocity = dir
		bodyGyro.CFrame = CFrame.new(root.Position, root.Position + cam.CFrame.LookVector)
	end)
end

local function stopFly()
	flying = false
	setActive(flyBtn, false)
	pcall(function()
		RunService:UnbindFromRenderStep("SzuFly")
	end)
	if bodyGyro then bodyGyro:Destroy() bodyGyro = nil end
	if bodyVel then bodyVel:Destroy() bodyVel = nil end
	if humanoid then humanoid.PlatformStand = false end
end

flyBtn.MouseButton1Click:Connect(function()
	if flying then
		stopFly()
	else
		startFly()
	end
end)

-- Speed
speedBtn.MouseButton1Click:Connect(function()
	speedOn = not speedOn
	setActive(speedBtn, speedOn)
	if humanoid then
		humanoid.WalkSpeed = speedOn and SPEED_BOOST or 16
	end
end)

-- Infinite Jump
jumpBtn.MouseButton1Click:Connect(function()
	infJump = not infJump
	setActive(jumpBtn, infJump)
end)

UserInputService.JumpRequest:Connect(function()
	if infJump and humanoid and humanoid:GetState() ~= Enum.HumanoidStateType.Dead then
		humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
	end
end)

-- ==================== VISUAL 👑 BADGE OWNER ====================
local function addCrown(plr)
	if not plr.Character then return end
	local head = plr.Character:FindFirstChild("Head")
	if not head then return end
	if head:FindFirstChild("SzuCrown") then return end

	local billboard = Instance.new("BillboardGui")
	billboard.Name = "SzuCrown"
	billboard.Adornee = head
	billboard.Size = UDim2.new(0, 50, 0, 50)
	billboard.StudsOffset = Vector3.new(0, 2.8, 0)
	billboard.AlwaysOnTop = true
	billboard.Parent = head

	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(1, 0, 1, 0)
	label.BackgroundTransparency = 1
	label.Text = "👑"
	label.TextScaled = true
	label.Font = Enum.Font.GothamBold
	label.Parent = billboard
end

local function checkBadge(plr)
	if BADGE_ID == 0 then return end
	task.spawn(function()
		local success, hasBadge = pcall(function()
			return game:GetService("BadgeService"):UserHasBadgeAsync(plr.UserId, BADGE_ID)
		end)
		if success and hasBadge then
			addCrown(plr)
		end
	end)
end

-- Cek semua player yang sudah ada
for _, plr in ipairs(Players:GetPlayers()) do
	checkBadge(plr)
	plr.CharacterAdded:Connect(function()
		task.wait(1)
		checkBadge(plr)
	end)
end

Players.PlayerAdded:Connect(function(plr)
	plr.CharacterAdded:Connect(function()
		task.wait(1)
		checkBadge(plr)
	end)
end)

print("[Szu] Loaded | Mobile Ready")
