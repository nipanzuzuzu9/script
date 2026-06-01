local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local MarketplaceService = game:GetService("MarketplaceService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

if playerGui:FindFirstChild("ShadowX") then
    playerGui.ShadowX:Destroy()
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "ShadowX"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.IgnoreGuiInset = true
screenGui.Parent = playerGui

local isMobile = UserInputService.TouchEnabled
local REQUIRED_KEY = "key_J7mQ2xV9aL4pN8rT1wK6cY3uH5dE0"

local function stroke(parent, color, thickness)
    local s = Instance.new("UIStroke", parent)
    s.Color = color or Color3.fromRGB(120, 80, 200)
    s.Thickness = thickness or 1
    s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    s.Transparency = 0.2
    return s
end

local function corner(parent, radius)
    local c = Instance.new("UICorner", parent)
    c.CornerRadius = UDim.new(0, radius or 8)
    return c
end

local function getTime()
    return os.date("%H:%M:%S")
end

local panelSize
local fontSizeScale = isMobile and 0.8 or 1
local buttonHeight = isMobile and 28 or 22
local titleBarHeight = isMobile and 30 or 34

if isMobile then
    panelSize = UDim2.new(0.65, 0, 0.45, 0)
else
    panelSize = UDim2.new(0, 480, 0, 320)
end

local panelPosition = UDim2.new(0.5, 0, 0.25, 0)

local panel = Instance.new("Frame")
panel.Name = "Panel"
panel.Size = panelSize
panel.Position = panelPosition
panel.AnchorPoint = Vector2.new(0.5, 0)
panel.BackgroundColor3 = Color3.fromRGB(15, 8, 32)
panel.BackgroundTransparency = 0.4
panel.BorderSizePixel = 0
panel.Visible = false
panel.ClipsDescendants = true
panel.Parent = screenGui
corner(panel, 14)
stroke(panel, Color3.fromRGB(160, 90, 255), 1.5)

local panelGradient = Instance.new("UIGradient")
panelGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(24, 10, 48)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(10, 4, 20))
})
panelGradient.Rotation = 45
panelGradient.Parent = panel

local keyWindow = Instance.new("Frame")
keyWindow.Name = "KeySystem"
keyWindow.Size = UDim2.new(0, 360, 0, 240)
keyWindow.Position = UDim2.new(0.5, -180, 0.5, -120)
keyWindow.BackgroundColor3 = Color3.fromRGB(12, 6, 24)
keyWindow.BorderSizePixel = 0
keyWindow.ClipsDescendants = true
keyWindow.Parent = screenGui
corner(keyWindow, 14)
stroke(keyWindow, Color3.fromRGB(160, 90, 255), 1.5)

local keyGradient = Instance.new("UIGradient")
keyGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(22, 11, 44)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(10, 5, 20))
})
keyGradient.Rotation = 45
keyGradient.Parent = keyWindow

local keyTitleText = Instance.new("TextLabel")
keyTitleText.Size = UDim2.new(1, 0, 0, 50)
keyTitleText.Position = UDim2.new(0, 0, 0, 10)
keyTitleText.BackgroundTransparency = 1
keyTitleText.Text = "ShadowX Authenticator"
keyTitleText.TextColor3 = Color3.fromRGB(230, 200, 255)
keyTitleText.TextSize = 18
keyTitleText.Font = Enum.Font.GothamBold
keyTitleText.Parent = keyWindow

local keySubText = Instance.new("TextLabel")
keySubText.Size = UDim2.new(1, 0, 0, 20)
keySubText.Position = UDim2.new(0, 0, 0, 55)
keySubText.BackgroundTransparency = 1
keySubText.Text = "Please enter your security key below"
keySubText.TextColor3 = Color3.fromRGB(150, 120, 190)
keySubText.TextSize = 11
keySubText.Font = Enum.Font.Gotham
keySubText.Parent = keyWindow

local keyBox = Instance.new("TextBox")
keyBox.Size = UDim2.new(0, 280, 0, 42)
keyBox.Position = UDim2.new(0.5, -140, 0, 90)
keyBox.BackgroundColor3 = Color3.fromRGB(20, 10, 35)
keyBox.Text = ""
keyBox.PlaceholderText = "Paste key here..."
keyBox.PlaceholderColor3 = Color3.fromRGB(100, 80, 130)
keyBox.TextColor3 = Color3.fromRGB(240, 220, 255)
keyBox.TextSize = 12
keyBox.Font = Enum.Font.Code
keyBox.BorderSizePixel = 0
keyBox.ClipsDescendants = true
keyBox.Parent = keyWindow
corner(keyBox, 8)
stroke(keyBox, Color3.fromRGB(100, 60, 160), 1)

