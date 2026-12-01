-- SZU HUB V5 - SERVER AUTHORITY
-- Place as a Script in ServerScriptService in YOUR Roblox experience.
-- Replace the example UserIds below with your own trusted account UserIds.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Debris = game:GetService("Debris")

local DEVELOPER_USER_IDS = {
    [123456789] = true, -- REPLACE with your UserId
}

local MODERATOR_USER_IDS = {
    [987654321] = true, -- REPLACE with moderator UserIds
}

local NORMAL_SPEED = 16
local MAX_SPEED = 28
local DASH_COOLDOWN = 3
local lastDash = {}

local folder = ReplicatedStorage:FindFirstChild("SZU_V5_Remotes")
if not folder then
    folder = Instance.new("Folder")
    folder.Name = "SZU_V5_Remotes"
    folder.Parent = ReplicatedStorage
end

local action = folder:FindFirstChild("Action")
if not action then
    action = Instance.new("RemoteEvent")
    action.Name = "Action"
    action.Parent = folder
end

local function hasAccess(player)
    return DEVELOPER_USER_IDS[player.UserId] == true
        or MODERATOR_USER_IDS[player.UserId] == true
end

local function getCharacter(player)
    local character = player.Character
    if not character then return nil end
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    local root = character:FindFirstChild("HumanoidRootPart")
    if not humanoid or not root or humanoid.Health <= 0 then return nil end
    return character, humanoid, root
end

action.OnServerEvent:Connect(function(player, command, value)
    if not hasAccess(player) then
        warn(("SZU V5 blocked unauthorized request from %s (%d)"):format(player.Name, player.UserId))
        return
    end

    if typeof(command) ~= "string" then return end
    local character, humanoid, root = getCharacter(player)
    if not character then return end

    if command == "WalkSpeed" then
        if typeof(value) ~= "number" then return end
        local speed = math.clamp(value, NORMAL_SPEED, MAX_SPEED)
        humanoid.WalkSpeed = speed

    elseif command == "Dash" then
        local now = os.clock()
        if lastDash[player] and now - lastDash[player] < DASH_COOLDOWN then return end
        lastDash[player] = now

        local direction = humanoid.MoveDirection
        if direction.Magnitude < 0.1 then
            direction = root.CFrame.LookVector
        end

        -- A short movement burst for testing in the developer's own experience.
        local impulse = direction.Unit * root.AssemblyMass * 55
        root:ApplyImpulse(impulse)

    elseif command == "Headstand" then
        -- Placeholder acknowledgment: the pose is client-side.
        -- For a production handstand, upload a custom R15/R6 animation and play it here
        -- through an AnimationTrack after validating the animation asset.
        action:FireClient(player, "HeadstandInfo",
            "Add your uploaded handstand animation asset to enable the full pose.")
    end
end)

Players.PlayerRemoving:Connect(function(player)
    lastDash[player] = nil
end)

Players.PlayerAdded:Connect(function(player)
    player.CharacterAdded:Connect(function(character)
        local humanoid = character:WaitForChild("Humanoid", 10)
        if humanoid then
            humanoid.WalkSpeed = NORMAL_SPEED
        end
    end)
end)
