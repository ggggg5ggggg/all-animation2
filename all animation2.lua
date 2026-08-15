local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

if LocalPlayer.PlayerGui:FindFirstChild("DeltaAnimFixGui") then
    LocalPlayer.PlayerGui.DeltaAnimFixGui:Destroy()
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "DeltaAnimFixGui"
screenGui.ResetOnSpawn = false
screenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 180, 0, 240)
frame.Position = UDim2.new(0.1, 0, 0.2, 0)
frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
frame.Active = true
frame.Draggable = true
frame.Parent = screenGui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 35)
title.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
title.Text = "Анимации (Fix)"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextSize = 14
title.Font = Enum.Font.SourceSansBold
title.Parent = frame

local scroll = Instance.new("ScrollingFrame")
scroll.Size = UDim2.new(1, -10, 1, -45)
scroll.Position = UDim2.new(0, 5, 0, 40)
scroll.BackgroundTransparency = 1
scroll.CanvasSize = UDim2.new(0, 0, 0, 270)
scroll.ScrollBarThickness = 5
scroll.Parent = frame

local layout = Instance.new("UIListLayout")
layout.Parent = scroll
layout.Padding = UDim.new(0, 5)

local anims = {
    {"Zombie", "rbxassetid://616154705"},
    {"Mage", "rbxassetid://708553116"},
    {"Ninja", "rbxassetid://658877028"},
    {"Robot", "rbxassetid://616088211"},
    {"Superhero", "rbxassetid://616117082"},
    {"Levitation", "rbxassetid://616008936"},
    {"Cartoony", "rbxassetid://742638842"}
}

local currentTrack = nil

local function forcePlayAnimation(animId)
    local char = LocalPlayer.Character
    if not char then return end
    local humanoid = char:FindFirstChildOfClass("Humanoid")
    if not humanoid then return end

    -- Останавливаем предыдущую анимацию, если она была
    if currentTrack then
        currentTrack:Stop()
    end

    -- 1. Подменяем ID в стандартном скрипте Animate
    local animate = char:FindFirstChild("Animate")
    if animate and animate:FindFirstChild("walk") then
        local walkAnim = animate.walk:FindFirstChildOfClass("Animation")
        if walkAnim then
            walkAnim.AnimationId = animId
        end
    end

    -- 2. Принудительно создаем и проигрываем трек с высоким приоритетом
    local newAnim = Instance.new("Animation")
    newAnim.AnimationId = animId
    
    currentTrack = humanoid:LoadAnimation(newAnim)
    currentTrack.Priority = Enum.AnimationPriority.Action -- Заставляет анимацию перекрывать «полет»
    currentTrack:Play()
end

for _, data in ipairs(anims) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 30)
    btn.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
    btn.Text = data[1]
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextSize = 13
    btn.Font = Enum.Font.SourceSans
    btn.Parent = scroll

    btn.MouseButton1Click:Connect(function()
        forcePlayAnimation(data[2])
    end)
end
