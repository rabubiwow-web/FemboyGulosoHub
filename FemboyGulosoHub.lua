
--================================================
-- FEMBOYGULOSO HUB | V1.2
-- Interface visual inspirada na referência
--================================================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local Pink = Color3.fromRGB(255, 65, 155)
local Dark = Color3.fromRGB(34, 34, 36)
local SidebarColor = Color3.fromRGB(29, 29, 31)
local SelectedColor = Color3.fromRGB(57, 57, 60)
local White = Color3.fromRGB(240, 240, 245)
local Gray = Color3.fromRGB(165, 165, 170)

local Old = PlayerGui:FindFirstChild("FemboyGulosoHub")
if Old then Old:Destroy() end

local function Create(class, props, parent)
    local obj = Instance.new(class)
    for k, v in pairs(props) do
        obj[k] = v
    end
    obj.Parent = parent
    return obj
end

-- ScreenGui
local GUI = Create("ScreenGui", {
    Name = "FemboyGulosoHub",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling
}, PlayerGui)

-- Loading
local Loading = Create("Frame", {
    Size = UDim2.fromScale(1,1),
    BackgroundColor3 = Dark,
    BorderSizePixel = 0
}, GUI)

local LoadingTitle = Create("TextLabel", {
    Size = UDim2.new(1,0,0,40),
    Position = UDim2.fromScale(0,0.42),
    BackgroundTransparency = 1,
    Text = "femboygulosohub",
    TextColor3 = Pink,
    TextSize = 25,
    Font = Enum.Font.GothamBold
}, Loading)

local Bar = Create("Frame", {
    Size = UDim2.fromScale(0.3,0.008),
    Position = UDim2.fromScale(0.35,0.51),
    BackgroundColor3 = SelectedColor,
    BorderSizePixel = 0
}, Loading)

Create("UICorner", {
    CornerRadius = UDim.new(1,0)
}, Bar)

local Fill = Create("Frame", {
    Size = UDim2.fromScale(0,1),
    BackgroundColor3 = Pink,
    BorderSizePixel = 0
}, Bar)

Create("UICorner", {
    CornerRadius = UDim.new(1,0)
}, Fill)

TweenService:Create(
    Fill,
    TweenInfo.new(1.8),
    {Size = UDim2.fromScale(1,1)}
):Play()

task.wait(2)
Loading:Destroy()

-- Main window
local Main = Create("Frame", {
    Name = "Main",
    Size = UDim2.fromScale(1,1),
    Position = UDim2.fromScale(0,0),
    BackgroundColor3 = Dark,
    BorderSizePixel = 0,
    ClipsDescendants = true
}, GUI)

-- Header
local Header = Create("Frame", {
    Size = UDim2.new(1,0,0.12,0),
    BackgroundColor3 = Color3.fromRGB(43,43,45),
    BorderSizePixel = 0,
    ZIndex = 2
}, Main)

-- Logo
local Logo = Create("Frame", {
    Size = UDim2.new(0.065,0,0.82,0),
    Position = UDim2.new(0.01,0,0.09,0),
    BackgroundColor3 = Color3.fromRGB(55,55,58),
    BorderSizePixel = 0
}, Header)

Create("UICorner", {
    CornerRadius = UDim.new(0,5)
}, Logo)

local LogoText = Create("TextLabel", {
    Size = UDim2.fromScale(1,1),
    BackgroundTransparency = 1,
    Text = "✦",
    TextColor3 = Pink,
    TextSize = 32,
    Font = Enum.Font.GothamBold
}, Logo)

-- Hub name
local HubName = Create("TextLabel", {
    Size = UDim2.new(0.23,0,1,0),
    Position = UDim2.new(0.08,0,0,0),
    BackgroundTransparency = 1,
    Text = "femboygulosohub",
    TextColor3 = White,
    TextSize = 19,
    Font = Enum.Font.GothamMedium,
    TextXAlignment = Enum.TextXAlignment.Left
}, Header)

-- Search container
local SearchFrame = Create("Frame", {
    Size = UDim2.new(0.63,0,0.65,0),
    Position = UDim2.new(0.31,0,0.17,0),
    BackgroundColor3 = Color3.fromRGB(54,54,57),
    BorderSizePixel = 0
}, Header)

Create("UICorner", {
    CornerRadius = UDim.new(0,7)
}, SearchFrame)

Create("UIStroke", {
    Color = Color3.fromRGB(90,90,94),
    Thickness = 1
}, SearchFrame)

local SearchIcon = Create("TextLabel", {
    Size = UDim2.new(0.08,0,1,0),
    BackgroundTransparency = 1,
    Text = "⌕",
    TextColor3 = Gray,
    TextSize = 29,
    Font = Enum.Font.Gotham
}, SearchFrame)

