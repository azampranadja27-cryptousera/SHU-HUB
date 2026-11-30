--[[
SZU HUB V3.4 - Compact Graffiti Edition
For your OWN Roblox experience in Roblox Studio.
Install as a LocalScript in StarterPlayer > StarterPlayerScripts.
Client-side testing controls only; important game rules must be validated on the server.
]]

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local startedAt = os.clock()

local oldGui = playerGui:FindFirstChild("SZU_HUB_V3_4")
if oldGui then oldGui:Destroy() end

local C = {
    bg = Color3.fromRGB(177, 222, 255),
    panel = Color3.fromRGB(226, 243, 255),
    card = Color3.fromRGB(203, 232, 255),
    card2 = Color3.fromRGB(158, 210, 250),
    accent = Color3.fromRGB(35, 128, 225),
    accent2 = Color3.fromRGB(20, 170, 160),
    text = Color3.fromRGB(15, 43, 75),
    muted = Color3.fromRGB(67, 105, 139),
    danger = Color3.fromRGB(224, 91, 112),
    stroke = Color3.fromRGB(102, 172, 222),
    active = Color3.fromRGB(90, 190, 235),
}

local function make(className, props, parent)
    local obj = Instance.new(className)
    for k, v in pairs(props) do obj[k] = v end
    obj.Parent = parent
    return obj
end

local gui = make("ScreenGui", {
    Name = "SZU_HUB_V3_4",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, playerGui)

local main = make("Frame", {
    Name = "Main",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(570, 390),
    BackgroundColor3 = C.bg,
    BorderSizePixel = 0,
    ClipsDescendants = true,
}, gui)
make("UICorner", {CornerRadius = UDim.new(0, 15)}, main)
make("UIStroke", {Color = C.stroke, Thickness = 1.2}, main)

local scale = make("UIScale", {Scale = 1}, main)
local function updateScale()
    local camera = workspace.CurrentCamera
    if camera then
        local vp = camera.ViewportSize
        scale.Scale = math.clamp(math.min(vp.X / 620, vp.Y / 440), 0.62, 1)
    end
end
updateScale()
if workspace.CurrentCamera then
    workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(updateScale)
end

local header = make("Frame", {
    Name = "Header",
    Size = UDim2.new(1, 0, 0, 58),
    BackgroundColor3 = C.panel,
    BorderSizePixel = 0,
}, main)
make("UICorner", {CornerRadius = UDim.new(0, 15)}, header)
make("Frame", {
    Position = UDim2.new(0, 0, 1, -12),
    Size = UDim2.new(1, 0, 0, 12),
    BackgroundColor3 = C.panel,
    BorderSizePixel = 0,
}, header)

make("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.fromOffset(16, 6),
    Size = UDim2.new(1, -130, 0, 26),
    Font = Enum.Font.GothamBlack,
    Text = "SZU  /  HUB",
    TextColor3 = C.text,
    TextSize = 20,
    TextXAlignment = Enum.TextXAlignment.Left,
}, header)
make("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.fromOffset(17, 32),
    Size = UDim2.new(1, -130, 0, 15),
    Font = Enum.Font.GothamMedium,
    Text = "V3.4  •  COMPACT GRAFFITI",
    TextColor3 = C.muted,
    TextSize = 9,
    TextXAlignment = Enum.TextXAlignment.Left,
}, header)
make("TextLabel", {
    Name = "GraffitiS",
    BackgroundTransparency = 1,
    Position = UDim2.new(1, -174, 0, 0),
    Size = UDim2.fromOffset(62, 56),
    Font = Enum.Font.Bangers,
    Text = "S",
    TextColor3 = C.accent,
    TextStrokeColor3 = Color3.fromRGB(255, 255, 255),
    TextStrokeTransparency = 0,
    TextSize = 48,
    Rotation = -12,
}, header)
make("TextLabel", {
    Name = "KeyboardMark",
    BackgroundTransparency = 1,
    Position = UDim2.new(1, -124, 0, 17),
    Size = UDim2.fromOffset(34, 25),
    Font = Enum.Font.GothamBlack,
    Text = "⌨",
    TextColor3 = C.text,
    TextSize = 23,
}, header)

