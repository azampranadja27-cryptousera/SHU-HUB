--!strict
-- ServerScriptService/SZU_HUB_V4_Server.lua
-- Developer: AZAM | SZU HUB V4 — CHRISTMAS EDITION

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- Ganti 12345678 dengan UserId Roblox developer/owner yang sah.
local AUTHORIZED_OWNER_IDS: { [number]: boolean } = {
	-- [12345678] = true,
}

local remotesFolder = ReplicatedStorage:FindFirstChild("SZUHubRemotes")
if not remotesFolder then
	remotesFolder = Instance.new("Folder")
	remotesFolder.Name = "SZUHubRemotes"
	remotesFolder.Parent = ReplicatedStorage
end

local function getOrCreateRemote(name: string): RemoteEvent
	local existing = remotesFolder:FindFirstChild(name)
	if existing and existing:IsA("RemoteEvent") then
		return existing
	end

	local remote = Instance.new("RemoteEvent")
	remote.Name = name
	remote.Parent = remotesFolder
	return remote
end

local movementRemote = getOrCreateRemote("MovementAction")
local dropKickRemote = getOrCreateRemote("DropKickEvent")
local visualTagRemote = getOrCreateRemote("VisualTagEvent")

-- Batas WalkSpeed dan cooldown Drop Kick
local MIN_WALKSPEED = 4
local MAX_WALKSPEED = 80
local DROP_KICK_COOLDOWN = 2.5
local lastKickByPlayer: { [number]: number } = {}

local function applyCustomNameTag(character: Model, tagText: string, badgeColor: Color3)
	local head = character:FindFirstChild("Head")
	if not head or not head:IsA("BasePart") then
		return
	end

	local existing = head:FindFirstChild("SZU_CustomTag")
	if existing then
		existing:Destroy()
	end

	local billboard = Instance.new("BillboardGui")
	billboard.Name = "SZU_CustomTag"
	billboard.Adornee = head
	billboard.Size = UDim2.fromOffset(180, 44)
	billboard.StudsOffset = Vector3.new(0, 2.4, 0)
	billboard.AlwaysOnTop = false
	billboard.Parent = head

	local label = Instance.new("TextLabel")
	label.Size = UDim2.fromScale(1, 1)
	label.BackgroundColor3 = Color3.fromRGB(20, 45, 32)
	label.BackgroundTransparency = 0.2
	label.TextColor3 = Color3.fromRGB(255, 250, 240)
	label.Font = Enum.Font.GothamBold
	label.TextScaled = true
	label.Text = tagText
	label.Parent = billboard

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 8)
	corner.Parent = label

	local stroke = Instance.new("UIStroke")
	stroke.Color = badgeColor
	stroke.Thickness = 1.5
	stroke.Parent = label
end

movementRemote.OnServerEvent:Connect(function(player: Player, actionType: unknown, value: unknown)
	if typeof(actionType) ~= "string" then
		return
	end

	local character = player.Character
	if not character then
		return
	end

	local humanoid = character:FindFirstChildOfClass("Humanoid")
	if not humanoid or humanoid.Health <= 0 then
		return
	end

	if actionType == "SetWalkSpeed" and typeof(value) == "number" then
		local clamped = math.clamp(value, MIN_WALKSPEED, MAX_WALKSPEED)
		humanoid.WalkSpeed = clamped
	elseif actionType == "DashImpulse" then
		local root = character:FindFirstChild("HumanoidRootPart")
		if root and root:IsA("BasePart") then
			local lookDir = root.CFrame.LookVector
			local flatDir = Vector3.new(lookDir.X, 0, lookDir.Z)
			if flatDir.Magnitude > 0.01 then
				root.AssemblyLinearVelocity = flatDir.Unit * 75 + Vector3.new(0, 12, 0)
			end
		end
	end
end)

dropKickRemote.OnServerEvent:Connect(function(player: Player)
	local now = os.clock()
	local lastTime = lastKickByPlayer[player.UserId] or -math.huge
	if now - lastTime < DROP_KICK_COOLDOWN then
		return
	end
	lastKickByPlayer[player.UserId] = now

	local character = player.Character
	if not character then
		return
	end

	local root = character:FindFirstChild("HumanoidRootPart")
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	if not root or not root:IsA("BasePart") or not humanoid or humanoid.Health <= 0 then
		return
	end

	-- Dorongan maju ke pelaku Drop Kick
	local forward = root.CFrame.LookVector
	root.AssemblyLinearVelocity = forward * 68 + Vector3.new(0, 24, 0)

	-- Efek knockback target dalam radius. Tambahkan aturan tim/proteksi
	-- sesuai mekanik experience milikmu sebelum dipakai di game publik.
	local kickOrigin = root.Position + forward * 3.5
	local overlapParams = OverlapParams.new()
	overlapParams.FilterType = Enum.RaycastFilterType.Exclude
	overlapParams.FilterDescendantsInstances = { character }

	local parts = workspace:GetPartBoundsInRadius(kickOrigin, 7.5, overlapParams)
	local hitCharacters: { [Model]: boolean } = {}

	for _, part in ipairs(parts) do
		local targetModel = part:FindFirstAncestorOfClass("Model")
		if targetModel and not hitCharacters[targetModel] then
			local targetHum = targetModel:FindFirstChildOfClass("Humanoid")
			local targetRoot = targetModel:FindFirstChild("HumanoidRootPart")

			if targetHum and targetHum.Health > 0 and targetRoot and targetRoot:IsA("BasePart") then
				hitCharacters[targetModel] = true

				local pushDir = targetRoot.Position - root.Position
				local horiz = Vector3.new(pushDir.X, 0, pushDir.Z)
				if horiz.Magnitude < 0.01 then
					horiz = forward
				end

				targetRoot.AssemblyLinearVelocity = horiz.Unit * 85 + Vector3.new(0, 38, 0)
			end
		end
	end
end)

visualTagRemote.OnServerEvent:Connect(function(player: Player, tagChoice: unknown)
	if typeof(tagChoice) ~= "string" then
		return
	end

	local character = player.Character
	if not character then
		return
	end

	if tagChoice == "OWNER" then
		if AUTHORIZED_OWNER_IDS[player.UserId] then
			applyCustomNameTag(character, "OWNER", Color3.fromRGB(255, 215, 0))
		end
	elseif tagChoice == "AZAM" then
		if AUTHORIZED_OWNER_IDS[player.UserId] then
			applyCustomNameTag(character, "AZAM ✓", Color3.fromRGB(220, 38, 38))
		end
	elseif tagChoice == "CLEAR" then
		local head = character:FindFirstChild("Head")
		local existing = head and head:FindFirstChild("SZU_CustomTag")
		if existing then
			existing:Destroy()
		end
	end
end)

Players.PlayerRemoving:Connect(function(player: Player)
	lastKickByPlayer[player.UserId] = nil
end)
