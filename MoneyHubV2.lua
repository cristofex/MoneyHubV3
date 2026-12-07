-- MONEY HUB | CLZ EDITION V2
-- KEY: clzontop
-- AUTO FARM + AUTO REBIRTH
-- SERVER HOP + ANTI AFK

local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local UIS = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local TeleportService = game:GetService("TeleportService")
local VirtualUser = game:GetService("VirtualUser")

local player = Players.LocalPlayer

local RED = Color3.fromRGB(220, 0, 0)
local BLACK = Color3.fromRGB(10, 10, 10)
local DARK = Color3.fromRGB(22, 22, 22)
local WHITE = Color3.fromRGB(255, 255, 255)
local GREEN = Color3.fromRGB(0, 220, 70)

local KEY = "clzontop"

-- LIMPIAR GUI ANTERIOR

pcall(function()
    CoreGui:FindFirstChild("MoneyHub"):Destroy()
end)

local gui = Instance.new("ScreenGui")
gui.Name = "MoneyHub"
gui.ResetOnSpawn = false

pcall(function()
    gui.Parent = CoreGui
end)

if not gui.Parent then
    gui.Parent = player.PlayerGui
end

-- FUNCIONES VISUALES

local function corner(obj)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 8)
    c.Parent = obj

    local s = Instance.new("UIStroke")
    s.Color = RED
    s.Thickness = 1.5
    s.Parent = obj
end

local function makeButton(parent, text, pos, size)
    local b = Instance.new("TextButton")
    b.Parent = parent
    b.Position = pos
    b.Size = size
    b.BackgroundColor3 = BLACK
    b.Text = text
    b.TextColor3 = WHITE
    b.Font = Enum.Font.GothamBold
    b.TextSize = 14
    corner(b)
    return b
end

local function makeLabel(parent, text, pos, size)
    local l = Instance.new("TextLabel")
    l.Parent = parent
    l.Position = pos
    l.Size = size
    l.BackgroundTransparency = 1
    l.Text = text
    l.TextColor3 = WHITE
    l.Font = Enum.Font.GothamBold
    l.TextSize = 15
    l.TextXAlignment = Enum.TextXAlignment.Left
    return l
end

-- KEY SYSTEM

local keyFrame = Instance.new("Frame")
keyFrame.Parent = gui
keyFrame.Size = UDim2.fromOffset(320, 190)
keyFrame.Position = UDim2.new(.5, -160, .5, -95)
keyFrame.BackgroundColor3 = BLACK
corner(keyFrame)

local keyTitle = makeLabel(
    keyFrame,
    "MONEY HUB | CLZ",
    UDim2.fromOffset(20, 15),
    UDim2.new(1, -40, 0, 35)
)

keyTitle.TextColor3 = RED
keyTitle.TextSize = 21
keyTitle.TextXAlignment = Enum.TextXAlignment.Center

local keyBox = Instance.new("TextBox")
keyBox.Parent = keyFrame
keyBox.Position = UDim2.fromOffset(25, 65)
keyBox.Size = UDim2.new(1, -50, 0, 40)
keyBox.BackgroundColor3 = DARK
keyBox.Text = ""
keyBox.PlaceholderText = "ENTER KEY..."
keyBox.TextColor3 = WHITE
keyBox.PlaceholderColor3 = Color3.fromRGB(150,150,150)
keyBox.Font = Enum.Font.GothamBold
keyBox.TextSize = 14
keyBox.ClearTextOnFocus = false
corner(keyBox)

local keyButton = makeButton(
    keyFrame,
    "UNLOCK",
    UDim2.fromOffset(25, 120),
    UDim2.new(1, -50, 0, 40)
)

local keyStatus = makeLabel(
    keyFrame,
    "",
    UDim2.fromOffset(20, 165),
    UDim2.new(1, -40, 0, 20)
)

keyStatus.TextColor3 = RED
keyStatus.TextXAlignment = Enum.TextXAlignment.Center

-- VENTANA PRINCIPAL

local main = Instance.new("Frame")
main.Parent = gui
main.Size = UDim2.fromOffset(570, 360)
main.Position = UDim2.new(.5, -285, .5, -180)
main.BackgroundColor3 = BLACK
main.Visible = false
corner(main)

-- HEADER

local header = Instance.new("Frame")
header.Parent = main
header.Size = UDim2.new(1, 0, 0, 45)
header.BackgroundColor3 = DARK

local title = makeLabel(
    header,
    "MONEY HUB | CLZ",
    UDim2.fromOffset(15, 0),
    UDim2.new(.7, 0, 1, 0)
)

title.TextColor3 = RED
title.TextSize = 20

