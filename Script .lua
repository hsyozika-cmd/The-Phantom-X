--// PHANTOM X - Mobile + Delta Compatible //--

local Players          = game:GetService("Players")
local RunService       = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService     = game:GetService("TweenService")
local LocalPlayer      = Players.LocalPlayer

if LocalPlayer.PlayerGui:FindFirstChild("PhantomX") then
    LocalPlayer.PlayerGui.PhantomX:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "PhantomX"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = LocalPlayer.PlayerGui

local state = {
    noclip   = false,
    speed    = false,
    esp      = false,
    platform = false,
    fly      = false,
    infjump  = false,
    tpclick  = false,
    aimbot   = false,
    speedVal = 60,
}

local character, humanoid, rootPart
local highlights  = {}
local connections = {}
local flyConn     = nil
local flyParts    = {}
local rainbowPart = nil
local minimized   = false
local tpConn      = nil
local platActive  = false
local aimbotConn  = nil

local function getChar()
    character = LocalPlayer.Character
    if not character then return false end
    humanoid  = character:FindFirstChildOfClass("Humanoid")
    rootPart  = character:FindFirstChild("HumanoidRootPart")
    return humanoid ~= nil and rootPart ~= nil
end

getChar()

-- ════════════════════════════════
--  NOTIFY
-- ════════════════════════════════
local function notify(msg, isOn)
    local accent = isOn
        and Color3.fromRGB(0, 220, 130)
        or  Color3.fromRGB(220, 55, 55)

    local toast = Instance.new("Frame")
    toast.Size = UDim2.new(0, 200, 0, 30)
    toast.Position = UDim2.new(0.5, -100, 0, -35)
    toast.BackgroundColor3 = Color3.fromRGB(8, 8, 14)
    toast.BorderSizePixel = 0
    toast.ZIndex = 60
    toast.Parent = ScreenGui
    Instance.new("UICorner", toast).CornerRadius = UDim.new(0, 8)

    local ts = Instance.new("UIStroke")
    ts.Color = accent
    ts.Thickness = 1.4
    ts.Parent = toast

    local dot = Instance.new("Frame")
    dot.Size = UDim2.new(0, 7, 0, 7)
    dot.Position = UDim2.new(0, 10, 0.5, -3)
    dot.BackgroundColor3 = accent
    dot.BorderSizePixel = 0
    dot.ZIndex = 61
    dot.Parent = toast
    Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -26, 1, 0)
    lbl.Position = UDim2.new(0, 24, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = msg
    lbl.TextColor3 = Color3.fromRGB(220, 220, 220)
    lbl.Font = Enum.Font.GothamBold
    lbl.TextScaled = true
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.ZIndex = 61
    lbl.Parent = toast

    TweenService:Create(toast, TweenInfo.new(0.2, Enum.EasingStyle.Back), {
        Position = UDim2.new(0.5, -100, 0, 8)
    }):Play()

    task.delay(2, function()
        if toast and toast.Parent then
            TweenService:Create(toast, TweenInfo.new(0.18), {
                Position = UDim2.new(0.5, -100, 0, -35)
            }):Play()
            task.wait(0.2)
            if toast and toast.Parent then toast:Destroy() end
        end
    end)
end

-- ════════════════════════════════
--  MAIN FRAME
-- ════════════════════════════════
local W, H = 270, 550

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, W, 0, H)
Main.Position = UDim2.new(0.03, 0, 0.06, 0)
Main.BackgroundColor3 = Color3.fromRGB(7, 7, 12)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.ClipsDescendants = true
Main.Parent = ScreenGui
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 18)

local borderStroke = Instance.new("UIStroke")
borderStroke.Thickness = 2.5
borderStroke.Color = Color3.fromRGB(0, 255, 180)
borderStroke.Parent = Main

local scanLine = Instance.new("Frame")
scanLine.Size = UDim2.new(1, 0, 0, 2)
scanLine.Position = UDim2.new(0, 0, 0, 0)
scanLine.BackgroundColor3 = Color3.fromRGB(0, 255, 200)
scanLine.BackgroundTransparency = 0.65
scanLine.BorderSizePixel = 0
scanLine.ZIndex = 10
scanLine.Parent = Main

coroutine.wrap(function()
    while Main and Main.Parent do
        TweenService:Create(scanLine, TweenInfo.new(3, Enum.EasingStyle.Linear), {
            Position = UDim2.new(0, 0, 1, -2)
        }):Play()
        task.wait(3.05)
        scanLine.Position = UDim2.new(0, 0, 0, 0)
    end
end)()

