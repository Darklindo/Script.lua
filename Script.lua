local Players = game:GetService("Players")
local VirtualUser = game:GetService("VirtualUser")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local allBrainrots = {
    {Name = "Noobini Pizzanini", Rarity = "Common", Price = 25, MPS = 1},
    {Name = "Lirili Larila", Rarity = "Common", Price = 250, MPS = 3},
    {Name = "Tim Cheese", Rarity = "Common", Price = 500, MPS = 5},
    {Name = "FluriFlura", Rarity = "Common", Price = 750, MPS = 7},
    {Name = "Talpa Di Fero", Rarity = "Common", Price = 1000, MPS = 9},
    {Name = "Svinina Bombardino", Rarity = "Common", Price = 1200, MPS = 10},
    {Name = "Pipi Kiwi", Rarity = "Common", Price = 1500, MPS = 13},
    {Name = "Pipi Corni", Rarity = "Common", Price = 1700, MPS = 14},
    {Name = "Trippi Troppi", Rarity = "Rare", Price = 2000, MPS = 15},
    {Name = "Tung Tung Tung Sahur", Rarity = "Rare", Price = 3000, MPS = 25},
    {Name = "Gangster Footera", Rarity = "Rare", Price = 4000, MPS = 30},
    {Name = "Bandito Bobritto", Rarity = "Rare", Price = 4500, MPS = 35},
    {Name = "Boneca Ambalabu", Rarity = "Rare", Price = 5000, MPS = 40},
    {Name = "Cacto Hipopotamo", Rarity = "Rare", Price = 6500, MPS = 50},
    {Name = "Ta Ta Ta Ta Sahur", Rarity = "Rare", Price = 7500, MPS = 55},
    {Name = "Tric Trac Baraboom", Rarity = "Rare", Price = 9000, MPS = 65},
    {Name = "Pipi Avocado", Rarity = "Rare", Price = 9500, MPS = 70},
    {Name = "Cappuccino Assassino", Rarity = "Epic", Price = 10000, MPS = 75},
    {Name = "Brr Brr Patapim", Rarity = "Epic", Price = 15000, MPS = 100},
    {Name = "Trulimero Trulicina", Rarity = "Epic", Price = 20000, MPS = 125},
    {Name = "Bambini Crostini", Rarity = "Epic", Price = 22500, MPS = 130},
    {Name = "Bananita Dolphinita", Rarity = "Epic", Price = 25000, MPS = 150},
    {Name = "Perochello Lemonchello", Rarity = "Epic", Price = 27500, MPS = 160},
    {Name = "Brri Brri Bicus Dicus Bombicus", Rarity = "Epic", Price = 30000, MPS = 175},
    {Name = "Avocadini Guffo", Rarity = "Epic", Price = 35000, MPS = 225},
    {Name = "Salamino Penguino", Rarity = "Epic", Price = 40000, MPS = 250},
    {Name = "Ti Ti Ti Sahur", Rarity = "Epic", Price = 37500, MPS = 225},
    {Name = "Burbaloni Loliloli", Rarity = "Legendary", Price = 35000, MPS = 200},
    {Name = "Chimpazini Bananini", Rarity = "Legendary", Price = 50000, MPS = 300},
    {Name = "Ballerina Cappuccina", Rarity = "Legendary", Price = 100000, MPS = 500},
    {Name = "Chef Crabracadabra", Rarity = "Legendary", Price = 150000, MPS = 600},
    {Name = "Lionel Cactuseli", Rarity = "Legendary", Price = 175000, MPS = 650},
    {Name = "Glorbo Fruttodrillo", Rarity = "Legendary", Price = 200000, MPS = 750},
    {Name = "Blueberrini Octopusini", Rarity = "Legendary", Price = 250000, MPS = 1000},
    {Name = "Strawberelli Flamingelli", Rarity = "Legendary", Price = 275000, MPS = 1100},
    {Name = "Pandaccini Bananini", Rarity = "Legendary", Price = 300000, MPS = 1200},
    {Name = "Cocosini Mama", Rarity = "Legendary", Price = 285000, MPS = 1200},
    {Name = "Sigma Boy", Rarity = "Legendary", Price = 325000, MPS = 1300},
    {Name = "Pi Pi Watermelon", Rarity = "Legendary", Price = 135000, MPS = 1300},
    {Name = "Frigo Camelo", Rarity = "Mythic", Price = 300000, MPS = 1400},
    {Name = "Orangutini Ananassini", Rarity = "Mythic", Price = 400000, MPS = 1700},
    {Name = "Rhino Toasterino", Rarity = "Mythic", Price = 450000, MPS = 2100},
    {Name = "Bombardiro Crocodilo", Rarity = "Mythic", Price = 500000, MPS = 2500},
    {Name = "Bombombini Gusini", Rarity = "Mythic", Price = 1000000, MPS = 5000},
    {Name = "Cavallo Virtuso", Rarity = "Mythic", Price = 2500000, MPS = 7500},
    {Name = "Gorillo Watermelondrillo", Rarity = "Mythic", Price = 3000000, MPS = 8000},
    {Name = "Avocadorilla", Rarity = "Mythic", Price = 2000000, MPS = 7500},
    {Name = "Tob Tobi Tobi", Rarity = "Mythic", Price = 3500000, MPS = 8500},
    {Name = "Ganganzelli Trulala", Rarity = "Mythic", Price = 4000000, MPS = 9000},
    {Name = "Te Te Te Sahur", Rarity = "Mythic", Price = 2500000, MPS = 9500},
    {Name = "Tracoducotulu Delapeladustuz", Rarity = "Mythic", Price = 3000000, MPS = 12000},
    {Name = "Spioniro Golubiro", Rarity = "Mythic Lucky", Price = 750000, MPS = 3500},
    {Name = "Zibra Zubra Zibralini", Rarity = "Mythic Lucky", Price = 1000000, MPS = 6000},
    {Name = "Tigrilini Watermelini", Rarity = "Mythic Lucky", Price = 1000000, MPS = 6500},
    {Name = "Coco Elefanto", Rarity = "Brainrot God", Price = 5000000, MPS = 10000},
    {Name = "Girafa Celestre", Rarity = "Brainrot God", Price = 7500000, MPS = 20000},
    {Name = "Gattatino Nyanino", Rarity = "Brainrot God", Price = 7500000, MPS = 35000},
    {Name = "Matteo", Rarity = "Brainrot God", Price = 10000000, MPS = 50},
    {Name = "Tralalero Tralala", Rarity = "Brainrot God", Price = 10000000, MPS = 50},
    {Name = "Espresso Signora", Rarity = "Brainrot God", Price = 25000000, MPS = 70},
    {Name = "Odin Din Din Dun", Rarity = "Brainrot God", Price = 15000000, MPS = 75},
    {Name = "Statutino Libertino", Rarity = "Brainrot God", Price = 20000000, MPS = 75},
    {Name = "Trenostruzzo Turbo 3000", Rarity = "Brainrot God", Price = 25000000, MPS = 150},
    {Name = "Ballerino Lololo", Rarity = "Brainrot God", Price = 35000000, MPS = 200},
    {Name = "Los Orcalitos", Rarity = "Brainrot God", Price = 45000000, MPS = 235},
    {Name = "Tralalita Tralala", Rarity = "Brainrot God", Price = 20000000, MPS = 100},
    {Name = "Urubini Flamenguini", Rarity = "Brainrot God", Price = 30000000, MPS = 150},
    {Name = "Trigoligre Frutonni", Rarity = "Brainrot God Lucky", Price = 15000000, MPS = 60},
    {Name = "Orcalero Orcala", Rarity = "Brainrot God Lucky", Price = 15000000, MPS = 100},
    {Name = "Bulbito Bandito Traktorito", Rarity = "Brainrot God Lucky", Price = 0, MPS = 0},
    {Name = "Los Crocodillitos", Rarity = "Brainrot God", Price = 12500000, MPS = 55},
    {Name = "Piccione Macchina", Rarity = "Brainrot God", Price = 40000000, MPS = 225},
    {Name = "Trippi Troppi Troppa Trippa", Rarity = "Brainrot God", Price = 30000000, MPS = 175},
    {Name = "Los Tungtungtungcitos", Rarity = "Brainrot God", Price = 37500000, MPS = 210},
    {Name = "Tukanno Bananno", Rarity = "Brainrot God", Price = 22500000, MPS = 100},
    {Name = "La Vacca Staturno Saturnita", Rarity = "Secret", Price = 50000000, MPS = 250},
    {Name = "Chimpanzini Spiderini", Rarity = "Secret", Price = 100000000, MPS = 325},
    {Name = "Los Tralaleritos", Rarity = "Secret", Price = 150000000, MPS = 500},
    {Name = "Las Tralaleritas", Rarity = "Secret", Price = 150000000, MPS = 650},
    {Name = "Graipuss Medussi", Rarity = "Secret", Price = 250000000, MPS = 1000},
    {Name = "La Grande Combinasion", Rarity = "Secret", Price = 1000000000, MPS = 10000},
    {Name = "Nuclearo Dinossauro", Rarity = "Secret", Price = 2500000000, MPS = 15000},
    {Name = "Garama and Madundung", Rarity = "Secret", Price = 10000000000, MPS = 50000},
    {Name = "Tortuginni Dragonfruitini", Rarity = "Secret Lucky", Price = 500000000, MPS = 350},
    {Name = "Pot Hotspot", Rarity = "Secret Lucky", Price = 500000000, MPS = 2500},
    {Name = "Las Vaquitas Saturnitas", Rarity = "Secret", Price = 160000000, MPS = 750},
    {Name = "Chicleteira Bicicleteira", Rarity = "Secret", Price = 750000000, MPS = 3500},
    {Name = "Agarrini la Palini", Rarity = "Secret", Price = 80000000, MPS = 425},
    {Name = "Dragon Cannelloni", Rarity = "Secret", Price = 100000000000, MPS = 100000},
    {Name = "Los Combinasionas", Rarity = "Secret", Price = 2000000000, MPS = 63700},
    {Name = "Karkerkar Kurkur", Rarity = "Secret (admin)", Price = 100000000, MPS = 2400},
    {Name = "Los Hotspotsitos", Rarity = "Secret", Price = 300000000, MPS = 20000},
    {Name = "Esok Sekolah", Rarity = "Secret Lucky", Price = 750000000, MPS = 30000},
    {Name = "Los Matteos", Rarity = "Secret", Price = 100000000, MPS = 300}
}

