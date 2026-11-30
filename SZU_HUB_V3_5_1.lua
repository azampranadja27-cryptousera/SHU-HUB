--[[
SZU HUB V3.5.1 — BUG FIX
LocalScript for YOUR OWN Roblox experience.
Install in: StarterPlayer > StarterPlayerScripts

Features:
- Draggable rounded floating bubble (touch + mouse)
- Compact blue SZU interface
- Camera-relative fly; use movement joystick/WASD to steer
- Infinite jump
- Walk speed control
- Spin toggle
- Local-only Headless-style visual
- Local-only Korblox-style leg visibility toggle (visual approximation only)

This is a client-side prototype. Do not use as an executor script in other people's games.
]]

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("SZU_HUB_V35")
if old then old:Destroy() end

local BLUE = Color3.fromRGB(65, 175, 255)
local DEEP = Color3.fromRGB(12, 20, 38)
local PANEL = Color3.fromRGB(19, 31, 55)
local WHITE = Color3.fromRGB(235, 245, 255)

local gui = Instance.new("ScreenGui")
gui.Name = "SZU_HUB_V35"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Parent = playerGui

local function corner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius)
    c.Parent = obj
end

local function stroke(obj, color, thickness, transparency)
    local s = Instance.new("UIStroke")
    s.Color = color
    s.Thickness = thickness or 1
    s.Transparency = transparency or 0
    s.Parent = obj
end

local function gradient(obj)
    local g = Instance.new("UIGradient")
    g.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(100, 205, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 100, 220))
    })
    g.Rotation = 35
    g.Parent = obj
end

-- Floating bubble
local bubble = Instance.new("TextButton")
bubble.Name = "FloatingBubble"
bubble.Size = UDim2.fromOffset(54, 54)
bubble.Position = UDim2.new(0, 22, 0.55, 0)
bubble.BackgroundColor3 = BLUE
bubble.Text = "S"
bubble.TextColor3 = Color3.new(1, 1, 1)
bubble.TextSize = 28
bubble.Font = Enum.Font.GothamBlack
bubble.AutoButtonColor = false
bubble.Parent = gui
corner(bubble, 16)
stroke(bubble, Color3.fromRGB(180, 230, 255), 2, 0.08)
gradient(bubble)

-- Drag bubble using touch or mouse; tap toggles the panel.
local dragging = false
local dragInput
local dragStart
local startAbs
local moved = false

local function clampBubblePosition(x, y)
    local camera = workspace.CurrentCamera
    local viewport = camera and camera.ViewportSize or Vector2.new(800, 600)
    local maxX = math.max(0, viewport.X - bubble.AbsoluteSize.X)
    local maxY = math.max(0, viewport.Y - bubble.AbsoluteSize.Y)
    return Vector2.new(math.clamp(x, 0, maxX), math.clamp(y, 0, maxY))
end

bubble.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        moved = false
        dragInput = input
        dragStart = input.Position
        startAbs = bubble.AbsolutePosition
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if not dragging then return end

    local isMouseMove = dragInput
        and dragInput.UserInputType == Enum.UserInputType.MouseButton1
        and input.UserInputType == Enum.UserInputType.MouseMovement

    local isTouchMove = dragInput
        and dragInput.UserInputType == Enum.UserInputType.Touch
        and input == dragInput

    if isMouseMove or isTouchMove then
        local delta = input.Position - dragStart
        if math.abs(delta.X) + math.abs(delta.Y) > 6 then
            moved = true
        end

        local pos = clampBubblePosition(startAbs.X + delta.X, startAbs.Y + delta.Y)
        bubble.Position = UDim2.fromOffset(pos.X, pos.Y)
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if not dragging then return end
    local matchingMouse = dragInput
        and dragInput.UserInputType == Enum.UserInputType.MouseButton1
        and input.UserInputType == Enum.UserInputType.MouseButton1
    local matchingTouch = dragInput
        and dragInput.UserInputType == Enum.UserInputType.Touch
        and input == dragInput

    if matchingMouse or matchingTouch then
        dragging = false
        if not moved then
            -- Tap opens/closes the panel; a drag only moves the bubble.
            bubble:SetAttribute("Tapped", true)
        end
        dragInput = nil
    end
end)

-- Main panel
local panel = Instance.new("Frame")
panel.Name = "MainPanel"
panel.Size = UDim2.fromOffset(270, 360)
panel.Position = UDim2.new(0, 88, 0.5, -180)
panel.BackgroundColor3 = DEEP
panel.Visible = false
panel.Parent = gui
corner(panel, 15)
stroke(panel, BLUE, 1.5, 0.15)

local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 48)
header.BackgroundColor3 = PANEL
header.Parent = panel
corner(header, 15)

