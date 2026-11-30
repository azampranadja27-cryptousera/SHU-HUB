--[[
SZU HUB V3 - fresh rebuild
For use in your OWN Roblox experience in Roblox Studio.
Install as a LocalScript in StarterPlayer > StarterPlayerScripts.
This is a client-side UI prototype; server-authoritative game logic should be
implemented and validated by the experience owner on the server.
]]

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("SZU_HUB_V3")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "SZU_HUB_V3"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Parent = playerGui

local function make(class, props, parent)
    local obj = Instance.new(class)
    for k, v in pairs(props) do obj[k] = v end
    obj.Parent = parent
    return obj
end

local C = {
    bg = Color3.fromRGB(12, 12, 14),
    panel = Color3.fromRGB(22, 22, 25),
    panel2 = Color3.fromRGB(31, 31, 35),
    white = Color3.fromRGB(245, 245, 247),
    muted = Color3.fromRGB(160, 160, 168),
    line = Color3.fromRGB(65, 65, 72),
    accent = Color3.fromRGB(225, 225, 230),
}

local main = make("Frame", {
    Name = "Main", Size = UDim2.fromOffset(610, 390),
    Position = UDim2.new(0.5, -305, 0.5, -195),
    BackgroundColor3 = C.bg, BorderSizePixel = 0,
}, gui)
make("UICorner", {CornerRadius = UDim.new(0, 12)}, main)
make("UIStroke", {Color = C.line, Thickness = 1}, main)
make("UISizeConstraint", {MinSize = Vector2.new(330, 250), MaxSize = Vector2.new(900, 650)}, main)

local top = make("Frame", {
    Size = UDim2.new(1, 0, 0, 54), BackgroundColor3 = C.panel, BorderSizePixel = 0,
}, main)
make("UICorner", {CornerRadius = UDim.new(0, 12)}, top)
make("Frame", {Position = UDim2.new(0, 0, 1, -12), Size = UDim2.new(1, 0, 0, 12),
    BackgroundColor3 = C.panel, BorderSizePixel = 0}, top)

local title = make("TextLabel", {
    BackgroundTransparency = 1, Position = UDim2.fromOffset(18, 6),
    Size = UDim2.new(0, 220, 0, 25), Font = Enum.Font.GothamBlack,
    Text = "SZU HUB", TextColor3 = C.white, TextSize = 21, TextXAlignment = Enum.TextXAlignment.Left,
}, top)
local subtitle = make("TextLabel", {
    BackgroundTransparency = 1, Position = UDim2.fromOffset(19, 30),
    Size = UDim2.new(0, 260, 0, 16), Font = Enum.Font.Gotham,
    Text = "V3  •  BLACK / WHITE", TextColor3 = C.muted, TextSize = 10,
    TextXAlignment = Enum.TextXAlignment.Left,
}, top)

local minimize = make("TextButton", {
    Size = UDim2.fromOffset(32, 28), Position = UDim2.new(1, -76, 0, 13),
    BackgroundColor3 = C.panel2, Text = "—", TextColor3 = C.white,
    Font = Enum.Font.GothamBold, TextSize = 18, BorderSizePixel = 0,
}, top)
make("UICorner", {CornerRadius = UDim.new(0, 7)}, minimize)
local close = make("TextButton", {
    Size = UDim2.fromOffset(32, 28), Position = UDim2.new(1, -38, 0, 13),
    BackgroundColor3 = Color3.fromRGB(55, 35, 35), Text = "×", TextColor3 = C.white,
    Font = Enum.Font.GothamBold, TextSize = 18, BorderSizePixel = 0,
}, top)
make("UICorner", {CornerRadius = UDim.new(0, 7)}, close)

local sidebar = make("Frame", {
    Position = UDim2.fromOffset(12, 66), Size = UDim2.new(0, 145, 1, -78),
    BackgroundColor3 = C.panel, BorderSizePixel = 0,
}, main)
make("UICorner", {CornerRadius = UDim.new(0, 9)}, sidebar)

local content = make("Frame", {
    Position = UDim2.fromOffset(169, 66), Size = UDim2.new(1, -181, 1, -78),
    BackgroundColor3 = C.panel, BorderSizePixel = 0,
}, main)
make("UICorner", {CornerRadius = UDim.new(0, 9)}, content)

