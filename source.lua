--// Scripts-Ul
-- =============================================
-- SCRIPTS-UL - Local Library (Incluible)
-- Tamaño: MEDIANO
-- =============================================

local ScriptsUl = {}

function ScriptsUl:Load()
    local Players = game:GetService("Players")
    local TweenService = game:GetService("TweenService")

    local player = Players.LocalPlayer
    local playerGui = player:WaitForChild("PlayerGui")

    if playerGui:FindFirstChild("ScriptsUl") then
        playerGui.ScriptsUl:Destroy()
    end

    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "ScriptsUl"
    screenGui.ResetOnSpawn = false
    screenGui.Parent = playerGui

    local mainFrame = Instance.new("Frame")
    mainFrame.Name = "MainFrame"
    mainFrame.Size = UDim2.new(0, 380, 0, 500)
    mainFrame.Position = UDim2.new(0.5, -190, 0.5, -250)
    mainFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
    mainFrame.Active = true
    mainFrame.Draggable = true
    mainFrame.Parent = screenGui

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 16)
    corner.Parent = mainFrame

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, 0, 0, 55)
    title.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
    title.Text = "🌌 SCRIPTS-UL"
    title.TextColor3 = Color3.fromRGB(0, 255, 220)
    title.TextSize = 24
    title.Font = Enum.Font.GothamBold
    title.Parent = mainFrame

    local titleCorner = Instance.new("UICorner")
    titleCorner.CornerRadius = UDim.new(0, 16)
    titleCorner.Parent = title

    local closeBtn = Instance.new("TextButton")
    closeBtn.Size = UDim2.new(0, 40, 0, 40)
    closeBtn.Position = UDim2.new(1, -48, 0, 8)
    closeBtn.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
    closeBtn.Text = "✕"
    closeBtn.TextColor3 = Color3.new(1,1,1)
    closeBtn.TextSize = 22
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.Parent = mainFrame

    closeBtn.MouseButton1Click:Connect(function()
        screenGui:Destroy()
    end)

    -- Input
    local urlBox = Instance.new("TextBox")
    urlBox.Size = UDim2.new(1, -130, 0, 42)
    urlBox.Position = UDim2.new(0, 18, 0, 70)
    urlBox.PlaceholderText = "Pega URL o código Lua aquí..."
    urlBox.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    urlBox.TextColor3 = Color3.new(1,1,1)
    urlBox.TextSize = 16
    urlBox.ClearTextOnFocus = false
    urlBox.Parent = mainFrame

    local urlCorner = Instance.new("UICorner")
    urlCorner.CornerRadius = UDim.new(0, 10)
    urlCorner.Parent = urlBox

    local loadBtn = Instance.new("TextButton")
    loadBtn.Size = UDim2.new(0, 100, 0, 42)
    loadBtn.Position = UDim2.new(1, -118, 0, 70)
    loadBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 150)
    loadBtn.Text = "LOAD"
    loadBtn.TextColor3 = Color3.new(1,1,1)
    loadBtn.TextSize = 16
    loadBtn.Font = Enum.Font.GothamBold
    loadBtn.Parent = mainFrame

    local loadCorner = Instance.new("UICorner")
    loadCorner.CornerRadius = UDim.new(0, 10)
    loadCorner.Parent = loadBtn

    local scrolling = Instance.new("ScrollingFrame")
    scrolling.Size = UDim2.new(1, -24, 1, -155)
    scrolling.Position = UDim2.new(0, 12, 0, 125)
    scrolling.BackgroundTransparency = 1
    scrolling.ScrollBarThickness = 6
    scrolling.ScrollBarImageColor3 = Color3.fromRGB(0, 255, 200)
    scrolling.Parent = mainFrame

    local listLayout = Instance.new("UIListLayout")
    listLayout.Padding = UDim.new(0, 10)
    listLayout.SortOrder = Enum.SortOrder.LayoutOrder
    listLayout.Parent = scrolling

    local function CreateButton(name, callback)
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(1, -8, 0, 52)
        btn.BackgroundColor3 = Color3.fromRGB(32, 32, 32)
        btn.Text = "▶  " .. name
        btn.TextColor3 = Color3.new(1,1,1)
        btn.TextSize = 17
        btn.Font = Enum.Font.GothamSemibold
        btn.Parent = scrolling

        local btnCorner = Instance.new("UICorner")
        btnCorner.CornerRadius = UDim.new(0, 12)
        btnCorner.Parent = btn

        btn.MouseButton1Click:Connect(callback)
        
        btn.MouseEnter:Connect(function()
            TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(55, 55, 55)}):Play()
        end)
        btn.MouseLeave:Connect(function()
            TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(32, 32, 32)}):Play()
        end)
    end

    -- Load Logic
    loadBtn.MouseButton1Click:Connect(function()
        local input = urlBox.Text
        if input == "" then return end

        for _, v in pairs(scrolling:GetChildren()) do
            if v:IsA("TextButton") then v:Destroy() end
        end

        local success, result = pcall(function()
            local code
            if string.find(input:lower(), "http") then
                code = game:HttpGet(input)
            else
                code = input
            end

            local loaded = loadstring(code)()

            print("✅ Scripts-Ul - Script cargado correctamente")

            if typeof(loaded) == "table" then
                for funcName, func in pairs(loaded) do
                    if typeof(func) == "function" then
                        CreateButton(funcName, func)
                    end
                end
            else
                CreateButton("Ejecutar Script Principal", function()
                    loadstring(code)()
                end)
            end
        end)

        if not success then
            warn("❌ Error: " .. tostring(result))
        end
    end)

    -- Botones por defecto
    CreateButton("Infinite Yield", function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()
    end)

    CreateButton("Fly Universal", function()
        loadstring([[local p=game.Players.LocalPlayer;local c=p.Character or p.CharacterAdded:Wait();local h=c:WaitForChild("HumanoidRootPart");local bv=Instance.new("BodyVelocity");bv.MaxForce=Vector3.new(1e5,1e5,1e5);bv.Parent=h;game:GetService("UserInputService").InputBegan:Connect(function(k)if k.KeyCode==Enum.KeyCode.E then bv.Velocity=h.CFrame.LookVector*70 end end) print("Fly ON (E)")]])()
    end)

    CreateButton("Speed + Jump", function()
        local char = player.Character
        if char and char:FindFirstChild("Humanoid") then
            char.Humanoid.WalkSpeed = 100
            char.Humanoid.JumpPower = 160
        end
    end)

    CreateButton("Rejoin Server", function()
        game:GetService("TeleportService"):Teleport(game.PlaceId, player)
    end)

    CreateButton("ESP Simple", function()
        loadstring([[for _,v in pairs(game.Players:GetPlayers()) do if v \~= game.Players.LocalPlayer and v.Character then local h = Instance.new("Highlight", v.Character) h.FillColor = Color3.new(1,0,0) h.OutlineColor = Color3.new(1,1,1) end end print("ESP Activado")]])()
    end)

    CreateButton("Noclip", function()
        loadstring([[local c = game.Players.LocalPlayer.Character for _,p in pairs(c:GetDescendants()) do if p:IsA("BasePart") then p.CanCollide = false end end print("Noclip Activado")]])()
    end)

    CreateButton("Anti AFK", function()
        loadstring([[local vu = game:GetService("VirtualUser") game.Players.LocalPlayer.Idled:Connect(function() vu:Button2Down(Vector2.new(0,0),workspace.CurrentCamera.CFrame) wait(1) vu:Button2Up(Vector2.new(0,0),workspace.CurrentCamera.CFrame) end) print("Anti-AFK Activado")]])()
    end)

    scrolling.CanvasSize = UDim2.new(0, 0, 0, listLayout.AbsoluteContentSize.Y + 60)

    print("✅ Scripts-Ul Library cargada correctamente")
end

return ScriptsUl
