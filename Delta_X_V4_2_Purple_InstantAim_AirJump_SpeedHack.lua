--[[
    DELTA X V4.2 PURPLE
    FULL PROJECT
    ESP + AIM + WALL CHECK
    RESIZABLE MOBILE GUI
]]

-- SERVICES
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local LP = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local PG = LP:WaitForChild("PlayerGui")

-- CLEANUP
local old = PG:FindFirstChild("DeltaXV42")
if old then old:Destroy() end

-- CONFIG
local Config = {
    ESP = true,
    Names = true,
    Health = true,
    Distance = true,
    TeamCheck = false,
    MaxDistance = 1500,

    AimEnabled = false,
    AimFOV = 250,
    AimPart = "Head",

    AirStrafeEnabled = false,
    AirStrafeSpeed = 28,

    WeakFlyEnabled = false,
    WeakFlySpeed = 18,

    AirJumpEnabled = false,
    SpeedHackEnabled = false,
    SpeedHackSpeed = 32,
}

local FlyUpHeld = false
local FlyDownHeld = false
local MobileFlyUp = false


-- COLORS
local PURPLE = Color3.fromRGB(155, 75, 255)
local DARK = Color3.fromRGB(13, 11, 20)
local PANEL = Color3.fromRGB(24, 20, 34)
local ELEMENT = Color3.fromRGB(39, 31, 54)
local WHITE = Color3.fromRGB(245, 240, 255)
local GREEN = Color3.fromRGB(55, 255, 85)

-- GUI
local GUI = Instance.new("ScreenGui")
GUI.Name = "DeltaXV42"
GUI.ResetOnSpawn = false
GUI.DisplayOrder = 999
GUI.Parent = PG

-- MAIN
local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(370, 460)
Main.Position = UDim2.new(0.5, -185, 0.5, -230)
Main.BackgroundColor3 = DARK
Main.BorderSizePixel = 0
Main.Active = true
Main.ClipsDescendants = true
Main.Parent = GUI

Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 12)

local Outline = Instance.new("UIStroke")
Outline.Color = PURPLE
Outline.Thickness = 1.5
Outline.Parent = Main

-- HEADER
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 48)
Header.BackgroundColor3 = PANEL
Header.BorderSizePixel = 0
Header.Parent = Main

local Logo = Instance.new("TextLabel")
Logo.Size = UDim2.new(1, -85, 1, 0)
Logo.Position = UDim2.fromOffset(14, 0)
Logo.BackgroundTransparency = 1
Logo.Text = "✦ DELTA X V4.2"
Logo.TextColor3 = WHITE
Logo.TextSize = 17
Logo.Font = Enum.Font.GothamBold
Logo.TextXAlignment = Enum.TextXAlignment.Left
Logo.Parent = Header

local Close = Instance.new("TextButton")
Close.Size = UDim2.fromOffset(32, 30)
Close.Position = UDim2.new(1, -40, 0, 9)
Close.BackgroundColor3 = Color3.fromRGB(120, 35, 65)
Close.Text = "X"
Close.TextColor3 = WHITE
Close.Font = Enum.Font.GothamBold
Close.TextSize = 14
Close.Parent = Header

Instance.new("UICorner", Close).CornerRadius = UDim.new(0, 7)

-- OPEN BUTTON
local Open = Instance.new("TextButton")
Open.Size = UDim2.fromOffset(90, 38)
Open.Position = UDim2.new(0, 12, 0.5, -19)
Open.BackgroundColor3 = Color3.fromRGB(65, 30, 105)
Open.Text = "✦ DELTA"
Open.TextColor3 = WHITE
Open.TextSize = 13
Open.Font = Enum.Font.GothamBold
Open.Visible = false
Open.Active = true
Open.Parent = GUI

Instance.new("UICorner", Open).CornerRadius = UDim.new(0, 9)

Close.Activated:Connect(function()
    Main.Visible = false
    Open.Visible = true
end)

Open.Activated:Connect(function()
    Main.Visible = true
    Open.Visible = false
end)

