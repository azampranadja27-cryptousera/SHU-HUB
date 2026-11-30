-- SHU HUB | Mobile GUI
-- Features: floating SHU button, adjustable WalkSpeed, Infinite Jump toggle.

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Remove an older copy
pcall(function()
    local old = CoreGui:FindFirstChild("SHU_HUB")
    if old then old:Destroy() end
end)

local gui = Instance.new("ScreenGui")
gui.Name = "SHU_HUB"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = CoreGui

local purple = Color3.fromRGB(151, 94, 255)
local panelColor = Color3.fromRGB(22, 22, 32)
local buttonColor = Color3.fromRGB(43, 43, 59)
local white = Color3.fromRGB(245, 245, 250)

local function corner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius)
    c.Parent = obj
end

local function makeDraggable(frame, handle)
    local dragging, dragInput, dragStart, startPos
    handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = frame.Position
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
        if dragging and input == dragInput then
            local delta = input.Position - dragStart
            frame.Position = UDim2.new(
                startPos.X.Scale, startPos.X.Offset + delta.X,
                startPos.Y.Scale, startPos.Y.Offset + delta.Y
            )
        end
    end)
end

local openButton = Instance.new("TextButton")
openButton.Name = "SHUButton"
openButton.Size = UDim2.fromOffset(58, 58)
openButton.Position = UDim2.new(0, 18, 0.48, 0)
openButton.BackgroundColor3 = panelColor
openButton.Text = "SHU"
openButton.TextColor3 = purple
openButton.TextSize = 18
openButton.Font = Enum.Font.GothamBlack
openButton.Parent = gui
corner(openButton, 18)
local openStroke = Instance.new("UIStroke")
openStroke.Color = purple
openStroke.Thickness = 1.5
openStroke.Parent = openButton
makeDraggable(openButton, openButton)

local panel = Instance.new("Frame")
panel.Name = "Main"
panel.Size = UDim2.fromOffset(270, 235)
panel.Position = UDim2.new(0.5, -135, 0.5, -117)
panel.BackgroundColor3 = panelColor
panel.Visible = false
panel.Parent = gui
corner(panel, 16)
local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(76, 62, 105)
stroke.Thickness = 1
stroke.Parent = panel

local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 44)
header.BackgroundTransparency = 1
header.Parent = panel
makeDraggable(panel, header)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -48, 1, 0)
title.Position = UDim2.fromOffset(16, 0)
title.BackgroundTransparency = 1
title.Text = "SHU HUB"
title.TextXAlignment = Enum.TextXAlignment.Left
title.TextColor3 = purple
title.TextSize = 20
title.Font = Enum.Font.GothamBlack
title.Parent = header

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(30, 30)
close.Position = UDim2.new(1, -38, 0, 7)
close.BackgroundColor3 = buttonColor
close.Text = "×"
close.TextColor3 = white
close.TextSize = 22
close.Font = Enum.Font.GothamBold
close.Parent = header
corner(close, 9)

local function makeButton(name, y)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -28, 0, 39)
    b.Position = UDim2.fromOffset(14, y)
    b.BackgroundColor3 = buttonColor
    b.TextColor3 = white
    b.TextSize = 13
    b.Font = Enum.Font.GothamBold
    b.Parent = panel
    corner(b, 10)
    return b
end

local jumpEnabled = false
local speedEnabled = false
local speedValue = 30

local jumpButton = makeButton("INFINITE JUMP  •  OFF", 57)
local speedButton = makeButton("SPEED BOOST  •  OFF", 105)

local speedLabel = Instance.new("TextLabel")
speedLabel.Size = UDim2.new(1, -28, 0, 20)
speedLabel.Position = UDim2.fromOffset(14, 151)
speedLabel.BackgroundTransparency = 1
speedLabel.Text = "Speed value (16–200)"
speedLabel.TextColor3 = Color3.fromRGB(190, 190, 205)
speedLabel.TextSize = 12
speedLabel.Font = Enum.Font.Gotham
speedLabel.TextXAlignment = Enum.TextXAlignment.Left
speedLabel.Parent = panel

local speedBox = Instance.new("TextBox")
speedBox.Size = UDim2.new(1, -28, 0, 34)
speedBox.Position = UDim2.fromOffset(14, 176)
speedBox.BackgroundColor3 = buttonColor
speedBox.TextColor3 = white
speedBox.PlaceholderColor3 = Color3.fromRGB(150, 150, 165)
speedBox.PlaceholderText = "Enter speed"
speedBox.Text = tostring(speedValue)
speedBox.ClearTextOnFocus = false
speedBox.TextSize = 14
speedBox.Font = Enum.Font.GothamBold
speedBox.Parent = panel
corner(speedBox, 9)

local function getHumanoid()
    local character = player.Character
    return character and character:FindFirstChildOfClass("Humanoid")
end

jumpButton.Activated:Connect(function()
    jumpEnabled = not jumpEnabled
    jumpButton.Text = "INFINITE JUMP  •  " .. (jumpEnabled and "ON" or "OFF")
    jumpButton.BackgroundColor3 = jumpEnabled and Color3.fromRGB(68, 48, 103) or buttonColor
end)

speedButton.Activated:Connect(function()
    speedEnabled = not speedEnabled
    speedButton.Text = "SPEED BOOST  •  " .. (speedEnabled and "ON" or "OFF")
    speedButton.BackgroundColor3 = speedEnabled and Color3.fromRGB(68, 48, 103) or buttonColor
    local humanoid = getHumanoid()
    if humanoid and not speedEnabled then
        humanoid.WalkSpeed = 16
    end
end)

speedBox.FocusLost:Connect(function()
    local value = tonumber(speedBox.Text)
    if value then
        speedValue = math.clamp(math.floor(value), 16, 200)
    end
    speedBox.Text = tostring(speedValue)
end)

UserInputService.JumpRequest:Connect(function()
    if jumpEnabled then
        local humanoid = getHumanoid()
        if humanoid then
            humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
end)

RunService.Heartbeat:Connect(function()
    if speedEnabled then
        local humanoid = getHumanoid()
        if humanoid and humanoid.WalkSpeed ~= speedValue then
            humanoid.WalkSpeed = speedValue
        end
    end
end)

player.CharacterAdded:Connect(function()
    task.wait(0.5)
    local humanoid = getHumanoid()
    if humanoid and speedEnabled then
        humanoid.WalkSpeed = speedValue
    end
end)

openButton.Activated:Connect(function()
    panel.Visible = not panel.Visible
end)
close.Activated:Connect(function()
    panel.Visible = false
end)
