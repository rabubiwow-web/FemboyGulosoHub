
--==================================================
-- FEMBOYGULOSO HUB | V1.0
-- Interface visual Roblox Studio
--==================================================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local Pink = Color3.fromRGB(255, 65, 155)
local Dark = Color3.fromRGB(25, 25, 27)
local SidebarColor = Color3.fromRGB(31, 31, 34)
local White = Color3.fromRGB(240, 240, 245)

local GUI = Instance.new("ScreenGui")
GUI.Name = "FemboyGulosoHub"
GUI.ResetOnSpawn = false
GUI.IgnoreGuiInset = true
GUI.Parent = PlayerGui

local function Create(class, properties, parent)
    local object = Instance.new(class)

    for property, value in pairs(properties) do
        object[property] = value
    end

    object.Parent = parent
    return object
end

local function Tween(object, properties, duration)
    TweenService:Create(
        object,
        TweenInfo.new(duration or 0.25, Enum.EasingStyle.Quart,
            Enum.EasingDirection.Out),
        properties
    ):Play()
end

-- LOADING SCREEN

local Loading = Create("Frame", {
    Size = UDim2.fromScale(1, 1),
    BackgroundColor3 = Dark,
    BorderSizePixel = 0
}, GUI)

local LoadingTitle = Create("TextLabel", {
    Size = UDim2.new(1, 0, 0, 55),
    Position = UDim2.new(0, 0, 0.38, 0),
    BackgroundTransparency = 1,
    Text = "femboygulosohub",
    TextColor3 = Pink,
    TextSize = 32,
    Font = Enum.Font.GothamBold
}, Loading)

local LoadingText = Create("TextLabel", {
    Size = UDim2.new(1, 0, 0, 25),
    Position = UDim2.new(0, 0, 0.48, 0),
    BackgroundTransparency = 1,
    Text = "Initializing interface...",
    TextColor3 = White,
    TextSize = 14,
    Font = Enum.Font.Gotham
}, Loading)

local BarBackground = Create("Frame", {
    Size = UDim2.new(0, 280, 0, 7),
    Position = UDim2.new(0.5, -140, 0.55, 0),
    BackgroundColor3 = Color3.fromRGB(55, 55, 60),
    BorderSizePixel = 0
}, Loading)

Create("UICorner", {
    CornerRadius = UDim.new(1, 0)
}, BarBackground)

local Bar = Create("Frame", {
    Size = UDim2.new(0, 0, 1, 0),
    BackgroundColor3 = Pink,
    BorderSizePixel = 0
}, BarBackground)

Create("UICorner", {
    CornerRadius = UDim.new(1, 0)
}, Bar)

-- MAIN WINDOW

local Main = Create("Frame", {
    Size = UDim2.fromOffset(0, 0),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    AnchorPoint = Vector2.new(0.5, 0.5),
    BackgroundColor3 = Dark,
    BorderSizePixel = 0,
    ClipsDescendants = true
}, GUI)

Create("UICorner", {
    CornerRadius = UDim.new(0, 9)
}, Main)

-- TOP BAR

local Top = Create("Frame", {
    Size = UDim2.new(1, 0, 0, 65),
    BackgroundColor3 = Color3.fromRGB(35, 35, 38),
    BorderSizePixel = 0
}, Main)

Create("TextLabel", {
    Size = UDim2.new(0, 310, 1, 0),
    Position = UDim2.fromOffset(18, 0),
    BackgroundTransparency = 1,
    Text = "femboygulosohub",
    TextColor3 = White,
    TextSize = 25,
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Left
}, Top)

local Search = Create("TextBox", {
    Size = UDim2.new(1, -450, 0, 43),
    Position = UDim2.new(0, 330, 0, 11),
    BackgroundColor3 = Color3.fromRGB(45, 45, 48),
    Text = "",
    PlaceholderText = "⌕   Search",
    PlaceholderColor3 = Color3.fromRGB(180, 180, 185),
    TextColor3 = White,
    TextSize = 17,
    Font = Enum.Font.Gotham,
    ClearTextOnFocus = false
}, Top)

Create("UICorner", {
    CornerRadius = UDim.new(0, 7)
}, Search)

Create("UIStroke", {
    Color = Color3.fromRGB(80, 80, 85),
    Thickness = 1
}, Search)

local Close = Create("TextButton", {
    Size = UDim2.fromOffset(40, 40),
    Position = UDim2.new(1, -48, 0, 12),
    BackgroundTransparency = 1,
    Text = "×",
    TextColor3 = Pink,
    TextSize = 30,
    Font = Enum.Font.GothamBold
}, Top)

-- SIDEBAR

local Sidebar = Create("Frame", {
    Size = UDim2.new(0, 265, 1, -65),
    Position = UDim2.fromOffset(0, 65),
    BackgroundColor3 = SidebarColor,
    BorderSizePixel = 0
}, Main)

Create("UIListLayout", {
    Padding = UDim.new(0, 2),
    SortOrder = Enum.SortOrder.LayoutOrder
}, Sidebar)