local verifyBtn = Instance.new("TextButton")
verifyBtn.Size = UDim2.new(0, 130, 0, 36)
verifyBtn.Position = UDim2.new(0.5, -140, 0, 155)
verifyBtn.BackgroundColor3 = Color3.fromRGB(130, 60, 220)
verifyBtn.Text = "Verify Key"
verifyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
verifyBtn.TextSize = 13
verifyBtn.Font = Enum.Font.GothamBold
verifyBtn.BorderSizePixel = 0
verifyBtn.Parent = keyWindow
corner(verifyBtn, 8)
stroke(verifyBtn, Color3.fromRGB(180, 110, 255), 1)

local getKeyBtn = Instance.new("TextButton")
getKeyBtn.Size = UDim2.new(0, 130, 0, 36)
getKeyBtn.Position = UDim2.new(0.5, 10, 0, 155)
getKeyBtn.BackgroundColor3 = Color3.fromRGB(30, 15, 55)
getKeyBtn.Text = "Get Key"
getKeyBtn.TextColor3 = Color3.fromRGB(180, 150, 220)
getKeyBtn.TextSize = 13
getKeyBtn.Font = Enum.Font.GothamBold
getKeyBtn.BorderSizePixel = 0
getKeyBtn.Parent = keyWindow
corner(getKeyBtn, 8)
stroke(getKeyBtn, Color3.fromRGB(80, 40, 120), 1)

local infoLabel = Instance.new("TextLabel")
infoLabel.Size = UDim2.new(1, 0, 0, 20)
infoLabel.Position = UDim2.new(0, 0, 0, 205)
infoLabel.BackgroundTransparency = 1
infoLabel.Text = "Status: Awaiting verification..."
infoLabel.TextColor3 = Color3.fromRGB(130, 100, 160)
infoLabel.TextSize = 10
infoLabel.Font = Enum.Font.Gotham
infoLabel.Parent = keyWindow

local function bindHoverEffect(btn, activeColor, inactiveColor, strokeActive, strokeInactive)
    btn.MouseEnter:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = activeColor}):Play()
        if strokeActive then
            local str = btn:FindFirstChildOfClass("UIStroke")
            if str then TweenService:Create(str, TweenInfo.new(0.2), {Color = strokeActive}):Play() end
        end
    end)
    btn.MouseLeave:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = inactiveColor}):Play()
        if strokeInactive then
            local str = btn:FindFirstChildOfClass("UIStroke")
            if str then TweenService:Create(str, TweenInfo.new(0.2), {Color = strokeInactive}):Play() end
        end
    end)
end

bindHoverEffect(verifyBtn, Color3.fromRGB(150, 70, 250), Color3.fromRGB(130, 60, 220), Color3.fromRGB(200, 140, 255), Color3.fromRGB(180, 110, 255))
bindHoverEffect(getKeyBtn, Color3.fromRGB(45, 22, 80), Color3.fromRGB(30, 15, 55), Color3.fromRGB(80, 40, 120), Color3.fromRGB(80, 40, 120))

local keyDragging = false
local keyDragStart, keyStartPos
keyWindow.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        keyDragging = true
        keyDragStart = input.Position
        keyStartPos = keyWindow.Position
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if keyDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - keyDragStart
        keyWindow.Position = UDim2.new(keyStartPos.X.Scale, keyStartPos.X.Offset + delta.X, keyStartPos.Y.Scale, keyStartPos.Y.Offset + delta.Y)
    end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        keyDragging = false
    end
end)

getKeyBtn.MouseButton1Click:Connect(function()
    pcall(setclipboard, "https://discord.gg/BwFNhUHNjC")
    infoLabel.Text = "Key link copied to clipboard!"
    infoLabel.TextColor3 = Color3.fromRGB(0, 255, 170)
    task.wait(2)
    if infoLabel.Parent then
        infoLabel.Text = "Status: Awaiting verification..."
        infoLabel.TextColor3 = Color3.fromRGB(130, 100, 160)
    end
end)

