local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")

-- ====================== SUA INTRO ORIGINAL (SEM MUDANÇA) ======================
local TEMPO_NA_TELA = 3
local DISCORD_LINK = "https://discord.gg/AwvY9XBRG"

pcall(function()
    if setclipboard then setclipboard(DISCORD_LINK) elseif toclipboard then toclipboard(DISCORD_LINK) end
end)

local ScreenGuiIntro = Instance.new("ScreenGui")
ScreenGuiIntro.Name = "OblivionIntro"
ScreenGuiIntro.Parent = game:GetService("CoreGui")

local Frame = Instance.new("Frame", ScreenGuiIntro)
Frame.Size = UDim2.new(1,0,1,0)
Frame.BackgroundColor3 = Color3.fromRGB(20,5,5)

local UIGradient = Instance.new("UIGradient", Frame)
UIGradient.Color = ColorSequence.new{ColorSequenceKeypoint.new(0, Color3.fromRGB(40,0,0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(0,0,0))}

local LogoCorner = Instance.new("ImageLabel")
LogoCorner.Name = "LogoCorner"
LogoCorner.Parent = Frame
LogoCorner.Size = UDim2.new(0, 60, 0, 60)
LogoCorner.Position = UDim2.new(1, -70, 0, 10)
LogoCorner.BackgroundTransparency = 1
LogoCorner.Image = "rbxassetid://125845067585359"
LogoCorner.ScaleType = Enum.ScaleType.Fit
LogoCorner.ZIndex = 999
LogoCorner.ImageTransparency = 1

local Corner = Instance.new("UICorner", LogoCorner)
Corner.CornerRadius = UDim.new(1, 0)

task.spawn(function()
    task.wait(0.2)
    TweenService:Create(LogoCorner, TweenInfo.new(1), {ImageTransparency = 0}):Play()
end)

local Sound = Instance.new("Sound", Frame)
Sound.SoundId = "rbxassetid://9118823102"
Sound.Volume = 2
Sound:Play()

local Title = Instance.new("TextLabel", Frame)
Title.AnchorPoint = Vector2.new(0.5,0.5)
Title.Position = UDim2.new(0.5,0,0.4,30)
Title.Size = UDim2.new(0.8,0,0,80)
Title.BackgroundTransparency = 1
Title.Text = "CILIUS HUB"
Title.TextColor3 = Color3.fromRGB(255, 40, 40)
Title.TextScaled = true
Title.Font = Enum.Font.GothamBlack
Title.TextTransparency = 1

local Glow = Title:Clone()
Glow.Parent = Frame
Glow.TextColor3 = Color3.fromRGB(180, 0, 0)
Glow.TextTransparency = 1

local Status = Instance.new("TextLabel", Frame)
Status.AnchorPoint = Vector2.new(0.5,0.5)
Status.Position = UDim2.new(0.5,0,0.52,30)
Status.Size = UDim2.new(0.8,0,0,30)
Status.BackgroundTransparency = 1
Status.Text = "Loading script..."
Status.TextColor3 = Color3.fromRGB(200,200,200)
Status.TextScaled = true
Status.Font = Enum.Font.Gotham
Status.TextTransparency = 1

local JoinText = Instance.new("TextLabel", Frame)
JoinText.AnchorPoint = Vector2.new(0.5,0.5)
JoinText.Position = UDim2.new(0.5,0,0.68,30)
JoinText.Size = UDim2.new(0.8,0,0,30)
JoinText.BackgroundTransparency = 1
JoinText.Text = "Join the Discord (link copiado)"
JoinText.TextColor3 = Color3.fromRGB(255, 140, 140)
JoinText.TextScaled = true
JoinText.Font = Enum.Font.GothamBold
JoinText.TextTransparency = 1

local Link = Instance.new("TextLabel", Frame)
Link.AnchorPoint = Vector2.new(0.5,0.5)
Link.Position = UDim2.new(0.5,0,0.74,30)
Link.Size = UDim2.new(0.8,0,0,25)
Link.BackgroundTransparency = 1
Link.Text = DISCORD_LINK
Link.TextColor3 = Color3.fromRGB(255, 100, 100)
Link.TextScaled = true
Link.Font = Enum.Font.Gotham
Link.TextTransparency = 1

local Powered = Instance.new("TextLabel", Frame)
Powered.AnchorPoint = Vector2.new(0.5,0.5)
Powered.Position = UDim2.new(0.5,0,0.9,0)
Powered.Size = UDim2.new(0.8,0,0,20)
Powered.BackgroundTransparency = 1
Powered.Text = "Powered by Cilius System"
Powered.TextColor3 = Color3.fromRGB(180, 60, 60)
Powered.TextScaled = true
Powered.Font = Enum.Font.Gotham
Powered.TextTransparency = 1

TweenService:Create(Title, TweenInfo.new(1), {Position = UDim2.new(0.5,0,0.4,0), TextTransparency = 0}):Play()
TweenService:Create(Glow, TweenInfo.new(1), {Position = UDim2.new(0.5,0,0.4,0), TextTransparency = 0.5}):Play()

task.wait(0.8)
for i = 1,5 do
    Title.Position = Title.Position + UDim2.new(0, math.random(-2,2), 0, math.random(-2,2))
    task.wait(0.03)
end
task.wait(0.3)

TweenService:Create(Status, TweenInfo.new(1), {Position = UDim2.new(0.5,0,0.52,0), TextTransparency = 0}):Play()
task.wait(0.5)

TweenService:Create(JoinText, TweenInfo.new(1), {Position = UDim2.new(0.5,0,0.68,0), TextTransparency = 0}):Play()
TweenService:Create(Link, TweenInfo.new(1), {Position = UDim2.new(0.5,0,0.74,0), TextTransparency = 0}):Play()
TweenService:Create(Powered, TweenInfo.new(1), {TextTransparency = 0}):Play()

TweenService:Create(Glow, TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {TextTransparency = 0.8}):Play()

task.wait(1.5)
Status.Text = "Loaded successfully"

task.wait(TEMPO_NA_TELA)

TweenService:Create(Frame, TweenInfo.new(1), {BackgroundTransparency = 1}):Play()
TweenService:Create(Title, TweenInfo.new(1), {TextTransparency = 1}):Play()
TweenService:Create(Glow, TweenInfo.new(1), {TextTransparency = 1}):Play()
TweenService:Create(Status, TweenInfo.new(1), {TextTransparency = 1}):Play()
TweenService:Create(JoinText, TweenInfo.new(1), {TextTransparency = 1}):Play()
TweenService:Create(Link, TweenInfo.new(1), {TextTransparency = 1}):Play()
TweenService:Create(Powered, TweenInfo.new(1), {TextTransparency = 1}):Play()
TweenService:Create(LogoCorner, TweenInfo.new(1), {ImageTransparency = 1}):Play()

task.wait(1)
ScreenGuiIntro:Destroy()

-- ====================== KEY SYSTEM ======================
local KeyGui = Instance.new("ScreenGui")
KeyGui.Name = "CiliusKeySystem"
KeyGui.ResetOnSpawn = false
KeyGui.Parent = playerGui

local KeyFrame = Instance.new("Frame")
KeyFrame.Size = UDim2.new(0, 420, 0, 280)
KeyFrame.Position = UDim2.new(0.5, -210, 0.5, -140)
KeyFrame.BackgroundColor3 = Color3.fromRGB(25, 5, 5)
KeyFrame.Parent = KeyGui

local KeyCorner = Instance.new("UICorner", KeyFrame)
KeyCorner.CornerRadius = UDim.new(0, 14)

local KeyGradient = Instance.new("UIGradient", KeyFrame)
KeyGradient.Color = ColorSequence.new{ColorSequenceKeypoint.new(0, Color3.fromRGB(50, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(15, 0, 0))}

local KeyTitle = Instance.new("TextLabel")
KeyTitle.Size = UDim2.new(1, 0, 0, 60)
KeyTitle.BackgroundTransparency = 1
KeyTitle.Text = "CILIUS HUB"
KeyTitle.TextColor3 = Color3.fromRGB(255, 40, 40)
KeyTitle.TextScaled = true
KeyTitle.Font = Enum.Font.GothamBlack
KeyTitle.Parent = KeyFrame

local KeyGlow = KeyTitle:Clone()
KeyGlow.TextColor3 = Color3.fromRGB(180, 0, 0)
KeyGlow.TextTransparency = 0.5
KeyGlow.ZIndex = -1
KeyGlow.Parent = KeyFrame

local KeyLabel = Instance.new("TextLabel")
KeyLabel.Size = UDim2.new(1, 0, 0, 30)
KeyLabel.Position = UDim2.new(0, 0, 0, 70)
KeyLabel.BackgroundTransparency = 1
KeyLabel.Text = "Key System"
KeyLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
KeyLabel.TextScaled = true
KeyLabel.Font = Enum.Font.GothamSemibold
KeyLabel.Parent = KeyFrame

local KeyBox = Instance.new("TextBox")
KeyBox.Size = UDim2.new(0.85, 0, 0, 45)
KeyBox.Position = UDim2.new(0.075, 0, 0, 120)
KeyBox.BackgroundColor3 = Color3.fromRGB(45, 10, 10)
KeyBox.PlaceholderText = "Cole sua key aqui ..."
KeyBox.TextColor3 = Color3.new(1,1,1)
KeyBox.TextScaled = true
KeyBox.Font = Enum.Font.Gotham
KeyBox.Parent = KeyFrame

local BoxCorner = Instance.new("UICorner", KeyBox)
BoxCorner.CornerRadius = UDim.new(0, 8)

local SubmitBtn = Instance.new("TextButton")
SubmitBtn.Size = UDim2.new(0.4, 0, 0, 50)
SubmitBtn.Position = UDim2.new(0.3, 0, 0, 185)
SubmitBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
SubmitBtn.Text = "Verificar Key"
SubmitBtn.TextColor3 = Color3.new(1,1,1)
SubmitBtn.TextScaled = true
SubmitBtn.Font = Enum.Font.GothamBold
SubmitBtn.Parent = KeyFrame

local SubmitCorner = Instance.new("UICorner", SubmitBtn)
SubmitCorner.CornerRadius = UDim.new(0, 10)

local SaveBtn = Instance.new("TextButton")
SaveBtn.Size = UDim2.new(0.4, 0, 0, 35)
SaveBtn.Position = UDim2.new(0.3, 0, 0, 240)
SaveBtn.BackgroundColor3 = Color3.fromRGB(140, 0, 0)
SaveBtn.Text = "💾 Salvar Config"
SaveBtn.TextColor3 = Color3.new(1,1,1)
SaveBtn.TextScaled = true
SaveBtn.Font = Enum.Font.Gotham
SaveBtn.Parent = KeyFrame

local SaveCorner = Instance.new("UICorner", SaveBtn)
SaveCorner.CornerRadius = UDim.new(0, 8)

local KeyStatus = Instance.new("TextLabel")
KeyStatus.Size = UDim2.new(1, 0, 0, 20)
KeyStatus.Position = UDim2.new(0, 0, 1, -25)
KeyStatus.BackgroundTransparency = 1
KeyStatus.Text = ""
KeyStatus.TextColor3 = Color3.fromRGB(255, 100, 100)
KeyStatus.TextScaled = true
KeyStatus.Font = Enum.Font.Gotham
KeyStatus.Parent = KeyFrame

-- ====================== INTERFACE PRINCIPAL ======================
local MainGui = Instance.new("ScreenGui")
MainGui.Name = "CiliusHub"
MainGui.ResetOnSpawn = false
MainGui.Enabled = false
MainGui.Parent = playerGui

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 460, 0, 480)  -- aumentei um pouco a altura
MainFrame.Position = UDim2.new(0.5, -230, 0.5, -240)
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 5, 5)
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = MainGui

