--========================================================
-- YOUR UI TEMPLATE
-- Version 2.0
-- Place inside StarterPlayer > StarterPlayerScripts
--========================================================

--========================================================
-- 1. SERVICES
--========================================================

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

--========================================================
-- 2. MAIN CONFIGURATION
-- Edit everything here.
--========================================================

local CONFIG = {

    -- Main UI title.
    Title = "Your Title Here",

    -- Replace with your image ID.
    Icon = "YOURASSETHERE",

    -- Window dimensions.
    WindowWidth = 700,
    WindowHeight = 460,

    -- Corner configuration.
    RoundedCorners = true,
    CornerRadius = 10,

    -- Tab configuration.
    -- Add, remove or rename tabs here.
    -- Each tab has its own buttons and toggles.

    Tabs = {

        {
            Name = "Home",
            Icon = "⌂",

            Buttons = {

                -- Example:
                -- {
                --     Name = "Your Button Here",
                --     Description = "Your description here",
                --     Callback = function()
                --         print("Clicked!")
                --     end
                -- },

            },

            Toggles = {

                -- Example:
                -- {
                --     Name = "Your Toggle Here",
                --     Description = "Your description here",
                --     Default = false,
                --     Callback = function(Value)
                --         print(Value)
                --     end
                -- },

            }
        },

        -- ADD MORE TABS BELOW.
        -- Copy the example structure above.
        --
        -- {
        --     Name = "Settings",
        --     Icon = "⚙",
        --     Buttons = {},
        --     Toggles = {},
        -- },

    },

}

--========================================================
-- 3. COLOURS
--========================================================

local C = {

    Background = Color3.fromRGB(14, 14, 16),
    Topbar = Color3.fromRGB(23, 23, 26),
    Sidebar = Color3.fromRGB(18, 18, 20),

    Surface = Color3.fromRGB(31, 31, 35),
    SurfaceHover = Color3.fromRGB(43, 43, 48),

    Accent = Color3.fromRGB(130, 130, 140),

    Text = Color3.fromRGB(245, 245, 245),
    Muted = Color3.fromRGB(145, 145, 150),

    Off = Color3.fromRGB(65, 65, 70),
    Red = Color3.fromRGB(105, 43, 43),

}

--========================================================
-- 4. ANIMATIONS
--========================================================

local FAST = TweenInfo.new(
    0.12,
    Enum.EasingStyle.Quad,
    Enum.EasingDirection.Out
)

local MEDIUM = TweenInfo.new(
    0.22,
    Enum.EasingStyle.Quart,
    Enum.EasingDirection.Out
)

local POP = TweenInfo.new(
    0.35,
    Enum.EasingStyle.Back,
    Enum.EasingDirection.Out
)

--========================================================
-- 5. HELPER FUNCTIONS
--========================================================

local function Tween(Object, Info, Properties)

    local Animation = TweenService:Create(
        Object,
        Info,
        Properties
    )

    Animation:Play()
    return Animation

end

--========================================================
-- 6. CORNER SYSTEM
-- Automatically follows CONFIG.
--========================================================

local function Corner(Object, Radius)

    if not Object or not Object:IsA("GuiObject") then
        return
    end

    local Existing = Object:FindFirstChildOfClass("UICorner")

    if Existing then
        Existing:Destroy()
    end

    if CONFIG.RoundedCorners then

        local NewCorner = Instance.new("UICorner")

        NewCorner.CornerRadius = UDim.new(
            0,
            Radius or CONFIG.CornerRadius
        )

        NewCorner.Parent = Object

        return NewCorner

    end

end

--========================================================
-- 7. CREATE FUNCTION
-- All GuiObjects automatically receive corner settings.
--========================================================

local function Create(Class, Properties, Parent)

    local Object = Instance.new(Class)

    for Property, Value in pairs(Properties) do
        Object[Property] = Value
    end

    Object.Parent = Parent

    if Object:IsA("GuiObject") then
        Corner(Object)
    end

    return Object

end

local function AddGradient(Object, First, Second)

    return Create("UIGradient", {

        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, First),
            ColorSequenceKeypoint.new(1, Second)
        }),

        Rotation = 90

    }, Object)

end

