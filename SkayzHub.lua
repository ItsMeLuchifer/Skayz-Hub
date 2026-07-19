--// ==============================
--// SERVICES
--// ==============================

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local PlayerGui = player:WaitForChild("PlayerGui")

--// ==============================
--// MAIN GUI
--// ==============================

local function createMainGUI()
    local gui = Instance.new("ScreenGui", PlayerGui)

    local main = Instance.new("Frame", gui)
    main.Size = UDim2.new(0, 270, 0, 320)
    main.Position = UDim2.new(0.05, 0, 0.4, 0)
    main.BackgroundColor3 = Color3.fromRGB(0,0,0)
    main.Active = true
    main.Draggable = true

    local title = Instance.new("TextLabel", main)
    title.Size = UDim2.new(1, -35, 0, 45)
    title.Position = UDim2.new(0, 8, 0, 0)
    title.Text = "AUTO FARM GUI"
    title.TextColor3 = Color3.new(1,1,1)
    title.BackgroundTransparency = 1
    title.Font = Enum.Font.LuckiestGuy
    title.TextSize = 20
    title.TextXAlignment = Enum.TextXAlignment.Left

    local content = Instance.new("Frame", main)
    content.Size = UDim2.new(1, -20, 0, 220)
    content.Position = UDim2.new(0, 10, 0, 50)
    content.BackgroundTransparency = 1

    local layout = Instance.new("UIListLayout", content)
    layout.Padding = UDim.new(0, 8)

    local function createToggle(name, func)
        local frame = Instance.new("Frame", content)
        frame.Size = UDim2.new(1, 0, 0, 40)

        local label = Instance.new("TextLabel", frame)
        label.Size = UDim2.new(0.75, 0, 1, 0)
        label.Text = name
        label.TextColor3 = Color3.new(1,1,1)
        label.BackgroundTransparency = 1
        label.Font = Enum.Font.LuckiestGuy

        local btn = Instance.new("TextButton", frame)
        btn.Size = UDim2.new(0, 30, 0, 30)
        btn.Position = UDim2.new(1, -35, 0, 5)
        btn.BackgroundColor3 = Color3.fromRGB(255,0,0)

        local active = false
        local thread

        btn.MouseButton1Click:Connect(function()
            active = not active
            btn.BackgroundColor3 = active and Color3.fromRGB(0,255,0) or Color3.fromRGB(255,0,0)

            if active then
                thread = task.spawn(function()
                    while active do
                        pcall(func)
                        task.wait(1)
                    end
                end)
            else
                if thread then task.cancel(thread) end
            end
        end)
    end

    --// PLAYER
    local function getRoot()
        return player.Character and player.Character:FindFirstChild("HumanoidRootPart")
    end

    --// AUTO PROMPT
    local function triggerPrompt()
        local root = getRoot()
        if not root then return end

        for _, v in pairs(workspace:GetDescendants()) do
            if v:IsA("ProximityPrompt") and v.Enabled then
                if (root.Position - v.Parent.Position).Magnitude <= 20 then
                    fireproximityprompt(v)
                    return
                end
            end
        end
    end

    --// FEATURES
    createToggle("Auto Prompt", triggerPrompt)

    createToggle("Auto Collect", function()
        local root = getRoot()
        if not root then return end

        for _, v in pairs(workspace:GetDescendants()) do
            if v:IsA("BasePart") and v.Name == "CollectPart" then
                firetouchinterest(root, v, 0)
                task.wait()
                firetouchinterest(root, v, 1)
            end
        end
    end)
end

--// ==============================
--// START (DIRECT RUN)
--// ==============================

createMainGUI()
