-- ========================================================
-- ZAA ENGINE UI (ULTIMATE BYPASS MODE)
-- Support: LocalScript & Server Script Execution Bypass
-- ========================================================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local LocalPlayer = Players.LocalPlayer

-- Menghapus UI lama jika script di-execute ulang
if CoreGui:FindFirstChild("ZaaEngineGui") then
    CoreGui.ZaaEngineGui:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ZaaEngineGui"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = CoreGui

local function createRoundedFrame(parent, size, position, bgColor, cornerRadius)
    local frame = Instance.new("Frame")
    frame.Size = size
    frame.Position = position
    frame.BackgroundColor3 = bgColor
    frame.BorderSizePixel = 0
    frame.Parent = parent
    local uiCorner = Instance.new("UICorner")
    uiCorner.CornerRadius = UDim.new(0, cornerRadius or 12)
    uiCorner.Parent = frame
    return frame
end

local function createLabel(parent, text, size, pos, textColor, fontSize, fontStyle, alignX)
    local label = Instance.new("TextLabel")
    label.Size = size
    label.Position = pos
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = textColor or Color3.fromRGB(255, 255, 255)
    label.TextSize = fontSize or 14
    label.Font = fontStyle or Enum.Font.GothamBold
    label.TextXAlignment = alignX or Enum.TextXAlignment.Left
    label.Parent = parent
    return label
end

-- ========================================================
-- ULTIMATE BYPASS LOGIC: FORCED SCRIPT & LOCALSCRIPT EXECUTION
-- ========================================================
local function executeScriptsInModel(model)
    local executedCount = 0
    for _, obj in ipairs(model:GetDescendants()) do
        -- Mendukung LocalScript DAN Script biasa agar ikut di-bypass
        if obj:IsA("LocalScript") or obj:IsA("Script") then
            task.spawn(function()
                local success, err = pcall(function()
                    if obj.Source and obj.Source ~= "" then
                        local fn = loadstring(obj.Source)
                        if fn then
                            local env = getfenv and getfenv() or _G
                            setfenv(fn, setmetatable({script = obj}, {__index = env}))
                            fn()
                        end
                    end
                end)
                if not success then
                    warn("[ZAA Engine Bypass] Skipped/Error in " .. obj.Name .. ": " .. tostring(err))
                end
            end)
            executedCount = executedCount + 1
        end
    end
    print("[ZAA Engine] Ultimate Bypass successfully forced execution on " .. executedCount .. " scripts in " .. model.Name)
end

-- ========================================================
-- UI BUILDER (LOADING SCREEN)
-- ========================================================
local LoadingFrame = createRoundedFrame(ScreenGui, UDim2.new(0, 480, 0, 260), UDim2.new(0.5, -240, 0.5, -130), Color3.fromRGB(15, 12, 22), 16)
LoadingFrame.ClipsDescendants = true

createLabel(LoadingFrame, "ZAA ENGINE", UDim2.new(1, 0, 0, 25), UDim2.new(0, 0, 0.2, 0), Color3.fromRGB(255, 255, 255), 20, Enum.Font.GothamBold, Enum.TextXAlignment.Center)
createLabel(LoadingFrame, "ADVANCED ASSET MANAGEMENT", UDim2.new(1, 0, 0, 15), UDim2.new(0, 0, 0.32, 0), Color3.fromRGB(160, 160, 180), 11, Enum.Font.GothamMedium, Enum.TextXAlignment.Center)
createLabel(LoadingFrame, "BYPASSING ENVIRONMENT...", UDim2.new(1, 0, 0, 15), UDim2.new(0, 0, 0.5, 0), Color3.fromRGB(180, 100, 255), 11, Enum.Font.GothamBold, Enum.TextXAlignment.Center)

local BarBg = createRoundedFrame(LoadingFrame, UDim2.new(0.85, 0, 0, 8), UDim2.new(0.075, 0, 0.62, 0), Color3.fromRGB(30, 25, 42), 4)
local BarFill = Instance.new("Frame")
BarFill.Size = UDim2.new(0, 0, 1, 0)
BarFill.BackgroundColor3 = Color3.fromRGB(170, 70, 255)
BarFill.BorderSizePixel = 0
BarFill.Parent = BarBg
Instance.new("UICorner", BarFill).CornerRadius = UDim.new(0, 4)