local MainCorner = Instance.new("UICorner", MainFrame)
MainCorner.CornerRadius = UDim.new(0, 16)

local MainGradient = Instance.new("UIGradient", MainFrame)
MainGradient.Color = ColorSequence.new{ColorSequenceKeypoint.new(0, Color3.fromRGB(50, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(15, 0, 0))}

local MainTitle = Instance.new("TextLabel")
MainTitle.Size = UDim2.new(1, 0, 0, 50)
MainTitle.BackgroundTransparency = 1
MainTitle.Text = "CILIUS HUB"
MainTitle.TextColor3 = Color3.fromRGB(255, 40, 40)
MainTitle.TextScaled = true
MainTitle.Font = Enum.Font.GothamBlack
MainTitle.Parent = MainFrame

local PlayerLabel = Instance.new("TextLabel")
PlayerLabel.Size = UDim2.new(1, 0, 0, 30)
PlayerLabel.Position = UDim2.new(0, 0, 0, 55)
PlayerLabel.BackgroundTransparency = 1
PlayerLabel.TextScaled = true
PlayerLabel.Font = Enum.Font.GothamBold

if player.Name == "phelipeksksksksksk7" then
    PlayerLabel.Text = "Bem vindo ADM"
    PlayerLabel.TextColor3 = Color3.fromRGB(255, 50, 50)
else
    PlayerLabel.Text = "Jogador: " .. player.Name
    PlayerLabel.TextColor3 = Color3.fromRGB(255, 120, 120)
end
PlayerLabel.Parent = MainFrame

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 45, 0, 45)
CloseBtn.Position = UDim2.new(1, -55, 0, 15)
CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Color3.new(1,1,1)
CloseBtn.TextScaled = true
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.Parent = MainFrame

Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(1,0)