-- DRAG
local function MakeDraggable(object, handle)
    local dragging = false
    local startPosition
    local startPoint
    local activeInput

    handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            activeInput = input
            startPoint = input.Position
            startPosition = object.Position
        end
    end)

    UIS.InputChanged:Connect(function(input)
        if not dragging then return end

        if input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch then

            if activeInput.UserInputType == Enum.UserInputType.Touch
            and input ~= activeInput then
                return
            end

            local delta = input.Position - startPoint

            object.Position = UDim2.new(
                startPosition.X.Scale,
                startPosition.X.Offset + delta.X,
                startPosition.Y.Scale,
                startPosition.Y.Offset + delta.Y
            )
        end
    end)

    UIS.InputEnded:Connect(function(input)
        if input == activeInput then
            dragging = false
            activeInput = nil
        elseif input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)
end

MakeDraggable(Main, Header)
MakeDraggable(Open, Open)

-- RESIZE
local Resize = Instance.new("TextButton")
Resize.Size = UDim2.fromOffset(28, 28)
Resize.Position = UDim2.new(1, -29, 1, -29)
Resize.BackgroundColor3 = PURPLE
Resize.Text = "◢"
Resize.TextColor3 = WHITE
Resize.TextSize = 17
Resize.Parent = Main

local resizing = false
local resizeInput
local resizeStart
local sizeStart

Resize.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        resizing = true
        resizeInput = input
        resizeStart = input.Position
        sizeStart = Main.AbsoluteSize
    end
end)

UIS.InputChanged:Connect(function(input)
    if not resizing then return end

    if input.UserInputType == Enum.UserInputType.MouseMovement
    or input.UserInputType == Enum.UserInputType.Touch then

        if resizeInput.UserInputType == Enum.UserInputType.Touch
        and input ~= resizeInput then
            return
        end

        local delta = input.Position - resizeStart

        Main.Size = UDim2.fromOffset(
            math.clamp(sizeStart.X + delta.X, 300, 650),
            math.clamp(sizeStart.Y + delta.Y, 320, 750)
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input == resizeInput then
        resizing = false
        resizeInput = nil
    elseif input.UserInputType == Enum.UserInputType.MouseButton1 then
        resizing = false
    end
end)

-- TABS
local Tabs = Instance.new("Frame")
Tabs.Size = UDim2.new(1, -16, 0, 40)
Tabs.Position = UDim2.fromOffset(8, 55)
Tabs.BackgroundTransparency = 1
Tabs.Parent = Main

local TabLayout = Instance.new("UIListLayout")
TabLayout.FillDirection = Enum.FillDirection.Horizontal
TabLayout.Padding = UDim.new(0, 6)
TabLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
TabLayout.Parent = Tabs

-- CONTENT
local Content = Instance.new("Frame")
Content.Position = UDim2.fromOffset(10, 103)
Content.Size = UDim2.new(1, -20, 1, -115)
Content.BackgroundTransparency = 1
Content.Parent = Main

local Pages = {}

local function CreatePage(name)
    local page = Instance.new("ScrollingFrame")
    page.Name = name
    page.Size = UDim2.fromScale(1, 1)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 3
    page.ScrollBarImageColor3 = PURPLE
    page.Visible = false
    page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    page.CanvasSize = UDim2.new(0, 0, 0, 0)
    page.Parent = Content

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 8)
    layout.Parent = page

    Pages[name] = page
    return page
end

local function SwitchTab(name)
    for pageName, page in pairs(Pages) do
        page.Visible = pageName == name
    end

    for _, child in ipairs(Tabs:GetChildren()) do
        if child:IsA("TextButton") then
            child.BackgroundColor3 = child.Name == name and PURPLE or ELEMENT
        end
    end
end

local function CreateTab(name)
    local button = Instance.new("TextButton")
    button.Name = name
    button.Size = UDim2.new(0.25, -6, 1, 0)
    button.BackgroundColor3 = ELEMENT
    button.Text = name
    button.TextColor3 = WHITE
    button.TextSize = 12
    button.Font = Enum.Font.GothamBold
    button.Parent = Tabs

    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 7)

    button.Activated:Connect(function()
        SwitchTab(name)
    end)
end

local AimPage = CreatePage("AIM")
local VisualPage = CreatePage("VISUALS")
local SettingsPage = CreatePage("SETTINGS")
local MicsPage = CreatePage("MICS")

CreateTab("AIM")
CreateTab("VISUALS")
CreateTab("SETTINGS")
CreateTab("MICS")