local minimize = makeButton(
    header, "—",
    UDim2.new(1, -83, 0, 7),
    UDim2.fromOffset(32, 30)
)

local close = makeButton(
    header, "X",
    UDim2.new(1, -43, 0, 7),
    UDim2.fromOffset(32, 30)
)

-- ARRASTRAR

local dragging = false
local dragStart
local startPosition

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPosition = main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart

        main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

-- SIDEBAR

local sidebar = Instance.new("Frame")
sidebar.Parent = main
sidebar.Position = UDim2.fromOffset(8, 53)
sidebar.Size = UDim2.new(0, 145, 1, -62)
sidebar.BackgroundColor3 = DARK
corner(sidebar)

local content = Instance.new("Frame")
content.Parent = main
content.Position = UDim2.fromOffset(160, 53)
content.Size = UDim2.new(1, -168, 1, -62)
content.BackgroundColor3 = DARK
corner(content)

-- PAGINAS

local pages = {}

local function createPage(name)
    local page = Instance.new("Frame")
    page.Parent = content
    page.Size = UDim2.fromScale(1, 1)
    page.BackgroundTransparency = 1
    page.Visible = false
    pages[name] = page
    return page
end

local farmPage = createPage("AUTO FARM")
local rebirthPage = createPage("AUTO REBIRTH")
local utilityPage = createPage("UTILITIES")

local function showPage(name)
    for n, page in pairs(pages) do
        page.Visible = n == name
    end
end

-- NAVEGACION

local farmNav = makeButton(
    sidebar, "AUTO FARM",
    UDim2.fromOffset(7, 15),
    UDim2.new(1, -14, 0, 45)
)

local rebirthNav = makeButton(
    sidebar, "AUTO REBIRTH",
    UDim2.fromOffset(7, 70),
    UDim2.new(1, -14, 0, 45)
)

local utilityNav = makeButton(
    sidebar, "UTILITIES",
    UDim2.fromOffset(7, 125),
    UDim2.new(1, -14, 0, 45)
)

farmNav.Activated:Connect(function()
    showPage("AUTO FARM")
end)

rebirthNav.Activated:Connect(function()
    showPage("AUTO REBIRTH")
end)

utilityNav.Activated:Connect(function()
    showPage("UTILITIES")
end)

-- AUTO FARM

makeLabel(
    farmPage,
    "AUTO FARM STRENGTH",
    UDim2.fromOffset(15, 15),
    UDim2.fromOffset(300, 35)
).TextColor3 = RED

local farmStatus = makeLabel(
    farmPage, "STATUS: OFF",
    UDim2.fromOffset(15, 65),
    UDim2.fromOffset(250, 30)
)

local farmToggle = makeButton(
    farmPage, "AUTO FARM: OFF",
    UDim2.fromOffset(15, 110),
    UDim2.fromOffset(230, 45)
)

makeLabel(
    farmPage, "INTERVAL: 0.1 SECONDS",
    UDim2.fromOffset(15, 170),
    UDim2.fromOffset(250, 30)
)

local farm = false
local farmInterval = 0.1

farmToggle.Activated:Connect(function()
    farm = not farm

    farmToggle.Text = farm and "AUTO FARM: ON" or "AUTO FARM: OFF"
    farmStatus.Text = farm and "STATUS: ACTIVE" or "STATUS: OFF"
    farmStatus.TextColor3 = farm and GREEN or RED

    if farm then
        task.spawn(function()
            while farm and gui.Parent do
                pcall(function()
                    local muscle = player:FindFirstChild("muscleEvent")
                    if muscle then
                        muscle:FireServer("rep")
                    end
                end)

                task.wait(farmInterval)
            end
        end)
    end
end)

-- AUTO REBIRTH

makeLabel(
    rebirthPage, "AUTO REBIRTH",
    UDim2.fromOffset(15, 15),
    UDim2.fromOffset(300, 35)
).TextColor3 = RED

local rebirthStatus = makeLabel(
    rebirthPage, "STATUS: OFF",
    UDim2.fromOffset(15, 65),
    UDim2.fromOffset(250, 30)
)

local rebirthToggle = makeButton(
    rebirthPage, "AUTO REBIRTH: OFF",
    UDim2.fromOffset(15, 110),
    UDim2.fromOffset(230, 45)
)

local rebirth = false