local pages = {}
local function newPage(name)
    local p = make("Frame", {Name = name, Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1, Visible = false}, content)
    pages[name] = p
    return p
end

local home = newPage("Home")
local movement = newPage("Movement")
local commands = newPage("Commands")
local visuals = newPage("Visuals")

local function heading(parent, text, sub)
    make("TextLabel", {BackgroundTransparency = 1, Position = UDim2.fromOffset(16, 12),
        Size = UDim2.new(1, -32, 0, 28), Font = Enum.Font.GothamBold,
        Text = text, TextColor3 = C.white, TextSize = 19,
        TextXAlignment = Enum.TextXAlignment.Left}, parent)
    if sub then
        make("TextLabel", {BackgroundTransparency = 1, Position = UDim2.fromOffset(17, 41),
            Size = UDim2.new(1, -34, 0, 20), Font = Enum.Font.Gotham,
            Text = sub, TextColor3 = C.muted, TextSize = 11,
            TextXAlignment = Enum.TextXAlignment.Left}, parent)
    end
end

heading(home, "Welcome to SZU HUB", "A clean control panel for your own Roblox experience.")
local info = make("TextLabel", {BackgroundColor3 = C.panel2, Position = UDim2.fromOffset(16, 82),
    Size = UDim2.new(1, -32, 0, 86), Font = Enum.Font.Gotham,
    Text = "V3 fresh rebuild\nUse the sidebar to open Movement, Commands, and Visuals.\nDesigned for mobile and desktop layouts.",
    TextColor3 = C.white, TextSize = 13, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left,
    BorderSizePixel = 0}, home)
make("UICorner", {CornerRadius = UDim.new(0, 8)}, info)

heading(movement, "Movement", "Local controls for testing inside your own experience.")
heading(commands, "Commands", "Search a command, then tap its result.")
heading(visuals, "Visuals", "Simple visual options.")

local status = make("TextLabel", {BackgroundTransparency = 1, Position = UDim2.new(0, 16, 1, -30),
    Size = UDim2.new(1, -32, 0, 18), Font = Enum.Font.Gotham,
    Text = "Status: Ready", TextColor3 = C.muted, TextSize = 11,
    TextXAlignment = Enum.TextXAlignment.Left}, content)

local function setStatus(s) status.Text = "Status: " .. s end

local function navButton(label, y, page)
    local b = make("TextButton", {Position = UDim2.fromOffset(9, y), Size = UDim2.new(1, -18, 0, 36),
        BackgroundColor3 = C.panel2, Text = label, TextColor3 = C.white,
        Font = Enum.Font.GothamSemibold, TextSize = 12, BorderSizePixel = 0}, sidebar)
    make("UICorner", {CornerRadius = UDim.new(0, 7)}, b)
    b.MouseButton1Click:Connect(function()
        for _, p in pairs(pages) do p.Visible = false end
        page.Visible = true
        setStatus("Opened " .. label)
    end)
end
navButton("⌂   Home", 12, home)
navButton("⇧   Movement", 56, movement)
navButton("⌕   Commands", 100, commands)
navButton("◈   Visuals", 144, visuals)
home.Visible = true

local function actionButton(parent, text, x, y, w, callback)
    local b = make("TextButton", {Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, 36),
        BackgroundColor3 = C.panel2, Text = text, TextColor3 = C.white,
        Font = Enum.Font.GothamSemibold, TextSize = 12, BorderSizePixel = 0}, parent)
    make("UICorner", {CornerRadius = UDim.new(0, 7)}, b)
    make("UIStroke", {Color = C.line, Thickness = 1}, b)
    b.MouseButton1Click:Connect(callback)
    return b
end

local speed = 16
local jump = false
local fly = false
local flyConnection
local flyVelocity

local function getHumanoid()
    local char = player.Character or player.CharacterAdded:Wait()
    return char:FindFirstChildOfClass("Humanoid"), char:FindFirstChild("HumanoidRootPart")
end

