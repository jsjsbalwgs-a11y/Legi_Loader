
--[[
    LEOCGUI LOADER
    Remake Edition
    Blue Neon Interface
]]

local LEOCGUI = {}

LEOCGUI.Name = "LEOCGUI"
LEOCGUI.Version = "1.0"
LEOCGUI.Theme = {
    Background = Color3.fromRGB(8, 13, 27),
    Panel = Color3.fromRGB(15, 25, 45),
    Blue = Color3.fromRGB(0, 145, 255),
    Text = Color3.fromRGB(235, 245, 255)
}

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

function LEOCGUI.Create()
    local player = Players.LocalPlayer

    local gui = Instance.new("ScreenGui")
    gui.Name = "LEOCGUI"
    gui.ResetOnSpawn = false

    local parent = player:WaitForChild("PlayerGui")
    gui.Parent = parent

    local frame = Instance.new("Frame")
    frame.Name = "Loader"
    frame.Size = UDim2.fromOffset(390, 225)
    frame.Position = UDim2.new(0.5, -195, 0.5, -112)
    frame.BackgroundColor3 = LEOCGUI.Theme.Background
    frame.BorderSizePixel = 0
    frame.Parent = gui

    Instance.new("UICorner", frame).CornerRadius =
        UDim.new(0, 15)

    local outline = Instance.new("UIStroke")
    outline.Color = LEOCGUI.Theme.Blue
    outline.Thickness = 2
    outline.Parent = frame

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, 0, 0, 55)
    title.BackgroundTransparency = 1
    title.Text = "LEOCGUI"
    title.TextColor3 = LEOCGUI.Theme.Blue
    title.Font = Enum.Font.GothamBold
    title.TextSize = 30
    title.Parent = frame

    local description = Instance.new("TextLabel")
    description.Position = UDim2.fromOffset(15, 57)
    description.Size = UDim2.new(1, -30, 0, 35)
    description.BackgroundTransparency = 1
    description.Text = "Welcome to LEOCGUI Loader"
    description.TextColor3 = LEOCGUI.Theme.Text
    description.Font = Enum.Font.Gotham
    description.TextSize = 13
    description.Parent = frame

    local status = Instance.new("TextLabel")
    status.Position = UDim2.fromOffset(15, 100)
    status.Size = UDim2.new(1, -30, 0, 25)
    status.BackgroundTransparency = 1
    status.Text = "● READY"
    status.TextColor3 = Color3.fromRGB(50, 220, 140)
    status.Font = Enum.Font.GothamBold
    status.TextSize = 12
    status.Parent = frame

    local function makeButton(name, y, callback)
        local button = Instance.new("TextButton")
        button.Position = UDim2.fromOffset(20, y)
        button.Size = UDim2.new(1, -40, 0, 36)
        button.BackgroundColor3 = LEOCGUI.Theme.Panel
        button.Text = name
        button.TextColor3 = LEOCGUI.Theme.Text
        button.Font = Enum.Font.GothamBold
        button.TextSize = 13
        button.Parent = frame

        Instance.new("UICorner", button).CornerRadius =
            UDim.new(0, 8)

        local border = Instance.new("UIStroke")
        border.Color = LEOCGUI.Theme.Blue
        border.Thickness = 1
        border.Parent = button

        button.MouseButton1Click:Connect(callback)

        return button
    end

    makeButton("COPY LEOCGUI NAME", 135, function()
        status.Text = "LEOCGUI"
        status.TextColor3 = LEOCGUI.Theme.Blue
    end)

    makeButton("CLOSE", 179, function()
        gui:Destroy()
    end)

    return gui
end

LEOCGUI.Create()