local Content = Instance.new("Frame")
Content.Size = UDim2.new(1, -40, 1, -120)
Content.Position = UDim2.new(0, 20, 0, 95)
Content.BackgroundTransparency = 1
Content.Parent = MainFrame

-- ==================== PAINEL DE VELOCIDADE ====================
local SpeedFrame = Instance.new("Frame")
SpeedFrame.Size = UDim2.new(1, 0, 0, 110)
SpeedFrame.Position = UDim2.new(0, 0, 0, 10)
SpeedFrame.BackgroundColor3 = Color3.fromRGB(35, 10, 10)
SpeedFrame.Parent = Content

Instance.new("UICorner", SpeedFrame).CornerRadius = UDim.new(0, 12)

local SpeedTitle = Instance.new("TextLabel")
SpeedTitle.Size = UDim2.new(1, 0, 0, 30)
SpeedTitle.BackgroundTransparency = 1
SpeedTitle.Text = "Painel de Velocidade"
SpeedTitle.TextColor3 = Color3.fromRGB(255, 60, 60)
SpeedTitle.TextScaled = true
SpeedTitle.Font = Enum.Font.GothamBold
SpeedTitle.Parent = SpeedFrame

local SpeedSlider = Instance.new("TextBox")
SpeedSlider.Size = UDim2.new(0.7, 0, 0, 40)
SpeedSlider.Position = UDim2.new(0.15, 0, 0, 50)
SpeedSlider.BackgroundColor3 = Color3.fromRGB(50, 15, 15)
SpeedSlider.Text = "16"
SpeedSlider.TextColor3 = Color3.new(1,1,1)
SpeedSlider.TextScaled = true
SpeedSlider.Font = Enum.Font.Gotham
SpeedSlider.Parent = SpeedFrame

