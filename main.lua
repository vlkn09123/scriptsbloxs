-- 🔥 ScriptsBloxs - Professional Key System + Discord Copy Button 🔥

-- KEY SETTINGS (Change here)
local CORRECT_KEY = "ScriptsBloxs2025"  -- Change your key here

-- Custom Key Screen Function
local function KeyKontrol()
    local ScreenGui = Instance.new("ScreenGui")
    local Frame = Instance.new("Frame")
    local TextBox = Instance.new("TextBox")
    local LoginButton = Instance.new("TextButton")
    local TitleLabel = Instance.new("TextLabel")
    local DiscordButton = Instance.new("TextButton")

    ScreenGui.Parent = game.CoreGui
    Frame.Size = UDim2.new(0, 320, 0, 240)
    Frame.Position = UDim2.new(0.5, -160, 0.5, -120)
    Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    Frame.BorderSizePixel = 2
    Frame.BorderColor3 = Color3.fromRGB(100, 150, 255)
    Frame.Parent = ScreenGui

    TitleLabel.Size = UDim2.new(1, 0, 0, 50)
    TitleLabel.Text = "ScriptsBloxs Key System"
    TitleLabel.TextColor3 = Color3.new(1,1,1)
    TitleLabel.BackgroundTransparency = 1
    TitleLabel.Font = Enum.Font.GothamBold
    TitleLabel.TextSize = 22
    TitleLabel.Parent = Frame

    TextBox.Size = UDim2.new(0.8, 0, 0, 45)
    TextBox.Position = UDim2.new(0.1, 0, 0.25, 0)
    TextBox.PlaceholderText = "Please enter your key"
    TextBox.Text = ""
    TextBox.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    TextBox.TextColor3 = Color3.new(1,1,1)
    TextBox.Font = Enum.Font.Gotham
    TextBox.TextSize = 18
    TextBox.Parent = Frame

    LoginButton.Size = UDim2.new(0.8, 0, 0, 45)
    LoginButton.Position = UDim2.new(0.1, 0, 0.45, 0)
    LoginButton.Text = "Login"
    LoginButton.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
    LoginButton.TextColor3 = Color3.new(1,1,1)
    LoginButton.Font = Enum.Font.GothamBold
    LoginButton.TextSize = 20
    LoginButton.Parent = Frame

    -- DISCORD BUTTON (Blue + Copy Feature)
    DiscordButton.Size = UDim2.new(0.8, 0, 0, 50)
    DiscordButton.Position = UDim2.new(0.1, 0, 0.7, 0)
    DiscordButton.Text = "📱 Join Discord"
    DiscordButton.BackgroundColor3 = Color3.fromRGB(88, 101, 242)  -- Discord blue
    DiscordButton.TextColor3 = Color3.new(1,1,1)
    DiscordButton.Font = Enum.Font.GothamBold
    DiscordButton.TextSize = 18
    DiscordButton.Parent = Frame

    -- DISCORD BUTTON CLICK → Copy invite + Temporary message
    DiscordButton.MouseButton1Click:Connect(function()
        setclipboard("https://discord.gg/AXH9qvmxHB")
        
        -- Change text temporarily
        DiscordButton.Text = "Invite Copied!"
        DiscordButton.BackgroundColor3 = Color3.fromRGB(0, 170, 0)  -- Green for success
        
        -- Revert after 5 seconds
        wait(5)
        DiscordButton.Text = "📱 Join Discord"
        DiscordButton.BackgroundColor3 = Color3.fromRGB(88, 101, 242)
    end)

    -- Login Button
    LoginButton.MouseButton1Click:Connect(function()
        if TextBox.Text == CORRECT_KEY then
            ScreenGui:Destroy()
            OpenMenu()
        else
            TitleLabel.Text = "Incorrect key, please try again."
            TitleLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
        end
    end)

    TextBox.FocusLost:Connect(function(enterPressed)
        if enterPressed then
            LoginButton:Activate()
        end
    end)
end

-- MAIN MENU (Opens after correct key)
function OpenMenu()
    local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

    local Window = Rayfield:CreateWindow({
       Name = "ScriptsBloxs",
       LoadingTitle = "Welcome!",
       LoadingSubtitle = "Login successful",
       ConfigurationSaving = { Enabled = true, FolderName = "ScriptsBloxs", FileName = "config" },
       Discord = { Enabled = false },
       KeySystem = false
    })

    Rayfield:Notify({
       Title = "Success!",
       Content = "Navigate to ALL GAMES AIMBOT,ESP section and use the scripts.",
       Duration = 6
    })

    local MainTab = Window:CreateTab("Main Menu", 4483362458)
    local AllGamesSection = MainTab:CreateSection("ALL GAMES AIMBOT & ESP")

    -- BUTTONS (Direct Links)
    MainTab:CreateButton({
       Name = "Expectional Defuse Division Aimbot",
       Callback = function()
          loadstring(game:HttpGet("https://raw.githubusercontent.com/Rolesional/Expectional-Defuse-Division/refs/heads/main/main.lua"))()
       end,
    })

    MainTab:CreateButton({
       Name = "Infinite Yield (Admin/Fly/ESP)",
       Callback = function()
          loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()
       end,
    })

    MainTab:CreateButton({
       Name = "Hide or Die (Auto Kill/ESP/Farm)",
       Callback = function()
          loadstring(game:HttpGet("https://rawscripts.net/raw/Hide-or-Die!-Auto-Kill-ESP-Auto-Farm-Teleport-76180"))()
       end,
    })

    MainTab:CreateButton({
       Name = "AirHub Silent Aimbot",
       Callback = function() loadstring(game:HttpGet("https://raw.githubusercontent.com/Exunys/AirHub/main/AirHub.lua"))() end,
    })

    MainTab:CreateButton({
       Name = "Universal ESP",
       Callback = function() loadstring(game:HttpGet("https://raw.githubusercontent.com/wa0101/Roblox-ESP/refs/heads/main/esp.lua",true))() end,
    })

    MainTab:CreateButton({
       Name = "OwlHub Universal",
       Callback = function() loadstring(game:HttpGet("https://raw.githubusercontent.com/owlhub/owlhub/master/owlhub.lua"))() end,
    })
end

-- START
KeyKontrol()