--========================================================
-- 8. ICON CONFIGURATION
--========================================================

local HasIcon =
    typeof(CONFIG.Icon) == "string"
    and CONFIG.Icon ~= ""
    and CONFIG.Icon ~= "YOURASSETHERE"

local function SetIcon(ImageLabel)

    if HasIcon then

        ImageLabel.Image = CONFIG.Icon
        ImageLabel.Visible = true

    else

        ImageLabel.Image = ""
        ImageLabel.Visible = false

    end

end

--========================================================
-- 9. CLEAN UP OLD UI
--========================================================

local OldUI = PlayerGui:FindFirstChild("YourHubName")

if OldUI then
    OldUI:Destroy()
end

--========================================================
-- 10. SCREEN GUI
--========================================================

local ScreenGui = Create("ScreenGui", {

    Name = "YourHubName",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    DisplayOrder = 100,

    ZIndexBehavior = Enum.ZIndexBehavior.Sibling

}, PlayerGui)

--========================================================
-- 11. MAIN WINDOW
--========================================================

local Window = Create("Frame", {

    Name = "MainWindow",

    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 0.5, 0),

    Size = UDim2.fromOffset(
        CONFIG.WindowWidth,
        CONFIG.WindowHeight
    ),

    BackgroundColor3 = C.Background,
    BorderSizePixel = 0,
    ClipsDescendants = true,

    ZIndex = 1

}, ScreenGui)

Corner(Window, 14)

Create("UIStroke", {

    Color = Color3.fromRGB(55, 55, 60),
    Thickness = 1,
    Transparency = 0.25

}, Window)

--========================================================
-- 12. TOPBAR
--========================================================

local Topbar = Create("Frame", {

    Name = "Topbar",

    Size = UDim2.new(1, 0, 0, 48),

    BackgroundColor3 = C.Topbar,
    BorderSizePixel = 0,

    ZIndex = 2

}, Window)

Corner(Topbar, 14)

AddGradient(
    Topbar,
    Color3.fromRGB(35, 35, 39),
    C.Topbar
)

local Logo = Create("ImageLabel", {

    Name = "Logo",

    Position = UDim2.fromOffset(15, 9),
    Size = UDim2.fromOffset(30, 30),

    BackgroundTransparency = 1,
    ScaleType = Enum.ScaleType.Fit,

    ZIndex = 3

}, Topbar)

SetIcon(Logo)

local Title = Create("TextLabel", {

    Name = "Title",

    Position = UDim2.fromOffset(
        HasIcon and 54 or 17,
        0
    ),

    Size = UDim2.new(1, -150, 1, 0),

    BackgroundTransparency = 1,

    Text = CONFIG.Title,
    TextColor3 = C.Text,

    TextSize = 17,
    Font = Enum.Font.GothamBold,

    TextXAlignment = Enum.TextXAlignment.Left,

    ZIndex = 3

}, Topbar)

local MinimiseButton = Create("TextButton", {

    Name = "Minimise",

    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -48, 0.5, 0),

    Size = UDim2.fromOffset(30, 30),

    BackgroundColor3 = C.Surface,

    Text = "—",
    TextColor3 = C.Text,

    TextSize = 15,
    Font = Enum.Font.GothamBold,

    AutoButtonColor = false,

    ZIndex = 4

}, Topbar)

local CloseButton = Create("TextButton", {

    Name = "Close",

    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -10, 0.5, 0),

    Size = UDim2.fromOffset(30, 30),

    BackgroundColor3 = C.Red,

    Text = "×",
    TextColor3 = C.Text,

    TextSize = 21,
    Font = Enum.Font.GothamBold,

    AutoButtonColor = false,

    ZIndex = 4

}, Topbar)

--========================================================
-- 13. SIDEBAR
-- Tabs are generated from CONFIG.Tabs.
--========================================================

local Sidebar = Create("Frame", {

    Name = "Sidebar",

    Position = UDim2.fromOffset(0, 48),

    Size = UDim2.new(0, 145, 1, -48),

    BackgroundColor3 = C.Sidebar,
    BorderSizePixel = 0,

    ZIndex = 2

}, Window)

local TabLayout = Create("UIListLayout", {

    Padding = UDim.new(0, 7),
    SortOrder = Enum.SortOrder.LayoutOrder

}, Sidebar)

