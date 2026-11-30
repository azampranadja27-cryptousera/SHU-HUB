-- SZU HUB | Venyx-inspired unified dashboard
-- Client-side GUI prototype. Use only where you have permission.
-- This is a client-side UI prototype; movement changes are local and may be
-- overridden by server movement systems. Do not use it to exploit other games.

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer

local function getGuiParent()
    if typeof(gethui) == "function" then
        local ok, result = pcall(gethui)
        if ok and result then return result end
    end
    local ok, core = pcall(function() return game:GetService("CoreGui") end)
    if ok and core then return core end
    return player:WaitForChild("PlayerGui")
end

local guiParent = getGuiParent()
local old = guiParent:FindFirstChild("SZU_HUB")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "SZU_HUB"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = guiParent

local theme = {
    bg = Color3.fromRGB(8, 19, 32),
    panel = Color3.fromRGB(13, 31, 49),
    panel2 = Color3.fromRGB(20, 43, 63),
    card = Color3.fromRGB(27, 53, 74),
    cardHover = Color3.fromRGB(37, 67, 90),
    white = Color3.fromRGB(239, 245, 250),
    muted = Color3.fromRGB(151, 174, 192),
    accent = Color3.fromRGB(135, 190, 220),
    green = Color3.fromRGB(100, 220, 170)
}

local function corner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius)
    c.Parent = obj
end

local function outline(obj, transparency)
    local s = Instance.new("UIStroke")
    s.Color = theme.accent
    s.Transparency = transparency or 0.78
    s.Thickness = 1
    s.Parent = obj
end

local function text(parent, value, size, pos, fontSize, font, color, align)
    local t = Instance.new("TextLabel")
    t.BackgroundTransparency = 1
    t.Size = size
    t.Position = pos
    t.Text = value
    t.TextColor3 = color or theme.white
    t.TextSize = fontSize or 14
    t.Font = font or Enum.Font.Gotham
    t.TextXAlignment = align or Enum.TextXAlignment.Left
    t.Parent = parent
    return t
end

local function makeButton(parent, value, size, pos)
    local b = Instance.new("TextButton")
    b.Size = size
    b.Position = pos
    b.BackgroundColor3 = theme.card
    b.Text = value
    b.TextColor3 = theme.white
    b.TextSize = 12
    b.Font = Enum.Font.GothamSemibold
    b.AutoButtonColor = false
    b.Parent = parent
    corner(b, 9)
    outline(b, 0.88)
    b.MouseEnter:Connect(function()
        TweenService:Create(b, TweenInfo.new(0.12), {BackgroundColor3 = theme.cardHover}):Play()
    end)
    b.MouseLeave:Connect(function()
        TweenService:Create(b, TweenInfo.new(0.12), {BackgroundColor3 = theme.card}):Play()
    end)
    return b
end

local function makeInput(parent, placeholder, size, pos, initial)
    local box = Instance.new("TextBox")
    box.Size = size
    box.Position = pos
    box.BackgroundColor3 = theme.card
    box.TextColor3 = theme.white
    box.PlaceholderColor3 = theme.muted
    box.PlaceholderText = placeholder
    box.Text = initial or ""
    box.ClearTextOnFocus = false
    box.TextSize = 12
    box.Font = Enum.Font.Gotham
    box.Parent = parent
    corner(box, 9)
    outline(box, 0.9)
    return box
end

-- Main window
local window = Instance.new("Frame")
window.Name = "Dashboard"
window.Size = UDim2.new(0.88, 0, 0.78, 0)
window.Position = UDim2.new(0.06, 0, 0.11, 0)
window.BackgroundColor3 = theme.panel
window.Parent = gui
corner(window, 17)
outline(window, 0.45)

local sizeConstraint = Instance.new("UISizeConstraint")
sizeConstraint.MinSize = Vector2.new(320, 330)
sizeConstraint.MaxSize = Vector2.new(1050, 720)
sizeConstraint.Parent = window