local minimize = make("TextButton", {
    Name = "Minimize",
    Position = UDim2.new(1, -82, 0, 13),
    Size = UDim2.fromOffset(30, 30),
    BackgroundColor3 = C.card2,
    BorderSizePixel = 0,
    Text = "—",
    TextColor3 = C.text,
    Font = Enum.Font.GothamBold,
    TextSize = 18,
}, header)
make("UICorner", {CornerRadius = UDim.new(0, 8)}, minimize)

local close = make("TextButton", {
    Name = "Close",
    Position = UDim2.new(1, -43, 0, 13),
    Size = UDim2.fromOffset(30, 30),
    BackgroundColor3 = C.danger,
    BorderSizePixel = 0,
    Text = "×",
    TextColor3 = C.text,
    Font = Enum.Font.GothamBold,
    TextSize = 18,
}, header)
make("UICorner", {CornerRadius = UDim.new(0, 8)}, close)

local body = make("Frame", {
    Name = "Body",
    Position = UDim2.fromOffset(10, 68),
    Size = UDim2.new(1, -20, 1, -78),
    BackgroundTransparency = 1,
}, main)

local sidebar = make("Frame", {
    Size = UDim2.new(0, 128, 1, 0),
    BackgroundColor3 = C.panel,
    BorderSizePixel = 0,
}, body)
make("UICorner", {CornerRadius = UDim.new(0, 11)}, sidebar)

local content = make("Frame", {
    Position = UDim2.fromOffset(138, 0),
    Size = UDim2.new(1, -138, 1, 0),
    BackgroundColor3 = C.panel,
    BorderSizePixel = 0,
    ClipsDescendants = true,
}, body)
make("UICorner", {CornerRadius = UDim.new(0, 11)}, content)

local status = make("TextLabel", {
    AnchorPoint = Vector2.new(0, 1),
    Position = UDim2.new(0, 12, 1, -5),
    Size = UDim2.new(1, -24, 0, 17),
    BackgroundTransparency = 1,
    Font = Enum.Font.Gotham,
    Text = "●  Ready",
    TextColor3 = C.muted,
    TextSize = 10,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextTruncate = Enum.TextTruncate.AtEnd,
}, content)

local function setStatus(msg)
    status.Text = "●  " .. tostring(msg)
end

local pages = {}
local function newPage(name)
    local p = make("Frame", {
        Name = name,
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Visible = false,
    }, content)
    pages[name] = p
    return p
end

local home = newPage("Home")
local movement = newPage("Movement")
local commandsPage = newPage("Commands")
local visuals = newPage("Visuals")
local playerTools = newPage("Player")

local function heading(parent, title, subtitle)
    make("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(15, 11),
        Size = UDim2.new(1, -30, 0, 25),
        Font = Enum.Font.GothamBold,
        Text = title,
        TextColor3 = C.text,
        TextSize = 18,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, parent)
    make("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(16, 37),
        Size = UDim2.new(1, -32, 0, 22),
        Font = Enum.Font.Gotham,
        Text = subtitle,
        TextColor3 = C.muted,
        TextSize = 10,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, parent)
end

local function button(parent, label, callback)
    local b = make("TextButton", {
        BackgroundColor3 = C.card,
        BorderSizePixel = 0,
        Text = label,
        TextColor3 = C.text,
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        TextWrapped = true,
        AutoButtonColor = true,
    }, parent)
    make("UICorner", {CornerRadius = UDim.new(0, 9)}, b)
    make("UIStroke", {Color = C.stroke, Thickness = 1.3}, b)
    make("UIGradient", {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, C.panel),
            ColorSequenceKeypoint.new(1, C.card),
        }),
        Rotation = 90,
    }, b)
    b.Activated:Connect(callback)
    return b
end

local nav = {
    {"⌂   HOME", home},
    {"⇧   MOVE", movement},
    {"⌕   COMMANDS", commandsPage},
    {"◈   VISUALS", visuals},
    {"♙   PLAYER", playerTools},
}
for i, item in ipairs(nav) do
    local b = button(sidebar, item[1], function()
        for _, p in pairs(pages) do p.Visible = false end
        item[2].Visible = true
        setStatus("Page: " .. item[1])
    end)
    b.Position = UDim2.fromOffset(8, 12 + (i - 1) * 43)
    b.Size = UDim2.new(1, -16, 0, 35)
