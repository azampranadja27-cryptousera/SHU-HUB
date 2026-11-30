--[[
SZU HUB V3.1.1 - Minimize & Cleanup Fix
For your OWN Roblox experience in Roblox Studio.
Install as a LocalScript in StarterPlayer > StarterPlayerScripts.

Important:
- This is a client-side testing panel for your own experience.
- Client-side movement changes are not secure permissions.
- For production gameplay, validate important actions on the server.
]]

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local oldGui = playerGui:FindFirstChild("SZU_HUB_V3_1")
if oldGui then
    oldGui:Destroy()
end

local COLORS = {
    background = Color3.fromRGB(13, 13, 16),
    panel = Color3.fromRGB(25, 25, 29),
    card = Color3.fromRGB(35, 35, 40),
    cardActive = Color3.fromRGB(58, 58, 66),
    white = Color3.fromRGB(245, 245, 248),
    muted = Color3.fromRGB(165, 165, 174),
    border = Color3.fromRGB(70, 70, 79),
    danger = Color3.fromRGB(90, 42, 45),
}

local function create(className, properties, parent)
    local object = Instance.new(className)
    for property, value in pairs(properties) do
        object[property] = value
    end
    object.Parent = parent
    return object
end

local gui = create("ScreenGui", {
    Name = "SZU_HUB_V3_1",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, playerGui)

local main = create("Frame", {
    Name = "Main",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.new(0.94, 0, 0.78, 0),
    BackgroundColor3 = COLORS.background,
    BorderSizePixel = 0,
    ClipsDescendants = true,
}, gui)
create("UICorner", {CornerRadius = UDim.new(0, 14)}, main)
create("UIStroke", {Color = COLORS.border, Thickness = 1}, main)
local sizeConstraint = create("UISizeConstraint", {
    MinSize = Vector2.new(320, 280),
    MaxSize = Vector2.new(820, 620),
}, main)

local top = create("Frame", {
    Name = "Header",
    Size = UDim2.new(1, 0, 0, 54),
    BackgroundColor3 = COLORS.panel,
    BorderSizePixel = 0,
}, main)
create("UICorner", {CornerRadius = UDim.new(0, 14)}, top)
create("Frame", {
    Position = UDim2.new(0, 0, 1, -12),
    Size = UDim2.new(1, 0, 0, 12),
    BackgroundColor3 = COLORS.panel,
    BorderSizePixel = 0,
}, top)

create("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.fromOffset(16, 5),
    Size = UDim2.new(1, -120, 0, 25),
    Font = Enum.Font.GothamBlack,
    Text = "SZU HUB",
    TextColor3 = COLORS.white,
    TextSize = 20,
    TextXAlignment = Enum.TextXAlignment.Left,
}, top)

create("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.fromOffset(17, 29),
    Size = UDim2.new(1, -120, 0, 16),
    Font = Enum.Font.Gotham,
    Text = "V3.1.1  •  MOBILE FIX",
    TextColor3 = COLORS.muted,
    TextSize = 10,
    TextXAlignment = Enum.TextXAlignment.Left,
}, top)

local minimize = create("TextButton", {
    Name = "Minimize",
    Size = UDim2.fromOffset(34, 30),
    Position = UDim2.new(1, -78, 0, 12),
    BackgroundColor3 = COLORS.card,
    Text = "—",
    TextColor3 = COLORS.white,
    Font = Enum.Font.GothamBold,
    TextSize = 18,
    BorderSizePixel = 0,
    AutoButtonColor = true,
}, top)
create("UICorner", {CornerRadius = UDim.new(0, 7)}, minimize)

local close = create("TextButton", {
    Name = "Close",
    Size = UDim2.fromOffset(34, 30),
    Position = UDim2.new(1, -38, 0, 12),
    BackgroundColor3 = COLORS.danger,
    Text = "×",
    TextColor3 = COLORS.white,
    Font = Enum.Font.GothamBold,
    TextSize = 19,
    BorderSizePixel = 0,
    AutoButtonColor = true,
}, top)
create("UICorner", {CornerRadius = UDim.new(0, 7)}, close)

-- Responsive body: sidebar and content remain inside the window.
local body = create("Frame", {
    Name = "Body",
    Position = UDim2.fromOffset(10, 64),
    Size = UDim2.new(1, -20, 1, -74),
    BackgroundTransparency = 1,
}, main)

local sidebar = create("Frame", {
    Name = "Sidebar",
    Size = UDim2.new(0, 118, 1, 0),
    BackgroundColor3 = COLORS.panel,
    BorderSizePixel = 0,
}, body)
create("UICorner", {CornerRadius = UDim.new(0, 10)}, sidebar)