-- Top bar
local top = Instance.new("Frame")
top.Size = UDim2.new(1, 0, 0, 54)
top.BackgroundColor3 = theme.panel2
top.Parent = window
corner(top, 16)

local brand = text(top, "SZU HUB", UDim2.fromOffset(112, 27), UDim2.fromOffset(16, 8), 19, Enum.Font.GothamBlack)
local slash = text(top, "/  MOBILE CONTROL CENTER", UDim2.fromOffset(190, 20), UDim2.fromOffset(127, 17), 9, Enum.Font.GothamBold, theme.muted)

local status = text(top, "●  READY", UDim2.fromOffset(78, 22), UDim2.new(1, -120, 0, 16), 10, Enum.Font.GothamBold, theme.green, Enum.TextXAlignment.Right)
local minimize = makeButton(top, "—", UDim2.fromOffset(28, 28), UDim2.new(1, -39, 0, 13))

-- Sidebar
local sidebar = Instance.new("Frame")
sidebar.Size = UDim2.new(0, 58, 1, -66)
sidebar.Position = UDim2.fromOffset(0, 62)
sidebar.BackgroundColor3 = theme.bg
sidebar.Parent = window
corner(sidebar, 13)

local content = Instance.new("Frame")
content.Size = UDim2.new(1, -72, 1, -70)
content.Position = UDim2.fromOffset(66, 62)
content.BackgroundTransparency = 1
content.Parent = window

local pageTitle = text(content, "Dashboard", UDim2.new(1, -20, 0, 30), UDim2.fromOffset(16, 5), 20, Enum.Font.GothamBold)
local pageHint = text(content, "Quick controls and movement settings", UDim2.new(1, -20, 0, 18), UDim2.fromOffset(17, 34), 10, Enum.Font.Gotham, theme.muted)

local pages = {}
local navButtons = {}
local currentPage = "Home"

local function newPage(name)
    local p = Instance.new("ScrollingFrame")
    p.Name = name
    p.Size = UDim2.new(1, -8, 1, -65)
    p.Position = UDim2.fromOffset(4, 62)
    p.BackgroundTransparency = 1
    p.BorderSizePixel = 0
    p.ScrollBarThickness = 3
    p.ScrollBarImageColor3 = theme.accent
    p.Visible = false
    p.CanvasSize = UDim2.new(0, 0, 0, 0)
    p.Parent = content
    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 9)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Parent = p
    layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        p.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 12)
    end)
    pages[name] = p
    return p
end

local function showPage(name)
    currentPage = name
    for pageName, page in pairs(pages) do page.Visible = (pageName == name) end
    pageTitle.Text = name
    local hints = {
        Home = "Quick controls and movement settings",
        Movement = "Configure movement options",
        Commands = "Type a command and press Run",
        Visuals = "Local-only visual customization"
    }
    pageHint.Text = hints[name] or ""
    for navName, nav in pairs(navButtons) do
        nav.BackgroundColor3 = navName == name and theme.cardHover or theme.panel2
    end
end

local navData = {
    {"⌂", "Home"},
    {"↗", "Movement"},
    {"⌘", "Commands"},
    {"✧", "Visuals"}
}
for i, item in ipairs(navData) do
    local b = makeButton(sidebar, item[1], UDim2.fromOffset(42, 42), UDim2.fromOffset(8, 12 + (i-1)*51))
    b.TextSize = 19
    b.BackgroundColor3 = theme.panel2
    navButtons[item[2]] = b
    b.Activated:Connect(function() showPage(item[2]) end)
end

local home = newPage("Home")
local movement = newPage("Movement")
local commands = newPage("Commands")
local visuals = newPage("Visuals")