end
home.Visible = true

-- Player / session dashboard
heading(home, "Overview", "Your session at a glance.")
local profile = make("Frame", {
    Position = UDim2.fromOffset(14, 72),
    Size = UDim2.new(1, -28, 0, 82),
    BackgroundColor3 = C.card,
    BorderSizePixel = 0,
}, home)
make("UICorner", {CornerRadius = UDim.new(0, 11)}, profile)
make("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.fromOffset(12, 10),
    Size = UDim2.new(1, -24, 0, 24),
    Font = Enum.Font.GothamBold,
    Text = player.DisplayName .. "  @" .. player.Name,
    TextColor3 = C.text,
    TextSize = 14,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextTruncate = Enum.TextTruncate.AtEnd,
}, profile)
local userInfo = make("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.fromOffset(12, 39),
    Size = UDim2.new(1, -24, 0, 28),
    Font = Enum.Font.Gotham,
    Text = "User ID: " .. tostring(player.UserId),
    TextColor3 = C.muted,
    TextSize = 10,
    TextXAlignment = Enum.TextXAlignment.Left,
}, profile)

local stats = make("Frame", {
    Position = UDim2.fromOffset(14, 164),
    Size = UDim2.new(1, -28, 0, 74),
    BackgroundTransparency = 1,
}, home)
local sessionCard = make("Frame", {
    Size = UDim2.new(0.5, -5, 1, 0),
    BackgroundColor3 = C.card2,
    BorderSizePixel = 0,
}, stats)
make("UICorner", {CornerRadius = UDim.new(0, 10)}, sessionCard)
local sessionValue = make("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.fromOffset(10, 8),
    Size = UDim2.new(1, -20, 0, 29),
    Font = Enum.Font.GothamBlack,
    Text = "00:00:00",
    TextColor3 = C.accent2,
    TextSize = 19,
    TextXAlignment = Enum.TextXAlignment.Left,
}, sessionCard)
make("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.fromOffset(10, 40),
    Size = UDim2.new(1, -20, 0, 18),
    Font = Enum.Font.Gotham,
    Text = "PLAY TIME",
    TextColor3 = C.muted,
    TextSize = 9,
    TextXAlignment = Enum.TextXAlignment.Left,
}, sessionCard)

local statusCard = make("Frame", {
    Position = UDim2.new(0.5, 5, 0, 0),
    Size = UDim2.new(0.5, -5, 1, 0),
    BackgroundColor3 = C.card2,
    BorderSizePixel = 0,
}, stats)
make("UICorner", {CornerRadius = UDim.new(0, 10)}, statusCard)
local statusValue = make("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.fromOffset(10, 8),
    Size = UDim2.new(1, -20, 0, 29),
    Font = Enum.Font.GothamBlack,
    Text = "ONLINE",
    TextColor3 = C.accent,
    TextSize = 17,
    TextXAlignment = Enum.TextXAlignment.Left,
}, statusCard)
make("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.fromOffset(10, 40),
    Size = UDim2.new(1, -20, 0, 18),
    Font = Enum.Font.Gotham,
    Text = "SESSION STATUS",
    TextColor3 = C.muted,
    TextSize = 9,
    TextXAlignment = Enum.TextXAlignment.Left,
}, statusCard)

local homeNote = make("TextLabel", {
    Position = UDim2.fromOffset(14, 250),
    Size = UDim2.new(1, -28, 0, 48),
    BackgroundTransparency = 1,
    Font = Enum.Font.Gotham,
    Text = "SZU HUB  •  Personal testing dashboard\nMovement tools are local to your own experience.",
    TextColor3 = C.muted,
    TextSize = 10,
    TextWrapped = true,
    TextXAlignment = Enum.TextXAlignment.Left,
}, home)

local function formatTime(seconds)
    seconds = math.floor(seconds)
    local h = math.floor(seconds / 3600)
    local m = math.floor((seconds % 3600) / 60)
    local s = seconds % 60
    return string.format("%02d:%02d:%02d", h, m, s)