-- Header
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 64)
Header.BackgroundColor3 = Color3.fromRGB(11, 11, 20)
Header.BorderSizePixel = 0
Header.ZIndex = 3
Header.Parent = Main
Instance.new("UICorner", Header).CornerRadius = UDim.new(0, 18)

local accentBar = Instance.new("Frame")
accentBar.Size = UDim2.new(0, 5, 0, 38)
accentBar.Position = UDim2.new(0, 12, 0.5, -19)
accentBar.BackgroundColor3 = Color3.fromRGB(0, 255, 180)
accentBar.BorderSizePixel = 0
accentBar.ZIndex = 4
accentBar.Parent = Header
Instance.new("UICorner", accentBar).CornerRadius = UDim.new(1, 0)

local TitleMain = Instance.new("TextLabel")
TitleMain.Size = UDim2.new(1, -110, 0, 32)
TitleMain.Position = UDim2.new(0, 24, 0, 6)
TitleMain.BackgroundTransparency = 1
TitleMain.Text = "PHANTOM X"
TitleMain.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleMain.Font = Enum.Font.GothamBlack
TitleMain.TextScaled = true
TitleMain.TextXAlignment = Enum.TextXAlignment.Left
TitleMain.ZIndex = 4
TitleMain.Parent = Header

local TitleSub = Instance.new("TextLabel")
TitleSub.Size = UDim2.new(1, -110, 0, 18)
TitleSub.Position = UDim2.new(0, 24, 0, 40)
TitleSub.BackgroundTransparency = 1
TitleSub.Text = "V1.0  |  DELTA MOBILE"
TitleSub.TextColor3 = Color3.fromRGB(0, 210, 150)
TitleSub.Font = Enum.Font.Gotham
TitleSub.TextScaled = true
TitleSub.TextXAlignment = Enum.TextXAlignment.Left
TitleSub.ZIndex = 4
TitleSub.Parent = Header

local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0, 34, 0, 34)
MinBtn.Position = UDim2.new(1, -74, 0.5, -17)
MinBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 32)
MinBtn.Text = "-"
MinBtn.TextColor3 = Color3.fromRGB(180, 180, 180)
MinBtn.Font = Enum.Font.GothamBold
MinBtn.TextScaled = true
MinBtn.BorderSizePixel = 0
MinBtn.ZIndex = 5
MinBtn.Parent = Header
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(0, 8)

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 34, 0, 34)
CloseBtn.Position = UDim2.new(1, -36, 0.5, -17)
CloseBtn.BackgroundColor3 = Color3.fromRGB(160, 20, 20)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextScaled = true
CloseBtn.BorderSizePixel = 0
CloseBtn.ZIndex = 5
CloseBtn.Parent = Header
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 8)

-- ════════════════════════════════
--  SCROLL FRAME
-- ════════════════════════════════
local ScrollFrame = Instance.new("ScrollingFrame")
ScrollFrame.Size = UDim2.new(1, 0, 1, -68)
ScrollFrame.Position = UDim2.new(0, 0, 0, 68)
ScrollFrame.BackgroundTransparency = 1
ScrollFrame.BorderSizePixel = 0
ScrollFrame.ScrollBarThickness = 3
ScrollFrame.ScrollBarImageColor3 = Color3.fromRGB(0, 200, 140)
ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
ScrollFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
ScrollFrame.ScrollingDirection = Enum.ScrollingDirection.Y
ScrollFrame.ZIndex = 3
ScrollFrame.Parent = Main

local UIList = Instance.new("UIListLayout")
UIList.Padding = UDim.new(0, 7)
UIList.HorizontalAlignment = Enum.HorizontalAlignment.Center
UIList.SortOrder = Enum.SortOrder.LayoutOrder
UIList.Parent = ScrollFrame

local UIPad = Instance.new("UIPadding")
UIPad.PaddingTop = UDim.new(0, 10)
UIPad.PaddingBottom = UDim.new(0, 14)
UIPad.Parent = ScrollFrame

local Content = ScrollFrame

-- ════════════════════════════════
--  FÁBRICA BOTONES
-- ════════════════════════════════
local COL_ON   = Color3.fromRGB(0, 200, 120)
local COL_OFF  = Color3.fromRGB(155, 28, 28)
local COL_BASE = Color3.fromRGB(13, 13, 22)