local function unlockScript()
    infoLabel.Text = "Access Granted! Welcome to ShadowX."
    infoLabel.TextColor3 = Color3.fromRGB(0, 255, 170)
    TweenService:Create(keyBox, TweenInfo.new(0.3), {BackgroundColor3 = Color3.fromRGB(10, 40, 30)}):Play()
    local strokeB = keyBox:FindFirstChildOfClass("UIStroke")
    if strokeB then TweenService:Create(strokeB, TweenInfo.new(0.3), {Color = Color3.fromRGB(0, 255, 170)}):Play() end
    
    task.wait(0.6)
    
    local fadeOutInfo = TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    TweenService:Create(keyWindow, fadeOutInfo, {Size = UDim2.new(0, 360, 0, 0), Position = UDim2.new(0.5, -180, 0.5, 0)}):Play()
    
    task.wait(0.4)
    keyWindow:Destroy()
    
    panel.Visible = true
    panel.Size = UDim2.new(0, 0, 0, 0)
    panel.Position = UDim2.new(0.5, 0, 0.25, 0)
    
    local popInfo = TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
    TweenService:Create(panel, popInfo, {Size = panelSize, Position = panelPosition}):Play()
end

verifyBtn.MouseButton1Click:Connect(function()
    if keyBox.Text == REQUIRED_KEY then
        unlockScript()
    else
        infoLabel.Text = "Access Denied! Invalid Key."
        infoLabel.TextColor3 = Color3.fromRGB(255, 80, 120)
        
        local initialPos = keyWindow.Position
        local shakeForce = 8
        task.spawn(function()
            for i = 1, 6 do
                local offset = (i % 2 == 0) and shakeForce or -shakeForce
                keyWindow.Position = UDim2.new(initialPos.X.Scale, initialPos.X.Offset + offset, initialPos.Y.Scale, initialPos.Y.Offset)
                task.wait(0.04)
            end
            keyWindow.Position = initialPos
        end)
        
        local oldBg = keyBox.BackgroundColor3
        local strokeBox = keyBox:FindFirstChildOfClass("UIStroke")
        local oldStroke = strokeBox and strokeBox.Color
        
        TweenService:Create(keyBox, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(60, 15, 30)}):Play()
        if strokeBox then TweenService:Create(strokeBox, TweenInfo.new(0.2), {Color = Color3.fromRGB(255, 80, 120)}):Play() end
        
        task.wait(1.5)
        
        if keyBox.Parent then
            TweenService:Create(keyBox, TweenInfo.new(0.3), {BackgroundColor3 = oldBg}):Play()
            if strokeBox then TweenService:Create(strokeBox, TweenInfo.new(0.3), {Color = oldStroke}):Play() end
            infoLabel.Text = "Status: Awaiting verification..."
            infoLabel.TextColor3 = Color3.fromRGB(130, 100, 160)
        end
    end
end)

local resizing = false
local lastNormalSize = panelSize
local isMinimized = false

local dragging = false
local dragStart, startPos

local function onInputBegan(input)
    if not isMobile and (input.UserInputType == Enum.UserInputType.MouseButton1) and not resizing then
        dragging = true
        dragStart = input.Position
        startPos = panel.Position
    end
end

local function onInputChanged(input)
    if not isMobile and dragging and (input.UserInputType == Enum.UserInputType.MouseMovement) then
        local delta = input.Position - dragStart
        panel.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end

local function onInputEnded(input)
    if not isMobile and (input.UserInputType == Enum.UserInputType.MouseButton1) then
        dragging = false
    end
end

local titleBar = Instance.new("Frame")
titleBar.Name = "TitleBar"
titleBar.Size = UDim2.new(1, 0, 0, titleBarHeight)
titleBar.BackgroundColor3 = Color3.fromRGB(20, 10, 40)
titleBar.BackgroundTransparency = 0.4
titleBar.BorderSizePixel = 0
titleBar.Parent = panel

local titleGrad = Instance.new("UIGradient")
titleGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(30, 15, 60)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(20, 10, 40))
})
titleGrad.Parent = titleBar