local function section(parent, titleText, subtitleText, height)
    local cardFrame = Instance.new("Frame")
    cardFrame.Size = UDim2.new(1, -12, 0, height or 90)
    cardFrame.BackgroundColor3 = theme.panel2
    cardFrame.Parent = parent
    corner(cardFrame, 12)
    outline(cardFrame, 0.9)
    text(cardFrame, titleText, UDim2.new(1, -20, 0, 21), UDim2.fromOffset(12, 9), 13, Enum.Font.GothamBold)
    if subtitleText then
        text(cardFrame, subtitleText, UDim2.new(1, -20, 0, 17), UDim2.fromOffset(12, 31), 9, Enum.Font.Gotham, theme.muted)
    end
    return cardFrame
end

-- State and character helpers
local jumpOn, speedOn, flyOn, ownerOn = false, false, false, false
local speedValue, oldSpeed = 32, 16
local flyVelocity, flyGyro, flyConnection
local ownerTag

local function humanoid()
    local c = player.Character
    return c and c:FindFirstChildOfClass("Humanoid")
end
local function rootPart()
    local c = player.Character
    return c and c:FindFirstChild("HumanoidRootPart")
end

local function setFly(enabled)
    flyOn = enabled
    if flyConnection then flyConnection:Disconnect(); flyConnection = nil end
    if flyVelocity then flyVelocity:Destroy(); flyVelocity = nil end
    if flyGyro then flyGyro:Destroy(); flyGyro = nil end
    local h, root = humanoid(), rootPart()
    if enabled and h and root then
        flyVelocity = Instance.new("BodyVelocity")
        flyVelocity.MaxForce = Vector3.new(1e5, 1e5, 1e5)
        flyVelocity.Velocity = Vector3.zero
        flyVelocity.Parent = root
        flyGyro = Instance.new("BodyGyro")
        flyGyro.MaxTorque = Vector3.new(1e5, 1e5, 1e5)
        flyGyro.P = 1e4
        flyGyro.Parent = root
        flyConnection = RunService.RenderStepped:Connect(function()
            local cam = workspace.CurrentCamera
            if not cam or not flyVelocity or not flyGyro then return end
            local direction = Vector3.zero
            if UIS:IsKeyDown(Enum.KeyCode.W) then direction += cam.CFrame.LookVector end
            if UIS:IsKeyDown(Enum.KeyCode.S) then direction -= cam.CFrame.LookVector end
            if UIS:IsKeyDown(Enum.KeyCode.A) then direction -= cam.CFrame.RightVector end
            if UIS:IsKeyDown(Enum.KeyCode.D) then direction += cam.CFrame.RightVector end
            if UIS:IsKeyDown(Enum.KeyCode.Space) then direction += Vector3.yAxis end
            if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then direction -= Vector3.yAxis end
            if UIS.TouchEnabled and h.MoveDirection.Magnitude > 0 then direction += h.MoveDirection end
            flyVelocity.Velocity = direction.Magnitude > 0 and direction.Unit * math.max(speedValue, 30) or Vector3.zero
            flyGyro.CFrame = cam.CFrame
        end)
        h:ChangeState(Enum.HumanoidStateType.Physics)
    elseif h then
        h:ChangeState(Enum.HumanoidStateType.GettingUp)
    end
end

local function setSpeed(enabled)
    speedOn = enabled
    local h = humanoid()
    if h then
        if enabled then oldSpeed = h.WalkSpeed; h.WalkSpeed = speedValue
        else h.WalkSpeed = oldSpeed end
    end
end

local function setOwner(enabled)
    ownerOn = enabled
    if ownerTag then ownerTag:Destroy(); ownerTag = nil end
    if enabled then
        local head = player.Character and player.Character:FindFirstChild("Head")
        if head then
            ownerTag = Instance.new("BillboardGui")
            ownerTag.Name = "SZU_OWNER_VISUAL"
            ownerTag.Size = UDim2.fromOffset(140, 32)
            ownerTag.StudsOffset = Vector3.new(0, 2.6, 0)
            ownerTag.AlwaysOnTop = true
            ownerTag.Parent = head
            local label = Instance.new("TextLabel")
            label.Size = UDim2.fromScale(1, 1)
            label.BackgroundTransparency = 1
            label.Text = "OWNER"
            label.TextColor3 = theme.white
            label.TextStrokeTransparency = 0
            label.TextStrokeColor3 = theme.bg
            label.Font = Enum.Font.GothamBlack
            label.TextSize = 19
            label.Parent = ownerTag
        end
    end
