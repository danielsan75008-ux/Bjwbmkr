--// ORANGE REMOTE MANAGER
--// Para uso no seu próprio jogo Roblox
--// Até 50 Botões + 50 Auto Remotes

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

--==================================================
-- CONFIGURAÇÃO
--==================================================

local MAX_ITEMS = 50

local MIN_INTERVAL = 0.001 -- 1 ms
local MAX_INTERVAL = 60    -- 1 minuto

local ORANGE = Color3.fromRGB(255, 125, 20)
local BLACK = Color3.fromRGB(8, 8, 9)
local PANEL = Color3.fromRGB(15, 15, 17)
local ELEMENT = Color3.fromRGB(25, 25, 28)

--==================================================
-- GUI PRINCIPAL
--==================================================

local GUI = Instance.new("ScreenGui")
GUI.Name = "OrangeRemoteManager"
GUI.ResetOnSpawn = false
GUI.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
GUI.Parent = PlayerGui

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.fromOffset(330, 390)
Main.Position = UDim2.new(0.5, -165, 0.5, -195)
Main.BackgroundColor3 = BLACK
Main.BackgroundTransparency = 0.18
Main.BorderSizePixel = 0
Main.Parent = GUI

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 10)
MainCorner.Parent = Main

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = ORANGE
MainStroke.Thickness = 1
MainStroke.Transparency = 0.1
MainStroke.Parent = Main

--==================================================
-- ARRASTAR GUI
--==================================================

local dragging = false
local dragStart
local startPosition

Main.InputBegan:Connect(function(input)

    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

        dragging = true
        dragStart = input.Position
        startPosition = Main.Position

        input.Changed:Connect(function()

            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end

        end)

    end

end)

UserInputService.InputChanged:Connect(function(input)

    if dragging
        and (
            input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch
        ) then

        local delta = input.Position - dragStart

        Main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )

    end

end)

--==================================================
-- TÍTULO
--==================================================

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -115, 0, 38)
Title.Position = UDim2.fromOffset(10, 3)
Title.BackgroundTransparency = 1
Title.Text = "⚡  REMOTE MANAGER"
Title.TextColor3 = ORANGE
Title.TextSize = 16
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Main

--==================================================
-- CONTROLES
--==================================================

local WindowControls = Instance.new("Frame")
WindowControls.Size = UDim2.fromOffset(100, 30)
WindowControls.Position = UDim2.new(1, -105, 0, 5)
WindowControls.BackgroundTransparency = 1
WindowControls.Parent = Main

local ControlsLayout = Instance.new("UIListLayout")
ControlsLayout.FillDirection = Enum.FillDirection.Horizontal
ControlsLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
ControlsLayout.Padding = UDim.new(0, 4)
ControlsLayout.Parent = WindowControls

local function createControl(text)

    local button = Instance.new("TextButton")

    button.Size = UDim2.fromOffset(30, 28)
    button.BackgroundColor3 = ELEMENT
    button.BackgroundTransparency = 0.1
    button.BorderSizePixel = 0
    button.Text = text
    button.TextColor3 = ORANGE
    button.TextSize = 14
    button.Font = Enum.Font.GothamBold
    button.AutoButtonColor = false
    button.Parent = WindowControls

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = button

    local stroke = Instance.new("UIStroke")
    stroke.Color = ORANGE
    stroke.Thickness = 1
    stroke.Transparency = 0.45
    stroke.Parent = button

    return button

end

local MinimizeButton = createControl("−")
local RestoreButton = createControl("□")
local CloseButton = createControl("×")

--==================================================
-- ABAS
--==================================================

local Tabs = Instance.new("Frame")
Tabs.Size = UDim2.new(1, -20, 0, 36)
Tabs.Position = UDim2.fromOffset(10, 42)
Tabs.BackgroundTransparency = 1
Tabs.Parent = Main

local TabLayout = Instance.new("UIListLayout")
TabLayout.FillDirection = Enum.FillDirection.Horizontal
TabLayout.Padding = UDim.new(0, 6)
TabLayout.Parent = Tabs

local function createTab(text)

    local button = Instance.new("TextButton")

    button.Size = UDim2.new(0.5, -3, 1, 0)
    button.BackgroundColor3 = ELEMENT
    button.BorderSizePixel = 0
    button.Text = text
    button.TextColor3 = Color3.fromRGB(200, 200, 205)
    button.TextSize = 12
    button.Font = Enum.Font.GothamBold
    button.AutoButtonColor = false
    button.Parent = Tabs

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 7)
    corner.Parent = button

    local stroke = Instance.new("UIStroke")
    stroke.Color = ORANGE
    stroke.Thickness = 1
    stroke.Transparency = 0.55
    stroke.Parent = button

    return button

