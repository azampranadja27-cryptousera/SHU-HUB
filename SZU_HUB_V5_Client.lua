-- SZU HUB V5 - MODERATOR / DEV EDITION
-- Place as a LocalScript in StarterPlayer > StarterPlayerScripts.
-- Works in your own Roblox experience; not an executor script.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local remoteFolder = ReplicatedStorage:WaitForChild("SZU_V5_Remotes")
local actionRemote = remoteFolder:WaitForChild("Action")

local gui = Instance.new("ScreenGui")
gui.Name = "SZU_HUB_V5"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Parent = player:WaitForChild("PlayerGui")

local function corner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius or 10)
    c.Parent = obj
end

local function stroke(obj, color, thickness)
    local s = Instance.new("UIStroke")
    s.Color = color
    s.Thickness = thickness or 1
    s.Transparency = 0.15
    s.Parent = obj
end

local red = Color3.fromRGB(190, 42, 54)
local dark = Color3.fromRGB(19, 21, 25)
local panel = Color3.fromRGB(29, 32, 38)
local white = Color3.fromRGB(242, 244, 247)
local muted = Color3.fromRGB(160, 166, 176)

local openButton = Instance.new("TextButton")
openButton.Name = "SZU_Floating"
openButton.Size = UDim2.fromOffset(54, 54)
openButton.Position = UDim2.new(0, 18, 0.55, -27)
openButton.BackgroundColor3 = red
openButton.Text = "SZU"
openButton.TextColor3 = white
openButton.Font = Enum.Font.GothamBlack
openButton.TextSize = 17
openButton.Parent = gui
corner(openButton, 18)
stroke(openButton, Color3.fromRGB(255, 220, 180), 1.5)

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.fromOffset(340, 360)
main.Position = UDim2.new(0.5, -170, 0.5, -180)
main.BackgroundColor3 = dark
main.Visible = false
main.Parent = gui
corner(main, 15)
stroke(main, red, 1.4)

local scale = Instance.new("UIScale")
scale.Scale = UserInputService.TouchEnabled and 0.9 or 1
scale.Parent = main

local top = Instance.new("Frame")
top.Size = UDim2.new(1, 0, 0, 54)
top.BackgroundColor3 = panel
top.Parent = main
corner(top, 15)

local title = Instance.new("TextLabel")
title.BackgroundTransparency = 1
title.Position = UDim2.fromOffset(14, 5)
title.Size = UDim2.new(1, -60, 0, 24)
title.Font = Enum.Font.GothamBlack
title.Text = "SZU HUB  V5"
title.TextSize = 18
title.TextXAlignment = Enum.TextXAlignment.Left
title.TextColor3 = white
title.Parent = top

local subtitle = Instance.new("TextLabel")
subtitle.BackgroundTransparency = 1
subtitle.Position = UDim2.fromOffset(15, 29)
subtitle.Size = UDim2.new(1, -60, 0, 17)
subtitle.Font = Enum.Font.Gotham
subtitle.Text = "MODERATOR  /  DEVELOPER"
subtitle.TextSize = 9
subtitle.TextXAlignment = Enum.TextXAlignment.Left
subtitle.TextColor3 = muted
subtitle.Parent = top

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(32, 32)
close.Position = UDim2.new(1, -42, 0, 10)
close.BackgroundColor3 = red
close.Text = "×"
close.TextColor3 = white
close.TextSize = 22
close.Font = Enum.Font.GothamBold
close.Parent = top
corner(close, 9)

local tabs = Instance.new("Frame")
tabs.BackgroundTransparency = 1
tabs.Position = UDim2.fromOffset(10, 64)
tabs.Size = UDim2.new(1, -20, 0, 34)
tabs.Parent = main

local tabLayout = Instance.new("UIListLayout")
tabLayout.FillDirection = Enum.FillDirection.Horizontal
tabLayout.Padding = UDim.new(0, 5)
tabLayout.SortOrder = Enum.SortOrder.LayoutOrder
tabLayout.Parent = tabs

local content = Instance.new("ScrollingFrame")
content.Position = UDim2.fromOffset(10, 108)
content.Size = UDim2.new(1, -20, 1, -118)
content.BackgroundColor3 = panel
content.BorderSizePixel = 0
content.ScrollBarThickness = 3
content.CanvasSize = UDim2.new()
content.AutomaticCanvasSize = Enum.AutomaticSize.Y
content.Parent = main
corner(content, 11)

local contentPadding = Instance.new("UIPadding")
contentPadding.PaddingTop = UDim.new(0, 9)
contentPadding.PaddingBottom = UDim.new(0, 9)
contentPadding.PaddingLeft = UDim.new(0, 9)
contentPadding.PaddingRight = UDim.new(0, 9)
contentPadding.Parent = content