Instance.new("UICorner", SpeedSlider).CornerRadius = UDim.new(0, 8)

local SpeedValue = Instance.new("TextLabel")
SpeedValue.Size = UDim2.new(0.15, 0, 0, 40)
SpeedValue.Position = UDim2.new(0.85, 0, 0, 50)
SpeedValue.BackgroundTransparency = 1
SpeedValue.Text = "x1"
SpeedValue.TextColor3 = Color3.fromRGB(0, 255, 80)
SpeedValue.TextScaled = true
SpeedValue.Font = Enum.Font.GothamBold
SpeedValue.Parent = SpeedFrame

local currentSpeed = 16
SpeedSlider.FocusLost:Connect(function()
    local num = tonumber(SpeedSlider.Text)
    if num then
        currentSpeed = num
        if humanoid then humanoid.WalkSpeed = currentSpeed end
        SpeedValue.Text = "x" .. math.floor(currentSpeed / 16)
    end
end)

-- ==================== INFINITY JUMP ====================
local InfJumpFrame = Instance.new("Frame")
InfJumpFrame.Size = UDim2.new(1, 0, 0, 80)
InfJumpFrame.Position = UDim2.new(0, 0, 0, 130)
InfJumpFrame.BackgroundColor3 = Color3.fromRGB(35, 10, 10)
InfJumpFrame.Parent = Content

