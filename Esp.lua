
-- PLAYER ESP
-- LocalScript: StarterPlayerScripts

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local ESPEnabled = true
local ESPObjects = {}

-- UI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "PlayerESP"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(220, 125)
Main.Position = UDim2.new(0, 25, 0.35, 0)
Main.BackgroundColor3 = Color3.fromRGB(22, 22, 30)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Parent = ScreenGui

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 12)
Corner.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 40)
Title.BackgroundTransparency = 1
Title.Text = "PLAYER ESP"
Title.TextColor3 = Color3.fromRGB(255,255,255)
Title.TextSize = 18
Title.Font = Enum.Font.GothamBold
Title.Parent = Main

local Toggle = Instance.new("TextButton")
Toggle.Size = UDim2.new(0.85, 0, 0, 42)
Toggle.Position = UDim2.new(0.075, 0, 0, 58)
Toggle.BackgroundColor3 = Color3.fromRGB(30, 170, 110)
Toggle.TextColor3 = Color3.new(1,1,1)
Toggle.Text = "ESP: ON"
Toggle.TextSize = 15
Toggle.Font = Enum.Font.GothamBold
Toggle.Parent = Main

local ButtonCorner = Instance.new("UICorner")
ButtonCorner.CornerRadius = UDim.new(0, 8)
ButtonCorner.Parent = Toggle

-- ESP
local function RemoveESP(player)
    if ESPObjects[player] then
        ESPObjects[player]:Destroy()
        ESPObjects[player] = nil
    end
end

local function CreateESP(player)
    if player == LocalPlayer then return end

    RemoveESP(player)

    local character = player.Character
    if not character then return end

    local head = character:FindFirstChild("Head")
    if not head then return end

    local Billboard = Instance.new("BillboardGui")
    Billboard.Name = "PlayerTag"
    Billboard.Size = UDim2.fromOffset(180, 45)
    Billboard.StudsOffset = Vector3.new(0, 2.5, 0)
    Billboard.AlwaysOnTop = true
    Billboard.Adornee = head
    Billboard.Enabled = ESPEnabled
    Billboard.Parent = ScreenGui

    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.fromScale(1, 1)
    Label.BackgroundTransparency = 1
    Label.Text = player.Name
    Label.TextColor3 = Color3.fromRGB(255, 255, 255)
    Label.TextStrokeTransparency = 0.2
    Label.TextSize = 14
    Label.Font = Enum.Font.GothamBold
    Label.Parent = Billboard

    ESPObjects[player] = Billboard
end

local function Refresh()
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            if ESPEnabled then
                CreateESP(player)
            else
                RemoveESP(player)
            end
        end
    end
end

Toggle.MouseButton1Click:Connect(function()
    ESPEnabled = not ESPEnabled
    Toggle.Text = ESPEnabled and "ESP: ON" or "ESP: OFF"
    Toggle.BackgroundColor3 = ESPEnabled
        and Color3.fromRGB(30, 170, 110)
        or Color3.fromRGB(170, 55, 65)
    Refresh()
end)

Players.PlayerAdded:Connect(function(player)
    player.CharacterAdded:Connect(function()
        task.wait(1)
        if ESPEnabled then
            CreateESP(player)
        end
    end)
end)

Players.PlayerRemoving:Connect(RemoveESP)

for _, player in ipairs(Players:GetPlayers()) do
    player.CharacterAdded:Connect(function()
        task.wait(1)
        if ESPEnabled then
            CreateESP(player)
        end
    end)
end

Refresh()