local content = create("Frame", {
    Name = "Content",
    Position = UDim2.new(0, 128, 0, 0),
    Size = UDim2.new(1, -128, 1, 0),
    BackgroundColor3 = COLORS.panel,
    BorderSizePixel = 0,
    ClipsDescendants = true,
}, body)
create("UICorner", {CornerRadius = UDim.new(0, 10)}, content)

local pages = {}
local function newPage(name)
    local page = create("Frame", {
        Name = name,
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Visible = false,
    }, content)
    pages[name] = page
    return page
end

local homePage = newPage("Home")
local movementPage = newPage("Movement")
local commandsPage = newPage("Commands")
local visualsPage = newPage("Visuals")

local status = create("TextLabel", {
    Name = "Status",
    AnchorPoint = Vector2.new(0, 1),
    Position = UDim2.new(0, 14, 1, -7),
    Size = UDim2.new(1, -28, 0, 18),
    BackgroundTransparency = 1,
    Font = Enum.Font.Gotham,
    Text = "Status: Siap",
    TextColor3 = COLORS.muted,
    TextSize = 10,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextTruncate = Enum.TextTruncate.AtEnd,
}, content)

local function setStatus(message)
    status.Text = "Status: " .. tostring(message)
end

local function pageHeading(page, titleText, subtitleText)
    create("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(14, 10),
        Size = UDim2.new(1, -28, 0, 27),
        Font = Enum.Font.GothamBold,
        Text = titleText,
        TextColor3 = COLORS.white,
        TextSize = 18,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, page)

    create("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(15, 38),
        Size = UDim2.new(1, -30, 0, 30),
        Font = Enum.Font.Gotham,
        Text = subtitleText,
        TextColor3 = COLORS.muted,
        TextSize = 10,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
    }, page)
end

pageHeading(homePage, "Dashboard", "Panel pengujian untuk experience milikmu.")
pageHeading(movementPage, "Movement", "Atur gerakan karakter saat melakukan testing.")
pageHeading(commandsPage, "Commands", "Cari perintah, lalu tekan hasilnya.")
pageHeading(visualsPage, "Visuals", "Pengaturan tampilan karakter.")

local homeCard = create("TextLabel", {
    Position = UDim2.fromOffset(14, 82),
    Size = UDim2.new(1, -28, 0, 88),
    BackgroundColor3 = COLORS.card,
    BorderSizePixel = 0,
    Font = Enum.Font.Gotham,
    Text = "SZU HUB V3.1.1\nLayout mobile diperbaiki.\nFly sentuh dan Spin ditambahkan.",
    TextColor3 = COLORS.white,
    TextSize = 12,
    TextWrapped = true,
    TextXAlignment = Enum.TextXAlignment.Left,
}, homePage)
create("UIPadding", {
    PaddingLeft = UDim.new(0, 12),
    PaddingRight = UDim.new(0, 10),
}, homeCard)
create("UICorner", {CornerRadius = UDim.new(0, 9)}, homeCard)

local function makeButton(parent, text, callback)
    local button = create("TextButton", {
        BackgroundColor3 = COLORS.card,
        BorderSizePixel = 0,
        Text = text,
        TextColor3 = COLORS.white,
        Font = Enum.Font.GothamSemibold,
        TextSize = 11,
        TextWrapped = true,
        AutoButtonColor = true,
    }, parent)
    create("UICorner", {CornerRadius = UDim.new(0, 8)}, button)
    create("UIStroke", {Color = COLORS.border, Thickness = 1}, button)
    button.Activated:Connect(callback)
    return button
end

local navItems = {
    {"⌂  Home", homePage},
    {"⇧  Movement", movementPage},
    {"⌕  Commands", commandsPage},
    {"◈  Visuals", visualsPage},
}

for index, item in ipairs(navItems) do
    local button = makeButton(sidebar, item[1], function()
        for _, page in pairs(pages) do
            page.Visible = false
        end
        item[2].Visible = true
        setStatus("Membuka " .. item[1])
    end)
    button.Position = UDim2.fromOffset(7, 10 + (index - 1) * 43)
    button.Size = UDim2.new(1, -14, 0, 36)
end
homePage.Visible = true

-- Character state
local walkSpeed = 16
local jumpEnabled = false
local flyEnabled = false
local spinEnabled = false
local flyUp = false
local flyDown = false
local flyAttachment
local flyVelocity
local spinConnection
local flyConnection