Create("UIPadding", {
    PaddingTop = UDim.new(0, 12)
}, Sidebar)

-- CONTENT

local Content = Create("Frame", {
    Size = UDim2.new(1, -265, 1, -65),
    Position = UDim2.new(0, 265, 0, 65),
    BackgroundColor3 = Color3.fromRGB(40, 40, 43),
    BorderSizePixel = 0
}, Main)

local PageTitle = Create("TextLabel", {
    Size = UDim2.new(1, -50, 0, 55),
    Position = UDim2.fromOffset(25, 10),
    BackgroundTransparency = 1,
    Text = "Main",
    TextColor3 = White,
    TextSize = 25,
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Left
}, Content)

local PageDescription = Create("TextLabel", {
    Size = UDim2.new(1, -50, 0, 35),
    Position = UDim2.fromOffset(25, 65),
    BackgroundTransparency = 1,
    Text = "Welcome to FemboyGuloso Hub",
    TextColor3 = Color3.fromRGB(170, 170, 175),
    TextSize = 15,
    Font = Enum.Font.Gotham,
    TextXAlignment = Enum.TextXAlignment.Left
}, Content)

-- NAVIGATION

local Pages = {
    {Name = "Main", Icon = "☆"},
    {Name = "Combat", Icon = "⚔"},
    {Name = "Farm", Icon = "ϟ"},
    {Name = "Auto Quest", Icon = "▣"},
    {Name = "Stats", Icon = "⬡"},
    {Name = "Teleport", Icon = "◎"},
    {Name = "Dupe", Icon = "▢"},
    {Name = "Settings", Icon = "⚙"}
}

local Buttons = {}

local function SelectPage(name)
    PageTitle.Text = name

    if name == "Main" then
        PageDescription.Text = "Welcome to FemboyGuloso Hub"
    else
        PageDescription.Text = name .. " page - Coming soon"
    end

    for pageName, button in pairs(Buttons) do
        local selected = pageName == name

        Tween(button, {
            BackgroundColor3 = selected
                and Color3.fromRGB(54, 54, 58)
                or SidebarColor
        }, 0.2)

        local icon = button:FindFirstChild("Icon")

        if icon then
            Tween(icon, {
                TextColor3 = selected and Pink or White
            }, 0.2)
        end
    end
end

for index, data in ipairs(Pages) do

    local Button = Create("TextButton", {
        Name = data.Name,
        Size = UDim2.new(1, 0, 0, 57),
        BackgroundColor3 = SidebarColor,
        BorderSizePixel = 0,
        Text = "",
        AutoButtonColor = false,
        LayoutOrder = index
    }, Sidebar)

    Create("TextLabel", {
        Name = "Icon",
        Size = UDim2.fromOffset(55, 57),
        BackgroundTransparency = 1,
        Text = data.Icon,
        TextColor3 = White,
        TextSize = 28,
        Font = Enum.Font.GothamBold
    }, Button)

    Create("TextLabel", {
        Size = UDim2.new(1, -65, 1, 0),
        Position = UDim2.fromOffset(65, 0),
        BackgroundTransparency = 1,
        Text = data.Name,
        TextColor3 = White,
        TextSize = 18,
        Font = Enum.Font.Gotham,
        TextXAlignment = Enum.TextXAlignment.Left
    }, Button)

    Buttons[data.Name] = Button

    Button.MouseButton1Click:Connect(function()
        SelectPage(data.Name)
    end)
end

-- SEARCH

Search:GetPropertyChangedSignal("Text"):Connect(function()
    local query = string.lower(Search.Text)

    for name, button in pairs(Buttons) do
        local matches = string.find(
            string.lower(name), query, 1, true
        )

        button.Visible = query == "" or matches ~= nil
    end
end)

-- CLOSE

Close.MouseButton1Click:Connect(function()
    Tween(Main, {
        Size = UDim2.fromOffset(0, 0)
    }, 0.25)

    task.wait(0.3)
    GUI:Destroy()
end)

-- DRAG WINDOW

local dragging = false
local dragStart
local startPosition

Top.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then

        dragging = true
        dragStart = input.Position
        startPosition = Main.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (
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

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- LOADING ANIMATION

for i = 1, 100 do
    Bar.Size = UDim2.new(i / 100, 0, 1, 0)
    LoadingText.Text = "Loading interface... " .. i .. "%"
    task.wait(0.018)
end

Tween(Loading, {
    BackgroundTransparency = 1
}, 0.4)

for _, object in ipairs(Loading:GetDescendants()) do
    if object:IsA("TextLabel") then
        Tween(object, {
            TextTransparency = 1
        }, 0.3)

    elseif object:IsA("Frame") then
        Tween(object, {
            BackgroundTransparency = 1
        }, 0.3)
    end
end

task.wait(0.4)
Loading:Destroy()

Main.Size = UDim2.fromOffset(0, 0)

Tween(Main, {
    Size = UDim2.fromOffset(1000, 620)
}, 0.55)

SelectPage("Main")

print("FemboyGuloso Hub V1.0 loaded!")