end

-- Character controls
local walkSpeed = 16
local jumpEnabled = false
local flyEnabled = false
local spinEnabled = false
local flyUp, flyDown = false, false
local flyPad -- forward declaration: toggleFly uses this before the touch pad is built
local flyButton, spinButton -- forward declarations for state updates
local setTileState
local flyAttachment, flyVelocity, spinAttachment, spinAngular
local flyConnection, spinConnection

local function characterParts()
    local char = player.Character
    if not char then return nil, nil, nil end
    return char, char:FindFirstChildOfClass("Humanoid"), char:FindFirstChild("HumanoidRootPart")
end

local function applySpeed(value)
    local _, hum = characterParts()
    if not hum then setStatus("Character not ready"); return end
    walkSpeed = math.clamp(value, 16, 100)
    hum.WalkSpeed = walkSpeed
    setStatus("WalkSpeed = " .. walkSpeed)
end

local function setJump(on)
    local _, hum = characterParts()
    if not hum then setStatus("Character not ready"); return end
    jumpEnabled = on
    hum.UseJumpPower = true
    hum.JumpPower = on and 80 or 50
    setStatus(on and "Jump Boost ON" or "Jump Boost OFF")
end

local function stopFly()
    flyEnabled = false
    if flyConnection then flyConnection:Disconnect(); flyConnection = nil end
    if flyVelocity then flyVelocity:Destroy(); flyVelocity = nil end
    if flyAttachment then flyAttachment:Destroy(); flyAttachment = nil end
    flyUp, flyDown = false, false
end

local function startFly()
    local _, hum, root = characterParts()
    if not hum or not root then setStatus("Character not ready"); return end
    stopFly()
    flyEnabled = true

    flyAttachment = Instance.new("Attachment")
    flyAttachment.Name = "SZU_FlyAttachment"
    flyAttachment.Parent = root

    flyVelocity = Instance.new("LinearVelocity")
    flyVelocity.Name = "SZU_FlyVelocity"
    flyVelocity.Attachment0 = flyAttachment
    flyVelocity.RelativeTo = Enum.ActuatorRelativeTo.World
    flyVelocity.VelocityConstraintMode = Enum.VelocityConstraintMode.Vector
    flyVelocity.MaxForce = 100000
    flyVelocity.VectorVelocity = Vector3.zero
    flyVelocity.Parent = root

    flyConnection = RunService.Heartbeat:Connect(function()
        if not flyEnabled or not root.Parent or not flyVelocity then return end
        local camera = workspace.CurrentCamera
        local move = Vector3.zero

        -- Convert the mobile/keyboard movement vector into camera-relative direction.
        if camera then
            local input = hum.MoveDirection
            local look = camera.CFrame.LookVector
            local right = camera.CFrame.RightVector
            local forwardInput = input:Dot(Vector3.new(look.X, 0, look.Z).Magnitude > 0 and Vector3.new(look.X, 0, look.Z).Unit or Vector3.new(0, 0, -1))
            local sideInput = input:Dot(Vector3.new(right.X, 0, right.Z).Magnitude > 0 and Vector3.new(right.X, 0, right.Z).Unit or Vector3.new(1, 0, 0))
            move = (right * sideInput) + (look * forwardInput)
        else
            move = hum.MoveDirection
        end

        local vertical = (flyUp and 1 or 0) - (flyDown and 1 or 0)
        flyVelocity.VectorVelocity = (move * 48) + Vector3.new(0, vertical * 38, 0)
    end)
    setStatus("Fly ON — arah mengikuti kamera")
end

local function toggleFly()
    if flyEnabled then
        stopFly()
        setStatus("Fly OFF")
    else
        startFly()
    end
    if flyPad then flyPad.Visible = flyEnabled end
    if flyButton then setTileState(flyButton, "FLY", flyEnabled) end
end

local function stopSpin()
    spinEnabled = false
    if spinConnection then spinConnection:Disconnect(); spinConnection = nil end
    if spinAngular then spinAngular:Destroy(); spinAngular = nil end
    if spinAttachment then spinAttachment:Destroy(); spinAttachment = nil end
end