actionButton(movement, "Speed +", 16, 78, 112, function()
    local h = getHumanoid()
    if h then speed = math.clamp(speed + 8, 16, 100) h.WalkSpeed = speed setStatus("WalkSpeed " .. speed) end
end)
actionButton(movement, "Speed -", 140, 78, 112, function()
    local h = getHumanoid()
    if h then speed = math.clamp(speed - 8, 16, 100) h.WalkSpeed = speed setStatus("WalkSpeed " .. speed) end
end)
actionButton(movement, "Reset Speed", 264, 78, 112, function()
    local h = getHumanoid()
    if h then speed = 16 h.WalkSpeed = 16 setStatus("Speed reset") end
end)
actionButton(movement, "Toggle Jump", 16, 124, 112, function()
    local h = getHumanoid()
    if h then
        jump = not jump
        h.UseJumpPower = true
        h.JumpPower = jump and 80 or 50
        setStatus(jump and "Jump boost ON" or "Jump boost OFF")
    end
end)
actionButton(movement, "Toggle Fly", 140, 124, 112, function()
    local h, root = getHumanoid()
    if not root then return end
    fly = not fly
    if fly then
        flyVelocity = Instance.new("BodyVelocity")
        flyVelocity.MaxForce = Vector3.new(1e5, 1e5, 1e5)
        flyVelocity.Velocity = Vector3.zero
        flyVelocity.Parent = root
        flyConnection = RunService.RenderStepped:Connect(function()
            if not fly or not root.Parent then return end
            local cam = workspace.CurrentCamera
            local dir = Vector3.zero
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir += cam.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir -= cam.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir -= cam.CFrame.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir += cam.CFrame.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then dir += Vector3.yAxis end
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then dir -= Vector3.yAxis end
            flyVelocity.Velocity = dir.Magnitude > 0 and dir.Unit * 45 or Vector3.zero
        end)
        setStatus("Fly ON (keyboard controls)")
    else
        if flyConnection then flyConnection:Disconnect() flyConnection = nil end
        if flyVelocity then flyVelocity:Destroy() flyVelocity = nil end
        setStatus("Fly OFF")
    end
end)

local search = make("TextBox", {Position = UDim2.fromOffset(16, 74), Size = UDim2.new(1, -32, 0, 34),
    BackgroundColor3 = C.panel2, PlaceholderText = "Search commands...",
    Text = "", TextColor3 = C.white, PlaceholderColor3 = C.muted,
    Font = Enum.Font.Gotham, TextSize = 12, ClearTextOnFocus = false,
    BorderSizePixel = 0}, commands)
make("UICorner", {CornerRadius = UDim.new(0, 7)}, search)

local resultFrame = make("ScrollingFrame", {Position = UDim2.fromOffset(16, 118),
    Size = UDim2.new(1, -32, 1, -160), BackgroundTransparency = 1,
    BorderSizePixel = 0, ScrollBarThickness = 4, CanvasSize = UDim2.fromOffset(0, 0)}, commands)
