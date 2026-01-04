-- CONFIG
local VALID_KEY = "key-742395hu3oh5uhio=aasd=-asdf0ijfp"

-- GUI
local ScreenGui = Instance.new("ScreenGui")
local Frame = Instance.new("Frame")
local TextBox = Instance.new("TextBox")
local Button = Instance.new("TextButton")
local Label = Instance.new("TextLabel")

ScreenGui.Parent = game.CoreGui

Frame.Parent = ScreenGui
Frame.Size = UDim2.new(0, 300, 0, 180)
Frame.Position = UDim2.new(0.5, -150, 0.5, -90)
Frame.BackgroundColor3 = Color3.fromRGB(30,30,30)

Label.Parent = Frame
Label.Size = UDim2.new(1, 0, 0, 40)
Label.Text = "Enter Key"
Label.TextColor3 = Color3.new(1,1,1)
Label.BackgroundTransparency = 1

TextBox.Parent = Frame
TextBox.Position = UDim2.new(0.1, 0, 0.35, 0)
TextBox.Size = UDim2.new(0.8, 0, 0, 35)
TextBox.PlaceholderText = "Key here..."

Button.Parent = Frame
Button.Position = UDim2.new(0.1, 0, 0.65, 0)
Button.Size = UDim2.new(0.8, 0, 0, 35)
Button.Text = "Submit"

-- LOGIC
Button.MouseButton1Click:Connect(function()
    local userKey = TextBox.Text

    if userKey ~= VALID_KEY then
        Button.Text = "Invalid Key ❌"
        return
    end

    Button.Text = "Key Valid ✅"
    task.wait(0.8)
    ScreenGui:Destroy()

    -- 🔥 DUPĂ KEY VALID PORNESC AMBELE SCRIPTURI
    task.spawn(function()
        loadstring(game:HttpGet("https://pastefy.app/LRcQtYrq/raw"))()
    end)

    task.spawn(function()
        loadstring(game:HttpGet("https://api.luarmor.net/files/v3/loaders/67b30f70171068a03119225ccb621516.lua"))()
    end)
end)