local function toggleSpin()
    if spinEnabled then
        stopSpin()
        setStatus("Spin OFF")
        if spinButton and setTileState then setTileState(spinButton, "SPIN", false) end
        return
    end
    local _, _, root = characterParts()
    if not root then setStatus("Character not ready"); return end

    spinEnabled = true
    spinAttachment = Instance.new("Attachment")
    spinAttachment.Name = "SZU_SpinAttachment"
    spinAttachment.Parent = root

    spinAngular = Instance.new("AngularVelocity")
    spinAngular.Name = "SZU_SpinAngularVelocity"
    spinAngular.Attachment0 = spinAttachment
    spinAngular.RelativeTo = Enum.ActuatorRelativeTo.World
    spinAngular.AngularVelocity = Vector3.new(0, 8, 0)
    spinAngular.MaxTorque = 1000000
    spinAngular.Parent = root

    -- AngularVelocity constraint keeps the spin active while walking.
    setStatus("Spin ON")
    if spinButton and setTileState then setTileState(spinButton, "SPIN", true) end
end

heading(movement, "Movement Lab", "Tap a tile to switch the feature on or off.")
local movementSearch = make("TextBox", {
    Name = "MovementSearch",
    Position = UDim2.fromOffset(14, 68),
    Size = UDim2.new(1, -28, 0, 30),
    BackgroundColor3 = C.card,
    BorderSizePixel = 0,
    PlaceholderText = "Search movement",
    PlaceholderColor3 = C.muted,
    Text = "",
    TextColor3 = C.text,
    Font = Enum.Font.Gotham,
    TextSize = 10,
    ClearTextOnFocus = false,
}, movement)
make("UICorner", {CornerRadius = UDim.new(0, 8)}, movementSearch)

local moveGrid = make("Frame", {
    Position = UDim2.fromOffset(14, 108),
    Size = UDim2.new(1, -28, 1, -126),
    BackgroundTransparency = 1,
}, movement)
make("UIGridLayout", {
    CellPadding = UDim2.fromOffset(5, 5),
    CellSize = UDim2.new(0.5, -4, 0, 36),
    SortOrder = Enum.SortOrder.LayoutOrder,
}, moveGrid)

local function moveButton(label, icon, order, callback, isToggle)
    local b = button(moveGrid, icon .. "   " .. label, callback)
    b.LayoutOrder = order
    b.TextSize = 10
    b.BackgroundColor3 = C.card
    b:SetAttribute("BaseLabel", label)
    b:SetAttribute("Icon", icon)
    b:SetAttribute("IsToggle", isToggle or false)
    return b
end

setTileState = function(b, label, enabled)
    if not b then return end
    local icon = b:GetAttribute("Icon") or "•"
    b.Text = icon .. "  " .. label .. (enabled and "  ✓" or "")
    b.BackgroundColor3 = enabled and C.active or C.card
    local stroke = b:FindFirstChildOfClass("UIStroke")
    if stroke then stroke.Color = enabled and C.accent or C.stroke end
end

local speedUpButton = moveButton("SPEED +", "⚡", 1, function()
    applySpeed(walkSpeed + 8)
end)
local speedDownButton = moveButton("SPEED −", "↘", 2, function()
    applySpeed(walkSpeed - 8)
end)
local resetSpeedButton = moveButton("RESET SPEED", "↺", 3, function()
    applySpeed(16)
end)

local jumpButton
jumpButton = moveButton("JUMP BOOST", "⬆", 4, function()
    setJump(not jumpEnabled)
    setTileState(jumpButton, "JUMP BOOST", jumpEnabled)
end, true)

local infiniteJumpEnabled = false
local infiniteJumpConnection = UserInputService.JumpRequest:Connect(function()
    if not infiniteJumpEnabled then return end
    local _, hum = characterParts()
    if hum and hum.Health > 0 then
        hum:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end)

local infiniteJumpButton
infiniteJumpButton = moveButton("INFINITE JUMP", "∞", 5, function()
    infiniteJumpEnabled = not infiniteJumpEnabled
    setTileState(infiniteJumpButton, "INFINITE JUMP", infiniteJumpEnabled)
    setStatus(infiniteJumpEnabled and "Infinite Jump ON" or "Infinite Jump OFF")
end, true)