SwitchTab("AIM")

-- UI HELPERS
local function Section(parent, title)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -5, 0, 27)
    label.BackgroundTransparency = 1
    label.Text = "  " .. title
    label.TextColor3 = Color3.fromRGB(190, 135, 255)
    label.TextSize = 13
    label.Font = Enum.Font.GothamBold
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = parent
end

local function MakeButton(parent, text, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -5, 0, 38)
    button.BackgroundColor3 = ELEMENT
    button.Text = text
    button.TextColor3 = WHITE
    button.TextSize = 13
    button.Font = Enum.Font.Gotham
    button.Parent = parent

    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 7)

    button.Activated:Connect(callback)
    return button
end

local function Toggle(parent, title, key)
    local button

    local function Update()
        button.Text = title .. "    " .. (Config[key] and "ON" or "OFF")
        button.BackgroundColor3 = Config[key] and Color3.fromRGB(65, 35, 95) or ELEMENT
    end

    button = MakeButton(parent, "", function()
        Config[key] = not Config[key]
        Update()
    end)

    Update()
end

local function Slider(parent, title, key, min, max, step)
    local wrap = Instance.new("Frame")
    wrap.Size = UDim2.new(1, -5, 0, 52)
    wrap.BackgroundColor3 = ELEMENT
    wrap.BorderSizePixel = 0
    wrap.Parent = parent
    Instance.new("UICorner", wrap).CornerRadius = UDim.new(0, 7)

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -16, 0, 22)
    label.Position = UDim2.fromOffset(8, 2)
    label.BackgroundTransparency = 1
    label.TextColor3 = WHITE
    label.TextSize = 12
    label.Font = Enum.Font.Gotham
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = wrap

    local track = Instance.new("TextButton")
    track.Size = UDim2.new(1, -20, 0, 10)
    track.Position = UDim2.fromOffset(10, 32)
    track.BackgroundColor3 = DARK
    track.Text = ""
    track.AutoButtonColor = false
    track.Parent = wrap
    Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)

    local fill = Instance.new("Frame")
    fill.BackgroundColor3 = PURPLE
    fill.BorderSizePixel = 0
    fill.Parent = track
    Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

    local knob = Instance.new("Frame")
    knob.Size = UDim2.fromOffset(14, 14)
    knob.AnchorPoint = Vector2.new(0.5, 0.5)
    knob.Position = UDim2.new(0, 0, 0.5, 0)
    knob.BackgroundColor3 = WHITE
    knob.Parent = track
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    local dragging = false
    local function SetFromX(x)
        local width = math.max(track.AbsoluteSize.X, 1)
        local alpha = math.clamp((x - track.AbsolutePosition.X) / width, 0, 1)
        local raw = min + (max - min) * alpha
        Config[key] = math.clamp(math.floor(raw / step + 0.5) * step, min, max)
        local progress = (Config[key] - min) / (max - min)
        fill.Size = UDim2.new(progress, 0, 1, 0)
        knob.Position = UDim2.new(progress, 0, 0.5, 0)
        label.Text = title .. ": " .. tostring(Config[key])
    end

    track.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            SetFromX(input.Position.X)
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch) then
            SetFromX(input.Position.X)
        end
    end)
    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)

    local initialProgress = (Config[key] - min) / (max - min)
    fill.Size = UDim2.new(initialProgress, 0, 1, 0)
    knob.Position = UDim2.new(initialProgress, 0, 0.5, 0)
    label.Text = title .. ": " .. tostring(Config[key])
end

-- AIM PAGE
Section(AimPage, "AIMBOT SETTINGS")

Toggle(AimPage, "Aimbot", "AimEnabled")
Toggle(AimPage, "Team Check", "TeamCheck")

Slider(AimPage, "FOV", "AimFOV", 50, 300, 25)



local PartButton
PartButton = MakeButton(AimPage, "", function()
    Config.AimPart = Config.AimPart == "Head" and "HumanoidRootPart" or "Head"
    PartButton.Text = "Aim Part: " .. Config.AimPart
end)

PartButton.Text = "Aim Part: " .. Config.AimPart

-- VISUALS PAGE
Section(VisualPage, "FULL BODY ESP")