end

local ButtonTab = createTab("🟧 BOTÕES")
local AutoTab = createTab("⚡ AUTO")

--==================================================
-- PÁGINAS
--==================================================

local Pages = Instance.new("Frame")
Pages.Size = UDim2.new(1, -20, 1, -88)
Pages.Position = UDim2.fromOffset(10, 84)
Pages.BackgroundTransparency = 1
Pages.Parent = Main

local ButtonPage = Instance.new("Frame")
ButtonPage.Size = UDim2.fromScale(1, 1)
ButtonPage.BackgroundTransparency = 1
ButtonPage.Parent = Pages

local AutoPage = Instance.new("Frame")
AutoPage.Size = UDim2.fromScale(1, 1)
AutoPage.BackgroundTransparency = 1
AutoPage.Visible = false
AutoPage.Parent = Pages

--==================================================
-- SCROLL
--==================================================

local function createScroll(parent)

    local scroll = Instance.new("ScrollingFrame")

    scroll.Size = UDim2.new(1, 0, 1, -42)
    scroll.BackgroundTransparency = 1
    scroll.BorderSizePixel = 0
    scroll.ScrollBarThickness = 3
    scroll.ScrollBarImageColor3 = ORANGE
    scroll.CanvasSize = UDim2.fromOffset(0, 0)
    scroll.Parent = parent

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 7)
    layout.Parent = scroll

    layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()

        scroll.CanvasSize = UDim2.fromOffset(
            0,
            layout.AbsoluteContentSize.Y + 10
        )

    end)

    return scroll

end

local ButtonScroll = createScroll(ButtonPage)
local AutoScroll = createScroll(AutoPage)

--==================================================
-- BOTÃO ADICIONAR
--==================================================

local function createAddButton(parent, text)

    local button = Instance.new("TextButton")

    button.Size = UDim2.new(1, 0, 0, 34)
    button.Position = UDim2.new(0, 0, 1, -34)
    button.BackgroundColor3 = ORANGE
    button.BorderSizePixel = 0
    button.Text = text
    button.TextColor3 = Color3.fromRGB(10, 10, 10)
    button.TextSize = 12
    button.Font = Enum.Font.GothamBold
    button.AutoButtonColor = false
    button.Parent = parent

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 7)
    corner.Parent = button

    return button

end

local AddButton = createAddButton(
    ButtonPage,
    "+  ADICIONAR BOTÃO"
)

local AddAuto = createAddButton(
    AutoPage,
    "+  ADICIONAR AUTO REMOTE"
)

--==================================================
-- TEXTBOX
--==================================================

local function createBox(parent, placeholder, value)

    local box = Instance.new("TextBox")

    box.Size = UDim2.new(1, 0, 0, 28)
    box.BackgroundColor3 = ELEMENT
    box.BackgroundTransparency = 0.1
    box.BorderSizePixel = 0

    box.PlaceholderText = placeholder
    box.Text = value or ""

    box.TextColor3 = Color3.fromRGB(235, 235, 235)
    box.PlaceholderColor3 = Color3.fromRGB(110, 110, 115)

    box.TextSize = 11
    box.Font = Enum.Font.Gotham
    box.ClearTextOnFocus = false

    box.Parent = parent

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 5)
    corner.Parent = box

    local stroke = Instance.new("UIStroke")
    stroke.Color = ORANGE
    stroke.Thickness = 1
    stroke.Transparency = 0.65
    stroke.Parent = box

    return box

end

--==================================================
-- LABEL
--==================================================

local function createLabel(parent, text)

    local label = Instance.new("TextLabel")

    label.Size = UDim2.new(1, 0, 0, 15)
    label.BackgroundTransparency = 1

    label.Text = text
    label.TextColor3 = Color3.fromRGB(170, 170, 175)

    label.TextSize = 10
    label.Font = Enum.Font.GothamMedium

    label.TextXAlignment = Enum.TextXAlignment.Left

    label.Parent = parent

    return label

end

--==================================================
-- ENCONTRAR REMOTE
--==================================================

local function findRemote(path)

    local current = ReplicatedStorage

    for part in string.gmatch(path, "[^%.]+") do

        current = current:FindFirstChild(part)

        if not current then
            return nil
        end

    end

    if current:IsA("RemoteEvent")
        or current:IsA("RemoteFunction") then

        return current

    end

    return nil

