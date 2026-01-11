-- RyanSkull's Script Loader (Multi + Minimize)
-- Executor LocalScript

-- Services
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")

-- Cleanup
if CoreGui:FindFirstChild("RyanSkullLoader") then
    CoreGui.RyanSkullLoader:Destroy()
end

-- ScreenGui
local gui = Instance.new("ScreenGui")
gui.Name = "RyanSkullLoader"
gui.ResetOnSpawn = false
gui.Parent = CoreGui

-- Main Frame
local main = Instance.new("Frame")
main.Size = UDim2.new(0, 420, 0, 190)
main.Position = UDim2.new(0.5, -210, 0.4, 0)
main.BackgroundColor3 = Color3.fromRGB(55, 55, 55)
main.BorderSizePixel = 0
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 10)

local expandedSize = main.Size
local minimized = false

-- Title Bar
local titleBar = Instance.new("Frame")
titleBar.Size = UDim2.new(1, 0, 0, 40)
titleBar.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
titleBar.BorderSizePixel = 0
titleBar.Parent = main
Instance.new("UICorner", titleBar).CornerRadius = UDim.new(0, 10)

-- Title Text
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -70, 1, 0)
title.Position = UDim2.new(0, 10, 0, 0)
title.BackgroundTransparency = 1
title.Text = "RyanSkull's Script Loader"
title.TextColor3 = Color3.new(1,1,1)
title.TextSize = 18
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = titleBar

-- Minimize Button
local minimize = Instance.new("TextButton")
minimize.Size = UDim2.new(0, 30, 0, 24)
minimize.Position = UDim2.new(1, -40, 0.5, -12)
minimize.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
minimize.Text = "–"
minimize.TextColor3 = Color3.new(1,1,1)
minimize.TextSize = 20
minimize.Font = Enum.Font.GothamBold
minimize.BorderSizePixel = 0
minimize.Parent = titleBar
Instance.new("UICorner", minimize).CornerRadius = UDim.new(0, 6)

-- Container
local container = Instance.new("Frame")
container.Size = UDim2.new(1, -20, 1, -60)
container.Position = UDim2.new(0, 10, 0, 50)
container.BackgroundTransparency = 1
container.Parent = main

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 10)
layout.Parent = container

-- Minimize Logic
minimize.MouseButton1Click:Connect(function()
    minimized = not minimized

    if minimized then
        expandedSize = main.Size
        container.Visible = false
        main.Size = UDim2.new(expandedSize.X.Scale, expandedSize.X.Offset, 0, 40)
        minimize.Text = "+"
    else
        main.Size = expandedSize
        container.Visible = true
        minimize.Text = "–"
    end
end)

-- Script counter
local remaining = 0

-- Create Script Row
local function createRow(text, url)
    remaining += 1

    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, 50)
    row.BackgroundColor3 = Color3.fromRGB(65, 65, 65)
    row.BorderSizePixel = 0
    row.Parent = container
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 8)

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -120, 1, 0)
    label.Position = UDim2.new(0, 10, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(235,235,235)
    label.TextSize = 16
    label.Font = Enum.Font.Gotham
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = row

    local button = Instance.new("TextButton")
    button.Size = UDim2.new(0, 90, 0, 32)
    button.Position = UDim2.new(1, -100, 0.5, -16)
    button.BackgroundColor3 = Color3.fromRGB(60,130,255)
    button.Text = "LOAD"
    button.TextColor3 = Color3.new(1,1,1)
    button.TextSize = 14
    button.Font = Enum.Font.GothamBold
    button.BorderSizePixel = 0
    button.Parent = row
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 6)

    button.MouseButton1Click:Connect(function()
        button.Text = "LOADING..."
        pcall(function()
            loadstring(game:HttpGet(url))()
        end)

        remaining -= 1
        row:Destroy()

        if remaining <= 0 then
            local done = Instance.new("TextLabel")
            done.Size = UDim2.new(1, 0, 0, 50)
            done.BackgroundTransparency = 1
            done.Text = "All Scripts Executed 👍"
            done.TextColor3 = Color3.new(1,1,1)
            done.TextSize = 18
            done.Font = Enum.Font.GothamBold
            done.Parent = container
        end
    end)
end

-- Scripts
createRow(
    "AP Spammer - 🟢Undetected🟢",
    "https://raw.githubusercontent.com/RyanSkull-cool/Undetected-Admin-Spammer-for-SAB-Roblox/main/ap-spammer.lua"
)

createRow(
    "Xray - 🟢Undetected🟢",
    "https://raw.githubusercontent.com/RyanSkull-cool/Undetected-Xray-for-SAB-Roblox/main/xraysab.lua"
)

-- Dragging
local dragging, dragStart, startPos

titleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)