Create("UIPadding", {

    PaddingTop = UDim.new(0, 12),
    PaddingLeft = UDim.new(0, 10),
    PaddingRight = UDim.new(0, 10)

}, Sidebar)

--========================================================
-- 14. CONTENT AREA
--========================================================

local Content = Create("ScrollingFrame", {

    Name = "Content",

    Position = UDim2.fromOffset(160, 60),

    Size = UDim2.new(1, -175, 1, -75),

    BackgroundTransparency = 1,
    BorderSizePixel = 0,

    ScrollBarThickness = 3,
    ScrollBarImageColor3 = C.Accent,

    CanvasSize = UDim2.new(0, 0, 0, 0),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,

    ZIndex = 2

}, Window)

Create("UIPadding", {

    PaddingTop = UDim.new(0, 5),
    PaddingBottom = UDim.new(0, 10),
    PaddingLeft = UDim.new(0, 5),
    PaddingRight = UDim.new(0, 5)

}, Content)

Create("UIListLayout", {

    Padding = UDim.new(0, 10),
    SortOrder = Enum.SortOrder.LayoutOrder

}, Content)

--========================================================
-- 15. EMPTY STATE
--========================================================

local EmptyState = Create("Frame", {

    Name = "EmptyState",

    Position = Content.Position,
    Size = Content.Size,

    BackgroundTransparency = 1,
    Visible = true,

    ZIndex = 3

}, Window)

local EmptyTitle = Create("TextLabel", {

    Name = "EmptyTitle",

    AnchorPoint = Vector2.new(0.5, 0.5),

    Position = UDim2.new(0.5, 0, 0.47, 0),

    Size = UDim2.new(1, -20, 0, 35),

    BackgroundTransparency = 1,

    Text = "Nothing Yet",
    TextColor3 = C.Text,

    TextSize = 22,
    Font = Enum.Font.GothamBold,

    ZIndex = 4

}, EmptyState)

local EmptyFace = Create("TextLabel", {

    Name = "EmptyFace",

    AnchorPoint = Vector2.new(0.5, 0.5),

    Position = UDim2.new(0.5, 0, 0.55, 0),

    Size = UDim2.fromOffset(100, 30),

    BackgroundTransparency = 1,

    Text = ":(",
    TextColor3 = C.Muted,

    TextSize = 20,
    Font = Enum.Font.GothamMedium,

    ZIndex = 4

}, EmptyState)

--========================================================
-- 16. BUTTON CREATOR
--========================================================

local function MakeButton(Data)

    local Button = Create("TextButton", {

        Name = "CustomButton",

        Size = UDim2.new(1, 0, 0, 65),

        BackgroundColor3 = C.Surface,

        Text = "",
        AutoButtonColor = false,

        ZIndex = 3

    }, Content)

    Corner(Button, 9)

    Create("UIStroke", {

        Color = C.Accent,
        Transparency = 0.8,
        Thickness = 1

    }, Button)

    Create("TextLabel", {

        Position = UDim2.fromOffset(15, 9),

        Size = UDim2.new(1, -30, 0, 22),

        BackgroundTransparency = 1,

        Text = Data.Name or "Your Button Here",
        TextColor3 = C.Text,

        TextSize = 14,
        Font = Enum.Font.GothamBold,

        TextXAlignment = Enum.TextXAlignment.Left,

        ZIndex = 4

    }, Button)

    Create("TextLabel", {

        Position = UDim2.fromOffset(15, 33),

        Size = UDim2.new(1, -30, 0, 20),

        BackgroundTransparency = 1,

        Text = Data.Description or "Your description here",
        TextColor3 = C.Muted,

        TextSize = 11,
        Font = Enum.Font.Gotham,

        TextXAlignment = Enum.TextXAlignment.Left,

        ZIndex = 4

    }, Button)

    Button.MouseEnter:Connect(function()

        Tween(Button, FAST, {
            BackgroundColor3 = C.SurfaceHover
        })

    end)

    Button.MouseLeave:Connect(function()

        Tween(Button, FAST, {
            BackgroundColor3 = C.Surface
        })

    end)

    Button.Activated:Connect(function()

        if typeof(Data.Callback) == "function" then
            Data.Callback()
        end

    end)