Toggle(VisualPage, "Master ESP", "ESP")
Toggle(VisualPage, "Player Names", "Names")
Toggle(VisualPage, "Health", "Health")
Toggle(VisualPage, "Distance", "Distance")

Slider(VisualPage, "Max Distance", "MaxDistance", 250, 3000, 250)

-- MICS PAGE
Section(MicsPage, "MOVEMENT")

Toggle(MicsPage, "Air Strafe", "AirStrafeEnabled")
Slider(MicsPage, "Air Strafe Speed", "AirStrafeSpeed", 10, 60, 5)

Toggle(MicsPage, "Weak Fly", "WeakFlyEnabled")
Slider(MicsPage, "Weak Fly Speed", "WeakFlySpeed", 8, 30, 2)

Toggle(MicsPage, "Air Jump", "AirJumpEnabled")
Toggle(MicsPage, "Speed Hack", "SpeedHackEnabled")
Slider(MicsPage, "Speed", "SpeedHackSpeed", 16, 100, 1)

Section(MicsPage, "FLY CONTROLS")
MakeButton(MicsPage, "Hold to Fly Up (mobile)", function()
    MobileFlyUp = not MobileFlyUp
end)

MakeButton(MicsPage, "Stop Vertical Fly", function()
    MobileFlyUp = false
    FlyUpHeld = false
    FlyDownHeld = false
end)

Section(SettingsPage, "INTERFACE SETTINGS")

MakeButton(SettingsPage, "Close Menu", function()
    Main.Visible = false
    Open.Visible = true
end)

MakeButton(SettingsPage, "Reset Window Size", function()
    Main.Size = UDim2.fromOffset(370, 460)
end)

MakeButton(SettingsPage, "Reset Position", function()
    Main.Position = UDim2.new(0.5, -185, 0.5, -230)
end)

MakeButton(SettingsPage, "Disable Aimbot", function()
    Config.AimEnabled = false
end)

-- FOV CIRCLE
local FOV = Instance.new("Frame")
FOV.Name = "DeltaFOV"
FOV.AnchorPoint = Vector2.new(0.5, 0.5)
FOV.Position = UDim2.fromScale(0.5, 0.5)
FOV.Size = UDim2.fromOffset(300, 300)
FOV.BackgroundTransparency = 1
FOV.Visible = false
FOV.Parent = GUI

Instance.new("UICorner", FOV).CornerRadius = UDim.new(1, 0)

local FOVStroke = Instance.new("UIStroke")
FOVStroke.Color = PURPLE
FOVStroke.Thickness = 1.5
FOVStroke.Parent = FOV

-- WALL CHECK
local function IsVisible(targetPart)
    if not targetPart then return false end

    local character = LP.Character
    if not character then return false end

    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = {character}
    params.IgnoreWater = true

    local origin = Camera.CFrame.Position
    local direction = targetPart.Position - origin
    local result = workspace:Raycast(origin, direction, params)

    return result ~= nil and result.Instance:IsDescendantOf(targetPart.Parent)
end

-- FULL BODY ESP
local ESPObjects = {}

local function RemoveESP(player)
    local data = ESPObjects[player]
    if not data then return end

    if data.Highlight then data.Highlight:Destroy() end
    if data.Billboard then data.Billboard:Destroy() end

    ESPObjects[player] = nil
end

local function CreateESP(player)
    if player == LP then return end

    RemoveESP(player)

    local highlight = Instance.new("Highlight")
    highlight.Name = "DeltaBodyHighlight"
    highlight.FillColor = GREEN
    highlight.OutlineColor = Color3.fromRGB(130, 255, 150)
    highlight.FillTransparency = 0.48
    highlight.OutlineTransparency = 0
    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    highlight.Enabled = false

    local billboard = Instance.new("BillboardGui")
    billboard.Name = "DeltaInfo"
    billboard.Size = UDim2.fromOffset(260, 35)
    billboard.StudsOffset = Vector3.new(0, 3.5, 0)
    billboard.AlwaysOnTop = true
    billboard.Enabled = false
    billboard.Parent = GUI

    local label = Instance.new("TextLabel")
    label.Size = UDim2.fromScale(1, 1)
    label.BackgroundTransparency = 1
    label.TextColor3 = WHITE
    label.TextStrokeColor3 = Color3.new(0, 0, 0)
    label.TextStrokeTransparency = 0
    label.Font = Enum.Font.GothamBold
    label.TextSize = 17
    label.Text = ""
    label.Parent = billboard

    ESPObjects[player] = {
        Highlight = highlight,
        Billboard = billboard,
        Label = label,
        Character = nil
    }