end

--==================================================
-- ARGUMENTOS
--==================================================

local function parseArguments(text)

    local args = {}

    if not text or text == "" then
        return args
    end

    for value in string.gmatch(text, "[^,]+") do

        value = value:match("^%s*(.-)%s*$")

        if value == "true" then

            table.insert(args, true)

        elseif value == "false" then

            table.insert(args, false)

        elseif tonumber(value) then

            table.insert(args, tonumber(value))

        else

            value = value:gsub('^"(.*)"$', "%1")
            value = value:gsub("^'(.*)'$", "%1")

            table.insert(args, value)

        end

    end

    return args

end

--==================================================
-- EXECUTAR REMOTE
--==================================================

local function executeRemote(remotePath, args)

    if remotePath == "" then
        return
    end

    local remote = findRemote(remotePath)

    if not remote then

        warn(
            "[Remote Manager] Remote não encontrado:",
            remotePath
        )

        return

    end

    if remote:IsA("RemoteEvent") then

        remote:FireServer(table.unpack(args))

    elseif remote:IsA("RemoteFunction") then

        remote:InvokeServer(table.unpack(args))

    end

end

--==================================================
-- CONTADORES
--==================================================

local buttonCount = 0
local autoCount = 0

local autoStates = {}

--==================================================
-- CRIAR BOTÃO REMOTE
--==================================================

local function createRemoteButton()

    if buttonCount >= MAX_ITEMS then

        warn("[Remote Manager] Limite de 50 botões atingido.")

        return

    end

    buttonCount += 1

    local item = Instance.new("Frame")

    item.Size = UDim2.new(1, -4, 0, 170)

    item.BackgroundColor3 = PANEL
    item.BackgroundTransparency = 0.08

    item.BorderSizePixel = 0

    item.Parent = ButtonScroll

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = item

    local stroke = Instance.new("UIStroke")
    stroke.Color = ORANGE
    stroke.Thickness = 1
    stroke.Transparency = 0.55
    stroke.Parent = item

    local padding = Instance.new("UIPadding")

    padding.PaddingTop = UDim.new(0, 7)
    padding.PaddingBottom = UDim.new(0, 7)
    padding.PaddingLeft = UDim.new(0, 7)
    padding.PaddingRight = UDim.new(0, 7)

    padding.Parent = item

    local content = Instance.new("Frame")

    content.Size = UDim2.fromScale(1, 1)
    content.BackgroundTransparency = 1
    content.Parent = item

    local layout = Instance.new("UIListLayout")

    layout.Padding = UDim.new(0, 4)
    layout.Parent = content

    createLabel(content, "NOME DO BOTÃO")

    local nameBox = createBox(
        content,
        "Ex: Attack",
        "Remote " .. buttonCount
    )

    createLabel(content, "REMOTE")

    local remoteBox = createBox(
        content,
        "Ex: Events.Attack",
        ""
    )

    createLabel(content, "ARGUMENTOS")

    local argsBox = createBox(
        content,
        'Ex: "Normal", 100',
        ""
    )

    local row = Instance.new("Frame")

    row.Size = UDim2.new(1, 0, 0, 29)
    row.BackgroundTransparency = 1
    row.Parent = content

    local execute = Instance.new("TextButton")

    execute.Size = UDim2.new(0.78, -3, 1, 0)

    execute.BackgroundColor3 = ORANGE
    execute.BorderSizePixel = 0

    execute.Text = "EXECUTAR"

    execute.TextColor3 = Color3.fromRGB(10, 10, 10)
    execute.TextSize = 11
    execute.Font = Enum.Font.GothamBold

    execute.Parent = row

    local executeCorner = Instance.new("UICorner")
    executeCorner.CornerRadius = UDim.new(0, 5)
    executeCorner.Parent = execute

    local remove = Instance.new("TextButton")

    remove.Size = UDim2.new(0.22, -3, 1, 0)
    remove.Position = UDim2.new(0.78, 3, 0, 0)

    remove.BackgroundColor3 = Color3.fromRGB(45, 45, 48)

    remove.BorderSizePixel = 0

    remove.Text = "🗑"

    remove.TextColor3 = Color3.fromRGB(240, 240, 240)

    remove.TextSize = 12

    remove.Parent = row

    local removeCorner = Instance.new("UICorner")
    removeCorner.CornerRadius = UDim.new(0, 5)
    removeCorner.Parent = remove

    execute.MouseButton1Click:Connect(function()

        executeRemote(
            remoteBox.Text,
            parseArguments(argsBox.Text)
        )

    end)

    remove.MouseButton1Click:Connect(function()

        item:Destroy()

        buttonCount -= 1

    end)

