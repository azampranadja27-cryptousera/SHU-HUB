-- SZU HUB footer addition
-- For your own Roblox Studio experience.
-- Insert this after the existing INFO label is parented to `content`.

local TweenService = game:GetService("TweenService")

local footer = Instance.new("TextLabel")
footer.Name = "AzamLoveFooter"
footer.Size = UDim2.new(1, -4, 0, 32)
footer.BackgroundTransparency = 1
footer.LayoutOrder = 999
footer.Text = "by azam gantenk  ♥ LOVE"
footer.TextColor3 = Color3.fromRGB(100, 190, 255)
footer.TextSize = 13
footer.Font = Enum.Font.GothamBold
footer.TextXAlignment = Enum.TextXAlignment.Center
footer.Parent = content

local pulse = TweenService:Create(
    footer,
    TweenInfo.new(
        0.8,
        Enum.EasingStyle.Sine,
        Enum.EasingDirection.InOut,
        -1,
        true
    ),
    {
        TextColor3 = Color3.fromRGB(210, 235, 255)
    }
)

pulse:Play()