local Search = Create("TextBox", {
    Size = UDim2.new(0.88,0,1,0),
    Position = UDim2.new(0.1,0,0,0),
    BackgroundTransparency = 1,
    PlaceholderText = "Search",
    PlaceholderColor3 = Gray,
    Text = "",
    TextColor3 = White,
    TextSize = 17,
    Font = Enum.Font.Gotham,
    ClearTextOnFocus = false,
    TextXAlignment = Enum.TextXAlignment.Center
}, SearchFrame)

-- Sidebar
local Sidebar = Create("Frame", {
    Position = UDim2.new(0,0,0.12,0),
    Size = UDim2.new(0.296,0,0.88,0),
    BackgroundColor3 = SidebarColor,
    BorderSizePixel = 0
}, Main)

-- Sidebar border
Create("Frame", {
    Position = UDim2.new(1,-1,0,0),
    Size = UDim2.new(0,1,1,0),
    BackgroundColor3 = Color3.fromRGB(75,75,78),
    BorderSizePixel = 0
}, Sidebar)

-- Navigation
local Navigation = Create("Frame", {
    Position = UDim2.new(0,0,0.025,0),
    Size = UDim2.new(1,0,0.95,0),
    BackgroundTransparency = 1
}, Sidebar)

local Layout = Create("UIListLayout", {
    SortOrder = Enum.SortOrder.LayoutOrder,
    Padding = UDim.new(0,2)
}, Navigation)

-- Menu options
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
local SelectedPage = "Main"

-- Content
local Content = Create("Frame", {
    Position = UDim2.new(0.296,0,0.12,0),
    Size = UDim2.new(0.704,0,0.88,0),
    BackgroundColor3 = Color3.fromRGB(65,65,68),
    BorderSizePixel = 0
}, Main)

-- Page title
local PageTitle = Create("TextLabel", {
    Position = UDim2.new(0.05,0,0.045,0),
    Size = UDim2.new(0.9,0,0.08,0),
    BackgroundTransparency = 1,
    Text = "Main",
    TextColor3 = White,
    TextSize = 22,
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Left
}, Content)

local PageInfo = Create("TextLabel", {
    Position = UDim2.new(0.05,0,0.13,0),
    Size = UDim2.new(0.9,0,0.06,0),
    BackgroundTransparency = 1,
    Text = "Welcome to FemboyGulosoHub",
    TextColor3 = Gray,
    TextSize = 13,
    Font = Enum.Font.Gotham,
    TextXAlignment = Enum.TextXAlignment.Left
}, Content)

-- Page selection
local function SelectPage(name)
    SelectedPage = name

    PageTitle.Text = name
    PageInfo.Text = name .. " page - Coming soon"

    for page, button in pairs(Buttons) do
        local selected = page == name

        button.BackgroundColor3 = selected
            and SelectedColor
            or SidebarColor

        button.TextColor3 = selected
            and White
            or White

        local indicator = button:FindFirstChild("Indicator")
        if indicator then
            indicator.BackgroundColor3 = selected
                and Pink
                or SidebarColor
        end
    end
end

-- Create buttons
for i, data in ipairs(Pages) do

    local Button = Create("TextButton", {
        Name = data.Name:gsub(" ",""),
        Size = UDim2.new(1,0,0,0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundColor3 = SidebarColor,
        BorderSizePixel = 0,
        Text = "",
        LayoutOrder = i,
        AutoButtonColor = false
    }, Navigation)

    Create("UICorner", {
        CornerRadius = UDim.new(0,4)
    }, Button)

    local Indicator = Create("Frame", {
        Name = "Indicator",
        Size = UDim2.new(0,3,0.65,0),
        Position = UDim2.new(0,0,0.175,0),
        BackgroundColor3 = SidebarColor,
        BorderSizePixel = 0
    }, Button)

    Create("UICorner", {
        CornerRadius = UDim.new(1,0)
    }, Indicator)

    local Icon = Create("TextLabel", {
        Size = UDim2.new(0.13,0,1,0),
        Position = UDim2.new(0.025,0,0,0),
        BackgroundTransparency = 1,
        Text = data.Icon,
        TextColor3 = Pink,
        TextSize = 23,
        Font = Enum.Font.GothamBold
    }, Button)

    local Label = Create("TextLabel", {
        Size = UDim2.new(0.8,0,1,0),
        Position = UDim2.new(0.17,0,0,0),
        BackgroundTransparency = 1,
        Text = data.Name,
        TextColor3 = White,
        TextSize = 17,
        Font = Enum.Font.GothamMedium,
        TextXAlignment = Enum.TextXAlignment.Left
    }, Button)

    Buttons[data.Name] = Button

    Button.Activated:Connect(function()
        SelectPage(data.Name)
    end)
end

-- Search filter
Search:GetPropertyChangedSignal("Text"):Connect(function()

    local query = string.lower(Search.Text)

    for name, button in pairs(Buttons) do
        button.Visible =
            query == ""
            or string.find(
                string.lower(name),
                query,
                1,
                true
            ) ~= nil
    end
end)

-- Default selection
SelectPage("Main")

print("FemboyGulosoHub V1.2 loaded!")
