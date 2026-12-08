-- Delta Roblox Executor GUI (Vietnamese) with ESP, Aimbot, and FOV

local Delta = loadstring(game:HttpGet("https://api.roblox.com/asset/?id=117635551&version=1"))()

local ScreenGui = Instance.new("ScreenGui")
local Frame = Instance.new("Frame")
local TextLabel = Instance.new("TextLabel")
local ToggleButtonGui = Instance.new("TextButton")
local ToggleButtonEsp = Instance.new("TextButton")
local ToggleButtonAimbot = Instance.new("TextButton")
local FovSlider = Instance.new("TextBox")

-- Create the main Frame and its children
ScreenGui.Parent = game.Players.LocalPlayer.PlayerGui
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

Frame.Parent = ScreenGui
Frame.BackgroundColor3 = Color3.new(0.105882, 0.105882, 0.105882)
Frame.Position = UDim2.new(0.25, 0, 0.25, 0)
Frame.Size = UDim2.new(0, 300, 0, 250)
Frame.Active = true
Frame.Draggable = true
Frame.Selectable = true

TextLabel.Parent = Frame
TextLabel.BackgroundColor3 = Color3.new(1, 1, 1)
TextLabel.BackgroundTransparency = 1
TextLabel.Size = UDim2.new(1, 0, 0, 50)
TextLabel.Font = Enum.Font.SourceSans
TextLabel.TextColor3 = Color3.new(1, 1, 1)
TextLabel.TextSize = 24
TextLabel.TextXAlignment = Enum.TextXAlignment.Center
TextLabel.TextYAlignment = Enum.TextYAlignment.Center
TextLabel.Text = "Delta GUI"
TextLabel.TextStrokeColor3 = Color3.new(0, 0, 0)
TextLabel.TextStrokeTransparency = 0.5
TextLabel.TextStrokeWidth = 2

ToggleButtonGui.Parent = Frame
ToggleButtonGui.BackgroundColor3 = Color3.new(0.333333, 0.333333, 0.333333)
ToggleButtonGui.Size = UDim2.new(1, 0, 0, 50)
ToggleButtonGui.Font = Enum.Font.SourceSans
ToggleButtonGui.FontSize = " Heritage"
ToggleButtonGui.TextColor3 = Color3.new(1, 1, 1)
ToggleButtonGui.TextSize = 24
ToggleButtonGui.Text = "Bật/Tắt Giao Diện"
ToggleButtonGui.TextStrokeColor3 = Color3.new(0, 0, 0)
ToggleButtonGui.TextStrokeTransparency = 0.5
ToggleButtonGui.TextStrokeWidth = 2

ToggleButtonEsp.Parent = Frame
ToggleButtonEsp.BackgroundColor3 = Color3.new(0.333333, 0.333333, 0.333333)
ToggleButtonEsp.Position = UDim2.new(0, 0, 0, 50)
ToggleButtonEsp.Size = UDim2.new(1, 0, 0, 50)
ToggleButtonEsp.Font = Enum.Font.SourceSans
ToggleButtonEsp.FontSize = " Heritage"
ToggleButtonEsp.TextColor3 = Color3.new(1, 1, 1)
ToggleButtonEsp.TextSize = 24
ToggleButtonEsp.Text = "Bật/Tắt ESP"
ToggleButtonEsp.TextStrokeColor3 = Color3.new(0, 0, 0)
ToggleButtonEsp.TextStrokeTransparency = 0.5
ToggleButtonEsp.TextStrokeWidth = 2

ToggleButtonAimbot.Parent = Frame
ToggleButtonAimbot.BackgroundColor3 = Color3.new(0.333333, 0.333333, 0.333333)
ToggleButtonAimbot.Position = UDim2.new(0, 0, 0, 100)
ToggleButtonAimbot.Size = UDim2.new(1, 0, 0, 50)
ToggleButtonAimbot.Font = Enum.Font.SourceSans
ToggleButtonAimbot.FontSize = " Heritage"
ToggleButtonAimbot.TextColor3 = Color3.new(1, 1, 1)
ToggleButtonAimbot.TextSize = 24
ToggleButtonAimbot.Text = "Bật/Tắt Aimbot"
ToggleButtonAimbot.TextStrokeColor3 = Color3.new(0, 0, 0)
ToggleButtonAimbot.TextStrokeTransparency = 0.5
ToggleButtonAimbot.TextStrokeWidth = 2