rebirthToggle.Activated:Connect(function()
    rebirth = not rebirth

    rebirthToggle.Text = rebirth
        and "AUTO REBIRTH: ON"
        or "AUTO REBIRTH: OFF"

    rebirthStatus.Text = rebirth
        and "STATUS: ACTIVE"
        or "STATUS: OFF"

    rebirthStatus.TextColor3 = rebirth and GREEN or RED

    if rebirth then
        task.spawn(function()
            while rebirth and gui.Parent do
                pcall(function()
                    local events = RS:FindFirstChild("rEvents")

                    if events then
                        local remote = events:FindFirstChild("rebirthRemote")

                        if remote then
                            remote:InvokeServer("rebirthRequest")
                        end
                    end
                end)

                task.wait(0.1)
            end
        end)
    end
end)

-- UTILITIES

makeLabel(
    utilityPage,
    "CLZ UTILITIES",
    UDim2.fromOffset(15, 15),
    UDim2.fromOffset(300, 35)
).TextColor3 = RED

local afkStatus = makeLabel(
    utilityPage,
    "ANTI AFK: OFF",
    UDim2.fromOffset(15, 65),
    UDim2.fromOffset(250, 30)
)

local afkToggle = makeButton(
    utilityPage,
    "ANTI AFK: OFF",
    UDim2.fromOffset(15, 105),
    UDim2.fromOffset(230, 40)
)

local antiAfk = false

afkToggle.Activated:Connect(function()
    antiAfk = not antiAfk

    afkToggle.Text = antiAfk and "ANTI AFK: ON" or "ANTI AFK: OFF"
    afkStatus.Text = antiAfk and "ANTI AFK: ACTIVE" or "ANTI AFK: OFF"
    afkStatus.TextColor3 = antiAfk and GREEN or RED
end)

player.Idled:Connect(function()
    if antiAfk then
        pcall(function()
            VirtualUser:CaptureController()
            VirtualUser:ClickButton2(Vector2.new(0, 0))
        end)
    end
end)

local hopButton = makeButton(
    utilityPage,
    "SERVER HOP",
    UDim2.fromOffset(15, 165),
    UDim2.fromOffset(230, 40)
)

local hopStatus = makeLabel(
    utilityPage,
    "SERVER HOP: READY",
    UDim2.fromOffset(15, 215),
    UDim2.fromOffset(270, 30)
)

hopButton.Activated:Connect(function()
    hopStatus.Text = "SERVER HOP: SEARCHING..."
    hopStatus.TextColor3 = GREEN

    local success, err = pcall(function()
        TeleportService:Teleport(game.PlaceId, player)
    end)

    if not success then
        hopStatus.Text = "SERVER HOP: FAILED"
        hopStatus.TextColor3 = RED
        warn(err)
    end
end)

-- MINIMIZAR

local minimized = false

minimize.Activated:Connect(function()
    minimized = not minimized

    sidebar.Visible = not minimized
    content.Visible = not minimized

    main.Size = minimized
        and UDim2.fromOffset(570, 45)
        or UDim2.fromOffset(570, 360)

    minimize.Text = minimized and "+" or "—"
end)

-- CERRAR

local confirm = Instance.new("Frame")
confirm.Parent = gui
confirm.Size = UDim2.fromOffset(280, 140)
confirm.Position = UDim2.new(.5, -140, .5, -70)
confirm.BackgroundColor3 = BLACK
confirm.Visible = false
confirm.ZIndex = 5
corner(confirm)

local question = makeLabel(
    confirm, "CLOSE MONEY HUB?",
    UDim2.fromOffset(15, 15),
    UDim2.fromOffset(250, 35)
)

question.TextXAlignment = Enum.TextXAlignment.Center
question.ZIndex = 6

local yes = makeButton(
    confirm, "YES",
    UDim2.fromOffset(20, 80),
    UDim2.fromOffset(105, 35)
)

local no = makeButton(
    confirm, "NO",
    UDim2.fromOffset(155, 80),
    UDim2.fromOffset(105, 35)
)

yes.ZIndex = 6
no.ZIndex = 6

close.Activated:Connect(function()
    confirm.Visible = true
end)

no.Activated:Connect(function()
    confirm.Visible = false
end)

yes.Activated:Connect(function()
    farm = false
    rebirth = false
    antiAfk = false
    gui:Destroy()
end)

-- VALIDAR KEY

keyButton.Activated:Connect(function()
    if keyBox.Text == KEY then
        keyStatus.Text = "ACCESS GRANTED!"
        keyStatus.TextColor3 = GREEN

        task.wait(0.3)

        keyFrame.Visible = false
        main.Visible = true
        showPage("AUTO FARM")
    else
        keyStatus.Text = "WRONG KEY!"
        keyStatus.TextColor3 = RED
        keyBox.Text = ""
    end
end)

keyBox.FocusLost:Connect(function(enterPressed)
    if enterPressed then
        keyButton:Activate()
    end
end)