end

--==================================================
-- CRIAR AUTO REMOTE
--==================================================

local function createAutoRemote()

    if autoCount >= MAX_ITEMS then

        warn("[Remote Manager] Limite de 50 Auto Remotes atingido.")

        return

    end

    autoCount += 1

    local item = Instance.new("Frame")

    item.Size = UDim2.new(1, -4, 0, 190)

    item.BackgroundColor3 = PANEL
    item.BackgroundTransparency = 0.08

    item.BorderSizePixel = 0

    item.Parent = AutoScroll

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = item

    local stroke = Instance.new("UIStroke")
    stroke.Color = ORANGE
    stroke.Thickness = 1
    stroke.Transparency = 0.55
    stroke.Parent = item

    local padding = Instance.new("UIPadding")

    padding.PaddingTop = UDim.new(0, 7)
    padding.PaddingBottom = UDim.new(0, 7)
    padding.PaddingLeft = UDim.new(0, 7)
    padding.PaddingRight = UDim.new(0, 7)

    padding.Parent = item

    local content = Instance.new("Frame")

    content.Size = UDim2.fromScale(1, 1)
    content.BackgroundTransparency = 1

    content.Parent = item

    local layout = Instance.new("UIListLayout")

    layout.Padding = UDim.new(0, 4)

    layout.Parent = content

    createLabel(content, "NOME")

    local nameBox = createBox(
        content,
        "Nome do Toggle",
        "Auto " .. autoCount
    )

    createLabel(content, "REMOTE")

    local remoteBox = createBox(
        content,
        "Ex: Events.Attack",
        ""
    )

    createLabel(content, "ARGUMENTOS")

    local argsBox = createBox(
        content,
        'Ex: "Normal", 100',
        ""
    )

    createLabel(content, "INTERVALO")

    local intervalRow = Instance.new("Frame")

    intervalRow.Size = UDim2.new(1, 0, 0, 28)

    intervalRow.BackgroundTransparency = 1

    intervalRow.Parent = content

    local intervalBox = createBox(
        intervalRow,
        "1",
        "1"
    )

    intervalBox.Size = UDim2.new(0.65, -3, 1, 0)

    local unitButton = Instance.new("TextButton")

    unitButton.Size = UDim2.new(0.35, -3, 1, 0)

    unitButton.Position = UDim2.new(0.65, 3, 0, 0)

    unitButton.BackgroundColor3 = ELEMENT

    unitButton.BorderSizePixel = 0

    unitButton.Text = "s"

    unitButton.TextColor3 = Color3.fromRGB(235, 235, 235)

    unitButton.TextSize = 11

    unitButton.Font = Enum.Font.GothamBold

    unitButton.Parent = intervalRow

    local unitCorner = Instance.new("UICorner")
    unitCorner.CornerRadius = UDim.new(0, 5)
    unitCorner.Parent = unitButton

    local unitStroke = Instance.new("UIStroke")

    unitStroke.Color = ORANGE
    unitStroke.Thickness = 1
    unitStroke.Transparency = 0.65

    unitStroke.Parent = unitButton

    local units = {
        "ms",
        "s",
        "m"
    }

    local unitIndex = 2

    unitButton.MouseButton1Click:Connect(function()

        unitIndex += 1

        if unitIndex > #units then
            unitIndex = 1
        end

        unitButton.Text = units[unitIndex]

    end)

    --==================================================
    -- TOGGLE
    --==================================================

    local toggleRow = Instance.new("Frame")

    toggleRow.Size = UDim2.new(1, 0, 0, 30)

    toggleRow.BackgroundTransparency = 1

    toggleRow.Parent = content

    local toggle = Instance.new("TextButton")

    toggle.Size = UDim2.new(0.78, -3, 1, 0)

    toggle.BackgroundColor3 = Color3.fromRGB(38, 38, 41)

    toggle.BorderSizePixel = 0

    toggle.Text = "OFF  •  " .. nameBox.Text

    toggle.TextColor3 = Color3.fromRGB(220, 220, 225)

    toggle.TextSize = 11

    toggle.Font = Enum.Font.GothamBold

    toggle.Parent = toggleRow

    local toggleCorner = Instance.new("UICorner")

    toggleCorner.CornerRadius = UDim.new(0, 5)

    toggleCorner.Parent = toggle

    local remove = Instance.new("TextButton")

    remove.Size = UDim2.new(0.22, -3, 1, 0)

    remove.Position = UDim2.new(0.78, 3, 0, 0)

    remove.BackgroundColor3 = Color3.fromRGB(45, 45, 48)

    remove.BorderSizePixel = 0

    remove.Text = "🗑"

    remove.TextColor3 = Color3.fromRGB(240, 240, 240)

    remove.TextSize = 12

    remove.Parent = toggleRow

    local removeCorner = Instance.new("UICorner")

    removeCorner.CornerRadius = UDim.new(0, 5)

    removeCorner.Parent = remove

    local state = {
        running = false
    }

    autoStates[item] = state

    local function updateToggle()

        if state.running then

            toggle.Text = "ON  •  " .. nameBox.Text

            toggle.BackgroundColor3 = ORANGE

            toggle.TextColor3 = Color3.fromRGB(10, 10, 10)

        else

            toggle.Text = "OFF  •  " .. nameBox.Text

            toggle.BackgroundColor3 = Color3.fromRGB(38, 38, 41)

            toggle.TextColor3 = Color3.fromRGB(220, 220, 225)

        end

    end

    nameBox:GetPropertyChangedSignal("Text"):Connect(function()

        if not state.running then

            toggle.Text = "OFF  •  " .. nameBox.Text

        end

    end)

    toggle.MouseButton1Click:Connect(function()

        state.running = not state.running

        updateToggle()

        if state.running then

            task.spawn(function()

                while state.running
                    and item.Parent
                    and GUI.Parent do

                    local value = tonumber(intervalBox.Text)

                    if value and remoteBox.Text ~= "" then

                        local seconds

                        if unitButton.Text == "ms" then

                            seconds = value / 1000

                        elseif unitButton.Text == "s" then

                            seconds = value

                        else

                            seconds = value * 60

                        end

                        seconds = math.clamp(
                            seconds,
                            MIN_INTERVAL,
                            MAX_INTERVAL
                        )

                        executeRemote(
                            remoteBox.Text,
                            parseArguments(argsBox.Text)
                        )

                        task.wait(seconds)

                    else

                        task.wait(0.1)

                    end

                end

            end)

        end

    end)

    remove.MouseButton1Click:Connect(function()

        state.running = false

        autoStates[item] = nil

        item:Destroy()

        autoCount -= 1

    end)

