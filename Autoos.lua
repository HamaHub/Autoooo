-- Services
local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- Destroy previous UI instances cleanly
if PlayerGui:FindFirstChild("HamaHubPremiumNotice") then
    PlayerGui.HamaHubPremiumNotice:Destroy()
end

-- ScreenGui Container
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "HamaHubPremiumNotice"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.Parent = PlayerGui

-- Dark Blurred Background Canvas
local BackgroundDim = Instance.new("Frame")
BackgroundDim.Name = "BackgroundDim"
BackgroundDim.Size = UDim2.new(1, 0, 1, 0)
BackgroundDim.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
BackgroundDim.BackgroundTransparency = 1
BackgroundDim.Parent = ScreenGui

-- Main Premium Card Frame
local MainCard = Instance.new("Frame")
MainCard.Name = "MainCard"
MainCard.Size = UDim2.new(0, 460, 0, 210)
MainCard.Position = UDim2.new(0.5, -230, 0.5, -105)
MainCard.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
MainCard.BackgroundTransparency = 0.15
MainCard.BorderSizePixel = 0
MainCard.ClipsDescendants = true
MainCard.Parent = ScreenGui

-- Rounded Sleek Corners
local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 16)
UICorner.Parent = MainCard

-- Glowing Neon-White Outline
local BorderGlow = Instance.new("UIStroke")
BorderGlow.Color = Color3.fromRGB(255, 255, 255)
BorderGlow.Thickness = 2
BorderGlow.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
BorderGlow.Parent = MainCard

-- Top Warning Banner Tag
local TagLabel = Instance.new("TextLabel")
TagLabel.Name = "TagLabel"
TagLabel.Size = UDim2.new(1, 0, 0, 35)
TagLabel.Position = UDim2.new(0, 0, 0, 15)
TagLabel.BackgroundTransparency = 1
TagLabel.Text = "⚠️ SYSTEM STATUS ALERT ⚠️"
TagLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TagLabel.TextSize = 14
TagLabel.Font = Enum.Font.RobotoMono
TagLabel.TextWrapped = true
TagLabel.Parent = MainCard

-- Red Close Button (Says "CLOSE")
local CloseButton = Instance.new("TextButton")
CloseButton.Name = "CloseButton"
CloseButton.Size = UDim2.new(0, 65, 0, 28) -- Adjusted width to fit text perfectly
CloseButton.Position = UDim2.new(1, -80, 0, 15)
CloseButton.BackgroundColor3 = Color3.fromRGB(180, 40, 40) -- Crimson Red
CloseButton.Text = "CLOSE"
CloseButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseButton.TextSize = 12
CloseButton.Font = Enum.Font.GothamBold
CloseButton.Parent = MainCard

-- Round Close Button Corners
local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 6)
CloseCorner.Parent = CloseButton

-- Close Button Stroke / Border
local CloseStroke = Instance.new("UIStroke")
CloseStroke.Color = Color3.fromRGB(255, 80, 80) -- Bright Red edge
CloseStroke.Thickness = 1
CloseStroke.Parent = CloseButton

-- Divider Line
local Line = Instance.new("Frame")
Line.Name = "Line"
Line.Size = UDim2.new(0, 380, 0, 1)
Line.Position = UDim2.new(0.5, -190, 0, 55)
Line.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Line.BackgroundTransparency = 0.7
Line.BorderSizePixel = 0
Line.Parent = MainCard

-- Core Notice Message
local MessageLabel = Instance.new("TextLabel")
MessageLabel.Name = "MessageLabel"
MessageLabel.Size = UDim2.new(1, -40, 0, 110)
MessageLabel.Position = UDim2.new(0, 20, 0, 70)
MessageLabel.BackgroundTransparency = 1
MessageLabel.Text = "AUTO STEAL WORKS ONLY ON SCREEN\n\n<font color='#A5A5A5'>[ MENU IS CURRENTLY BROKEN ]</font>"
MessageLabel.RichText = true
MessageLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
MessageLabel.TextSize = 22
MessageLabel.Font = Enum.Font.GothamBold
MessageLabel.TextWrapped = true
MessageLabel.TextXAlignment = Enum.TextXAlignment.Center
MessageLabel.TextYAlignment = Enum.TextYAlignment.Center
MessageLabel.Parent = MainCard

-- Setup Dynamic Animation Properties
MainCard.Size = UDim2.new(0, 0, 0, 0)
MainCard.Position = UDim2.new(0.5, 0, 0.5, 0)

-- Smooth Tween Animations
local tweenDimIn = TweenService:Create(BackgroundDim, TweenInfo.new(0.3), {BackgroundTransparency = 0.5})
local tweenCardIn = TweenService:Create(MainCard, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
    Size = UDim2.new(0, 460, 0, 210),
    Position = UDim2.new(0.5, -230, 0.5, -105)
})

local tweenDimOut = TweenService:Create(BackgroundDim, TweenInfo.new(0.3), {BackgroundTransparency = 1})
local tweenCardOut = TweenService:Create(MainCard, TweenInfo.new(0.4, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {
    Size = UDim2.new(0, 0, 0, 0),
    Position = UDim2.new(0.5, 0, 0.5, 0)
})

-- Handle Border Pulsing Glow Effect
local pulsing = true
task.spawn(function()
    while pulsing do
        local fadeOut = TweenService:Create(BorderGlow, TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {Thickness = 1})
        fadeOut:Play()
        fadeOut.Completed:Wait()
        if not pulsing then break end
        local fadeIn = TweenService:Create(BorderGlow, TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {Thickness = 3})
        fadeIn:Play()
        fadeIn.Completed:Wait()
    end
end)

-- Function to handle screen removal animations cleanly
local isClosing = false
local function closeMenu()
    if isClosing then return end
    isClosing = true
    pulsing = false
    
    tweenDimOut:Play()
    tweenCardOut:Play()
    tweenCardOut.Completed:Wait()
    
    ScreenGui:Destroy() -- Fully wipes from game memory
end

-- Close Button Interactions (Mobile Feedback)
CloseButton.MouseButton1Down:Connect(function()
    TweenService:Create(CloseButton, TweenInfo.new(0.1), {BackgroundColor3 = Color3.fromRGB(120, 20, 20)}):Play()
end)

CloseButton.MouseButton1Click:Connect(closeMenu)

-- Execution Sequence
task.spawn(function()
    tweenDimIn:Play()
    tweenCardIn:Play()
    tweenCardIn.Completed:Wait()
    
    -- Stays open for exactly 2 seconds unless closed earlier manually
    local elapsed = 0
    while elapsed < 2.0 and not isClosing do
        task.wait(0.1)
        elapsed = elapsed + 0.1
    end
    
    if not isClosing then
        closeMenu()
    end
end)
