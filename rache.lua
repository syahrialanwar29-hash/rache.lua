_G.AutoFish = false 

local player = game:GetService("Players").LocalPlayer
local virtualUser = game:GetService("VirtualUser")
local UIS = game:GetService("UserInputService")

-- Fungsi Drag stabil
local function makeDraggable(frame)
    local dragging, dragInput, dragStart, startPos
    frame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = frame.Position
        end
    end)
    frame.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "RACHEL_SAYANGKU"
ScreenGui.Parent = game:GetService("CoreGui")
ScreenGui.ResetOnSpawn = false

-- FRAME UTAMA
local MainFrame = Instance.new("Frame")
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
MainFrame.Position = UDim2.new(0.5, -90, 0.5, -130)
MainFrame.Size = UDim2.new(0, 180, 0, 260) 
MainFrame.BorderSizePixel = 0
makeDraggable(MainFrame)

Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 15)
local Stroke = Instance.new("UIStroke", MainFrame)
Stroke.Thickness = 2
Stroke.Color = Color3.fromRGB(255, 182, 193)

-- JUDUL (Updated Name)
local Title = Instance.new("TextLabel", MainFrame)
Title.BackgroundTransparency = 1
Title.Size = UDim2.new(1, 0, 0, 45)
Title.Font = Enum.Font.GothamBold
Title.Text = "RACHEL SAYANGKU 🌸"
Title.TextColor3 = Color3.fromRGB(255, 105, 180)
Title.TextSize = 13 -- Ukuran disesuaikan agar pas dalam frame

-- TOMBOL UTAMA
local ToggleBtn = Instance.new("TextButton", MainFrame)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(255, 105, 180)
ToggleBtn.Position = UDim2.new(0.1, 0, 0.22, 0)
ToggleBtn.Size = UDim2.new(0.8, 0, 0, 35)
ToggleBtn.Font = Enum.Font.GothamBold
ToggleBtn.Text = "AKTIFKAN"
ToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleBtn.TextSize = 12
Instance.new("UICorner", ToggleBtn).CornerRadius = UDim.new(0, 8)

-- LABEL STATUS
local Status = Instance.new("TextLabel", MainFrame)
Status.BackgroundTransparency = 1
Status.Position = UDim2.new(0, 0, 0.38, 0)
Status.Size = UDim2.new(1, 0, 0, 20)
Status.Font = Enum.Font.GothamMedium
Status.Text = "Status: Mati"
Status.TextColor3 = Color3.fromRGB(200, 200, 200)
Status.TextSize = 11

-- LIST TELEPORT
local Scroll = Instance.new("ScrollingFrame", MainFrame)
Scroll.BackgroundTransparency = 1
Scroll.Position = UDim2.new(0.1, 0, 0.5, 0)
Scroll.Size = UDim2.new(0.8, 0, 0.42, 0)
Scroll.CanvasSize = UDim2.new(0, 0, 1.8, 0)
Scroll.ScrollBarThickness = 2
Scroll.ScrollBarImageColor3 = Color3.fromRGB(255, 182, 193)

local List = Instance.new("UIListLayout", Scroll)
List.Padding = UDim.new(0, 6)

-- TOMBOL OPEN/CLOSE (R)
local OpenBtn = Instance.new("TextButton", ScreenGui)
OpenBtn.BackgroundColor3 = Color3.fromRGB(255, 105, 180)
OpenBtn.Position = UDim2.new(0.1, 0, 0.1, 0)
OpenBtn.Size = UDim2.new(0, 45, 0, 45)
OpenBtn.Font = Enum.Font.GothamBold
OpenBtn.Text = "R"
OpenBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
OpenBtn.TextSize = 20
Instance.new("UICorner", OpenBtn).CornerRadius = UDim.new(1, 0)
makeDraggable(OpenBtn)

-- FUNGSI TP
local function addTP(name, cf)
    local b = Instance.new("TextButton", Scroll)
    b.Size = UDim2.new(1, 0, 0, 28)
    b.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    b.Font = Enum.Font.GothamSemibold
    b.Text = "🌸 "..name
    b.TextColor3 = Color3.fromRGB(255, 192, 203)
    b.TextSize = 9
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
    b.MouseButton1Click:Connect(function()
        if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            player.Character.HumanoidRootPart.CFrame = cf
        end
    end)
end

addTP("Sell Area", CFrame.new(-641, -21.7, -147.3))
addTP("Everbloom", CFrame.new(-733.1, -15, -41.2))
addTP("The Eye", CFrame.new(208.0, 34.4, -301.3))
addTP("Spora", CFrame.new(-46.3, 5.1, 30262.8))
addTP("Galaksi", CFrame.new(370.6, 48.7, 138.7))

-- LOGIC
OpenBtn.MouseButton1Click:Connect(function() MainFrame.Visible = not MainFrame.Visible end)

ToggleBtn.MouseButton1Click:Connect(function()
    _G.AutoFish = not _G.AutoFish
    if _G.AutoFish then
        ToggleBtn.Text, ToggleBtn.BackgroundColor3 = "MATIKAN", Color3.fromRGB(200, 80, 80)
        Status.Text, Status.TextColor3 = "Status: Aktif", Color3.fromRGB(150, 255, 150)
    else
        ToggleBtn.Text, ToggleBtn.BackgroundColor3 = "AKTIFKAN", Color3.fromRGB(255, 105, 180)
        Status.Text, Status.TextColor3 = "Status: Mati", Color3.fromRGB(200, 200, 200)
    end
end)

-- LOOP PANCING (ULTRA SMOOTH)
task.spawn(function()
    while true do
        if _G.AutoFish then
            local t = player.Character and player.Character:FindFirstChildOfClass("Tool")
            if t then
                t:Activate()
                task.wait(0.01)
                virtualUser:Button1Down(Vector2.new(1, 400), workspace.CurrentCamera.CFrame)
                task.wait(0.7)
                virtualUser:Button1Up(Vector2.new(1, 400), workspace.CurrentCamera.CFrame)
                task.wait(0.01)
            else task.wait(0.1) end
        else task.wait(0.3) end
    end
end)