-- Variáveis globais
local ui = nil
local autoBuyEnabled = false
local toggleButton = nil
local mainFrame = nil
local openCloseButton = nil

-- Função para criar a UI
local function CreateGUI()
    if ui and ui.Parent then
        ui:Destroy()
    end

    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "BrainrotAutoBuyerV3"
    screenGui.Parent = playerGui
    screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

    -- Botão para abrir/fechar a UI
    openCloseButton = Instance.new("TextButton")
    openCloseButton.Size = UDim2.new(0, 50, 0, 30)
    openCloseButton.Position = UDim2.new(0, 10, 0, 10)
    openCloseButton.BackgroundColor3 = Color3.fromRGB(60, 140, 60)
    openCloseButton.Text = "Abrir"
    openCloseButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    openCloseButton.Font = Enum.Font.GothamBold
    openCloseButton.TextSize = 14
    openCloseButton.Parent = screenGui

    -- Frame principal (inicialmente invisível)
    mainFrame = Instance.new("Frame")
    mainFrame.Size = UDim2.new(0, 350, 0, 400)
    mainFrame.Position = UDim2.new(0.5, -175, 0.5, -200)
    mainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
    mainFrame.BorderSizePixel = 0
    mainFrame.Active = true
    mainFrame.Draggable = true
    mainFrame.Visible = false
    mainFrame.Parent = screenGui

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, 0, 0, 30)
    title.Position = UDim2.new(0, 0, 0, 0)
    title.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
    title.Text = "Steal a Brainrot - Auto Buyer"
    title.TextColor3 = Color3.fromRGB(255, 255, 255)
    title.Font = Enum.Font.GothamBold
    title.TextSize = 16
    title.Parent = mainFrame

    local closeButton = Instance.new("TextButton")
    closeButton.Size = UDim2.new(0, 25, 0, 25)
    closeButton.Position = UDim2.new(1, -25, 0, 2)
    closeButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
    closeButton.Text = "X"
    closeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    closeButton.Font = Enum.Font.GothamBold
    closeButton.TextSize = 14
    closeButton.Parent = mainFrame

    closeButton.MouseButton1Click:Connect(function()
        mainFrame.Visible = false
        openCloseButton.Text = "Abrir"
    end)

    openCloseButton.MouseButton1Click:Connect(function()
        mainFrame.Visible = not mainFrame.Visible
        openCloseButton.Text = mainFrame.Visible and "Fechar" or "Abrir"
    end)

    local scrollFrame = Instance.new("ScrollingFrame")
    scrollFrame.Size = UDim2.new(1, -10, 1, -90)
    scrollFrame.Position = UDim2.new(0, 5, 0, 35)
    scrollFrame.BackgroundTransparency = 1
    scrollFrame.ScrollBarThickness = 6
    scrollFrame.CanvasSize = UDim2.new(0, 0, 0, (#allBrainrots * 28) + 50)
    scrollFrame.Parent = mainFrame

    local searchBox = Instance.new("TextBox")
    searchBox.Size = UDim2.new(1, -10, 0, 25)
    searchBox.Position = UDim2.new(0, 5, 0, 5)
    searchBox.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
    searchBox.TextColor3 = Color3.fromRGB(255, 255, 255)
    searchBox.PlaceholderText = "Pesquisar brainrot..."
    searchBox.Font = Enum.Font.Gotham
    searchBox.TextSize = 12
    searchBox.Parent = scrollFrame

    local selectAll = Instance.new("TextButton")
    selectAll.Size = UDim2.new(0.48, 0, 0, 25)
    selectAll.Position = UDim2.new(0, 5, 0, 35)
    selectAll.BackgroundColor3 = Color3.fromRGB(60, 140, 60)
    selectAll.Text = "Selecionar Todos"
    selectAll.TextColor3 = Color3.fromRGB(255, 255, 255)
    selectAll.Font = Enum.Font.Gotham
    selectAll.TextSize = 12
    selectAll.Parent = scrollFrame

    local deselectAll = Instance.new("TextButton")
    deselectAll.Size = UDim2.new(0.48, 0, 0, 25)
    deselectAll.Position = UDim2.new(0.52, 0, 0, 35)
    deselectAll.BackgroundColor3 = Color3.fromRGB(180, 60, 60)
    deselectAll.Text = "Deselecionar Todos"
    deselectAll.TextColor3 = Color3.fromRGB(255, 255, 255)
    deselectAll.Font = Enum.Font.Gotham
    deselectAll.TextSize = 12
    deselectAll.Parent = scrollFrame

    local selectedBrainrots = {}
    local checkboxes = {}

    local function createBrainrotCheckbox(brainrot, index)
        local yPosition = 65 + ((index - 1) * 28)
        
        local frame = Instance.new("Frame")
        frame.Size = UDim2.new(1, -10, 0, 25)
        frame.Position = UDim2.new(0, 5, 0, yPosition)
        frame.BackgroundTransparency = 1
        frame.Parent = scrollFrame
        frame.Name = brainrot.Name
        
        local checkbox = Instance.new("TextButton")
        checkbox.Size = UDim2.new(0, 20, 0, 20)
        checkbox.Position = UDim2.new(0, 0, 0, 0)
        checkbox.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
        checkbox.BorderSizePixel = 1
        checkbox.BorderColor3 = Color3.fromRGB(100, 100, 100)
        checkbox.Text = ""
        checkbox.Parent = frame
        
        local checked = Instance.new("TextLabel")
        checked.Size = UDim2.new(1, 0, 1, 0)
        checked.Position = UDim2.new(0, 0, 0, 0)
        checked.BackgroundTransparency = 1
        checked.Text = "✓"
        checked.TextColor3 = Color3.fromRGB(0, 255, 0)
        checked.TextSize = 14
        checked.Visible = false
        checked.Parent = checkbox
        
        local rarityColor
        if brainrot.Rarity == "Common" then
            rarityColor = Color3.fromRGB(200, 200, 200)
        elseif brainrot.Rarity == "Rare" then
            rarityColor = Color3.fromRGB(0, 100, 255)
        elseif brainrot.Rarity == "Epic" then
            rarityColor = Color3.fromRGB(160, 0, 255)
        elseif brainrot.Rarity == "Legendary" then
            rarityColor = Color3.fromRGB(255, 165, 0)
        elseif brainrot.Rarity == "Mythic" then
            rarityColor = Color3.fromRGB(255, 0, 255)
        elseif brainrot.Rarity == "Brainrot God" then
            rarityColor = Color3.fromRGB(255, 215, 0)
        else
            rarityColor = Color3.fromRGB(255, 50, 50)
        end
        
        local label = Instance.new("TextLabel")
        label.Size = UDim2.new(1, -25, 1, 0)
        label.Position = UDim2.new(0, 25, 0, 0)
        label.BackgroundTransparency = 1
        label.Text = brainrot.Name .. " - $" .. brainrot.Price
        label.TextColor3 = rarityColor
        label.Font = Enum.Font.Gotham
        label.TextSize = 11
        label.TextXAlignment = Enum.TextXAlignment.Left
        label.TextTruncate = Enum.TextTruncate.AtEnd
        label.Parent = frame
        
        checkbox.MouseButton1Click:Connect(function()
            selectedBrainrots[brainrot.Name] = not selectedBrainrots[brainrot.Name]
            checked.Visible = selectedBrainrots[brainrot.Name]
            
            if selectedBrainrots[brainrot.Name] then
                checkbox.BorderColor3 = Color3.fromRGB(0, 255, 0)
            else
                checkbox.BorderColor3 = Color3.fromRGB(100, 100, 100)
            end
        end)
        
        checkboxes[brainrot.Name] = {box = checkbox, check = checked, frame = frame}
        selectedBrainrots[brainrot.Name] = false
        
        return frame
    end

    local brainrotFrames = {}
    for i, brainrot in ipairs(allBrainrots) do
        brainrotFrames[i] = createBrainrotCheckbox(brainrot, i)
    end

    searchBox:GetPropertyChangedSignal("Text"):Connect(function()
        local searchText = string.lower(searchBox.Text)
        
        for i, brainrot in ipairs(allBrainrots) do
            if brainrotFrames[i] then
                if searchText == "" or string.find(string.lower(brainrot.Name), searchText) then
                    brainrotFrames[i].Visible = true
                else
                    brainrotFrames[i].Visible = false
                end
            end
        end
    end)

    selectAll.MouseButton1Click:Connect(function()
        for _, brainrot in ipairs(allBrainrots) do
            if checkboxes[brainrot.Name] and checkboxes[brainrot.Name].frame.Visible then
                selectedBrainrots[brainrot.Name] = true
                checkboxes[brainrot.Name].check.Visible = true
                checkboxes[brainrot.Name].box.BorderColor3 = Color3.fromRGB(0, 255, 0)
            end
        end
    end)

    deselectAll.MouseButton1Click:Connect(function()
        for _, brainrot in ipairs(allBrainrots) do
            if checkboxes[brainrot.Name] then
                selectedBrainrots[brainrot.Name] = false
                checkboxes[brainrot.Name].check.Visible = false
                checkboxes[brainrot.Name].box.BorderColor3 = Color3.fromRGB(100, 100, 100)
            end
        end
    end)

    toggleButton = Instance.new("TextButton")
    toggleButton.Size = UDim2.new(0, 150, 0, 30)
    toggleButton.Position = UDim2.new(0.5, -75, 1, -40)
    toggleButton.BackgroundColor3 = Color3.fromRGB(60, 140, 60)
    toggleButton.Text = "Iniciar Auto Compra"
    toggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    toggleButton.Font = Enum.Font.GothamBold
    toggleButton.TextSize = 14
    toggleButton.Parent = mainFrame

    local statusLabel = Instance.new("TextLabel")
    statusLabel.Size = UDim2.new(1, -10, 0, 20)
    statusLabel.Position = UDim2.new(0, 5, 1, -65)
    statusLabel.BackgroundTransparency = 1
    statusLabel.Text = "Status: Parado | $0"
    statusLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    statusLabel.Font = Enum.Font.Gotham
    statusLabel.TextSize = 12
    statusLabel.TextXAlignment = Enum.TextXAlignment.Left
    statusLabel.Parent = mainFrame

    toggleButton.MouseButton1Click:Connect(function()
        autoBuyEnabled = not autoBuyEnabled
        
        if autoBuyEnabled then
            toggleButton.BackgroundColor3 = Color3.fromRGB(180, 60, 60)
            toggleButton.Text = "Parar Auto Compra"
            statusLabel.Text = "Status: Comprando..."
        else
            toggleButton.BackgroundColor3 = Color3.fromRGB(60, 140, 60)
            toggleButton.Text = "Iniciar Auto Compra"
            statusLabel.Text = "Status: Parado"
        end
    end)

    return {
        GUI = screenGui,
        SelectedBrainrots = selectedBrainrots,
        AutoBuyEnabled = function() return autoBuyEnabled end,
        UpdateStatus = function(text) 
            statusLabel.Text = text 
        end,
        GetStatusLabel = function() return statusLabel end
    }
end

-- Função para obter o dinheiro do jogador
local function GetPlayerMoney()
    local money = 0
    
    local success, result = pcall(function()
        local leaderstats = player:FindFirstChild("leaderstats")
        if leaderstats then
            local cash = leaderstats:FindFirstChild("Cash") or leaderstats:FindFirstChild("Money") or leaderstats:FindFirstChild("Coins")
            if cash then
                money = tonumber(cash.Value) or 0
            end
        end
        
        local playerData = player:FindFirstChild("Data")
        if playerData then
            local currency = playerData:FindFirstChild("Currency") or playerData:FindFirstChild("Coins") or playerData:FindFirstChild("Money")
            if currency then
                money = tonumber(currency.Value) or money
            end
        end
    end)
    
    return money
end

-- Função para comprar um brainrot
local function BuyBrainrot(brainrotName)
    local brainrotData
    for _, brainrot in ipairs(allBrainrots) do
        if brainrot.Name == brainrotName then
            brainrotData = brainrot
            break
        end
    end
    
    if not brainrotData then return false end
    
    local money = GetPlayerMoney()
    if money < brainrotData.Price then return false end
    
    local success, result = pcall(function()
        local replicatedStorage = game:GetService("ReplicatedStorage")
        
        -- Tentar encontrar o evento de compra correto
        local buyEvent = replicatedStorage:FindFirstChild("BuyItem") or 
                         replicatedStorage:FindFirstChild("Purchase") or
                         replicatedStorage:FindFirstChild("BuyBrainrot")
        
        if buyEvent and buyEvent:IsA("RemoteEvent") then
            buyEvent:FireServer(brainrotName)
            return true
        end
        
        -- Procurar em pastas comuns
        local eventsFolder = replicatedStorage:FindFirstChild("Events")
        if eventsFolder then
            buyEvent = eventsFolder:FindFirstChild("BuyItem") or 
                       eventsFolder:FindFirstChild("Purchase") or
                       eventsFolder:FindFirstChild("BuyBrainrot")
            
            if buyEvent and buyEvent:IsA("RemoteEvent") then
                buyEvent:FireServer(brainrotName)
                return true
            end
        end
        
        -- Procurar em Remotes
        local remotesFolder = replicatedStorage:FindFirstChild("Remotes")
        if remotesFolder then
            buyEvent = remotesFolder:FindFirstChild("BuyItem") or 
                       remotesFolder:FindFirstChild("Purchase") or
                       remotesFolder:FindFirstChild("BuyBrainrot")
            
            if buyEvent and buyEvent:IsA("RemoteEvent") then
                buyEvent:FireServer(brainrotName)
                return true
            end
        end
        
        return false
    end)
    
    if success then
        return true
    else
        return false
    end
end

-- Função principal de auto-compra
local function AutoBuyBrainrots()
    while true do
        if autoBuyEnabled then
            local money = GetPlayerMoney()
            ui.UpdateStatus("Comprando... | $" .. money)
            
            for brainrotName, selected in pairs(ui.SelectedBrainrots) do
                if selected and autoBuyEnabled then
                    for _, brainrot in ipairs(allBrainrots) do
                        if brainrot.Name == brainrotName and money >= brainrot.Price then
                            if BuyBrainrot(brainrotName) then
                                ui.UpdateStatus("Comprado: " .. brainrotName .. " | $" .. (money - brainrot.Price))
                                wait(1) -- Pequena pausa entre compras
                            else
                                ui.UpdateStatus("Falha: " .. brainrotName .. " | $" .. money)
                            end
                            wait(0.5)
                        end
                    end
                end
            end
        else
            local money = GetPlayerMoney()
            ui.UpdateStatus("Parado | $" .. money)
        end
        wait(1)
    end
end

-- Inicialização
ui = CreateGUI()

-- Iniciar a thread de auto-compra
spawn(AutoBuyBrainrots)

-- Função anti-AFK
local function antiAfk()
    VirtualUser:CaptureController()
    VirtualUser:SetKeyDown("0x20")
    VirtualUser:SetKeyUp("0x20")
end

Players.LocalPlayer.Idled:Connect(antiAfk)

-- Atualizar o dinheiro periodicamente
spawn(function()
    while true do
        if ui and ui.GetStatusLabel and not autoBuyEnabled then
            local money = GetPlayerMoney()
            ui.UpdateStatus("Parado | $" .. money)
        end
        wait(5)
    end
end)

print("Script Steal a Brainrot Auto Buyer V3 carregado com sucesso!")
