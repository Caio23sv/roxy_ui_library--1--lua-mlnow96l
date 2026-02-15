-- ============================================
-- ROXY UI LIBRARY - Apenas a Interface
-- ============================================

-- ROXYU-BETA UI Library: Versão Compacta (Bordas Grossas)
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")

local Library = {}

-- Função de Tween Rápido
local function Tween(obj, info, goal)
    return TweenService:Create(obj, TweenInfo.new(unpack(info)), goal):Play()
end

function Library:CreateWindow(title)
    local Window = {}
    local minimized = false
    
    -- AJUSTES DE TAMANHO
    local openHeight = 210
    local closedHeight = 28
    local windowWidth = 190
    
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "RoxyuBetaUI"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ScreenGui.Parent = CoreGui

    -- --- JANELA PRINCIPAL ---
    local Main = Instance.new("Frame")
    Main.Name = "Main"
    Main.Size = UDim2.new(0, windowWidth, 0, openHeight) 
    Main.Position = UDim2.new(0.5, -(windowWidth/2), 0.5, -(openHeight/2))
    Main.BackgroundColor3 = Color3.fromRGB(45, 35, 70)
    Main.BackgroundTransparency = 0.3
    Main.BorderSizePixel = 0
    Main.ClipsDescendants = true 
    Main.Parent = ScreenGui

    -- Borda Roxa (Aumentada para 3.0)
    local MainStroke = Instance.new("UIStroke")
    MainStroke.Color = Color3.fromRGB(140, 60, 255)
    MainStroke.Thickness = 3.0
    MainStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    MainStroke.Parent = Main

    local MainCorner = Instance.new("UICorner")
    MainCorner.CornerRadius = UDim.new(0, 10)
    MainCorner.Parent = Main

    -- --- CABEÇALHO ---
    local Header = Instance.new("Frame")
    Header.Name = "Header"
    Header.Size = UDim2.new(1, 0, 0, 28)
    Header.BackgroundTransparency = 1
    Header.Parent = Main

    local Title = Instance.new("TextLabel")
    Title.Text = "⚙ " .. title:upper()
    Title.Font = Enum.Font.GothamBold
    Title.TextColor3 = Color3.fromRGB(255, 255, 255)
    Title.TextSize = 10
    Title.Size = UDim2.new(0.8, 0, 1, 0)
    Title.Position = UDim2.new(0, 10, 0, 0)
    Title.BackgroundTransparency = 1
    Title.TextXAlignment = Enum.TextXAlignment.Left
    Title.Parent = Header

    local MinBtn = Instance.new("TextButton")
    MinBtn.Text = "X"
    MinBtn.Font = Enum.Font.GothamBold
    MinBtn.TextSize = 12
    MinBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    MinBtn.Size = UDim2.new(0, 24, 0, 24)
    MinBtn.Position = UDim2.new(1, -26, 0, 2)
    MinBtn.BackgroundColor3 = Color3.fromRGB(140, 60, 255)
    MinBtn.BackgroundTransparency = 0.7
    MinBtn.Parent = Header
    
    -- Círculo com bordas arredondadas no botão X
    local MinBtnCorner = Instance.new("UICorner")
    MinBtnCorner.CornerRadius = UDim.new(0.5, 0)
    MinBtnCorner.Parent = MinBtn
    
    local MinBtnStroke = Instance.new("UIStroke")
    MinBtnStroke.Color = Color3.fromRGB(140, 60, 255)
    MinBtnStroke.Thickness = 2
    MinBtnStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    MinBtnStroke.Parent = MinBtn

    -- --- CONTAINER (Scroll) ---
    local Container = Instance.new("ScrollingFrame")
    Container.Size = UDim2.new(1, -12, 1, -34)
    Container.Position = UDim2.new(0, 6, 0, 30)
    Container.BackgroundTransparency = 1
    Container.BorderSizePixel = 0
    Container.ScrollBarThickness = 2
    Container.ScrollBarImageColor3 = Color3.fromRGB(140, 60, 255)
    Container.CanvasSize = UDim2.new(0, 0, 0, 0)
    Container.Parent = Main

    local Layout = Instance.new("UIListLayout")
    Layout.Padding = UDim.new(0, 4)
    Layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    Layout.Parent = Container

    Layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        Container.CanvasSize = UDim2.new(0, 0, 0, Layout.AbsoluteContentSize.Y + 5)
    end)

    -- --- LÓGICA MINIMIZAR ---
    MinBtn.Activated:Connect(function()
        minimized = not minimized
        if minimized then
            MinBtn.Text = "=" 
            Tween(Main, {0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out}, {Size = UDim2.new(0, windowWidth, 0, closedHeight)})
            Container.Visible = false 
        else
            MinBtn.Text = "X"
            Container.Visible = true
            Tween(Main, {0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out}, {Size = UDim2.new(0, windowWidth, 0, openHeight)})
        end
    end)

    -- --- DRAG ---
    local dragging, dragStart, startPos
    Header.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = Main.Position
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)

    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = false end
    end)

    -- --- FÁBRICA DE ELEMENTOS ---
    local function CreateBaseElement(height)
        local Base = Instance.new("Frame")
        Base.Size = UDim2.new(1, -2, 0, height or 32)
        Base.BackgroundColor3 = Color3.fromRGB(60, 45, 95)
        Base.BackgroundTransparency = 0.4
        Base.BorderSizePixel = 0
        Base.ClipsDescendants = true 
        Base.Parent = Container
        
        local Corner = Instance.new("UICorner")
        Corner.CornerRadius = UDim.new(0, 8)
        Corner.Parent = Base
        
        local Stroke = Instance.new("UIStroke")
        Stroke.Color = Color3.fromRGB(140, 60, 255)
        Stroke.Thickness = 2.0
        Stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        Stroke.Parent = Base
        
        return Base
    end

    -- [1] TOGGLE
    function Window:CreateToggle(name, default, callback)
        local toggled = default
        local Base = CreateBaseElement(32)
        
        local Trigger = Instance.new("TextButton")
        Trigger.Size = UDim2.new(1,0,1,0)
        Trigger.BackgroundTransparency = 1
        Trigger.Text = ""
        Trigger.Parent = Base
        local Lab = Instance.new("TextLabel")
        Lab.Text = name
        Lab.Position = UDim2.new(0, 10, 0, 0)
        Lab.Size = UDim2.new(1, -50, 1, 0)
        Lab.TextColor3 = Color3.fromRGB(200, 200, 200)
        Lab.Font = Enum.Font.Gotham
        Lab.TextSize = 10
        Lab.TextXAlignment = Enum.TextXAlignment.Left
        Lab.BackgroundTransparency = 1
        Lab.Parent = Base
        local SwitchBase = Instance.new("Frame")
        SwitchBase.Size = UDim2.new(0, 30, 0, 16)
        SwitchBase.Position = UDim2.new(1, -38, 0.5, -8)
        SwitchBase.BackgroundColor3 = toggled and Color3.fromRGB(140, 60, 255) or Color3.fromRGB(60, 50, 80)
        SwitchBase.BackgroundTransparency = toggled and 0.3 or 0.5
        SwitchBase.Parent = Base
        Instance.new("UICorner", SwitchBase).CornerRadius = UDim.new(1, 0)
        
        local SwitchStroke = Instance.new("UIStroke")
        SwitchStroke.Color = Color3.fromRGB(140, 60, 255)
        SwitchStroke.Thickness = 1.5
        SwitchStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        SwitchStroke.Parent = SwitchBase
        
        local Dot = Instance.new("Frame")
        Dot.Size = UDim2.new(0, 12, 0, 12)
        Dot.Position = toggled and UDim2.new(1, -14, 0.5, -6) or UDim2.new(0, 2, 0.5, -6)
        Dot.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        Dot.Parent = SwitchBase
        Instance.new("UICorner", Dot).CornerRadius = UDim.new(1, 0)

        Trigger.Activated:Connect(function()
            toggled = not toggled
            callback(toggled)
            local targetPos = toggled and UDim2.new(1, -14, 0.5, -6) or UDim2.new(0, 2, 0.5, -6)
            local targetColor = toggled and Color3.fromRGB(140, 60, 255) or Color3.fromRGB(60, 50, 80)
            local targetTransparency = toggled and 0.3 or 0.5
            Tween(Dot, {0.2, Enum.EasingStyle.Quad}, {Position = targetPos})
            Tween(SwitchBase, {0.2, Enum.EasingStyle.Quad}, {BackgroundColor3 = targetColor, BackgroundTransparency = targetTransparency})
        end)
    end

    -- [2] SLIDER
    function Window:CreateSlider(name, min, max, default, callback)
        local Base = CreateBaseElement(32)
        local Lab = Instance.new("TextLabel")
        Lab.Text = name .. ": " .. default
        Lab.Size = UDim2.new(1, 0, 0, 14)
        Lab.Position = UDim2.new(0, 10, 0, 2)
        Lab.TextColor3 = Color3.fromRGB(180, 180, 180)
        Lab.Font = Enum.Font.Gotham
        Lab.TextSize = 9
        Lab.TextXAlignment = Enum.TextXAlignment.Left
        Lab.BackgroundTransparency = 1
        Lab.Parent = Base
        local BarBack = Instance.new("Frame")
        BarBack.Size = UDim2.new(1, -20, 0, 4)
        BarBack.Position = UDim2.new(0, 10, 0, 22)
        BarBack.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
        BarBack.BorderSizePixel = 0
        BarBack.Parent = Base
        Instance.new("UICorner", BarBack).CornerRadius = UDim.new(1,0)
        local Fill = Instance.new("Frame")
        Fill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
        Fill.BackgroundColor3 = Color3.fromRGB(140, 60, 255)
        Fill.BorderSizePixel = 0
        Fill.Parent = BarBack
        Instance.new("UICorner", Fill).CornerRadius = UDim.new(1,0)

        local sliding = false
        local function update(input)
            local r = math.clamp((input.Position.X - BarBack.AbsolutePosition.X) / BarBack.AbsoluteSize.X, 0, 1)
            local val = math.floor(min + (max - min) * r)
            Fill.Size = UDim2.new(r, 0, 1, 0)
            Lab.Text = name .. ": " .. val
            callback(val)
        end

        Base.InputBegan:Connect(function(i) 
            if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
                sliding = true
                update(i)
            end
        end)
        UserInputService.InputChanged:Connect(function(i)
            if sliding and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then update(i) end
        end)
        UserInputService.InputEnded:Connect(function(i)
            if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then sliding = false end
        end)
    end

    -- [3] BUTTON
    function Window:CreateButton(name, callback)
        local Base = CreateBaseElement(32)
        local Btn = Instance.new("TextButton")
        Btn.Size = UDim2.new(1, 0, 1, 0)
        Btn.BackgroundTransparency = 1
        Btn.Text = name
        Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        Btn.Font = Enum.Font.GothamBold
        Btn.TextSize = 10
        Btn.Parent = Base
        Btn.Activated:Connect(function()
            Tween(Base, {0.1, Enum.EasingStyle.Quad}, {BackgroundColor3 = Color3.fromRGB(60, 30, 100)})
            task.wait(0.1)
            Tween(Base, {0.3, Enum.EasingStyle.Quad}, {BackgroundColor3 = Color3.fromRGB(18, 18, 22)})
            callback()
        end)
    end

    -- [4] DROPDOWN
    function Window:CreateDropdown(name, options, callback)
        local opened = false
        local dropHeight = 32 + (#options * 28) + 8 
        local Base = CreateBaseElement(32)
        
        local Trigger = Instance.new("TextButton")
        Trigger.Size = UDim2.new(1, 0, 0, 32)
        Trigger.BackgroundTransparency = 1
        Trigger.Text = ""
        Trigger.Parent = Base
        local Lab = Instance.new("TextLabel")
        Lab.Text = name
        Lab.Position = UDim2.new(0, 10, 0, 0)
        Lab.Size = UDim2.new(1, -30, 0, 32)
        Lab.TextColor3 = Color3.fromRGB(200, 200, 200)
        Lab.Font = Enum.Font.Gotham
        Lab.TextSize = 10
        Lab.TextXAlignment = Enum.TextXAlignment.Left
        Lab.BackgroundTransparency = 1
        Lab.Parent = Base
        local Arrow = Instance.new("TextLabel")
        Arrow.Text = "V"
        Arrow.Position = UDim2.new(1, -25, 0, 0)
        Arrow.Size = UDim2.new(0, 25, 0, 32)
        Arrow.TextColor3 = Color3.fromRGB(140, 60, 255)
        Arrow.Font = Enum.Font.GothamBold
        Arrow.TextSize = 9
        Arrow.BackgroundTransparency = 1
        Arrow.Parent = Base

        local ListFrame = Instance.new("Frame")
        ListFrame.Size = UDim2.new(1, 0, 0, #options * 28)
        ListFrame.Position = UDim2.new(0, 0, 0, 32)
        ListFrame.BackgroundTransparency = 1
        ListFrame.Parent = Base
        
        local ListLayout = Instance.new("UIListLayout")
        ListLayout.Parent = ListFrame
        ListLayout.SortOrder = Enum.SortOrder.LayoutOrder

        for _, option in ipairs(options) do
            local OptBtn = Instance.new("TextButton")
            OptBtn.Size = UDim2.new(1, 0, 0, 28)
            OptBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
            OptBtn.BorderSizePixel = 0
            OptBtn.Text = option
            OptBtn.TextColor3 = Color3.fromRGB(180, 180, 180)
            OptBtn.Font = Enum.Font.Gotham
            OptBtn.TextSize = 9
            OptBtn.Parent = ListFrame
            OptBtn.Activated:Connect(function()
                Lab.Text = name .. ": " .. option
                callback(option)
                opened = false
                Tween(Base, {0.3, Enum.EasingStyle.Quart}, {Size = UDim2.new(1, -2, 0, 32)})
                Arrow.Rotation = 0
            end)
        end

        Trigger.Activated:Connect(function()
            opened = not opened
            if opened then
                Tween(Base, {0.3, Enum.EasingStyle.Quart}, {Size = UDim2.new(1, -2, 0, dropHeight)})
                Arrow.Rotation = 180
            else
                Tween(Base, {0.3, Enum.EasingStyle.Quart}, {Size = UDim2.new(1, -2, 0, 32)})
                Arrow.Rotation = 0
            end
        end)
    end

    -- [5] LABEL
    function Window:CreateLabel(text)
        local Base = CreateBaseElement(20) 
        Base.BackgroundColor3 = Color3.fromRGB(180, 120, 255)
        Base.BackgroundTransparency = 0.6
        local Lab = Instance.new("TextLabel")
        Lab.Text = text
        Lab.Size = UDim2.new(1, 0, 1, 0)
        Lab.TextColor3 = Color3.fromRGB(255, 255, 255)
        Lab.Font = Enum.Font.GothamBold
        Lab.TextSize = 9
        Lab.BackgroundTransparency = 1
        Lab.Parent = Base
    end

    -- [6] TEXTBOX
    function Window:CreateTextBox(name, callback)
        local Base = CreateBaseElement(32)
        local Box = Instance.new("TextBox")
        Box.Size = UDim2.new(1, -10, 1, 0)
        Box.Position = UDim2.new(0, 10, 0, 0)
        Box.BackgroundTransparency = 1
        Box.Text = ""
        Box.PlaceholderText = name
        Box.PlaceholderColor3 = Color3.fromRGB(100, 100, 100)
        Box.TextColor3 = Color3.fromRGB(255, 255, 255)
        Box.Font = Enum.Font.Gotham
        Box.TextSize = 10
        Box.TextXAlignment = Enum.TextXAlignment.Left
        Box.Parent = Base
        Box.FocusLost:Connect(function() callback(Box.Text) end)
    end

    return Window
end

return Library