Instance.new("UICorner", InfJumpFrame).CornerRadius = UDim.new(0, 12)

local InfTitle = Instance.new("TextLabel")
InfTitle.Size = UDim2.new(1, 0, 0, 30)
InfTitle.BackgroundTransparency = 1
InfTitle.Text = "Infinity Jump"
InfTitle.TextColor3 = Color3.fromRGB(255, 60, 60)
InfTitle.TextScaled = true
InfTitle.Font = Enum.Font.GothamBold
InfTitle.Parent = InfJumpFrame

local InfToggle = Instance.new("TextButton")
InfToggle.Size = UDim2.new(0.5, 0, 0, 45)
InfToggle.Position = UDim2.new(0.25, 0, 0, 35)
InfToggle.BackgroundColor3 = Color3.fromRGB(50, 10, 10)
InfToggle.Text = "OFF"
InfToggle.TextColor3 = Color3.new(1,1,1)
InfToggle.TextScaled = true
InfToggle.Font = Enum.Font.GothamBold
InfToggle.Parent = InfJumpFrame

Instance.new("UICorner", InfToggle).CornerRadius = UDim.new(0, 10)

local infinityJumpEnabled = false
local jumpConnection

InfToggle.MouseButton1Click:Connect(function()
    infinityJumpEnabled = not infinityJumpEnabled
    InfToggle.Text = infinityJumpEnabled and "ON" or "OFF"
    InfToggle.BackgroundColor3 = infinityJumpEnabled and Color3.fromRGB(0, 170, 60) or Color3.fromRGB(50, 10, 10)

    if infinityJumpEnabled then
        jumpConnection = UserInputService.JumpRequest:Connect(function()
            if humanoid then humanoid:ChangeState(Enum.HumanoidStateType.Jumping) end
        end)
    else
        if jumpConnection then jumpConnection:Disconnect() jumpConnection = nil end
    end
end)

-- ==================== AIMBOT + AIM FOV ====================
local AimbotFrame = Instance.new("Frame")
AimbotFrame.Size = UDim2.new(1, 0, 0, 160)
AimbotFrame.Position = UDim2.new(0, 0, 0, 220)
AimbotFrame.BackgroundColor3 = Color3.fromRGB(35, 10, 10)
AimbotFrame.Parent = Content

Instance.new("UICorner", AimbotFrame).CornerRadius = UDim.new(0, 12)

local AimbotTitle = Instance.new("TextLabel")
AimbotTitle.Size = UDim2.new(1, 0, 0, 30)
AimbotTitle.BackgroundTransparency = 1
AimbotTitle.Text = "Aim Bot"
AimbotTitle.TextColor3 = Color3.fromRGB(255, 60, 60)
AimbotTitle.TextScaled = true
AimbotTitle.Font = Enum.Font.GothamBold
AimbotTitle.Parent = AimbotFrame

local AimbotToggle = Instance.new("TextButton")
AimbotToggle.Size = UDim2.new(0.5, 0, 0, 45)
AimbotToggle.Position = UDim2.new(0.25, 0, 0, 40)
AimbotToggle.BackgroundColor3 = Color3.fromRGB(50, 10, 10)
AimbotToggle.Text = "OFF"
AimbotToggle.TextColor3 = Color3.new(1,1,1)
AimbotToggle.TextScaled = true
AimbotToggle.Font = Enum.Font.GothamBold
AimbotToggle.Parent = AimbotFrame

Instance.new("UICorner", AimbotToggle).CornerRadius = UDim.new(0, 10)

local FOVTitle = Instance.new("TextLabel")
FOVTitle.Size = UDim2.new(1, 0, 0, 25)
FOVTitle.Position = UDim2.new(0, 0, 0, 95)
FOVTitle.BackgroundTransparency = 1
FOVTitle.Text = "Aim FOV"
FOVTitle.TextColor3 = Color3.fromRGB(255, 100, 100)
FOVTitle.TextScaled = true
FOVTitle.Font = Enum.Font.Gotham
FOVTitle.Parent = AimbotFrame