flyButton = moveButton("FLY", "✈", 6, function()
    toggleFly()
    setTileState(flyButton, "FLY", flyEnabled)
end, true)

spinButton = moveButton("SPIN", "⟳", 7, function()
    toggleSpin()
    setTileState(spinButton, "SPIN", spinEnabled)
end, true)

-- Search filters by feature name only; no descriptions are shown.
local movementTiles = {
    {button = speedUpButton, name = "SPEED +"},
    {button = speedDownButton, name = "SPEED -"},
    {button = resetSpeedButton, name = "RESET SPEED"},
    {button = jumpButton, name = "JUMP BOOST"},
    {button = infiniteJumpButton, name = "INFINITE JUMP"},
    {button = flyButton, name = "FLY"},
    {button = spinButton, name = "SPIN"},
}
local function filterMovement()
    local query = string.lower(movementSearch.Text)
    for _, item in ipairs(movementTiles) do
        item.button.Visible = query == "" or string.find(string.lower(item.name), query, 1, true) ~= nil
    end
end
movementSearch:GetPropertyChangedSignal("Text"):Connect(filterMovement)

-- On-screen vertical flight controls for touch devices.
flyPad = make("Frame", {
    Name = "FlyTouchControls",
    AnchorPoint = Vector2.new(1, 1),
    Position = UDim2.new(1, -18, 1, -22),
    Size = UDim2.fromOffset(112, 88),
    BackgroundColor3 = C.panel,
    BackgroundTransparency = 0.02,
    BorderSizePixel = 0,
    Visible = false,
    ZIndex = 30,
}, gui)
make("UICorner", {CornerRadius = UDim.new(0, 12)}, flyPad)
make("UIStroke", {Color = C.stroke, Thickness = 1}, flyPad)

local up = button(flyPad, "▲ UP", function() end)
up.Position = UDim2.fromOffset(58, 7)
up.Size = UDim2.fromOffset(48, 34)
up.ZIndex = 31
local down = button(flyPad, "▼ DOWN", function() end)
down.Position = UDim2.fromOffset(6, 7)
down.Size = UDim2.fromOffset(48, 34)
down.ZIndex = 31
make("TextLabel", {
    Position = UDim2.fromOffset(5, 48),
    Size = UDim2.new(1, -10, 0, 24),
    BackgroundTransparency = 1,
    Text = "CAMERA DIRECTION",
    TextColor3 = C.muted,
    Font = Enum.Font.Gotham,
    TextSize = 8,
    ZIndex = 31,
}, flyPad)

local function bindHold(b, setter)
    b.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
            setter(true)
        end
    end)
    b.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
            setter(false)
        end
    end)
end
bindHold(up, function(v) flyUp = v end)
bindHold(down, function(v) flyDown = v end)

-- Commands page
heading(commandsPage, "Commands", "Search and run a quick action.")
local search = make("TextBox", {
    Position = UDim2.fromOffset(14, 70),
    Size = UDim2.new(1, -28, 0, 34),
    BackgroundColor3 = C.card,
    BorderSizePixel = 0,
    PlaceholderText = "Search command...",
    PlaceholderColor3 = C.muted,
    Text = "",
    TextColor3 = C.text,
    Font = Enum.Font.Gotham,
    TextSize = 11,
    ClearTextOnFocus = false,
}, commandsPage)
make("UICorner", {CornerRadius = UDim.new(0, 8)}, search)

local results = make("ScrollingFrame", {
    Position = UDim2.fromOffset(14, 112),
    Size = UDim2.new(1, -28, 1, -145),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    CanvasSize = UDim2.fromOffset(0, 0),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
}, commandsPage)
local resultLayout = make("UIListLayout", {
    Padding = UDim.new(0, 6),
    SortOrder = Enum.SortOrder.LayoutOrder,
}, results)