local function MakeToggle(label, icon, order)
    local wrap = Instance.new("Frame")
    wrap.Size = UDim2.new(0, 244, 0, 50)
    wrap.BackgroundColor3 = COL_BASE
    wrap.BorderSizePixel = 0
    wrap.LayoutOrder = order or 0
    wrap.ZIndex = 4
    wrap.Parent = Content
    Instance.new("UICorner", wrap).CornerRadius = UDim.new(0, 12)

    local wStroke = Instance.new("UIStroke")
    wStroke.Color = Color3.fromRGB(28, 28, 46)
    wStroke.Thickness = 1.2
    wStroke.Parent = wrap

    local ico = Instance.new("TextLabel")
    ico.Size = UDim2.new(0, 42, 1, 0)
    ico.Position = UDim2.new(0, 0, 0, 0)
    ico.BackgroundTransparency = 1
    ico.Text = icon
    ico.TextScaled = true
    ico.Font = Enum.Font.GothamBold
    ico.ZIndex = 5
    ico.Parent = wrap

    local nameLbl = Instance.new("TextLabel")
    nameLbl.Size = UDim2.new(1, -104, 1, 0)
    nameLbl.Position = UDim2.new(0, 44, 0, 0)
    nameLbl.BackgroundTransparency = 1
    nameLbl.Text = label
    nameLbl.TextColor3 = Color3.fromRGB(190, 190, 200)
    nameLbl.Font = Enum.Font.GothamSemibold
    nameLbl.TextScaled = true
    nameLbl.TextXAlignment = Enum.TextXAlignment.Left
    nameLbl.ZIndex = 5
    nameLbl.Parent = wrap

    local pill = Instance.new("Frame")
    pill.Size = UDim2.new(0, 52, 0, 26)
    pill.Position = UDim2.new(1, -60, 0.5, -13)
    pill.BackgroundColor3 = COL_OFF
    pill.BorderSizePixel = 0
    pill.ZIndex = 5
    pill.Parent = wrap
    Instance.new("UICorner", pill).CornerRadius = UDim.new(1, 0)

    local pillTxt = Instance.new("TextLabel")
    pillTxt.Size = UDim2.new(1, 0, 1, 0)
    pillTxt.BackgroundTransparency = 1
    pillTxt.Text = "OFF"
    pillTxt.TextColor3 = Color3.fromRGB(255, 255, 255)
    pillTxt.Font = Enum.Font.GothamBold
    pillTxt.TextScaled = true
    pillTxt.ZIndex = 6
    pillTxt.Parent = pill

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 1, 0)
    btn.BackgroundTransparency = 1
    btn.Text = ""
    btn.ZIndex = 7
    btn.Parent = wrap

    local function setActive(on)
        TweenService:Create(pill, TweenInfo.new(0.15), {
            BackgroundColor3 = on and COL_ON or COL_OFF
        }):Play()
        TweenService:Create(wStroke, TweenInfo.new(0.15), {
            Color = on and COL_ON or Color3.fromRGB(28, 28, 46)
        }):Play()
        pillTxt.Text = on and "ON" or "OFF"
        nameLbl.TextColor3 = on
            and Color3.fromRGB(255, 255, 255)
            or  Color3.fromRGB(190, 190, 200)
    end

    return btn, setActive
end

local function MakeSep(order)
    local s = Instance.new("Frame")
    s.Size = UDim2.new(0, 244, 0, 1)
    s.BackgroundColor3 = Color3.fromRGB(25, 25, 42)
    s.BorderSizePixel = 0
    s.LayoutOrder = order
    s.Parent = Content
end

-- ════════════════════════════════
--  CREAR BOTONES
-- ════════════════════════════════
local noclipBtn,   setNoclip   = MakeToggle("Noclip",          "👻", 1)
local speedBtn,    setSpeed    = MakeToggle("Speed",           "⚡", 2)
local flyBtn,      setFly      = MakeToggle("Fly",             "🕊", 3)
local infJumpBtn,  setInfJump  = MakeToggle("Infinite Jump",   "🔁", 4)
local tpClickBtn,  setTpClick  = MakeToggle("TP Click",        "🎯", 5)
local aimbotBtn,   setAimbot   = MakeToggle("Aimbot",          "🎮", 6)
MakeSep(7)
local espBtn,      setESP      = MakeToggle("ESP",             "👁", 8)
local platformBtn, setPlatform = MakeToggle("Plataforma Neon", "🟢", 9)
MakeSep(10)

local spdLabel = Instance.new("TextLabel")
spdLabel.Size = UDim2.new(0, 244, 0, 18)
spdLabel.BackgroundTransparency = 1
spdLabel.Text = "VELOCIDAD"
spdLabel.TextColor3 = Color3.fromRGB(0, 210, 150)
spdLabel.Font = Enum.Font.GothamBold
spdLabel.TextScaled = true
spdLabel.LayoutOrder = 11
spdLabel.Parent = Content