end

-- Home page: compact overview cards
local overview = section(home, "MOVEMENT", "Your main controls are all in one place", 66)
local homeJump = makeButton(overview, "INFINITE JUMP  OFF", UDim2.new(0.48, -8, 0, 29), UDim2.new(0, 10, 0, 30))
local homeSpeed = makeButton(overview, "SPEED BOOST  OFF", UDim2.new(0.48, -8, 0, 29), UDim2.new(0.52, -2, 0, 30))
local quick = section(home, "QUICK ACCESS", "Open a section from the navigation bar", 66)
local openMove = makeButton(quick, "OPEN MOVEMENT SETTINGS", UDim2.new(1, -20, 0, 29), UDim2.fromOffset(10, 30))
openMove.Activated:Connect(function() showPage("Movement") end)

-- Movement page
local jumpCard = section(movement, "INFINITE JUMP", "Repeat jump input while enabled", 66)
local jumpToggle = makeButton(jumpCard, "OFF", UDim2.fromOffset(75, 30), UDim2.new(1, -87, 0, 18))
local speedCard = section(movement, "SPEED BOOST", "Set your local WalkSpeed value", 112)
local speedInput = makeInput(speedCard, "Speed value", UDim2.new(0.58, -16, 0, 32), UDim2.fromOffset(12, 62), tostring(speedValue))
local speedToggle = makeButton(speedCard, "ENABLE", UDim2.new(0.42, -18, 0, 32), UDim2.new(0.58, 6, 0, 62))
local flyCard = section(movement, "FLY", "Keyboard: WASD + Space/Ctrl. Touch movement uses joystick.", 66)
local flyToggle = makeButton(flyCard, "OFF", UDim2.fromOffset(75, 30), UDim2.new(1, -87, 0, 18))

-- Visual page
local ownerCard = section(visuals, "TITLE OWNER", "Adds an OWNER label above your own character only", 66)
local ownerToggle = makeButton(ownerCard, "OFF", UDim2.fromOffset(75, 30), UDim2.new(1, -87, 0, 18))
local portraitCard = section(visuals, "ALYA THEME", "Use an image asset you have permission to use", 82)
local portraitPreview = Instance.new("ImageLabel")
portraitPreview.Size = UDim2.fromOffset(44, 44)
portraitPreview.Position = UDim2.fromOffset(12, 30)
portraitPreview.BackgroundColor3 = theme.card
portraitPreview.Image = ALYA_IMAGE_ID
portraitPreview.ScaleType = Enum.ScaleType.Crop
portraitPreview.Parent = portraitCard
corner(portraitPreview, 8)
local portraitNote = text(portraitCard, "Replace ALYA_IMAGE_ID in the script\nwith your uploaded image asset ID.", UDim2.new(1, -70, 0, 38), UDim2.fromOffset(66, 33), 9, Enum.Font.Gotham, theme.muted)

-- Commands page
local cmdCard = section(commands, "COMMAND CENTER", "Examples: speed 45, fly, unfly, jump, owner", 118)
local commandInput = makeInput(cmdCard, "Enter command...", UDim2.new(1, -24, 0, 34), UDim2.fromOffset(12, 55))
local runCommandButton = makeButton(cmdCard, "RUN COMMAND", UDim2.new(1, -24, 0, 29), UDim2.fromOffset(12, 95))
local commandStatus = text(cmdCard, "Ready for command.", UDim2.new(1, -24, 0, 17), UDim2.fromOffset(12, 29), 9, Enum.Font.Gotham, theme.muted)