local function getCharacterParts()
    local character = player.Character
    if not character then
        return nil, nil, nil
    end
    return character, character:FindFirstChildOfClass("Humanoid"), character:FindFirstChild("HumanoidRootPart")
end

local function applySpeed(value)
    local _, humanoid = getCharacterParts()
    if not humanoid then
        setStatus("Karakter belum siap")
        return
    end
    walkSpeed = math.clamp(value, 16, 100)
    humanoid.WalkSpeed = walkSpeed
    setStatus("WalkSpeed = " .. walkSpeed)
end

local function setJump(enabled)
    local _, humanoid = getCharacterParts()
    if not humanoid then
        setStatus("Karakter belum siap")
        return
    end
    jumpEnabled = enabled
    humanoid.UseJumpPower = true
    humanoid.JumpPower = jumpEnabled and 80 or 50
    setStatus(jumpEnabled and "Jump Boost ON" or "Jump Boost OFF")
end

local function stopFly()
    flyEnabled = false
    if flyConnection then
        flyConnection:Disconnect()
        flyConnection = nil
    end
    if flyVelocity then
        flyVelocity:Destroy()
        flyVelocity = nil
    end
    if flyAttachment then
        flyAttachment:Destroy()
        flyAttachment = nil
    end
    flyUp = false
    flyDown = false
end

local function startFly()
    local _, humanoid, root = getCharacterParts()
    if not humanoid or not root then
        setStatus("Karakter belum siap")
        return
    end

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
    flyVelocity.VectorVelocity = Vector3.zero
    flyVelocity.MaxForce = 100000
    flyVelocity.Parent = root

    flyConnection = RunService.Heartbeat:Connect(function()
        if not flyEnabled or not root.Parent or not flyVelocity then
            return
        end
        local move = humanoid.MoveDirection
        local vertical = 0
        if flyUp then vertical += 1 end
        if flyDown then vertical -= 1 end
        flyVelocity.VectorVelocity = (move * 42) + Vector3.new(0, vertical * 35, 0)
    end)

    setStatus("Fly ON — gunakan joystick dan tombol naik/turun")
end

local function toggleFly()
    if flyEnabled then
        stopFly()
        setStatus("Fly OFF")
    else
        startFly()
    end
end

local function stopSpin()
    spinEnabled = false
    if spinConnection then
        spinConnection:Disconnect()
        spinConnection = nil
    end
    local _, _, root = getCharacterParts()
    if root then
        root.AssemblyAngularVelocity = Vector3.zero
    end
end

local function toggleSpin()
    if spinEnabled then
        stopSpin()
        setStatus("Spin OFF")
        return
    end

    local _, _, root = getCharacterParts()
    if not root then
        setStatus("Karakter belum siap")
        return
    end

    spinEnabled = true
    spinConnection = RunService.Heartbeat:Connect(function()
        local _, _, currentRoot = getCharacterParts()
        if not spinEnabled or not currentRoot then
            return
        end
        currentRoot.AssemblyAngularVelocity = Vector3.new(0, 8, 0)
    end)
    setStatus("Spin ON")
end

-- Movement buttons use a two-column grid, so they stay within the page.
local movementGrid = create("Frame", {
    Position = UDim2.fromOffset(14, 78),
    Size = UDim2.new(1, -28, 0, 146),
    BackgroundTransparency = 1,
}, movementPage)

create("UIGridLayout", {
    CellPadding = UDim2.fromOffset(8, 8),
    CellSize = UDim2.new(0.5, -4, 0, 42),
    SortOrder = Enum.SortOrder.LayoutOrder,
}, movementGrid)

local speedPlus = makeButton(movementGrid, "Speed +", function()
    applySpeed(walkSpeed + 8)
end)
speedPlus.LayoutOrder = 1

local speedMinus = makeButton(movementGrid, "Speed -", function()
    applySpeed(walkSpeed - 8)
end)
speedMinus.LayoutOrder = 2

local resetSpeed = makeButton(movementGrid, "Reset Speed", function()
    applySpeed(16)
end)
resetSpeed.LayoutOrder = 3

local jumpButton
jumpButton = makeButton(movementGrid, "Jump Boost: OFF", function()
    setJump(not jumpEnabled)
    jumpButton.Text = jumpEnabled and "Jump Boost: ON" or "Jump Boost: OFF"
end)
jumpButton.LayoutOrder = 4

local flyButton
flyButton = makeButton(movementGrid, "Fly: OFF", function()
    toggleFly()
    flyButton.Text = flyEnabled and "Fly: ON" or "Fly: OFF"
end)
flyButton.LayoutOrder = 5