local separator = Instance.new("Frame")
separator.Size = UDim2.new(1, 0, 0, 1)
separator.Position = UDim2.new(0, 0, 1, -1)
separator.BackgroundColor3 = Color3.fromRGB(150, 80, 255)
separator.BackgroundTransparency = 0.4
separator.BorderSizePixel = 0
separator.Parent = titleBar

titleBar.InputBegan:Connect(onInputBegan)
UserInputService.InputChanged:Connect(onInputChanged)
UserInputService.InputEnded:Connect(onInputEnded)

local liveDot = Instance.new("Frame")
liveDot.Size = UDim2.new(0, 8, 0, 8)
liveDot.Position = UDim2.new(0, 16, 0.5, -4)
liveDot.BackgroundColor3 = Color3.fromRGB(0, 255, 200)
liveDot.BorderSizePixel = 0
liveDot.ZIndex = titleBar.ZIndex + 2
liveDot.Parent = titleBar
corner(liveDot, 999)

local liveLabel = Instance.new("TextLabel")
liveLabel.Size = UDim2.new(0, 50, 0, 20)
liveLabel.Position = UDim2.new(0, 28, 0.5, -10)
liveLabel.BackgroundTransparency = 1
liveLabel.Text = "LIVE"
liveLabel.TextColor3 = Color3.fromRGB(0, 255, 200)
liveLabel.TextSize = 10 * fontSizeScale
liveLabel.Font = Enum.Font.GothamBold
liveLabel.TextXAlignment = Enum.TextXAlignment.Left
liveLabel.ZIndex = titleBar.ZIndex + 2
liveLabel.Parent = titleBar

task.spawn(function()
    while screenGui.Parent do
        TweenService:Create(liveDot, TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {Size = UDim2.new(0,10,0,10), Position = UDim2.new(0,15,0.5,-5)}):Play()
        task.wait(1)
        TweenService:Create(liveDot, TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {Size = UDim2.new(0,8,0,8), Position = UDim2.new(0,16,0.5,-4)}):Play()
        task.wait(1)
    end
end)

local titleText = Instance.new("TextLabel")
titleText.Size = UDim2.new(0, 200, 1, 0)
titleText.Position = UDim2.new(0.5, -100, 0, 0)
titleText.BackgroundTransparency = 1
titleText.Text = "ShadowX"
titleText.TextColor3 = Color3.fromRGB(220, 180, 255)
titleText.TextSize = 13 * fontSizeScale
titleText.Font = Enum.Font.GothamBold
titleText.ZIndex = titleBar.ZIndex + 2
titleText.Parent = titleBar

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 20, 0, 20)
closeBtn.Position = UDim2.new(1, -6, 0.5, 0)
closeBtn.AnchorPoint = Vector2.new(1, 0.5)
closeBtn.BackgroundColor3 = Color3.fromRGB(80, 25, 45)
closeBtn.BackgroundTransparency = 0.3
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.fromRGB(255, 120, 150)
closeBtn.TextSize = 9 * fontSizeScale
closeBtn.Font = Enum.Font.GothamBold
closeBtn.BorderSizePixel = 0
closeBtn.ZIndex = 10
closeBtn.Parent = titleBar
corner(closeBtn, 999)
stroke(closeBtn, Color3.fromRGB(180, 50, 100), 1)

local minBtn = Instance.new("TextButton")
minBtn.Size = UDim2.new(0, 20, 0, 20)
minBtn.Position = UDim2.new(1, -32, 0.5, 0)
minBtn.AnchorPoint = Vector2.new(1, 0.5)
minBtn.BackgroundColor3 = Color3.fromRGB(40, 20, 70)
minBtn.BackgroundTransparency = 0.3
minBtn.Text = "-"
minBtn.TextColor3 = Color3.fromRGB(200, 150, 255)
minBtn.TextSize = 11 * fontSizeScale
minBtn.Font = Enum.Font.GothamBold
minBtn.BorderSizePixel = 0
minBtn.ZIndex = 10
minBtn.Parent = titleBar
corner(minBtn, 999)
stroke(minBtn, Color3.fromRGB(140, 80, 220), 1)

bindHoverEffect(closeBtn, Color3.fromRGB(110, 35, 60), Color3.fromRGB(80, 25, 45), Color3.fromRGB(255, 150, 180), Color3.fromRGB(180, 50, 100))
bindHoverEffect(minBtn, Color3.fromRGB(60, 30, 100), Color3.fromRGB(40, 20, 70), Color3.fromRGB(230, 180, 255), Color3.fromRGB(140, 80, 220))