end

for _, player in ipairs(Players:GetPlayers()) do
    CreateESP(player)
end

Players.PlayerAdded:Connect(CreateESP)
Players.PlayerRemoving:Connect(RemoveESP)

local function SetupCharacter(player)
    player.CharacterAdded:Connect(function()
        local data = ESPObjects[player]

        if data then
            data.Character = nil
            data.Highlight.Enabled = false
            data.Billboard.Enabled = false
        end
    end)
end

for _, player in ipairs(Players:GetPlayers()) do
    if player ~= LP then SetupCharacter(player) end
end

Players.PlayerAdded:Connect(function(player)
    if player ~= LP then SetupCharacter(player) end
end)

local function UpdateESP()
    local myCharacter = LP.Character
    local myRoot = myCharacter and myCharacter:FindFirstChild("HumanoidRootPart")

    for player, data in pairs(ESPObjects) do
        local character = player.Character

        if not character or not myRoot or not Config.ESP then
            data.Highlight.Enabled = false
            data.Billboard.Enabled = false
            continue
        end

        local humanoid = character:FindFirstChildOfClass("Humanoid")
        local root = character:FindFirstChild("HumanoidRootPart")
        local head = character:FindFirstChild("Head")

        if not humanoid or not root or humanoid.Health <= 0 then
            data.Highlight.Enabled = false
            data.Billboard.Enabled = false
            continue
        end

        if Config.TeamCheck and player.Team == LP.Team then
            data.Highlight.Enabled = false
            data.Billboard.Enabled = false
            continue
        end

        local distance = (root.Position - myRoot.Position).Magnitude

        if distance > Config.MaxDistance then
            data.Highlight.Enabled = false
            data.Billboard.Enabled = false
            continue
        end

        if data.Character ~= character then
            data.Character = character
            data.Highlight.Adornee = character
            data.Highlight.Parent = character
            data.Billboard.Adornee = head or root
        end

        data.Highlight.Enabled = true
        data.Highlight.Adornee = character
        data.Highlight.FillColor = GREEN
        data.Highlight.OutlineColor = Color3.fromRGB(130, 255, 150)
        data.Highlight.FillTransparency = 0.48
        data.Highlight.OutlineTransparency = 0

        data.Billboard.Adornee = head or root
        data.Billboard.Enabled = Config.Names or Config.Health or Config.Distance

        local info = {}

        if Config.Names then table.insert(info, player.DisplayName) end

        if Config.Health then
            table.insert(info, "HP: " .. math.floor(humanoid.Health) .. "/" .. math.floor(humanoid.MaxHealth))
        end

        if Config.Distance then
            table.insert(info, "Studs: " .. math.floor(distance))
        end

        data.Label.Text = table.concat(info, " | ")
    end
end

-- AIMBOT
local function GetClosestTarget()
    local closest = nil
    local shortest = Config.AimFOV
    local center = Camera.ViewportSize / 2

    for _, player in ipairs(Players:GetPlayers()) do
        if player == LP then continue end
        if Config.TeamCheck and player.Team == LP.Team then continue end

        local character = player.Character
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        local part = character and character:FindFirstChild(Config.AimPart)

        if not humanoid or humanoid.Health <= 0 or not part then continue end

        local pos, visible = Camera:WorldToViewportPoint(part.Position)
        if not visible or pos.Z <= 0 then continue end
        if not IsVisible(part) then continue end

        local screenDistance = (Vector2.new(pos.X, pos.Y) - center).Magnitude

        if screenDistance < shortest then
            shortest = screenDistance
            closest = part
        end
    end

    return closest
end