end

--========================================================
-- 17. TOGGLE CREATOR
--========================================================

local function MakeToggle(Data)

    local Enabled = Data.Default == true

    local ToggleFrame = Create("Frame", {

        Name = "CustomToggle",

        Size = UDim2.new(1, 0, 0, 65),

        BackgroundColor3 = C.Surface,

        ZIndex = 3

    }, Content)

    Corner(ToggleFrame, 9)

    Create("TextLabel", {

        Position = UDim2.fromOffset(15, 9),

        Size = UDim2.new(1, -100, 0, 22),

        BackgroundTransparency = 1,

        Text = Data.Name or "Your Toggle Here",
        TextColor3 = C.Text,

        TextSize = 14,
        Font = Enum.Font.GothamBold,

        TextXAlignment = Enum.TextXAlignment.Left,

        ZIndex = 4

    }, ToggleFrame)

    Create("TextLabel", {

        Position = UDim2.fromOffset(15, 33),

        Size = UDim2.new(1, -100, 0, 20),

        BackgroundTransparency = 1,

        Text = Data.Description or "Your description here",
        TextColor3 = C.Muted,

        TextSize = 11,
        Font = Enum.Font.Gotham,

        TextXAlignment = Enum.TextXAlignment.Left,

        ZIndex = 4

    }, ToggleFrame)

    local ToggleButton = Create("TextButton", {

        AnchorPoint = Vector2.new(1, 0.5),

        Position = UDim2.new(1, -15, 0.5, 0),

        Size = UDim2.fromOffset(44, 24),

        BackgroundColor3 = Enabled and C.Accent or C.Off,

        Text = "",
        AutoButtonColor = false,

        ZIndex = 4

    }, ToggleFrame)

    Corner(ToggleButton, 20)

    local Knob = Create("Frame", {

        Position = Enabled
            and UDim2.new(1, -21, 0.5, -8)
            or UDim2.new(0, 5, 0.5, -8),

        Size = UDim2.fromOffset(16, 16),

        BackgroundColor3 = Color3.fromRGB(245, 245, 245),

        ZIndex = 5

    }, ToggleButton)

    Corner(Knob, 20)

    local function UpdateToggle()

        Tween(ToggleButton, FAST, {

            BackgroundColor3 = Enabled and C.Accent or C.Off

        })

        Tween(Knob, FAST, {

            Position = Enabled
                and UDim2.new(1, -21, 0.5, -8)
                or UDim2.new(0, 5, 0.5, -8)

        })

        if typeof(Data.Callback) == "function" then
            Data.Callback(Enabled)
        end

    end

    ToggleButton.Activated:Connect(function()

        Enabled = not Enabled
        UpdateToggle()

    end)

end

--========================================================
-- 18. TAB CONTENT MANAGEMENT
-- Each tab has its own content.
--========================================================

local TabButtons = {}
local SelectedTab = nil

local function ClearContent()

    for _, Child in ipairs(Content:GetChildren()) do

        if Child:IsA("GuiObject") then
            Child:Destroy()
        end

    end

end

local function LoadTab(TabData)

    ClearContent()

    local ItemCount = 0

    for _, Data in ipairs(TabData.Buttons or {}) do

        ItemCount += 1
        MakeButton(Data)

    end

    for _, Data in ipairs(TabData.Toggles or {}) do

        ItemCount += 1
        MakeToggle(Data)

    end

    EmptyState.Visible = ItemCount == 0

end

local function SelectTab(TabData, TabButton)

    SelectedTab = TabData

    LoadTab(TabData)

    for _, Button in ipairs(TabButtons) do

        local IsSelected = Button == TabButton

        Tween(Button, FAST, {

            BackgroundColor3 = IsSelected
                and C.SurfaceHover
                or C.Sidebar

        })

        Tween(Button, FAST, {

            TextColor3 = IsSelected
                and C.Text
                or C.Muted

        })

    end

end

--========================================================
-- 19. CREATE CONFIGURED TABS
--========================================================