local FOVSlider = Instance.new("TextBox")
FOVSlider.Size = UDim2.new(0.7, 0, 0, 35)
FOVSlider.Position = UDim2.new(0.15, 0, 0, 120)
FOVSlider.BackgroundColor3 = Color3.fromRGB(50, 15, 15)
FOVSlider.Text = "120"
FOVSlider.TextColor3 = Color3.new(1,1,1)
FOVSlider.TextScaled = true
FOVSlider.Font = Enum.Font.Gotham
FOVSlider.Parent = AimbotFrame

Instance.new("UICorner", FOVSlider).CornerRadius = UDim.new(0, 8)

local currentFOV = 120
local aimbotEnabled = false
local aimbotConnection

local function GetClosestPlayer()
    local closest = nil
    local shortestDistance = currentFOV
    
    for _, otherPlayer in ipairs(Players:GetPlayers()) do
        if otherPlayer ~= player and otherPlayer.Character and otherPlayer.Character:FindFirstChild("HumanoidRootPart") then
            local root = otherPlayer.Character.HumanoidRootPart
            local screenPos, onScreen = workspace.CurrentCamera:WorldToViewportPoint(root.Position)
            if onScreen then
                local distance = (Vector2.new(screenPos.X, screenPos.Y) - Vector2.new(workspace.CurrentCamera.ViewportSize.X/2, workspace.CurrentCamera.ViewportSize.Y/2)).Magnitude
                if distance < shortestDistance then
                    shortestDistance = distance
                    closest = root
                end
            end
        end
    end
    return closest
end

AimbotToggle.MouseButton1Click:Connect(function()
    aimbotEnabled = not aimbotEnabled
    AimbotToggle.Text = aimbotEnabled and "ON" or "OFF"
    AimbotToggle.BackgroundColor3 = aimbotEnabled and Color3.fromRGB(0, 170, 60) or Color3.fromRGB(50, 10, 10)

    if aimbotEnabled then
        aimbotConnection = RunService.RenderStepped:Connect(function()
            local target = GetClosestPlayer()
            if target then
                local camera = workspace.CurrentCamera
                camera.CFrame = CFrame.lookAt(camera.CFrame.Position, target.Position)
            end
        end)
    else
        if aimbotConnection then
            aimbotConnection:Disconnect()
            aimbotConnection = nil
        end
    end
end)

FOVSlider.FocusLost:Connect(function()
    local num = tonumber(FOVSlider.Text)
    if num then
        currentFOV = math.clamp(num, 10, 500)
        FOVSlider.Text = tostring(currentFOV)
    end
end)

-- ====================== LÓGICA DA KEY ======================
local correctKey = "CILIUS2026"

local function CheckKey()
    if KeyBox.Text == correctKey then
        KeyStatus.Text = "Key correta! Abrindo hub..."
        KeyStatus.TextColor3 = Color3.fromRGB(0, 255, 100)
        task.wait(1)
        KeyGui:Destroy()
        
        MainGui.Enabled = true
        MainFrame.Size = UDim2.new(0, 420, 0, 420)
        TweenService:Create(MainFrame, TweenInfo.new(0.6, Enum.EasingStyle.Back), {Size = UDim2.new(0, 460, 0, 480)}):Play()
    else
        KeyStatus.Text = "Key inválida!"
        KeyStatus.TextColor3 = Color3.fromRGB(255, 80, 80)
    end
end

SubmitBtn.MouseButton1Click:Connect(CheckKey)
KeyBox.FocusLost:Connect(function(enter) if enter then CheckKey() end end)

SaveBtn.MouseButton1Click:Connect(function()
    KeyStatus.Text = "Config salva!"
    KeyStatus.TextColor3 = Color3.fromRGB(255, 180, 100)
end)

CloseBtn.MouseButton1Click:Connect(function()
    MainGui:Destroy()
end)

-- ====================== INICIAR ======================
task.wait(1.2)