local commandList = {
    {name = "speed 32", desc = "Set WalkSpeed to 32", run = function() applySpeed(32) end},
    {name = "speed reset", desc = "Reset WalkSpeed", run = function() applySpeed(16) end},
    {name = "jump toggle", desc = "Toggle jump boost", run = function() setJump(not jumpEnabled); setTileState(jumpButton, "JUMP BOOST", jumpEnabled) end},
    {name = "infinite jump", desc = "Toggle infinite jump", run = function()
        infiniteJumpEnabled = not infiniteJumpEnabled
        setTileState(infiniteJumpButton, "INFINITE JUMP", infiniteJumpEnabled)
        setStatus(infiniteJumpEnabled and "Infinite Jump ON" or "Infinite Jump OFF")
    end},
    {name = "fly toggle", desc = "Toggle camera-direction flight", run = toggleFly},
    {name = "fly off", desc = "Stop flight", run = stopFly},
    {name = "spin toggle", desc = "Toggle continuous spin", run = toggleSpin},
    {name = "spin off", desc = "Stop spin", run = stopSpin},
}
local function refreshCommands()
    for _, child in ipairs(results:GetChildren()) do
        if child:IsA("TextButton") then child:Destroy() end
    end
    local q = string.lower(search.Text)
    local order = 0
    for _, item in ipairs(commandList) do
        if q == "" or string.find(string.lower(item.name), q, 1, true)
            or string.find(string.lower(item.desc), q, 1, true) then
            order += 1
            local b = button(results, item.name .. "   •   " .. item.desc, function()
                item.run()
                flyPad.Visible = flyEnabled
                setTileState(flyButton, "FLY", flyEnabled)
                setTileState(spinButton, "SPIN", spinEnabled)
                setTileState(jumpButton, "JUMP BOOST", jumpEnabled)
                setTileState(infiniteJumpButton, "INFINITE JUMP", infiniteJumpEnabled)
            end)
            b.Size = UDim2.new(1, -4, 0, 38)
            b.LayoutOrder = order
        end
    end
end
search:GetPropertyChangedSignal("Text"):Connect(refreshCommands)
refreshCommands()

-- Visual label only; it does not grant permissions.
heading(visuals, "Visuals", "Small cosmetic options.")
local ownerEnabled = false
local ownerButton = button(visuals, "OWNER 👑  : OFF", function()
    local char = player.Character
    local head = char and char:FindFirstChild("Head")
    if not head then setStatus("Character head not ready"); return end
    local old = head:FindFirstChild("SZUOwnerTag")
    if old then
        old:Destroy()
        ownerEnabled = false
    else
        local tag = Instance.new("BillboardGui")
        tag.Name = "SZUOwnerTag"
        tag.Size = UDim2.fromOffset(130, 30)
        tag.StudsOffset = Vector3.new(0, 2.7, 0)
        tag.AlwaysOnTop = true
        tag.Parent = head
        local label = Instance.new("TextLabel")
        label.Size = UDim2.fromScale(1, 1)
        label.BackgroundTransparency = 1
        label.Text = "OWNER 👑"
        label.TextColor3 = C.accent2
        label.TextStrokeTransparency = 0.25
        label.Font = Enum.Font.GothamBlack
        label.TextSize = 16
        label.Parent = tag
        ownerEnabled = true
    end
    ownerButton.Text = ownerEnabled and "OWNER 👑  : ON" or "OWNER 👑  : OFF"
    setStatus(ownerEnabled and "Owner tag ON (visual only)" or "Owner tag OFF")
end)
ownerButton.Position = UDim2.fromOffset(14, 76)
ownerButton.Size = UDim2.new(1, -28, 0, 42)

make("TextLabel", {
    Position = UDim2.fromOffset(14, 128),
    Size = UDim2.new(1, -28, 0, 46),
    BackgroundTransparency = 1,
    Text = "OWNER 👑 hanya label visual pada karakter sendiri. Tidak memberi akses admin.",
    TextColor3 = C.muted,
    Font = Enum.Font.Gotham,
    TextSize = 10,
    TextWrapped = true,
    TextXAlignment = Enum.TextXAlignment.Left,
}, visuals)