local function refreshButtons()
    jumpToggle.Text = jumpOn and "ON" or "OFF"
    homeJump.Text = "INFINITE JUMP  " .. (jumpOn and "ON" or "OFF")
    speedToggle.Text = speedOn and "ON" or "ENABLE"
    homeSpeed.Text = "SPEED BOOST  " .. (speedOn and "ON" or "OFF")
    flyToggle.Text = flyOn and "ON" or "OFF"
    ownerToggle.Text = ownerOn and "ON" or "OFF"
end

local function toggleJump()
    jumpOn = not jumpOn
    refreshButtons()
end
jumpToggle.Activated:Connect(toggleJump)
homeJump.Activated:Connect(toggleJump)
UIS.JumpRequest:Connect(function()
    if jumpOn then
        local h = humanoid()
        if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end)

local function toggleSpeed()
    setSpeed(not speedOn)
    refreshButtons()
end
speedToggle.Activated:Connect(toggleSpeed)
homeSpeed.Activated:Connect(toggleSpeed)
speedInput.FocusLost:Connect(function()
    local n = tonumber(speedInput.Text)
    if n then speedValue = math.clamp(math.floor(n), 16, 1000) end
    speedInput.Text = tostring(speedValue)
    local h = humanoid()
    if h and speedOn then h.WalkSpeed = speedValue end
end)

flyToggle.Activated:Connect(function()
    setFly(not flyOn)
    refreshButtons()
end)
ownerToggle.Activated:Connect(function()
    setOwner(not ownerOn)
    refreshButtons()
end)

local function executeCommand(raw)
    local args = string.split(string.lower(raw), " ")
    local cmd = args[1]
    if cmd == "jump" then toggleJump()
    elseif cmd == "fly" then setFly(true)
    elseif cmd == "unfly" then setFly(false)
    elseif cmd == "owner" then setOwner(not ownerOn)
    elseif cmd == "speed" and tonumber(args[2]) then
        speedValue = math.clamp(math.floor(tonumber(args[2])), 16, 1000)
        speedInput.Text = tostring(speedValue)
        if not speedOn then setSpeed(true) else
            local h = humanoid()
            if h then h.WalkSpeed = speedValue end
        end
    elseif cmd == "nospeed" then setSpeed(false)
    else
        commandStatus.Text = "Unknown command."
        return
    end
    commandStatus.Text = "Command executed: " .. cmd
    refreshButtons()
end
runCommandButton.Activated:Connect(function()
    if commandInput.Text ~= "" then executeCommand(commandInput.Text); commandInput.Text = "" end
end)
commandInput.FocusLost:Connect(function(enter)
    if enter and commandInput.Text ~= "" then executeCommand(commandInput.Text); commandInput.Text = "" end
end)

openMove.Activated:Connect(function() showPage("Movement") end)
minimize.Activated:Connect(function()
    content.Visible = not content.Visible
    sidebar.Visible = not sidebar.Visible
    window.Size = content.Visible and UDim2.new(0.88, 0, 0.78, 0) or UDim2.new(0, 210, 0, 54)
end)

player.CharacterAdded:Connect(function()
    task.wait(0.6)
    local h = humanoid()
    if h and speedOn then h.WalkSpeed = speedValue end
    if ownerOn then setOwner(true) end
    if flyOn then setFly(true) end
end)

-- Smooth monochrome title shimmer.
task.spawn(function()
    while gui.Parent do
        TweenService:Create(brand, TweenInfo.new(1.1, Enum.EasingStyle.Sine), {TextColor3 = theme.accent}):Play()
        task.wait(1.1)
        TweenService:Create(brand, TweenInfo.new(1.1, Enum.EasingStyle.Sine), {TextColor3 = theme.white}):Play()
        task.wait(1.1)
    end
end)

showPage("Home")