local resizeHandle = nil
if not isMobile then
    resizeHandle = Instance.new("Frame")
    resizeHandle.Name = "ResizeHandle"
    resizeHandle.Size = UDim2.new(0, 12, 0, 12)
    resizeHandle.Position = UDim2.new(1, -12, 1, -12)
    resizeHandle.AnchorPoint = Vector2.new(1, 1)
    resizeHandle.BackgroundColor3 = Color3.fromRGB(140, 70, 220)
    resizeHandle.BorderSizePixel = 0
    resizeHandle.Parent = panel
    corner(resizeHandle, 999)
    stroke(resizeHandle, Color3.fromRGB(200, 120, 255), 1.5)

    local resizeStartPos, startSize
    resizeHandle.InputBegan:Connect(function(input)
        if not isMinimized and input.UserInputType == Enum.UserInputType.MouseButton1 then
            resizing = true
            resizeStartPos = input.Position
            startSize = panel.AbsoluteSize
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if resizing and input.UserInputType == Enum.UserInputType.MouseMovement then
            local delta = input.Position - resizeStartPos
            local newWidth = math.clamp(startSize.X + delta.X, 300, 900)
            local newHeight = math.clamp(startSize.Y + delta.Y, 200, 600)
            local newSize = UDim2.new(0, newWidth, 0, newHeight)
            panel.Size = newSize
            if not isMinimized then
                lastNormalSize = newSize
            end
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            resizing = false
        end
    end)
end

local logArea = Instance.new("ScrollingFrame")
logArea.Name = "LogArea"
logArea.Size = UDim2.new(1, -12, 1, -(titleBarHeight + 12))
logArea.Position = UDim2.new(0, 6, 0, titleBarHeight + 6)
logArea.BackgroundTransparency = 1
logArea.BorderSizePixel = 0
logArea.ScrollBarThickness = isMobile and 4 or 3
logArea.ScrollBarImageColor3 = Color3.fromRGB(140, 80, 220)
logArea.CanvasSize = UDim2.new(0, 0, 0, 0)
logArea.AutomaticCanvasSize = Enum.AutomaticSize.Y
logArea.Parent = panel

minBtn.MouseButton1Click:Connect(function()
    if resizing then return end
    isMinimized = not isMinimized
    local targetSize
    if isMinimized then
        minBtn.Text = "+"
        targetSize = UDim2.new(panel.Size.X.Scale, panel.Size.X.Offset, 0, titleBarHeight)
        logArea.Visible = false
        if resizeHandle then resizeHandle.Visible = false end
    else
        minBtn.Text = "-"
        targetSize = lastNormalSize
        logArea.Visible = true
        if resizeHandle then resizeHandle.Visible = true end
    end
    TweenService:Create(panel, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = targetSize}):Play()
end)

local listLayout = Instance.new("UIListLayout", logArea)
listLayout.SortOrder = Enum.SortOrder.LayoutOrder
listLayout.Padding = UDim.new(0, isMobile and 6 or 4)
listLayout.VerticalAlignment = Enum.VerticalAlignment.Top

local logPad = Instance.new("UIPadding", logArea)
logPad.PaddingTop = UDim.new(0, 2)
logPad.PaddingBottom = UDim.new(0, 2)
logPad.PaddingLeft = UDim.new(0, 2)
logPad.PaddingRight = UDim.new(0, 2)

local uiVisible = true
local reopenButton = nil

local function showGui()
    if not screenGui.Enabled then
        screenGui.Enabled = true
        uiVisible = true
        if reopenButton then reopenButton.Visible = false end
        panel.Size = UDim2.new(0, 0, 0, 0)
        panel.Position = UDim2.new(0.5, 0, 0.25, 0)
        TweenService:Create(panel, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = panelSize, Position = panelPosition}):Play()
    end
end

