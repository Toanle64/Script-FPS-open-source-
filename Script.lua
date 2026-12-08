local Delta = loadstring(game:HttpGet("https://api.roblox.com/asset/?id=117635551&version=1"))()

local ScreenGui = Instance.new("ScreenGui")
local Frame = Instance.new("Frame")
local TextLabel = Instance.new("TextLabel")
local ToggleButtonGui = Instance.new("TextButton")
local ToggleButtonEsp = Instance.new("TextButton")
local ToggleButtonAimbot = Instance.new("TextButton")

ScreenGui.Parent = game.Players.LocalPlayer.PlayerGui
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

Frame.Parent = ScreenGui
Frame.BackgroundColor3 = Color3.new(0.105882, 0.105882, 0.105882)
Frame.Position = UDim2.new(0.25, 0, 0.25, 0)
Frame.Size = UDim2.new(0, 300, 0, 200)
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

local espEnabled = false
local aimbotEnabled = false

local function toggleGui()
    if Frame.Visible then
        Frame.Visible = false
    else
        Frame.Visible = true
    end
end

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

-- ESP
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

local function removeEsp(part)
    for _, esp in ipairs(espParts) do
        if esp[1].Adornee == part and esp[2].Adornee == part then
            esp[1]:Destroy()
            esp[2]:Destroy()
            table.remove(espParts, esp)
            break
        end
    end
end

local function toggleEsp()
    espEnabled = not espEnabled
    if espEnabled then
        for _, player in ipairs(Players:GetPlayers()) do
            if player ~= Players.LocalPlayer then
                for _, part in ipairs(player.Character:GetDescendants()) do
                    if part:IsA("BasePart") then
                        addEsp(part)
                    end
                end
            end
        end
    else
        for _, esp in ipairs(espParts) do
            esp[1]:Destroy()
            esp[2]:Destroy()
        end
        espParts = {}
    end
end

-- Aimbot
local aimPart = Players.LocalPlayer.Character.HumanoidRootPart

local function getClosestTarget()
    local closestDistance = math.huge
    local closestTarget

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= Players.LocalPlayer and player.Character and player.Character:FindFirstChild("Humanoid") and player.Character.Humanoid.Health > 0 then
            local humanoidRootPart = player.Character.HumanoidRootPart
            local distance = (aimPart.Position - humanoidRootPart.Position).Magnitude

            if distance < closestDistance then
                closestDistance = distance
                closestTarget = humanoidRootPart
            end
        end
    end

    return closestTarget
end

local targetPart

local function toggleAimbot()
    aimbotEnabled = not aimbotEnabled
    if aimbotEnabled then
        targetPart = getClosestTarget()
    else
        targetPart = nil
    end
end

ToggleButtonGui.MouseButton1Down:Connect(toggleGui)
ToggleButtonEsp.MouseButton1Down:Connect(toggleEsp)
ToggleButtonAimbot.MouseButton1Down:Connect(toggleAimbot)

RunService.Stepped:Connect(function()
    if aimbotEnabled and targetPart then
        local aimVector = targetPart.Position - aimPart.Position
        local aimDirection = aimVector.Unit
        local targetCFrame = CFrame.new(aimPart.Position, aimPart.Position + aimDirection)

        aimPart.CFrame = targetCFrame
    end
end)