local spdRow = Instance.new("Frame")
spdRow.Size = UDim2.new(0, 244, 0, 46)
spdRow.BackgroundTransparency = 1
spdRow.LayoutOrder = 12
spdRow.Parent = Content

local function SBtn(t, x, col)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0, 42, 1, 0)
    b.Position = UDim2.new(0, x, 0, 0)
    b.BackgroundColor3 = col
    b.Text = t
    b.TextColor3 = Color3.fromRGB(255, 255, 255)
    b.Font = Enum.Font.GothamBold
    b.TextScaled = true
    b.BorderSizePixel = 0
    b.Parent = spdRow
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 10)
    return b
end

local minusBtn = SBtn("-", 0,   Color3.fromRGB(130, 22, 22))
local plusBtn  = SBtn("+", 200, Color3.fromRGB(22, 110, 60))

local speedBox = Instance.new("TextBox")
speedBox.Size = UDim2.new(0, 150, 1, 0)
speedBox.Position = UDim2.new(0, 46, 0, 0)
speedBox.BackgroundColor3 = COL_BASE
speedBox.Text = tostring(state.speedVal)
speedBox.TextColor3 = Color3.fromRGB(0, 230, 160)
speedBox.Font = Enum.Font.GothamBold
speedBox.TextScaled = true
speedBox.BorderSizePixel = 0
speedBox.Parent = spdRow
Instance.new("UICorner", speedBox).CornerRadius = UDim.new(0, 10)
local sbs = Instance.new("UIStroke")
sbs.Color = Color3.fromRGB(0, 140, 90)
sbs.Thickness = 1
sbs.Parent = speedBox

MakeSep(13)

local cred = Instance.new("TextLabel")
cred.Size = UDim2.new(0, 244, 0, 20)
cred.BackgroundTransparency = 1
cred.Text = "Phantom X V1.0  |  Delta Android"
cred.TextColor3 = Color3.fromRGB(36, 36, 56)
cred.Font = Enum.Font.Gotham
cred.TextScaled = true
cred.LayoutOrder = 14
cred.Parent = Content

-- ════════════════════════════════
--  SPEED HELPERS
-- ════════════════════════════════
local function applySpeed(v)
    state.speedVal = math.clamp(v, 16, 500)
    speedBox.Text = tostring(state.speedVal)
    if state.speed and humanoid then
        humanoid.WalkSpeed = state.speedVal
    end
end

speedBox.FocusLost:Connect(function()
    applySpeed(tonumber(speedBox.Text) or state.speedVal)
end)
minusBtn.MouseButton1Click:Connect(function() applySpeed(state.speedVal - 5) end)
plusBtn.MouseButton1Click:Connect(function()  applySpeed(state.speedVal + 5) end)

-- ════════════════════════════════
--  MINIMIZAR / CERRAR
-- ════════════════════════════════
MinBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    TweenService:Create(Main, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {
        Size = UDim2.new(0, W, 0, minimized and 66 or H)
    }):Play()
    ScrollFrame.Visible = not minimized
    MinBtn.Text = minimized and "^" or "-"
end)

CloseBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- ════════════════════════════════
--  FLY
-- ════════════════════════════════
local function cleanFly()
    if flyConn then flyConn:Disconnect(); flyConn = nil end
    for _, v in pairs(flyParts) do
        pcall(function() v:Destroy() end)
    end
    flyParts = {}
    if humanoid then
        humanoid.WalkSpeed = state.speed and state.speedVal or 16
    end
end