-- MAIN LOOP
RunService.RenderStepped:Connect(function()
    Camera = workspace.CurrentCamera
    if not Camera then return end

    UpdateESP()

    -- MOVEMENT: Air Strafe + deliberately low-speed fly.
    do
        local character = LP.Character
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        local root = character and character:FindFirstChild("HumanoidRootPart")

        if humanoid and root and humanoid.Health > 0 then
            humanoid.WalkSpeed = Config.SpeedHackEnabled and Config.SpeedHackSpeed or 16
            local velocity = root.AssemblyLinearVelocity
            local moveDirection = humanoid.MoveDirection

            if Config.AirStrafeEnabled
                and humanoid.FloorMaterial == Enum.Material.Air
                and moveDirection.Magnitude > 0.05 then

                local horizontal = moveDirection.Unit * Config.AirStrafeSpeed
                root.AssemblyLinearVelocity = Vector3.new(
                    horizontal.X,
                    velocity.Y,
                    horizontal.Z
                )
                velocity = root.AssemblyLinearVelocity
            end

            if Config.WeakFlyEnabled then
                local horizontal = Vector3.zero

                if moveDirection.Magnitude > 0.05 then
                    horizontal = moveDirection.Unit * Config.WeakFlySpeed
                end

                local vertical = 0
                if FlyUpHeld or MobileFlyUp then
                    vertical = Config.WeakFlySpeed * 0.55
                elseif FlyDownHeld then
                    vertical = -Config.WeakFlySpeed * 0.45
                end

                -- Gentle velocity control; no teleporting or high-speed boost.
                root.AssemblyLinearVelocity = Vector3.new(
                    horizontal.X,
                    vertical,
                    horizontal.Z
                )
            end
        end
    end

    FOV.Size = UDim2.fromOffset(Config.AimFOV * 2, Config.AimFOV * 2)
    FOV.Visible = Config.AimEnabled and Main.Visible

    if Config.AimEnabled then
        local target = GetClosestTarget()

        if target then
            local cameraPosition = Camera.CFrame.Position
            -- Instant lock: aim directly at the target's current position.
            -- No velocity prediction and no camera interpolation.
            local targetCFrame = CFrame.lookAt(cameraPosition, target.Position)
            Camera.CFrame = targetCFrame

            -- In third person, also turn the character's horizontal facing
            -- direction toward the target without changing its vertical tilt.
            local character = LP.Character
            local root = character and character:FindFirstChild("HumanoidRootPart")
            local humanoid = character and character:FindFirstChildOfClass("Humanoid")

            if root and humanoid and humanoid.Health > 0 then
                local flatTarget = Vector3.new(
                    target.Position.X,
                    root.Position.Y,
                    target.Position.Z
                )

                if (flatTarget - root.Position).Magnitude > 0.05 then
                    local facing = CFrame.lookAt(root.Position, flatTarget)
                    root.CFrame = facing
                end
            end
        end
    end

end)

-- INPUT: menu + weak-fly vertical controls
UIS.InputBegan:Connect(function(input, processed)
    if input.KeyCode == Enum.KeyCode.Space then
        FlyUpHeld = true
    elseif input.KeyCode == Enum.KeyCode.LeftControl then
        FlyDownHeld = true
    end

    if processed then return end

    if input.KeyCode == Enum.KeyCode.RightShift then
        Main.Visible = not Main.Visible
        Open.Visible = not Main.Visible
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.Space then
        FlyUpHeld = false
    elseif input.KeyCode == Enum.KeyCode.LeftControl then
        FlyDownHeld = false
    end
end)

-- Mobile jump button can also provide upward input while Weak Fly is enabled.
UIS.JumpRequest:Connect(function()
    local character = LP.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")

    -- Air Jump: allow another jump while already airborne.
    -- JumpRequest also fires from the mobile jump button.
    if Config.AirJumpEnabled and humanoid
        and humanoid.Health > 0
        and humanoid.FloorMaterial == Enum.Material.Air then
        humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
    end

    if Config.WeakFlyEnabled then
        MobileFlyUp = true
        task.delay(0.25, function()
            MobileFlyUp = false
        end)
    end
end)

print("================================")
print(" DELTA X V4.2 PURPLE")
print(" FULL BODY ESP: LOADED")
print(" AIM STRENGTH: MAX / CONFIGURABLE")
print(" WALL CHECK: LOADED")
print(" MICS: AIR STRAFE + WEAK FLY + AIR JUMP + SPEED HACK")
print(" THIRD-PERSON AIM: LOADED")
print(" MOBILE UI: LOADED")
print("================================")