for Index, TabData in ipairs(CONFIG.Tabs) do

    local TabButton = Create("TextButton", {

        Name = "Tab_" .. tostring(Index),

        Size = UDim2.new(1, 0, 0, 42),

        BackgroundColor3 = C.Sidebar,

        Text = "  " .. (TabData.Icon or "") .. "  " .. (TabData.Name or "Tab"),

        TextColor3 = C.Muted,

        TextSize = 13,
        Font = Enum.Font.GothamSemibold,

        TextXAlignment = Enum.TextXAlignment.Left,

        AutoButtonColor = false,

        LayoutOrder = Index,

        ZIndex = 3

    }, Sidebar)

    Corner(TabButton, 8)

    table.insert(TabButtons, TabButton)

    TabButton.MouseEnter:Connect(function()

        if SelectedTab ~= TabData then

            Tween(TabButton, FAST, {

                BackgroundColor3 = C.Surface

            })

        end

    end)

    TabButton.MouseLeave:Connect(function()

        if SelectedTab ~= TabData then

            Tween(TabButton, FAST, {

                BackgroundColor3 = C.Sidebar

            })

        end

    end)

    TabButton.Activated:Connect(function()

        SelectTab(TabData, TabButton)

    end)

end

-- Automatically select the first configured tab.
if CONFIG.Tabs[1] and TabButtons[1] then

    SelectTab(CONFIG.Tabs[1], TabButtons[1])

else

    EmptyState.Visible = true

end

--========================================================
-- 20. MINIMISE PILL
-- Fully rounded capsule ends.
--========================================================

local Pill = Create("TextButton", {

    Name = "MinimisePill",

    AnchorPoint = Vector2.new(0.5, 0),

    Position = UDim2.new(0.5, 0, 0, -55),

    Size = UDim2.fromOffset(190, 43),

    BackgroundColor3 = C.Topbar,

    Text = "",

    AutoButtonColor = false,

    Visible = false,

    ZIndex = 10

}, ScreenGui)

-- Radius is half the pill height (43 / 2), creating circular ends.
Corner(Pill, 21.5)

Create("UIStroke", {

    Color = Color3.fromRGB(70, 70, 76),

    Transparency = 0.2,
    Thickness = 1

}, Pill)

AddGradient(
    Pill,
    Color3.fromRGB(40, 40, 44),
    C.Topbar
)

local PillIcon = Create("ImageLabel", {

    Name = "PillIcon",

    Position = UDim2.fromOffset(12, 8),

    Size = UDim2.fromOffset(27, 27),

    BackgroundTransparency = 1,

    ScaleType = Enum.ScaleType.Fit,

    ZIndex = 11

}, Pill)

SetIcon(PillIcon)

local PillTitle = Create("TextLabel", {

    Position = UDim2.fromOffset(
        HasIcon and 48 or 15,
        0
    ),

    Size = UDim2.new(1, -60, 1, 0),

    BackgroundTransparency = 1,

    Text = CONFIG.Title,

    TextColor3 = C.Text,

    TextSize = 13,
    Font = Enum.Font.GothamBold,

    TextXAlignment = Enum.TextXAlignment.Left,

    ZIndex = 11

}, Pill)

--========================================================
-- 21. MINIMISE AND RESTORE
--========================================================

local IsMinimised = false
local IsClosed = false

local function MinimiseMenu()

    if IsMinimised or IsClosed then
        return
    end

    IsMinimised = true

    Pill.Visible = true

    Tween(Window, MEDIUM, {

        Position = UDim2.new(0.5, 0, 0.5, 30),

        Size = UDim2.fromOffset(0, 0)

    })

    Tween(Pill, POP, {

        Position = UDim2.new(0.5, 0, 0, 12)

    })

    task.delay(0.25, function()

        if IsMinimised then
            Window.Visible = false
        end

    end)

end

local function RestoreMenu()

    if not IsMinimised or IsClosed then
        return
    end

    IsMinimised = false

    Window.Visible = true

    Window.Size = UDim2.fromOffset(0, 0)

    Window.Position = UDim2.new(0.5, 0, 0.5, 30)

    Tween(Pill, MEDIUM, {

        Position = UDim2.new(0.5, 0, 0, -55)

    })

    Tween(Window, POP, {

        Position = UDim2.new(0.5, 0, 0.5, 0),

        Size = UDim2.fromOffset(
            CONFIG.WindowWidth,
            CONFIG.WindowHeight
        )

    })

    task.delay(0.25, function()

        if not IsMinimised then
            Pill.Visible = false
        end

    end)