-- Player tools: self-heal is a local test helper. Server-authoritative
-- God Mode / HeadSit / Orbit must be implemented by the experience owner
-- with server validation and consent; these UI entries are intentionally informational.
heading(playerTools, "Player Tools", "Experience-owner features.")
local function playerToolRow(label, note, y)
    local row = make("Frame", {
        Position = UDim2.fromOffset(14, y),
        Size = UDim2.new(1, -28, 0, 42),
        BackgroundColor3 = C.card,
        BorderSizePixel = 0,
    }, playerTools)
    make("UICorner", {CornerRadius = UDim.new(0, 8)}, row)
    make("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(10, 4),
        Size = UDim2.new(1, -20, 0, 17),
        Font = Enum.Font.GothamBold,
        Text = label,
        TextColor3 = C.text,
        TextSize = 10,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, row)
    make("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(10, 21),
        Size = UDim2.new(1, -20, 0, 15),
        Font = Enum.Font.Gotham,
        Text = note,
        TextColor3 = C.muted,
        TextSize = 8,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }, row)
end

local healButton = button(playerTools, "HEAL SELF", function()
    local _, hum = characterParts()
    if not hum or hum.Health <= 0 then
        setStatus("Character not ready")
        return
    end
    -- Local visual test only; a server-owned healing system is required for live gameplay.
    hum.Health = hum.MaxHealth
    setStatus("Heal self requested (local test)")
end)
healButton.Position = UDim2.fromOffset(14, 70)
healButton.Size = UDim2.new(1, -28, 0, 34)

playerToolRow("GOD MODE", "Requires server-side damage validation in your own experience.", 112)
playerToolRow("HEADSIT PLAYER", "Requires an opt-in server interaction in your own experience.", 160)
playerToolRow("ORBIT PLAYER", "Requires an opt-in server interaction in your own experience.", 208)

-- Drag by header (ignore taps on the two header buttons).
local dragging = false
local dragStart, startPos
header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        local x = input.Position.X
        if x < header.AbsolutePosition.X + header.AbsoluteSize.X - 90 then
            dragging = true
            dragStart = input.Position
            startPos = main.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end
end)
local dragConn = UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

-- Minimize to a compact square button, then tap it to restore.
local minimized = false
minimize.Activated:Connect(function()
    minimized = not minimized
    if minimized then
        body.Visible = false
        close.Visible = false
        header.Size = UDim2.fromOffset(54, 54)
        main.Size = UDim2.fromOffset(54, 54)
        header.BackgroundColor3 = C.accent
        minimize.Position = UDim2.fromOffset(5, 5)
        minimize.Size = UDim2.fromOffset(44, 44)
        minimize.Text = "S"
        minimize.Font = Enum.Font.Bangers
        minimize.TextSize = 37
        minimize.TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
        minimize.TextStrokeTransparency = 0
        minimize.BackgroundColor3 = C.accent
    else
        body.Visible = true
        close.Visible = true
        header.Size = UDim2.new(1, 0, 0, 58)
        main.Size = UDim2.fromOffset(570, 390)
        header.BackgroundColor3 = C.panel
        minimize.Position = UDim2.new(1, -82, 0, 13)
        minimize.Size = UDim2.fromOffset(30, 30)
        minimize.Text = "—"
        minimize.Font = Enum.Font.GothamBold
        minimize.TextSize = 18
        minimize.BackgroundColor3 = C.card2
    end
end)

close.Activated:Connect(function()
    dragging = false
    if dragConn then dragConn:Disconnect(); dragConn = nil end
    stopFly()
    stopSpin()
    if infiniteJumpConnection then infiniteJumpConnection:Disconnect(); infiniteJumpConnection = nil end
    if sessionConnection then sessionConnection:Disconnect(); sessionConnection = nil end
    gui:Destroy()
end)

player.CharacterAdded:Connect(function()
    stopFly()
    stopSpin()
    jumpEnabled = false
    walkSpeed = 16
    task.wait(0.3)
    flyPad.Visible = false
    setTileState(flyButton, "FLY", false)
    setTileState(spinButton, "SPIN", false)
    setTileState(jumpButton, "JUMP BOOST", false)
    setStatus("Character respawned")
end)

local sessionConnection = RunService.Heartbeat:Connect(function()
    if gui.Parent then
        sessionValue.Text = formatTime(os.clock() - startedAt)
    else
        sessionConnection:Disconnect()
    end
end)

setStatus("SZU HUB V3.4 ready")
print("SZU HUB V3.4 loaded for your own Roblox experience.")