local function enableFly()
    if not getChar() then return end
    cleanFly()

    local bv = Instance.new("BodyVelocity")
    bv.MaxForce = Vector3.new(1e6, 1e6, 1e6)
    bv.P = 10000
    bv.Velocity = Vector3.zero
    bv.Parent = rootPart
    table.insert(flyParts, bv)

    local bg = Instance.new("BodyGyro")
    bg.MaxTorque = Vector3.new(1e6, 1e6, 1e6)
    bg.P = 10000
    bg.D = 100
    bg.CFrame = rootPart.CFrame
    bg.Parent = rootPart
    table.insert(flyParts, bg)

    humanoid.WalkSpeed = 0

    local flyUp   = false
    local flyDown = false

    local upBtn = Instance.new("TextButton")
    upBtn.Size = UDim2.new(0, 65, 0, 65)
    upBtn.Position = UDim2.new(0.87, 0, 0.50, 0)
    upBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 90)
    upBtn.Text = "^"
    upBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    upBtn.Font = Enum.Font.GothamBlack
    upBtn.TextScaled = true
    upBtn.BorderSizePixel = 0
    upBtn.ZIndex = 20
    upBtn.Parent = ScreenGui
    Instance.new("UICorner", upBtn).CornerRadius = UDim.new(0, 14)

    local downBtn = Instance.new("TextButton")
    downBtn.Size = UDim2.new(0, 65, 0, 65)
    downBtn.Position = UDim2.new(0.87, 0, 0.62, 0)
    downBtn.BackgroundColor3 = Color3.fromRGB(150, 25, 25)
    downBtn.Text = "v"
    downBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    downBtn.Font = Enum.Font.GothamBlack
    downBtn.TextScaled = true
    downBtn.BorderSizePixel = 0
    downBtn.ZIndex = 20
    downBtn.Parent = ScreenGui
    Instance.new("UICorner", downBtn).CornerRadius = UDim.new(0, 14)

    table.insert(flyParts, upBtn)
    table.insert(flyParts, downBtn)

    upBtn.MouseButton1Down:Connect(function()   flyUp   = true  end)
    upBtn.MouseButton1Up:Connect(function()     flyUp   = false end)
    downBtn.MouseButton1Down:Connect(function() flyDown = true  end)
    downBtn.MouseButton1Up:Connect(function()   flyDown = false end)

    flyConn = RunService.Heartbeat:Connect(function()
        if not state.fly then cleanFly(); return end
        if not rootPart or not rootPart.Parent then return end

        local spd  = state.speed and state.speedVal or 60
        local mDir = humanoid.MoveDirection
        local vel  = Vector3.new(mDir.X, 0, mDir.Z) * spd

        if flyUp   then vel = vel + Vector3.new(0, spd * 0.55, 0) end
        if flyDown then vel = vel - Vector3.new(0, spd * 0.55, 0) end

        bv.Velocity = vel

        local cam  = workspace.CurrentCamera
        local look = Vector3.new(
            cam.CFrame.LookVector.X, 0, cam.CFrame.LookVector.Z
        )
        if look.Magnitude > 0.01 then
            bg.CFrame = CFrame.new(rootPart.Position, rootPart.Position + look)
        end
    end)
end

-- ════════════════════════════════
--  TP CLICK
-- ════════════════════════════════
local function enableTPClick()
    if tpConn then tpConn:Disconnect(); tpConn = nil end
    tpConn = UserInputService.InputBegan:Connect(function(input, gpe)
        if gpe then return end
        if input.UserInputType ~= Enum.UserInputType.MouseButton1
        and input.UserInputType ~= Enum.UserInputType.Touch then return end
        if not getChar() then return end

        local cam = workspace.CurrentCamera
        local unitRay = cam:ScreenPointToRay(input.Position.X, input.Position.Y)

        local rayParams = RaycastParams.new()
        rayParams.FilterDescendantsInstances = {character}
        rayParams.FilterType = Enum.RaycastFilterType.Exclude

        local result = workspace:Raycast(
            unitRay.Origin,
            unitRay.Direction * 1000,
            rayParams
        )

        if result then
            rootPart.CFrame = CFrame.new(result.Position + Vector3.new(0, 3, 0))
        end
    end)
end

local function disableTPClick()
    if tpConn then tpConn:Disconnect(); tpConn = nil end
end

-- ════════════════════════════════
--  AIMBOT
-- ════════════════════════════════
local function getClosestPlayer()
    local cam = workspace.CurrentCamera
    local screenCenter = Vector2.new(
        cam.ViewportSize.X / 2,
        cam.ViewportSize.Y / 2
    )

    local closest     = nil
    local closestDist = math.huge

    for _, plr in pairs(Players:GetPlayers()) do
        if plr == LocalPlayer then continue end
        if not plr.Character then continue end

        local targetRoot = plr.Character:FindFirstChild("HumanoidRootPart")
        local targetHum  = plr.Character:FindFirstChildOfClass("Humanoid")
        if not targetRoot or not targetHum then continue end
        if targetHum.Health <= 0 then continue end

        -- Convertir posición 3D a pantalla
        local screenPos, onScreen = cam:WorldToScreenPoint(targetRoot.Position)
        if not onScreen then continue end

        local dist = Vector2.new(screenPos.X, screenPos.Y) - screenCenter
        local mag  = dist.Magnitude

        if mag < closestDist then
            closestDist = mag
            closest = plr
        end
    end

    return closest
end

local function enableAimbot()
    if aimbotConn then aimbotConn:Disconnect(); aimbotConn = nil end

    aimbotConn = RunService.Heartbeat:Connect(function()
        if not state.aimbot then
            if aimbotConn then aimbotConn:Disconnect(); aimbotConn = nil end
            return
        end

        local target = getClosestPlayer()
        if not target or not target.Character then return end

        -- Apuntar a la cabeza