end

--==================================================
-- SISTEMA DE ABAS
--==================================================

local function selectTab(page)

    ButtonPage.Visible = page == ButtonPage

    AutoPage.Visible = page == AutoPage

    ButtonTab.BackgroundColor3 =
        page == ButtonPage and ORANGE or ELEMENT

    AutoTab.BackgroundColor3 =
        page == AutoPage and ORANGE or ELEMENT

    ButtonTab.TextColor3 =
        page == ButtonPage
        and Color3.fromRGB(10, 10, 10)
        or Color3.fromRGB(200, 200, 205)

    AutoTab.TextColor3 =
        page == AutoPage
        and Color3.fromRGB(10, 10, 10)
        or Color3.fromRGB(200, 200, 205)

end

ButtonTab.MouseButton1Click:Connect(function()

    selectTab(ButtonPage)

end)

AutoTab.MouseButton1Click:Connect(function()

    selectTab(AutoPage)

end)

--==================================================
-- ADICIONAR
--==================================================

AddButton.MouseButton1Click:Connect(function()

    createRemoteButton()

end)

AddAuto.MouseButton1Click:Connect(function()

    createAutoRemote()

end)

--==================================================
-- MINIMIZAR / RESTAURAR
--==================================================

local minimized = false

local originalSize = Main.Size

local function setMinimized(value)

    minimized = value

    Tabs.Visible = not value

    Pages.Visible = not value

    if value then

        Main.Size = UDim2.fromOffset(330, 48)

    else

        Main.Size = originalSize

    end

end

MinimizeButton.MouseButton1Click:Connect(function()

    setMinimized(true)

end)

RestoreButton.MouseButton1Click:Connect(function()

    setMinimized(false)

end)

--==================================================
-- FECHAR
--==================================================

CloseButton.MouseButton1Click:Connect(function()

    for _, state in pairs(autoStates) do

        state.running = false

    end

    GUI:Destroy()

end)

--==================================================
-- INICIALIZAÇÃO
--==================================================

RestoreButton.Visible = true

createRemoteButton()

createAutoRemote()

selectTab(ButtonPage)