local list = Instance.new("UIListLayout")
list.Padding = UDim.new(0, 7)
list.SortOrder = Enum.SortOrder.LayoutOrder
list.Parent = content

local pages = {
    HOME = {
        {"STATUS", "SZU HUB V5 is ready for your own experience."},
        {"ACCESS", "Moderator / Developer access is checked by the server."},
        {"TIP", "Set your UserId in the server script before testing."},
    },
    MOVEMENT = {
        {"WalkSpeed +", "Increase your character speed."},
        {"WalkSpeed Reset", "Restore the normal speed."},
        {"Dash", "Short forward burst with server validation."},
        {"Headstand", "Visual upside-down pose prototype."},
    },
    VISUAL = {
        {"Visual note", "Cosmetic-only features can be added here."},
        {"Owner badge", "Use server-verified role data for real badges."},
    },
    PLAYER = {
        {"Player tools", "Add safe admin utilities for your own game here."},
    },
    SETTINGS = {
        {"UI scale", "This panel automatically scales for touch devices."},
        {"Close panel", "Hide the SZU panel."},
    }
}

local function clearContent()
    for _, child in ipairs(content:GetChildren()) do
        if child:IsA("GuiObject") and child ~= contentPadding and child ~= list then
            child:Destroy()
        end
    end
end

local function addRow(name, description, callback)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, -2, 0, 58)
    row.BackgroundColor3 = dark
    row.Parent = content
    corner(row, 9)

    local label = Instance.new("TextLabel")
    label.BackgroundTransparency = 1
    label.Position = UDim2.fromOffset(10, 7)
    label.Size = UDim2.new(1, -104, 0, 20)
    label.Font = Enum.Font.GothamBold
    label.Text = name
    label.TextColor3 = white
    label.TextSize = 12
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = row

    local desc = Instance.new("TextLabel")
    desc.BackgroundTransparency = 1
    desc.Position = UDim2.fromOffset(10, 29)
    desc.Size = UDim2.new(1, -104, 0, 18)
    desc.Font = Enum.Font.Gotham
    desc.Text = description
    desc.TextColor3 = muted
    desc.TextSize = 9
    desc.TextXAlignment = Enum.TextXAlignment.Left
    desc.TextTruncate = Enum.TextTruncate.AtEnd
    desc.Parent = row

    local button = Instance.new("TextButton")
    button.Size = UDim2.fromOffset(78, 32)
    button.Position = UDim2.new(1, -87, 0.5, -16)
    button.BackgroundColor3 = red
    button.Text = "RUN"
    button.TextColor3 = white
    button.TextSize = 10
    button.Font = Enum.Font.GothamBold
    button.Parent = row
    corner(button, 8)
    button.Activated:Connect(function()
        if callback then callback(button) end
    end)
end

local function showPage(pageName)
    clearContent()
    for _, item in ipairs(pages[pageName]) do
        local name, desc = item[1], item[2]
        local callback
        if pageName == "MOVEMENT" and name == "WalkSpeed +" then
            callback = function(btn)
                actionRemote:FireServer("WalkSpeed", 24)
                btn.Text = "SENT"
            end
        elseif pageName == "MOVEMENT" and name == "WalkSpeed Reset" then
            callback = function(btn)
                actionRemote:FireServer("WalkSpeed", 16)
                btn.Text = "SENT"
            end
        elseif pageName == "MOVEMENT" and name == "Dash" then
            callback = function(btn)
                actionRemote:FireServer("Dash")
                btn.Text = "SENT"
            end
        elseif pageName == "MOVEMENT" and name == "Headstand" then
            callback = function(btn)
                actionRemote:FireServer("Headstand")
                btn.Text = "SENT"
            end
        elseif pageName == "SETTINGS" and name == "Close panel" then
            callback = function() main.Visible = false end
        end
        addRow(name, desc, callback)
    end
end

for index, pageName in ipairs({"HOME", "MOVEMENT", "VISUAL", "PLAYER", "SETTINGS"}) do
    local tab = Instance.new("TextButton")
    tab.Size = UDim2.new(0, 61, 1, 0)
    tab.BackgroundColor3 = panel
    tab.Text = pageName
    tab.TextColor3 = white
    tab.TextSize = 8
    tab.Font = Enum.Font.GothamBold
    tab.LayoutOrder = index
    tab.Parent = tabs
    corner(tab, 8)
    tab.Activated:Connect(function()
        for _, other in ipairs(tabs:GetChildren()) do
            if other:IsA("TextButton") then other.BackgroundColor3 = panel end
        end
        tab.BackgroundColor3 = red
        showPage(pageName)
    end)
end

showPage("HOME")
openButton.Activated:Connect(function() main.Visible = not main.Visible end)
close.Activated:Connect(function() main.Visible = false end)

-- Drag the floating SZU button on touch or mouse.
local dragging, dragStart, startPos
openButton.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = openButton.Position
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        openButton.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)