local layout = make("UIListLayout", {Padding = UDim.new(0, 7), SortOrder = Enum.SortOrder.LayoutOrder}, resultFrame)
local commandList = {
    {name = "speed 32", desc = "Set WalkSpeed to 32", run = function()
        local h = getHumanoid() if h then speed = 32 h.WalkSpeed = 32 setStatus("WalkSpeed 32") end
    end},
    {name = "speed reset", desc = "Reset WalkSpeed to 16", run = function()
        local h = getHumanoid() if h then speed = 16 h.WalkSpeed = 16 setStatus("Speed reset") end
    end},
    {name = "jump boost", desc = "Toggle jump boost", run = function()
        local h = getHumanoid() if h then jump = not jump h.UseJumpPower = true h.JumpPower = jump and 80 or 50 setStatus("Jump boost toggled") end
    end},
    {name = "fly toggle", desc = "Toggle keyboard fly", run = function()
        setStatus("Use Movement tab to toggle Fly")
    end},
    {name = "owner title", desc = "Show an OWNER label above your character", run = function()
        local char = player.Character or player.CharacterAdded:Wait()
        local head = char:FindFirstChild("Head")
        if not head then return end
        local oldTag = head:FindFirstChild("SZUOwnerTag")
        if oldTag then oldTag:Destroy() else
            local bb = Instance.new("BillboardGui")
            bb.Name = "SZUOwnerTag" bb.Size = UDim2.fromOffset(120, 30)
            bb.StudsOffset = Vector3.new(0, 2.5, 0) bb.AlwaysOnTop = true bb.Parent = head
            local t = Instance.new("TextLabel")
            t.Size = UDim2.fromScale(1, 1) t.BackgroundTransparency = 1
            t.Text = "OWNER" t.TextColor3 = Color3.new(1, 1, 1)
            t.TextStrokeTransparency = 0.2 t.Font = Enum.Font.GothamBlack
            t.TextSize = 18 t.Parent = bb
        end
        setStatus("Owner title toggled")
    end},
}
local function refreshCommands()
    for _, child in ipairs(resultFrame:GetChildren()) do
        if child:IsA("TextButton") then child:Destroy() end
    end
    local q = string.lower(search.Text)
    local count = 0
    for _, item in ipairs(commandList) do
        if q == "" or string.find(item.name, q, 1, true) or string.find(item.desc, q, 1, true) then
            count += 1
            local b = make("TextButton", {Size = UDim2.new(1, -4, 0, 48),
                BackgroundColor3 = C.panel2, Text = item.name .. "\n" .. item.desc,
                TextColor3 = C.white, Font = Enum.Font.Gotham,
                TextSize = 11, TextWrapped = true, BorderSizePixel = 0}, resultFrame)
            make("UICorner", {CornerRadius = UDim.new(0, 7)}, b)
            b.MouseButton1Click:Connect(item.run)
        end
    end
    resultFrame.CanvasSize = UDim2.fromOffset(0, count * 55)
end
search:GetPropertyChangedSignal("Text"):Connect(refreshCommands)
refreshCommands()

actionButton(visuals, "Toggle Owner Title", 16, 78, 150, function()
    local item = commandList[5]
    item.run()
end)
local visualNote = make("TextLabel", {BackgroundTransparency = 1, Position = UDim2.fromOffset(16, 128),
    Size = UDim2.new(1, -32, 0, 44), Font = Enum.Font.Gotham,
    Text = "Owner title is a local visual tag. It does not grant game permissions.",
    TextColor3 = C.muted, TextSize = 11, TextWrapped = true,
    TextXAlignment = Enum.TextXAlignment.Left}, visuals)

-- Drag the window by its header.
local dragging, dragStart, startPos
top.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true dragStart = input.Position startPos = main.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

local minimized = false
local oldSize = main.Size
minimize.MouseButton1Click:Connect(function()
    minimized = not minimized
    sidebar.Visible = not minimized
    content.Visible = not minimized
    main.Size = minimized and UDim2.fromOffset(220, 54) or oldSize
    minimize.Text = minimized and "□" or "—"
end)
close.MouseButton1Click:Connect(function() gui:Destroy() end)

-- Resize handle: drag the small grip at the lower-right corner.
local grip = make("TextButton", {Size = UDim2.fromOffset(24, 20),
    Position = UDim2.new(1, -27, 1, -23), BackgroundColor3 = C.panel2,
    Text = "↘", TextColor3 = C.white, Font = Enum.Font.GothamBold,
    TextSize = 13, BorderSizePixel = 0}, main)
make("UICorner", {CornerRadius = UDim.new(0, 5)}, grip)
local resizing, resizeStart, resizeSize
grip.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        resizing = true resizeStart = input.Position resizeSize = main.AbsoluteSize
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then resizing = false end
        end)
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if resizing and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local d = input.Position - resizeStart
        main.Size = UDim2.fromOffset(math.clamp(resizeSize.X + d.X, 330, 900),
            math.clamp(resizeSize.Y + d.Y, 250, 650))
        oldSize = main.Size
    end
end)

player.CharacterAdded:Connect(function()
    fly = false
    if flyConnection then flyConnection:Disconnect() flyConnection = nil end
    if flyVelocity then flyVelocity:Destroy() flyVelocity = nil end
    speed = 16
    jump = false
end)

print("SZU HUB V3 loaded. Use only in your own Roblox experience.")