local PercentLabel = createLabel(LoadingFrame, "0%", UDim2.new(0, 50, 0, 15), UDim2.new(0.075, 0, 0.68, 0), Color3.fromRGB(200, 200, 200), 11, Enum.Font.GothamBold)
createLabel(LoadingFrame, "v3.7.x PRO", UDim2.new(0, 80, 0, 15), UDim2.new(0.925, -80, 0.68, 0), Color3.fromRGB(140, 140, 160), 11, Enum.Font.GothamMedium, Enum.TextXAlignment.Right)
createLabel(LoadingFrame, "BY ZAA", UDim2.new(1, 0, 0, 15), UDim2.new(0, 0, 0.88, 0), Color3.fromRGB(120, 100, 160), 10, Enum.Font.GothamBold, Enum.TextXAlignment.Center)

TweenService:Create(BarFill, TweenInfo.new(2.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = UDim2.new(1, 0, 1, 0)}):Play()

task.spawn(function()
    for i = 1, 100 do
        PercentLabel.Text = i .. "%"
        task.wait(0.025)
    end
    task.wait(0.3)
    LoadingFrame:Destroy()
    
    -- ========================================================
    -- TOPBAR TOGGLE BUTTON (BUKA/TUTUP UI)
    -- ========================================================
    local ToggleBtn = Instance.new("TextButton")
    ToggleBtn.Size = UDim2.new(0, 120, 0, 35)
    ToggleBtn.Position = UDim2.new(0.5, -60, 0, 15)
    ToggleBtn.BackgroundColor3 = Color3.fromRGB(140, 60, 220)
    ToggleBtn.Text = "ZAA ENGINE"
    ToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    ToggleBtn.TextSize = 12
    ToggleBtn.Font = Enum.Font.GothamBold
    ToggleBtn.Visible = false
    ToggleBtn.Parent = ScreenGui
    Instance.new("UICorner", ToggleBtn).CornerRadius = UDim.new(0, 8)

    -- MAIN DASHBOARD
    local MainFrame = createRoundedFrame(ScreenGui, UDim2.new(0, 580, 0, 360), UDim2.new(0.5, -290, 0.5, -180), Color3.fromRGB(15, 12, 22), 14)
    MainFrame.Active = true
    MainFrame.Draggable = true

    ToggleBtn.MouseButton1Click:Connect(function()
        MainFrame.Visible = true
        ToggleBtn.Visible = false
    end)

    local Sidebar = createRoundedFrame(MainFrame, UDim2.new(0, 170, 1, -20), UDim2.new(0, 10, 0, 10), Color3.fromRGB(22, 18, 30), 10)
    createLabel(Sidebar, "ZAA ENGINE", UDim2.new(1, -20, 0, 20), UDim2.new(0, 15, 0, 15), Color3.fromRGB(255, 255, 255), 14, Enum.Font.GothamBold)
    createLabel(Sidebar, "v3.7.x PRO • BY ZAA", UDim2.new(1, -20, 0, 15), UDim2.new(0, 15, 0, 33), Color3.fromRGB(140, 140, 160), 10, Enum.Font.GothamMedium)

    local NavContainer = Instance.new("Frame")
    NavContainer.Size = UDim2.new(1, -20, 0, 180)
    NavContainer.Position = UDim2.new(0, 10, 0, 65)
    NavContainer.BackgroundTransparency = 1
    NavContainer.Parent = Sidebar
    local UIList = Instance.new("UIListLayout")
    UIList.Padding = UDim.new(0, 6)
    UIList.Parent = NavContainer

    local ContentArea = createRoundedFrame(MainFrame, UDim2.new(1, -200, 1, -20), UDim2.new(0, 190, 0, 10), Color3.fromRGB(22, 18, 30), 10)

    local CloseBtn = Instance.new("TextButton")
    CloseBtn.Size = UDim2.new(0, 24, 0, 24)
    CloseBtn.Position = UDim2.new(1, -30, 0, 8)
    CloseBtn.BackgroundColor3 = Color3.fromRGB(35, 30, 48)
    CloseBtn.Text = "×"
    CloseBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
    CloseBtn.TextSize = 18
    CloseBtn.Font = Enum.Font.GothamBold
    CloseBtn.Parent = ContentArea
    Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 6)
    
    CloseBtn.MouseButton1Click:Connect(function() 
        MainFrame.Visible = false
        ToggleBtn.Visible = true
    end)

    local Pages = {}
    local function createTabButton(name)
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(1, 0, 0, 32)
        btn.BackgroundColor3 = Color3.fromRGB(30, 25, 40)
        btn.Text = "   " .. name
        btn.TextColor3 = Color3.fromRGB(180, 180, 200)
        btn.TextSize = 12
        btn.Font = Enum.Font.GothamMedium
        btn.TextXAlignment = Enum.TextXAlignment.Left
        btn.Parent = NavContainer
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)

        local page = Instance.new("Frame")
        page.Size = UDim2.new(1, -20, 1, -40)
        page.Position = UDim2.new(0, 10, 0, 35)
        page.BackgroundTransparency = 1
        page.Visible = false
        page.Parent = ContentArea

        Pages[name] = {Button = btn, Page = page}

        btn.MouseButton1Click:Connect(function()
            for _, v in pairs(Pages) do
                v.Page.Visible = false
                v.Button.BackgroundColor3 = Color3.fromRGB(30, 25, 40)
                v.Button.TextColor3 = Color3.fromRGB(180, 180, 200)
            end
            page.Visible = true
            btn.BackgroundColor3 = Color3.fromRGB(140, 60, 220)
            btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        end)
        return page
    end

    local OverviewPage = createTabButton("Overview")
    local AssetsPage = createTabButton("Assets")
    local BuyAccessPage = createTabButton("Buy Access")

    Pages["Assets"].Page.Visible = true
    Pages["Assets"].Button.BackgroundColor3 = Color3.fromRGB(140, 60, 220)
    Pages["Assets"].Button.TextColor3 = Color3.fromRGB(255, 255, 255)

    -- OVERVIEW
    createLabel(OverviewPage, "System Profile", UDim2.new(1, 0, 0, 20), UDim2.new(0, 0, 0, 0), Color3.fromRGB(255, 255, 255), 16, Enum.Font.GothamBold)
    local ProfileCard = createRoundedFrame(OverviewPage, UDim2.new(1, 0, 0, 70), UDim2.new(0, 0, 0, 30), Color3.fromRGB(15, 12, 22), 10)
    createLabel(ProfileCard, LocalPlayer.Name, UDim2.new(1, -70, 0, 20), UDim2.new(0, 15, 0, 15), Color3.fromRGB(255, 255, 255), 14, Enum.Font.GothamBold)
    
    -- ASSETS
    createLabel(AssetsPage, "Dashboard", UDim2.new(1, 0, 0, 20), UDim2.new(0, 0, 0, 0), Color3.fromRGB(255, 255, 255), 16, Enum.Font.GothamBold)
    local ScrollAssets = Instance.new("ScrollingFrame")
    ScrollAssets.Size = UDim2.new(1, 0, 1, -50)
    ScrollAssets.Position = UDim2.new(0, 0, 0, 45)
    ScrollAssets.BackgroundTransparency = 1
    ScrollAssets.BorderSizePixel = 0
    ScrollAssets.ScrollBarThickness = 4
    ScrollAssets.Parent = AssetsPage
    local AssetListLayout = Instance.new("UIListLayout")
    AssetListLayout.Padding = UDim.new(0, 8)
    AssetListLayout.Parent = ScrollAssets

    local function addAssetItem(fileName, filePath)
        local item = createRoundedFrame(ScrollAssets, UDim2.new(1, -8, 0, 50), UDim2.new(0, 0, 0, 0), Color3.fromRGB(15, 12, 22), 8)
        createLabel(item, fileName, UDim2.new(0.65, 0, 0, 18), UDim2.new(0, 12, 0, 8), Color3.fromRGB(255, 255, 255), 12, Enum.Font.GothamBold)
        createLabel(item, filePath, UDim2.new(0.65, 0, 0, 14), UDim2.new(0, 12, 0, 26), Color3.fromRGB(140, 140, 160), 10, Enum.Font.GothamMedium)

        local ImportBtn = Instance.new("TextButton")
        ImportBtn.Size = UDim2.new(0, 75, 0, 26)
        ImportBtn.Position = UDim2.new(1, -85, 0.5, -13)
        ImportBtn.BackgroundColor3 = Color3.fromRGB(140, 60, 220)
        ImportBtn.Text = "IMPORT"
        ImportBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        ImportBtn.TextSize = 10
        ImportBtn.Font = Enum.Font.GothamBold
        ImportBtn.Parent = item
        Instance.new("UICorner", ImportBtn).CornerRadius = UDim.new(0, 6)

        ImportBtn.MouseButton1Click:Connect(function()
            if fileName == "Belum ada file .rbxm" or fileName == "Gagal Membaca Folder" then return end
            
            ImportBtn.Text = "LOADING..."
            task.wait(0.2)
            
            local success, err = pcall(function()
                local importLogic = loadstring(game:HttpGet('https://raw.githubusercontent.com/HamZyy4/Studio-Roblox/refs/heads/main/data/ImportRbxm.lua'))
                if importLogic then 
                    importLogic() 
                end
                
                task.wait(1) 
                for _, child in ipairs(workspace:GetChildren()) do
                    if child.Name == fileName:gsub("%.rbxm", "") or child:IsA("Model") then
                        executeScriptsInModel(child)
                    end
                end
            end)

            if success then
                ImportBtn.Text = "DONE!"
                ImportBtn.BackgroundColor3 = Color3.fromRGB(40, 180, 100)
            else
                ImportBtn.Text = "FAILED"
                ImportBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
            end
            task.wait(1.5)
            ImportBtn.Text = "IMPORT"
            ImportBtn.BackgroundColor3 = Color3.fromRGB(140, 60, 220)
        end)
    end

    -- AUTO-SCAN FOLDER WORKSPACE
    local successScan, files = pcall(function()
        return listfiles("") 
    end)

    if successScan and type(files) == "table" then
        local foundRbxm = false
        for _, filePath in ipairs(files) do
            if filePath:match("%.rbxm$") then 
                foundRbxm = true
                local fName = filePath:match("([^/\\]+)$") or filePath
                addAssetItem(fName, fName)
            end
        end
        if not foundRbxm then
            addAssetItem("Belum ada file .rbxm", "Taruh file di Zarchiver > delta > workspace")
        end
    else
        addAssetItem("Gagal Membaca Folder", "Executor tidak support Auto-Scan")
    end

    -- BUY ACCESS
    createLabel(BuyAccessPage, "Unlock Full Potential", UDim2.new(1, 0, 0, 20), UDim2.new(0, 0, 0, 0), Color3.fromRGB(255, 255, 255), 16, Enum.Font.GothamBold)
    local OfferCard = createRoundedFrame(BuyAccessPage, UDim2.new(1, 0, 0, 160), UDim2.new(0, 0, 0, 30), Color3.fromRGB(15, 12, 22), 10)
    createLabel(OfferCard, "LIFETIME LICENSE", UDim2.new(1, -20, 0, 15), UDim2.new(0, 15, 0, 15), Color3.fromRGB(180, 180, 200), 10, Enum.Font.GothamBold)
    createLabel(OfferCard, "Rp 20.000", UDim2.new(1, -20, 0, 25), UDim2.new(0, 15, 0, 32), Color3.fromRGB(255, 255, 255), 20, Enum.Font.GothamBold)
    createLabel(OfferCard, "✓  Unlimited Import & Execution", UDim2.new(1, -20, 0, 15), UDim2.new(0, 15, 0, 68), Color3.fromRGB(160, 160, 180), 11, Enum.Font.GothamMedium)
    createLabel(OfferCard, "✓  Free Lifetime Updates BY ZAA", UDim2.new(1, -20, 0, 15), UDim2.new(0, 15, 0, 88), Color3.fromRGB(160, 160, 180), 11, Enum.Font.GothamMedium)
end)