local title = Instance.new("TextLabel")
title.BackgroundTransparency = 1
title.Position = UDim2.fromOffset(14, 0)
title.Size = UDim2.new(1, -60, 1, 0)
title.Text = "SZU HUB  |  V3.5"
title.TextColor3 = WHITE
title.TextSize = 16
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(34, 30)
close.Position = UDim2.new(1, -42, 0, 9)
close.BackgroundColor3 = Color3.fromRGB(35, 65, 100)
close.Text = "×"
close.TextColor3 = WHITE
close.TextSize = 22
close.Font = Enum.Font.GothamBold
close.Parent = header
corner(close, 9)

local content = Instance.new("ScrollingFrame")
content.Position = UDim2.fromOffset(10, 58)
content.Size = UDim2.new(1, -20, 1, -68)
content.BackgroundTransparency = 1
content.BorderSizePixel = 0
content.ScrollBarThickness = 3
content.ScrollBarImageColor3 = BLUE
content.CanvasSize = UDim2.new(0, 0, 0, 0)
content.Parent = panel

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 8)
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Parent = content

layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    content.CanvasSize = UDim2.fromOffset(0, layout.AbsoluteContentSize.Y + 8)
end)

local function makeButton(label, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -4, 0, 40)
    button.BackgroundColor3 = PANEL
    button.Text = label
    button.TextColor3 = WHITE
    button.TextSize = 13
    button.Font = Enum.Font.GothamSemibold
    button.AutoButtonColor = true
    button.Parent = content
    corner(button, 10)
    stroke(button, Color3.fromRGB(55, 110, 165), 1, 0.35)
    button.Activated:Connect(callback)
    return button
end

local function makeLabel(text)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -4, 0, 25)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = BLUE
    label.TextSize = 12
    label.Font = Enum.Font.GothamBold
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = content
    return label
end

local character, humanoid, root
local function bindCharacter(char)
    character = char
    humanoid = char:WaitForChild("Humanoid", 10)
    root = char:WaitForChild("HumanoidRootPart", 10)
end
if player.Character then task.spawn(bindCharacter, player.Character) end
player.CharacterAdded:Connect(bindCharacter)

local states = {
    infiniteJump = false,
    fly = false,
    spin = false,
    headless = false,
    korblox = false
}
local walkSpeed = 16
local flyVelocity, flyGyro
local spinConnection
local originalPartTransparency = {}
local originalHeadDecalTransparency = {}

local function setButtonText(button, name, enabled)
    button.Text = name .. (enabled and "  [ON]" or "  [OFF]")
end

makeLabel("MOVEMENT")
local flyButton
flyButton = makeButton("Fly  [OFF]", function()
    states.fly = not states.fly
    setButtonText(flyButton, "Fly", states.fly)
    if not states.fly then
        if flyVelocity then flyVelocity:Destroy(); flyVelocity = nil end
        if flyGyro then flyGyro:Destroy(); flyGyro = nil end
        if humanoid then humanoid.PlatformStand = false end
    end
end)

local jumpButton
jumpButton = makeButton("Infinite Jump  [OFF]", function()
    states.infiniteJump = not states.infiniteJump
    setButtonText(jumpButton, "Infinite Jump", states.infiniteJump)
end)

local speedButton
speedButton = makeButton("WalkSpeed: 16  (+)", function()
    walkSpeed = walkSpeed + 4
    if walkSpeed > 48 then walkSpeed = 16 end
    if humanoid then humanoid.WalkSpeed = walkSpeed end
    speedButton.Text = "WalkSpeed: " .. walkSpeed .. "  (+)"
end)

local spinButton
spinButton = makeButton("Spin  [OFF]", function()
    states.spin = not states.spin
    setButtonText(spinButton, "Spin", states.spin)
end)

makeLabel("VISUALS — LOCAL ONLY")
local headButton
headButton = makeButton("Headless Visual  [OFF]", function()
    states.headless = not states.headless
    setButtonText(headButton, "Headless Visual", states.headless)
    if not character then return end
    local head = character:FindFirstChild("Head")
    if head then
        head.LocalTransparencyModifier = states.headless and 1 or 0
        for _, obj in ipairs(head:GetDescendants()) do
            if obj:IsA("Decal") then
                if originalHeadDecalTransparency[obj] == nil then
                    originalHeadDecalTransparency[obj] = obj.Transparency
                end
                obj.Transparency = states.headless and 1 or originalHeadDecalTransparency[obj]
            end
        end
    end
end)

local legButton
legButton = makeButton("Korblox-style Leg  [OFF]", function()
    states.korblox = not states.korblox
    setButtonText(legButton, "Korblox-style Leg", states.korblox)
    if not character then return end
    -- Approximation only: hides the right lower leg and foot locally.
    for _, name in ipairs({"RightLowerLeg", "RightFoot"}) do
        local part = character:FindFirstChild(name)
        if part and part:IsA("BasePart") then
            part.LocalTransparencyModifier = states.korblox and 1 or 0
        end
    end
end)

