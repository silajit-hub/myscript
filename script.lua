--[[====================================================
    SCRIPT HUB - MAIN
    Author: tu
    Version: 1.0
    System:
      - Key GUI
      - After key -> load 2 scripts
      - Update ready
======================================================]]

-- =========================
-- CONFIG
-- =========================
local CONFIG = {
    KEY = "key-742395hu3oh5uhio=aasd=-asdf0ijfp",
    SCRIPT_NAME = "CARTOF HUB(finds)",
    VERSION = "1.0",
    CHECK_INTERVAL = 10
}

-- =========================
-- SERVICES
-- =========================
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local CoreGui = game:GetService("CoreGui")

-- =========================
-- SAFE GUI CLEANUP
-- =========================
pcall(function()
    CoreGui:FindFirstChild("KeySystemGUI"):Destroy()
end)

-- =========================
-- GUI CREATION
-- =========================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "KeySystemGUI"
ScreenGui.Parent = CoreGui

local MainFrame = Instance.new("Frame")
MainFrame.Parent = ScreenGui
MainFrame.Size = UDim2.new(0, 400, 0, 260)
MainFrame.Position = UDim2.new(0.5, -200, 0.5, -130)
MainFrame.BackgroundColor3 = Color3.fromRGB(25,25,25)
MainFrame.BorderSizePixel = 0

local Corner = Instance.new("UICorner", MainFrame)
Corner.CornerRadius = UDim.new(0, 12)

-- =========================
-- TITLE
-- =========================
local Title = Instance.new("TextLabel")
Title.Parent = MainFrame
Title.Size = UDim2.new(1, 0, 0, 50)
Title.Text = CONFIG.SCRIPT_NAME .. "  |  v" .. CONFIG.VERSION
Title.TextColor3 = Color3.new(1,1,1)
Title.BackgroundTransparency = 1
Title.Font = Enum.Font.GothamBold
Title.TextSize = 18

-- =========================
-- INFO
-- =========================
local Info = Instance.new("TextLabel")
Info.Parent = MainFrame
Info.Position = UDim2.new(0, 0, 0, 50)
Info.Size = UDim2.new(1, 0, 0, 40)
Info.Text = "Enter your key to continue"
Info.TextColor3 = Color3.fromRGB(200,200,200)
Info.BackgroundTransparency = 1
Info.Font = Enum.Font.Gotham
Info.TextSize = 14

-- =========================
-- TEXTBOX
-- =========================
local TextBox = Instance.new("TextBox")
TextBox.Parent = MainFrame
TextBox.Position = UDim2.new(0.1, 0, 0.4, 0)
TextBox.Size = UDim2.new(0.8, 0, 0, 40)
TextBox.PlaceholderText = "Enter key here..."
TextBox.Text = ""
TextBox.BackgroundColor3 = Color3.fromRGB(35,35,35)
TextBox.TextColor3 = Color3.new(1,1,1)
TextBox.Font = Enum.Font.Gotham
TextBox.TextSize = 14

local TextCorner = Instance.new("UICorner", TextBox)
TextCorner.CornerRadius = UDim.new(0, 8)

-- =========================
-- BUTTON
-- =========================
local Button = Instance.new("TextButton")
Button.Parent = MainFrame
Button.Position = UDim2.new(0.1, 0, 0.65, 0)
Button.Size = UDim2.new(0.8, 0, 0, 45)
Button.Text = "UNLOCK"
Button.BackgroundColor3 = Color3.fromRGB(60,120,255)
Button.TextColor3 = Color3.new(1,1,1)
Button.Font = Enum.Font.GothamBold
Button.TextSize = 16

local ButtonCorner = Instance.new("UICorner", Button)
ButtonCorner.CornerRadius = UDim.new(0, 10)

-- =========================
-- STATUS LABEL
-- =========================
local Status = Instance.new("TextLabel")
Status.Parent = MainFrame
Status.Position = UDim2.new(0, 0, 0.85, 0)
Status.Size = UDim2.new(1, 0, 0, 30)
Status.Text = ""
Status.TextColor3 = Color3.fromRGB(255,80,80)
Status.BackgroundTransparency = 1
Status.Font = Enum.Font.Gotham
Status.TextSize = 13

-- =========================
-- FUNCTIONS
-- =========================
local function loadScripts()
    -- Script 1
    task.spawn(function()
        pcall(function()
            loadstring(game:HttpGet("https://pastefy.app/LRcQtYrq/raw"))()
        end)
    end)

    -- Script 2
    task.spawn(function()
        pcall(function()
            loadstring(game:HttpGet(
                "https://api.luarmor.net/files/v3/loaders/67b30f70171068a03119225ccb621516.lua"
            ))()
        end)
    end)
end

local function success()
    Status.TextColor3 = Color3.fromRGB(80,255,120)
    Status.Text = "Key valid! Loading scripts..."
    task.wait(1)
    ScreenGui:Destroy()
    loadScripts()
end

local function fail()
    Status.TextColor3 = Color3.fromRGB(255,80,80)
    Status.Text = "Invalid key!"
end

-- =========================
-- BUTTON LOGIC
-- =========================
Button.MouseButton1Click:Connect(function()
    if TextBox.Text == CONFIG.KEY then
        success()
    else
        fail()
    end
end)

-- =========================
-- END
-- =========================