end

MinimiseButton.Activated:Connect(MinimiseMenu)
Pill.Activated:Connect(RestoreMenu)

--========================================================
-- 22. CLOSE BUTTON
--========================================================

CloseButton.Activated:Connect(function()

    IsClosed = true

    Tween(Window, FAST, {

        Size = UDim2.fromOffset(0, 0)

    })

    task.delay(0.15, function()

        if ScreenGui then
            ScreenGui:Destroy()
        end

    end)

end)

--========================================================
-- 23. HOVER EFFECTS
--========================================================

MinimiseButton.MouseEnter:Connect(function()

    Tween(MinimiseButton, FAST, {
        BackgroundColor3 = C.SurfaceHover
    })

end)

MinimiseButton.MouseLeave:Connect(function()

    Tween(MinimiseButton, FAST, {
        BackgroundColor3 = C.Surface
    })

end)

CloseButton.MouseEnter:Connect(function()

    Tween(CloseButton, FAST, {
        BackgroundColor3 = Color3.fromRGB(145, 48, 48)
    })

end)

CloseButton.MouseLeave:Connect(function()

    Tween(CloseButton, FAST, {
        BackgroundColor3 = C.Red
    })

end)

--========================================================
-- 24. DRAGGING
--========================================================

local Dragging = false
local DragStart
local StartPosition
local DragInput

local function UpdateDrag(Input)

    local Delta = Input.Position - DragStart

    Window.Position = UDim2.new(

        StartPosition.X.Scale,
        StartPosition.X.Offset + Delta.X,

        StartPosition.Y.Scale,
        StartPosition.Y.Offset + Delta.Y

    )

end

Topbar.InputBegan:Connect(function(Input)

    if Input.UserInputType == Enum.UserInputType.MouseButton1
        or Input.UserInputType == Enum.UserInputType.Touch then

        Dragging = true

        DragStart = Input.Position
        StartPosition = Window.Position

        Input.Changed:Connect(function()

            if Input.UserInputState == Enum.UserInputState.End then
                Dragging = false
            end

        end)

    end

end)

Topbar.InputChanged:Connect(function(Input)

    if Input.UserInputType == Enum.UserInputType.MouseMovement
        or Input.UserInputType == Enum.UserInputType.Touch then

        DragInput = Input

    end

end)

UIS.InputChanged:Connect(function(Input)

    if Dragging and Input == DragInput then
        UpdateDrag(Input)
    end

end)

--========================================================
-- 25. RESPONSIVE SIZING
--========================================================

local Camera = workspace.CurrentCamera

local function UpdateSize()

    if not Camera then
        return
    end

    local Viewport = Camera.ViewportSize

    local MaxWidth = math.max(260, Viewport.X - 24)
    local MaxHeight = math.max(240, Viewport.Y - 70)

    local Width = math.min(CONFIG.WindowWidth, MaxWidth)
    local Height = math.min(CONFIG.WindowHeight, MaxHeight)

    Window.Size = UDim2.fromOffset(Width, Height)

    local SidebarWidth = math.clamp(
        Width * 0.21,
        100,
        145
    )

    Sidebar.Size = UDim2.new(
        0,
        SidebarWidth,
        1,
        -48
    )

    Content.Position = UDim2.fromOffset(
        SidebarWidth + 15,
        60
    )

    Content.Size = UDim2.new(
        1,
        -(SidebarWidth + 30),
        1,
        -75
    )

    EmptyState.Position = Content.Position
    EmptyState.Size = Content.Size

end

UpdateSize()

Camera:GetPropertyChangedSignal("ViewportSize"):Connect(UpdateSize)

--========================================================
-- 26. OPENING ANIMATION
--========================================================

Window.Size = UDim2.fromOffset(0, 0)

Tween(Window, POP, {

    Size = UDim2.fromOffset(
        CONFIG.WindowWidth,
        CONFIG.WindowHeight
    )

})

--========================================================
-- 27. FINISHED
--========================================================

print("Your UI has loaded!")