makeLabel("INFO")
local info = Instance.new("TextLabel")
info.Size = UDim2.new(1, -4, 0, 42)
info.BackgroundTransparency = 1
info.Text = "Fly: use joystick/WASD to steer; camera sets direction. Space = rise, Ctrl = descend on PC."
info.TextWrapped = true
info.TextColor3 = Color3.fromRGB(175, 195, 220)
info.TextSize = 10
info.Font = Enum.Font.Gotham
info.Parent = content

-- Bubble open/close
local function togglePanel()
    panel.Visible = not panel.Visible
end
bubble:GetAttributeChangedSignal("Tapped"):Connect(function()
    if bubble:GetAttribute("Tapped") then
        bubble:SetAttribute("Tapped", false)
        togglePanel()
    end
end)
close.Activated:Connect(function() panel.Visible = false end)

-- Infinite jump
UserInputService.JumpRequest:Connect(function()
    if states.infiniteJump and humanoid then
        humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end)

-- Fly: camera-facing direction combined with standard movement input.
RunService.RenderStepped:Connect(function()
    if not character or not humanoid or not root then return end

    if humanoid.WalkSpeed ~= walkSpeed and not states.fly then
        humanoid.WalkSpeed = walkSpeed
    end

    if states.fly then
        local camera = workspace.CurrentCamera
        if camera then
            if not flyVelocity or not flyVelocity.Parent then
                flyVelocity = Instance.new("BodyVelocity")
                flyVelocity.MaxForce = Vector3.new(1e6, 1e6, 1e6)
                flyVelocity.P = 1e4
                flyVelocity.Parent = root
                flyGyro = Instance.new("BodyGyro")
                flyGyro.MaxTorque = Vector3.new(1e6, 1e6, 1e6)
                flyGyro.P = 1e4
                flyGyro.Parent = root
            end

            local move = humanoid.MoveDirection
            local camLook = camera.CFrame.LookVector
            local camRight = camera.CFrame.RightVector
            local horizontalForward = Vector3.new(camLook.X, 0, camLook.Z)
            local horizontalRight = Vector3.new(camRight.X, 0, camRight.Z)

            if horizontalForward.Magnitude > 0.001 then
                horizontalForward = horizontalForward.Unit
            else
                horizontalForward = Vector3.new(0, 0, -1)
            end
            if horizontalRight.Magnitude > 0.001 then
                horizontalRight = horizontalRight.Unit
            else
                horizontalRight = Vector3.new(1, 0, 0)
            end

            -- Humanoid.MoveDirection already contains the joystick/WASD world direction.
            -- Project it onto camera-relative forward/right so steering tracks camera yaw.
            local inputX = math.clamp(move:Dot(horizontalRight), -1, 1)
            local inputZ = math.clamp(move:Dot(horizontalForward), -1, 1)
            local direction = horizontalRight * inputX + horizontalForward * inputZ

            -- Looking up/down while pushing forward/back adds climb/dive.
            local vertical = inputZ * camLook.Y
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
                vertical = vertical + 1
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
                vertical = vertical - 1
            end
            -- The Roblox mobile jump button sets Humanoid.Jump.
            if humanoid.Jump then
                vertical = vertical + 1
            end
            vertical = math.clamp(vertical, -1, 1)

            local velocity = direction * 55 + Vector3.new(0, vertical * 45, 0)
            flyVelocity.Velocity = velocity
            flyGyro.CFrame = CFrame.lookAt(root.Position, root.Position + camLook)
            humanoid.PlatformStand = false
        end
    end

    if states.spin then
        root.AssemblyAngularVelocity = Vector3.new(0, 12, 0)
    end
end)

player.CharacterRemoving:Connect(function()
    if flyVelocity then flyVelocity:Destroy(); flyVelocity = nil end
    if flyGyro then flyGyro:Destroy(); flyGyro = nil end
end)

player.CharacterAdded:Connect(function()
    task.wait(1)
    walkSpeed = 16
    for key in pairs(states) do states[key] = false end
    if flyVelocity then flyVelocity:Destroy(); flyVelocity = nil end
    if flyGyro then flyGyro:Destroy(); flyGyro = nil end
    if humanoid then humanoid.WalkSpeed = walkSpeed end
    setButtonText(flyButton, "Fly", false)
    setButtonText(jumpButton, "Infinite Jump", false)
    setButtonText(spinButton, "Spin", false)
    setButtonText(headButton, "Headless Visual", false)
    setButtonText(legButton, "Korblox-style Leg", false)
    speedButton.Text = "WalkSpeed: 16  (+)"
end)

print("SZU HUB V3.5.1 loaded for your own Roblox experience.")
