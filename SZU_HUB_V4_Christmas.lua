--[[
    SZU HUB V4 - CHRISTMAS EDITION
    UI prototype for your OWN Roblox experience.
    Place as a LocalScript in StarterPlayer > StarterPlayerScripts.

    IMPORTANT:
    - Replace the example UserIds below with your own trusted developer UserIds.
    - This client UI is not a security boundary. Validate privileged actions on the server.
    - The buttons below are UI demonstrations; connect them to server-validated
      RemoteEvents for real admin/developer features in your own experience.
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Add trusted developer UserIds here.
local ALLOWED_USER_IDS = {
    -- 123456789,
}

local function isDeveloper()
    if game.CreatorType == Enum.CreatorType.User and player.UserId == game.CreatorId then
        return true
    end

    for _, userId in ipairs(ALLOWED_USER_IDS) do
        if player.UserId == userId then
            return true
        end
    end

    return false
end

if not isDeveloper() then
    warn("[SZU HUB] Developer access only.")
    return
end

local old = playerGui:FindFirstChild("SZU_HUB_V4")
if old then old:Destroy() end

local COLORS = {
    bg = Color3.fromRGB(13, 18, 16),
    panel = Color3.fromRGB(22, 29, 26),
    panel2 = Color3.fromRGB(29, 38, 34),
    red = Color3.fromRGB(190, 45, 55),
    green = Color3.fromRGB(35, 105, 72),
    snow = Color3.fromRGB(242, 246, 242),
    muted = Color3.fromRGB(160, 174, 165),
    line = Color3.fromRGB(62, 79, 68),
}

local gui = Instance.new("ScreenGui")
gui.Name = "SZU_HUB_V4"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Parent = playerGui

local function corner(parent, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius or 10)
    c.Parent = parent
    return c
end

local function stroke(parent, color, thickness)
    local s = Instance.new("UIStroke")
    s.Color = color or COLORS.line
    s.Thickness = thickness or 1
    s.Transparency = 0.15
    s.Parent = parent
    return s
end

local function make(className, props, parent)
    local obj = Instance.new(className)
    for k, v in pairs(props or {}) do obj[k] = v end
    obj.Parent = parent
    return obj
end

-- Small draggable launcher
local bubble = make("TextButton", {
    Name = "SZU_Launcher",
    Size = UDim2.fromOffset(54, 54),
    Position = UDim2.new(0, 18, 0.55, 0),
    BackgroundColor3 = COLORS.red,
    Text = "SZU",
    TextColor3 = COLORS.snow,
    TextSize = 15,
    Font = Enum.Font.GothamBold,
    AutoButtonColor = true,
}, gui)
corner(bubble, 18)
stroke(bubble, COLORS.snow, 1.2)

local main = make("Frame", {
    Name = "Main",
    Size = UDim2.fromOffset(520, 340),
    Position = UDim2.new(0.5, -260, 0.5, -170),
    BackgroundColor3 = COLORS.bg,
    Visible = false,
}, gui)
corner(main, 14)
stroke(main, COLORS.green, 1.5)

local scale = Instance.new("UIScale")
scale.Scale = UserInputService.TouchEnabled and 0.82 or 1
scale.Parent = main

local top = make("Frame", {
    Size = UDim2.new(1, 0, 0, 58),
    BackgroundColor3 = COLORS.panel,
    BorderSizePixel = 0,
}, main)
corner(top, 14)

-- Square lower edge of header so it blends into the body.
make("Frame", {
    Position = UDim2.new(0, 0, 1, -14),
    Size = UDim2.new(1, 0, 0, 14),
    BackgroundColor3 = COLORS.panel,
    BorderSizePixel = 0,
}, top)

make("TextLabel", {
    Position = UDim2.fromOffset(16, 7),
    Size = UDim2.new(1, -100, 0, 25),
    BackgroundTransparency = 1,
    Text = "SZU-HUB V4",
    TextColor3 = COLORS.snow,
    TextSize = 19,
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Left,
}, top)

make("TextLabel", {
    Position = UDim2.fromOffset(17, 32),
    Size = UDim2.new(1, -110, 0, 16),
    BackgroundTransparency = 1,
    Text = "CHRISTMAS EDITION  •  DEVELOPER",
    TextColor3 = Color3.fromRGB(211, 105, 111),
    TextSize = 9,
    Font = Enum.Font.GothamSemibold,
    TextXAlignment = Enum.TextXAlignment.Left,
}, top)

local close = make("TextButton", {
    Position = UDim2.new(1, -43, 0, 11),
    Size = UDim2.fromOffset(30, 30),
    BackgroundColor3 = COLORS.red,
    Text = "×",
    TextColor3 = COLORS.snow,
    TextSize = 22,
    Font = Enum.Font.GothamBold,
}, top)
corner(close, 9)

local sidebar = make("Frame", {
    Position = UDim2.fromOffset(12, 70),
    Size = UDim2.fromOffset(128, 258),
    BackgroundColor3 = COLORS.panel,
}, main)
corner(sidebar, 10)

local content = make("Frame", {
    Position = UDim2.fromOffset(150, 70),
    Size = UDim2.new(1, -162, 1, -82),
    BackgroundColor3 = COLORS.panel,
}, main)
corner(content, 10)

local pageTitle = make("TextLabel", {
    Position = UDim2.fromOffset(14, 12),
    Size = UDim2.new(1, -28, 0, 25),
    BackgroundTransparency = 1,
    Text = "HOME",
    TextColor3 = COLORS.snow,
    TextSize = 16,
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Left,
}, content)

local pageBody = make("Frame", {
    Position = UDim2.fromOffset(12, 46),
    Size = UDim2.new(1, -24, 1, -58),
    BackgroundTransparency = 1,
}, content)

local status = make("TextLabel", {
    Position = UDim2.new(0, 12, 1, -24),
    Size = UDim2.new(1, -24, 0, 16),
    BackgroundTransparency = 1,
    Text = "●  DEVELOPER ACCESS VERIFIED",
    TextColor3 = Color3.fromRGB(110, 200, 145),
    TextSize = 9,
    Font = Enum.Font.GothamSemibold,
    TextXAlignment = Enum.TextXAlignment.Left,
}, sidebar)

local pages = {
    Home = {
        "Welcome to SZU HUB V4.",
        "Christmas Edition • Keyless developer UI.",
        "Connect your own server-validated tools to the buttons.",
    },
    Movement = {
        "Movement tools",
        "Add approved movement settings for your own experience.",
        "Use server-side checks before applying privileged changes.",
    },
    Visuals = {
        "Visual settings",
        "Add interface and environment preferences here.",
        "Client-only visual preferences should not grant gameplay advantages.",
    },
    Commands = {
        "Developer commands",
        "Create commands for your own experience.",
        "Always validate permissions and arguments on the server.",
    },
}

local function clearPage()
    for _, child in ipairs(pageBody:GetChildren()) do child:Destroy() end
end

local function addInfoCard(text, y, height)
    local card = make("Frame", {
        Position = UDim2.new(0, 0, 0, y),
        Size = UDim2.new(1, 0, 0, height or 48),
        BackgroundColor3 = COLORS.panel2,
    }, pageBody)
    corner(card, 8)
    make("TextLabel", {
        Position = UDim2.fromOffset(11, 5),
        Size = UDim2.new(1, -22, 1, -10),
        BackgroundTransparency = 1,
        Text = text,
        TextColor3 = COLORS.snow,
        TextSize = 11,
        Font = Enum.Font.Gotham,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
    }, card)
end

local function showPage(name)
    local data = pages[name]
    if not data then return end
    pageTitle.Text = string.upper(name)
    clearPage()
    for i, line in ipairs(data) do
        addInfoCard(line, (i - 1) * 55, 48)
    end
end

local selectedButton
for i, name in ipairs({"Home", "Movement", "Visuals", "Commands"}) do
    local button = make("TextButton", {
        Position = UDim2.fromOffset(8, 10 + (i - 1) * 43),
        Size = UDim2.new(1, -16, 0, 35),
        BackgroundColor3 = name == "Home" and COLORS.green or COLORS.panel2,
        Text = name,
        TextColor3 = COLORS.snow,
        TextSize = 11,
        Font = Enum.Font.GothamSemibold,
        AutoButtonColor = true,
    }, sidebar)
    corner(button, 8)
    button.MouseButton1Click:Connect(function()
        if selectedButton then selectedButton.BackgroundColor3 = COLORS.panel2 end
        selectedButton = button
        button.BackgroundColor3 = COLORS.green
        showPage(name)
    end)
    if name == "Home" then selectedButton = button end
end

showPage("Home")

-- Light snowfall decoration
local snowLayer = make("Frame", {
    Name = "SnowLayer",
    Size = UDim2.fromScale(1, 1),
    BackgroundTransparency = 1,
    ClipsDescendants = true,
    ZIndex = 20,
}, main)

local random = Random.new()
for i = 1, 18 do
    local dot = make("TextLabel", {
        Position = UDim2.new(random:NextNumber(), 0, random:NextNumber(), 0),
        Size = UDim2.fromOffset(random:NextInteger(3, 6), random:NextInteger(3, 6)),
        BackgroundTransparency = 1,
        Text = "•",
        TextColor3 = COLORS.snow,
        TextTransparency = 0.25,
        TextSize = random:NextInteger(8, 13),
        ZIndex = 21,
    }, snowLayer)

    task.spawn(function()
        while dot.Parent do
            local x = random:NextNumber(0.02, 0.96)
            local duration = random:NextNumber(4, 8)
            dot.Position = UDim2.new(x, 0, -0.08, 0)
            local tween = TweenService:Create(dot, TweenInfo.new(duration, Enum.EasingStyle.Linear), {
                Position = UDim2.new(x + random:NextNumber(-0.05, 0.05), 0, 1.05, 0)
            })
            tween:Play()
            tween.Completed:Wait()
        end
    end)
end

local function toggleMain()
    main.Visible = not main.Visible
end

bubble.MouseButton1Click:Connect(toggleMain)
close.MouseButton1Click:Connect(function() main.Visible = false end)

-- Dragging support for mouse and touch.
local function makeDraggable(handle, target)
    local dragging = false
    local dragInput, startInput, startPosition

    handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            startInput = input.Position
            startPosition = target.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)

    handle.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input == dragInput or input.UserInputType == Enum.UserInputType.MouseMovement) then
            local delta = input.Position - startInput
            target.Position = UDim2.new(
                startPosition.X.Scale, startPosition.X.Offset + delta.X,
                startPosition.Y.Scale, startPosition.Y.Offset + delta.Y
            )
        end
    end)
end

makeDraggable(top, main)
makeDraggable(bubble, bubble)

print("[SZU HUB V4] Christmas Edition UI loaded.")