local spinButton
spinButton = makeButton(movementGrid, "Spin: OFF", function()
    toggleSpin()
    spinButton.Text = spinEnabled and "Spin: ON" or "Spin: OFF"
end)
spinButton.LayoutOrder = 6

-- Touch flight controls. These are only visible while Fly is enabled.
local flyPad = create("Frame", {
    Name = "FlyTouchControls",
    AnchorPoint = Vector2.new(1, 1),
    Position = UDim2.new(1, -18, 1, -26),
    Size = UDim2.fromOffset(116, 92),
    BackgroundColor3 = COLORS.background,
    BackgroundTransparency = 0.12,
    BorderSizePixel = 0,
    Visible = false,
    ZIndex = 20,
}, gui)
create("UICorner", {CornerRadius = UDim.new(0, 12)}, flyPad)
create("UIStroke", {Color = COLORS.border, Thickness = 1}, flyPad)

local upButton = makeButton(flyPad, "▲", function() end)
upButton.Position = UDim2.fromOffset(60, 7)
upButton.Size = UDim2.fromOffset(48, 34)
upButton.ZIndex = 21

local downButton = makeButton(flyPad, "▼", function() end)
downButton.Position = UDim2.fromOffset(8, 7)
downButton.Size = UDim2.fromOffset(48, 34)
downButton.ZIndex = 21

local flyHint = create("TextLabel", {
    Position = UDim2.fromOffset(5, 48),
    Size = UDim2.new(1, -10, 0, 28),
    BackgroundTransparency = 1,
    Text = "Joystick = arah",
    TextColor3 = COLORS.muted,
    Font = Enum.Font.Gotham,
    TextSize = 9,
    ZIndex = 21,
}, flyPad)

local function bindHold(button, setter)
    button.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch
            or input.UserInputType == Enum.UserInputType.MouseButton1 then
            setter(true)
        end
    end)
    button.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch
            or input.UserInputType == Enum.UserInputType.MouseButton1 then
            setter(false)
        end
    end)
end

bindHold(upButton, function(value) flyUp = value end)
bindHold(downButton, function(value) flyDown = value end)

-- Keep the movement controls and their labels in sync.
local function syncMovementButtons()
    flyPad.Visible = flyEnabled
    flyButton.Text = flyEnabled and "Fly: ON" or "Fly: OFF"
    spinButton.Text = spinEnabled and "Spin: ON" or "Spin: OFF"
    jumpButton.Text = jumpEnabled and "Jump Boost: ON" or "Jump Boost: OFF"
end

-- Commands
local searchBox = create("TextBox", {
    Position = UDim2.fromOffset(14, 76),
    Size = UDim2.new(1, -28, 0, 34),
    BackgroundColor3 = COLORS.card,
    BorderSizePixel = 0,
    PlaceholderText = "Cari command...",
    PlaceholderColor3 = COLORS.muted,
    Text = "",
    TextColor3 = COLORS.white,
    Font = Enum.Font.Gotham,
    TextSize = 12,
    ClearTextOnFocus = false,
}, commandsPage)
create("UICorner", {CornerRadius = UDim.new(0, 8)}, searchBox)

local resultList = create("ScrollingFrame", {
    Position = UDim2.fromOffset(14, 118),
    Size = UDim2.new(1, -28, 1, -154),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    CanvasSize = UDim2.fromOffset(0, 0),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
}, commandsPage)

local listLayout = create("UIListLayout", {
    Padding = UDim.new(0, 7),
    SortOrder = Enum.SortOrder.LayoutOrder,
}, resultList)

local commands = {
    {name = "speed 32", description = "Atur kecepatan menjadi 32", run = function()
        applySpeed(32)
    end},
    {name = "speed reset", description = "Kembalikan kecepatan normal", run = function()
        applySpeed(16)
    end},
    {name = "jump toggle", description = "Aktif/nonaktifkan jump boost", run = function()
        setJump(not jumpEnabled)
        syncMovementButtons()
    end},
    {name = "fly toggle", description = "Aktif/nonaktifkan fly sentuh", run = function()
        toggleFly()
        syncMovementButtons()
    end},
    {name = "spin toggle", description = "Aktif/nonaktifkan spin", run = function()
        toggleSpin()
        syncMovementButtons()
    end},
    {name = "spin off", description = "Matikan spin", run = function()
        stopSpin()
        syncMovementButtons()
        setStatus("Spin OFF")
    end},
    {name = "fly off", description = "Matikan fly", run = function()
        stopFly()
        syncMovementButtons()
        setStatus("Fly OFF")
    end},
}