FovSlider.Parent = Frame
FovSlider.Position = UDim2.new(0, 0, 0, 200)
FovSlider.Size = UDim2.new(1, 0, 0, 50)
FovSlider.Font = Enum.Font.SourceSans
FovSlider.FontSize = " Heritage"
FovSlider.TextColor3 = Color3.new(1, 1, 1)
FovSlider.TextSize = 24
FovSlider.Text = "FOV: 70"
FovSlider.TextStrokeColor3 = Color3.new(0, 0, 0)
FovSlider.TextStrokeTransparency = 0.5
FovSlider.TextStrokeWidth = 2
FovSlider.BackgroundTransparency = 1

local espEnabled = false
local aimbotEnabled = false
local fov = 70

-- Toggle GUI visibility
ToggleButtonGui.MouseButton1Down:Connect(function()
    if Frame.Visible then
        Frame.Visible = false
    else
        Frame.Visible = true
    end
end)

-- Toggle ESP on/off
ToggleButtonEsp.MouseButton1Down:Connect(function()
    espEnabled = not espEnabled
    if espEnabled then
        for _, player in ipairs(game:GetService("Players"):GetPlayers()) do
            if player ~= game.Players.LocalPlayer and player.Character and player.Character:FindFirstChild("Humanoid") and player.Character.Humanoid.Health > 0 then
                for _, part in ipairs(player.Character:GetDescendants()) do
                    if part:IsA("BasePart") then
                        addEsp(part)
                    end
                end
            end
        end
    else
        removeEsp()
    end
end)

-- Toggle Aimbot on/off
ToggleButtonAimbot.MouseButton1Down:Connect(function()
    aimbotEnabled = not aimbotEnabled
end)

-- Add ESP to a part
local espParts = {}

local function addEsp(part)
    local box = Instance.new("BoxHandleAdornment", workspace)
    box.AlwaysOnTop = true
    box.Size = part.Size
    box.Color3 = Color3.new(1, 0, 0)
    box.Transparency = 0.5
    box.Adornee = part

    local text = Instance.new("TextLabel", workspace)
    text.Text = part.Parent.Name
    text.Size = UDim2.new(1, 0, 0, 50)
    text.TextColor3 = Color3.new(1, 1, 1)
    text.TextSize = 24
    text.BackgroundTransparency = 1
    text.TextStrokeColor3 = Color3.new(0, 0, 0)
    text.TextStrokeTransparency = 0.5
    text.TextStrokeWidth = 2
    text.TextXAlignment = Enum.TextXAlignment.Center
    text.TextYAlignment = Enum.TextYAlignment.Center
    text.Adornee = part

    table.insert(espParts, {box, text})
end

-- Remove all ESP from the workspace
local function removeEsp()
    for _, esp in ipairs(espParts) do
        esp[1]:Destroy()
        esp[2]:Destroy()
    end
    espParts = {}
end

-- Get the closest target for Aimbot
local function getClosestTarget()
    local closestDistance = math.huge
    local closestTarget

    for _, player in ipairs(game:GetService("Players"):GetPlayers()) do
        if player ~= game.Players.LocalPlayer and player.Character and player.Character:FindFirstChild("Humanoid") and player.Character.Humanoid.Health > 0 then
            local humanoidRootPart = player.Character.HumanoidRootPart
            local distance = (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - humanoidRootPart.Position).Magnitude

            if distance < closestDistance then
                closestDistance = distance
                closestTarget = humanoidRootPart
            end
        end
    end

    return closestTarget
end

-- Update FOV when the slider's focus is lost
FovSlider.FocusLost:Connect(function()
    local newFov = tonumber(FovSlider.Text:match("%d+"))
    if newFov then
        fov = newFov
        workspace.CurrentCamera.FieldOfView = fov
        FovSlider.Text = "FOV: " .. fov
    else
        FovSlider.Text = "FOV: 70"
        workspace.CurrentCamera.FieldOfView = 70
    end
end)

-- Stepped loop for Aimbot
game:GetService("RunService").Stepped:Connect(function()
    if aimbotEnabled then
        local targetPart = getClosestTarget()
        if targetPart then
            local aimVector = targetPart.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position
            local aimDirection = aimVector.Unit
            local targetCFrame = CFrame.new(game.Players.LocalPlayer.Character.HumanoidRootPart.Position, game.Players.LocalPlayer.Character.HumanoidRootPart.Position + aimDirection)

            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = targetCFrame
        end
    end
end)