local function hideGui()
    if screenGui.Enabled then
        uiVisible = false
        local panelT = TweenService:Create(panel, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Size = UDim2.new(0, 0, 0, 0), Position = UDim2.new(0.5, 0, 0.25, 0)})
        panelT:Play()
        panelT.Completed:Connect(function()
            if not uiVisible then
                screenGui.Enabled = false
            end
        end)

        if isMobile then
            if not reopenButton or not reopenButton.Parent then
                reopenButton = Instance.new("TextButton")
                reopenButton.Size = UDim2.new(0, 48, 0, 48)
                reopenButton.Position = UDim2.new(1, -15, 1, -15)
                reopenButton.AnchorPoint = Vector2.new(1, 1)
                reopenButton.BackgroundColor3 = Color3.fromRGB(50, 20, 80)
                reopenButton.BackgroundTransparency = 0.3
                reopenButton.Text = "S"
                reopenButton.TextColor3 = Color3.fromRGB(230, 190, 255)
                reopenButton.TextSize = 20
                reopenButton.Font = Enum.Font.GothamBold
                reopenButton.BorderSizePixel = 0
                reopenButton.ZIndex = 100
                reopenButton.Parent = playerGui
                corner(reopenButton, 24)
                stroke(reopenButton, Color3.fromRGB(150, 90, 230), 1.5)

                bindHoverEffect(reopenButton, Color3.fromRGB(70, 30, 110), Color3.fromRGB(50, 20, 80), Color3.fromRGB(200, 140, 255), Color3.fromRGB(150, 90, 230))

                local dragStartPos, dragStartMouse
                reopenButton.InputBegan:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
                        dragStartPos = reopenButton.Position
                        dragStartMouse = input.Position
                        local moveConn, endConn
                        moveConn = UserInputService.InputChanged:Connect(function(input2)
                            if input2.UserInputType == input.UserInputType then
                                local delta = input2.Position - dragStartMouse
                                reopenButton.Position = UDim2.new(dragStartPos.X.Scale, dragStartPos.X.Offset + delta.X, dragStartPos.Y.Scale, dragStartPos.Y.Offset + delta.Y)
                            end
                        end)
                        endConn = UserInputService.InputEnded:Connect(function(input2)
                            if input2.UserInputType == input.UserInputType then
                                moveConn:Disconnect()
                                endConn:Disconnect()
                            end
                        end)
                    end
                end)

                reopenButton.MouseButton1Click:Connect(showGui)
            else
                reopenButton.Visible = true
            end
        end
    end
end

closeBtn.MouseButton1Click:Connect(hideGui)

if not isMobile then
    UserInputService.InputBegan:Connect(function(input)
        if input.KeyCode == Enum.KeyCode.RightShift then
            if uiVisible then hideGui() else showGui() end
        end
    end)
end

local eventCount = 0
local entries = {}
local suppressCounter = 0

local function fireFakeSignal(signalType, id)
    suppressCounter = suppressCounter + 1
    pcall(function()
        if signalType == "Product" then
            MarketplaceService:SignalPromptProductPurchaseFinished(player.UserId, id, true)
        elseif signalType == "Gamepass" then
            MarketplaceService:SignalPromptGamePassPurchaseFinished(player, id, true)
        elseif signalType == "Bulk" then
            MarketplaceService:SignalPromptBulkPurchaseFinished(player.UserId, id, true)
        elseif signalType == "Purchase" then
            MarketplaceService:SignalPromptPurchaseFinished(player.UserId, id, true)
        end
    end)
    suppressCounter = suppressCounter - 1
end

local function makeEmptyLabel()
    local el = Instance.new("TextLabel")
    el.Name = "EmptyState"
    el.Size = UDim2.new(1, 0, 0, 180)
    el.BackgroundTransparency = 1
    el.Text = "Waiting for events…\nAll marketplace events will appear here."
    el.TextColor3 = Color3.fromRGB(150, 120, 200)
    el.TextSize = 11 * fontSizeScale
    el.Font = Enum.Font.GothamMedium
    el.TextWrapped = true
    el.LayoutOrder = 99999
    el.Parent = logArea
    return el
end

local function setEmpty(show)
    local e = logArea:FindFirstChild("EmptyState")
    if show and not e then
        makeEmptyLabel()
    elseif not show and e then
        e:Destroy()
    end
end

local activeSpamButtons = {}

local function makeButton(text, parent)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 48, 0, buttonHeight)
    btn.BackgroundColor3 = Color3.fromRGB(40, 20, 60)
    btn.BackgroundTransparency = 0.4
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(190, 150, 240)
    btn.TextSize = 10 * fontSizeScale
    btn.Font = Enum.Font.GothamBold
    btn.BorderSizePixel = 0
    btn.Parent = parent
    corner(btn, 6)
    stroke(btn, Color3.fromRGB(120, 80, 180), 1)
    return btn