local function refreshCommands()
    for _, child in ipairs(resultList:GetChildren()) do
        if child:IsA("TextButton") then
            child:Destroy()
        end
    end

    local query = string.lower(searchBox.Text)
    local order = 0

    for _, command in ipairs(commands) do
        local nameMatch = string.find(string.lower(command.name), query, 1, true)
        local descriptionMatch = string.find(string.lower(command.description), query, 1, true)

        if query == "" or nameMatch or descriptionMatch then
            order += 1
            local button = makeButton(resultList,
                command.name .. "\n" .. command.description,
                function()
                    command.run()
                    syncMovementButtons()
                end)
            button.Size = UDim2.new(1, -4, 0, 48)
            button.LayoutOrder = order
        end
    end
end

searchBox:GetPropertyChangedSignal("Text"):Connect(refreshCommands)
refreshCommands()

-- Visuals page: owner tag is a label only, not an admin permission.
local ownerTagEnabled = false
local function toggleOwnerTag()
    local character = player.Character
    local head = character and character:FindFirstChild("Head")
    if not head then
        setStatus("Kepala karakter belum siap")
        return
    end

    local existing = head:FindFirstChild("SZUOwnerTag")
    if existing then
        existing:Destroy()
        ownerTagEnabled = false
        setStatus("Owner tag OFF")
        return
    end

    local billboard = Instance.new("BillboardGui")
    billboard.Name = "SZUOwnerTag"
    billboard.Size = UDim2.fromOffset(112, 28)
    billboard.StudsOffset = Vector3.new(0, 2.6, 0)
    billboard.AlwaysOnTop = true
    billboard.Parent = head

    local label = Instance.new("TextLabel")
    label.Size = UDim2.fromScale(1, 1)
    label.BackgroundTransparency = 1
    label.Text = "OWNER"
    label.TextColor3 = COLORS.white
    label.TextStrokeTransparency = 0.15
    label.Font = Enum.Font.GothamBlack
    label.TextSize = 17
    label.Parent = billboard

    ownerTagEnabled = true
    setStatus("Owner tag ON — label visual saja")
end

local ownerButton = makeButton(visualsPage, "Toggle Owner Tag", toggleOwnerTag)
ownerButton.Position = UDim2.fromOffset(14, 80)
ownerButton.Size = UDim2.fromOffset(160, 40)

create("TextLabel", {
    Position = UDim2.fromOffset(14, 130),
    Size = UDim2.new(1, -28, 0, 42),
    BackgroundTransparency = 1,
    Text = "Label OWNER hanya tampilan lokal. Ini tidak memberikan izin admin.",
    TextColor3 = COLORS.muted,
    Font = Enum.Font.Gotham,
    TextSize = 10,
    TextWrapped = true,
    TextXAlignment = Enum.TextXAlignment.Left,
}, visualsPage)

-- Drag window from the header; supports touch and mouse.
local dragging = false
local dragInput
local dragStart
local startPosition

top.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = main.Position

        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

local dragConnection = UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPosition.X.Scale, startPosition.X.Offset + delta.X,
            startPosition.Y.Scale, startPosition.Y.Offset + delta.Y
        )
    end
end)

-- Minimize to a compact header; tap the square button to restore.
local minimized = false
minimize.Activated:Connect(function()
    minimized = not minimized
    body.Visible = not minimized

    if minimized then
        -- Temporarily lower the minimum size so the compact header can fit.
        sizeConstraint.MinSize = Vector2.new(220, 54)
        main.Size = UDim2.fromOffset(220, 54)
        minimize.Text = "□"
    else
        sizeConstraint.MinSize = Vector2.new(320, 280)
        main.Size = UDim2.new(0.94, 0, 0.78, 0)
        minimize.Text = "—"
    end
end)

close.Activated:Connect(function()
    dragging = false
    if dragConnection then
        dragConnection:Disconnect()
        dragConnection = nil
    end
    stopFly()
    stopSpin()
    gui:Destroy()
end)

-- Keep the panel and flight pad usable after respawn.
player.CharacterAdded:Connect(function()
    stopFly()
    stopSpin()
    walkSpeed = 16
    jumpEnabled = false
    task.wait(0.25)
    syncMovementButtons()
    setStatus("Karakter respawn — kontrol direset")
end)

-- Update touch controls when Fly is toggled from any command/button.
local originalToggleFly = toggleFly
toggleFly = function()
    originalToggleFly()
    syncMovementButtons()
end

syncMovementButtons()
setStatus("SZU HUB V3.1.1 siap")
print("SZU HUB V3.1.1 loaded for your own Roblox experience.")