end

local function addLog(label, id, signalType)
    if suppressCounter > 0 then return end
    setEmpty(false)
    local entryHeight = isMobile and 46 or 38
    local entry = Instance.new("Frame")
    entry.Size = UDim2.new(1, -2, 0, entryHeight)
    entry.BackgroundColor3 = Color3.fromRGB(24, 12, 45)
    entry.BackgroundTransparency = 0.5
    entry.BorderSizePixel = 0
    entry.LayoutOrder = -(eventCount)
    entry.Parent = logArea
    corner(entry, 8)
    stroke(entry, Color3.fromRGB(100, 60, 150), 1)
    
    local logGrad = Instance.new("UIGradient")
    logGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(28, 14, 52)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(18, 9, 36))
    })
    logGrad.Parent = entry

    entry.Size = UDim2.new(1, -2, 0, 0)
    entry.BackgroundTransparency = 1
    TweenService:Create(entry, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Size = UDim2.new(1, -2, 0, entryHeight),
        BackgroundTransparency = 0.5
    }):Play()

    local dot = Instance.new("Frame")
    dot.Size = UDim2.new(0, 6, 0, 6)
    dot.Position = UDim2.new(0, 10, 0.5, -3)
    dot.BackgroundColor3 = Color3.fromRGB(180, 100, 255)
    dot.BorderSizePixel = 0
    dot.Parent = entry
    corner(dot, 999)

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(0, 64, 1, 0)
    lbl.Position = UDim2.new(0, 20, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = string.upper(label)
    lbl.TextColor3 = Color3.fromRGB(200, 160, 250)
    lbl.TextSize = 9 * fontSizeScale
    lbl.Font = Enum.Font.GothamBold
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = entry

    local idEl = Instance.new("TextLabel")
    idEl.Size = UDim2.new(0, 110, 1, 0)
    idEl.Position = UDim2.new(0, 88, 0, 0)
    idEl.BackgroundTransparency = 1
    idEl.Text = tostring(id)
    idEl.TextColor3 = Color3.fromRGB(230, 215, 255)
    idEl.TextSize = 11 * fontSizeScale
    idEl.Font = Enum.Font.Code
    idEl.TextXAlignment = Enum.TextXAlignment.Left
    idEl.TextTruncate = Enum.TextTruncate.AtEnd
    idEl.Parent = entry

    local timeEl = Instance.new("TextLabel")
    timeEl.Size = UDim2.new(0, 50, 1, 0)
    timeEl.Position = UDim2.new(0, 202, 0, 0)
    timeEl.BackgroundTransparency = 1
    timeEl.Text = getTime()
    timeEl.TextColor3 = Color3.fromRGB(160, 130, 210)
    timeEl.TextSize = 9 * fontSizeScale
    timeEl.Font = Enum.Font.GothamMedium
    timeEl.Parent = entry

    local buttonFrame = Instance.new("Frame")
    buttonFrame.Size = UDim2.new(0, 110, 1, 0)
    buttonFrame.Position = UDim2.new(1, -116, 0, 0)
    buttonFrame.BackgroundTransparency = 1
    buttonFrame.Parent = entry

    local horizontalLayout = Instance.new("UIListLayout")
    horizontalLayout.FillDirection = Enum.FillDirection.Horizontal
    horizontalLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
    horizontalLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    horizontalLayout.Padding = UDim.new(0, 6)
    horizontalLayout.Parent = buttonFrame

    local copyBtn = makeButton("Copy", buttonFrame)
    local runBtn = makeButton("Run", buttonFrame)
    runBtn.Size = UDim2.new(0, 48, 0, buttonHeight)

    bindHoverEffect(copyBtn, Color3.fromRGB(55, 25, 80), Color3.fromRGB(40, 20, 60), Color3.fromRGB(220, 180, 255), Color3.fromRGB(120, 80, 180))
    bindHoverEffect(runBtn, Color3.fromRGB(55, 25, 80), Color3.fromRGB(40, 20, 60), Color3.fromRGB(220, 180, 255), Color3.fromRGB(120, 80, 180))

    copyBtn.MouseButton1Click:Connect(function()
        pcall(setclipboard, tostring(id))
        copyBtn.Text = "Copied!"
        copyBtn.TextColor3 = Color3.fromRGB(0, 255, 170)
        local str = copyBtn:FindFirstChildOfClass("UIStroke")
        if str then str.Color = Color3.fromRGB(0, 255, 170) end
        
        task.wait(1.5)
        
        if copyBtn.Parent then
            copyBtn.Text = "Copy"
            copyBtn.TextColor3 = Color3.fromRGB(190, 150, 240)
            if str then str.Color = Color3.fromRGB(120, 80, 180) end
        end
    end)

    local holdStart = nil
    local holdConnection = nil
    local spamLoop = nil
    local isSpamming = false
    local function startSpam()
        if isSpamming then return end
        isSpamming = true
        runBtn.Text = "Spam"
        runBtn.TextColor3 = Color3.fromRGB(255, 200, 100)
        local str = runBtn:FindFirstChildOfClass("UIStroke")
        if str then str.Color = Color3.fromRGB(255, 200, 100) end
        
        spamLoop = task.spawn(function()
            while isSpamming and runBtn.Parent do
                fireFakeSignal(signalType, id)
                task.wait(0.1)
            end
        end)
        activeSpamButtons[runBtn] = {active = true, loop = spamLoop}
    end
    local function stopSpam()
        isSpamming = false
        if spamLoop then task.cancel(spamLoop) end
        activeSpamButtons[runBtn] = nil
        if runBtn.Parent then
            runBtn.Text = "Run"
            runBtn.TextColor3 = Color3.fromRGB(190, 150, 240)
            runBtn.BackgroundColor3 = Color3.fromRGB(40, 20, 60)
            local str = runBtn:FindFirstChildOfClass("UIStroke")
            if str then str.Color = Color3.fromRGB(120, 80, 180) end
        end
    end

    local function onRunPress()
        if isSpamming then return end
        holdStart = tick()
        holdConnection = task.spawn(function()
            while holdStart and (tick() - holdStart) < 3 do
                task.wait(0.1)
            end
            if holdStart and not isSpamming then
                startSpam()
            end
        end)
    end

    local function onRunRelease()
        local heldDuration = holdStart and (tick() - holdStart) or 0
        holdStart = nil
        if holdConnection then task.cancel(holdConnection) end
        if isSpamming then
            stopSpam()
        elseif heldDuration < 3 then
            fireFakeSignal(signalType, id)
            runBtn.Text = "Sent!"
            runBtn.TextColor3 = Color3.fromRGB(0, 255, 170)
            local str = runBtn:FindFirstChildOfClass("UIStroke")
            if str then str.Color = Color3.fromRGB(0, 255, 170) end
            
            task.spawn(function()
                task.wait(1.5)
                if runBtn.Parent and not isSpamming then
                    runBtn.Text = "Run"
                    runBtn.TextColor3 = Color3.fromRGB(190, 150, 240)
                    if str then str.Color = Color3.fromRGB(120, 80, 180) end
                end
            end)
        end
    end

    runBtn.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            onRunPress()
        end
    end)
    runBtn.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            onRunRelease()
        end
    end)

    entry.AncestryChanged:Connect(function()
        if not entry.Parent then
            if isSpamming then stopSpam() end
            for i, e in ipairs(entries) do
                if e == entry then
                    table.remove(entries, i)
                    break
                end
            end
        end
    end)

    eventCount = eventCount + 1
    table.insert(entries, entry)
end

MarketplaceService.PromptProductPurchaseFinished:Connect(function(plr, id, bought)
    if suppressCounter == 0 then addLog("Product", id, "Product") end
end)
MarketplaceService.PromptGamePassPurchaseFinished:Connect(function(plr, id, bought)
    if suppressCounter == 0 then addLog("Gamepass", id, "Gamepass") end
end)
MarketplaceService.PromptBulkPurchaseFinished:Connect(function(userId, id, bought)
    if suppressCounter == 0 then addLog("Bulk", id, "Bulk") end
end)
MarketplaceService.PromptPurchaseFinished:Connect(function(userId, id, bought)
    if suppressCounter == 0 then addLog("Purchase", id, "Purchase") end
end)

setEmpty(true)
