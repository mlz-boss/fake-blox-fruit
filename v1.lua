-- BloxFruits_DeltaHub | Jeu : Blox Fruits | Auteur : CreateurRoblox
-- PlaceId de référence : 2753915549 | Généré avec DeltaStudio

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local StarterGui = game:GetService("StarterGui")

local LocalPlayer = Players.LocalPlayer
do
    local tries = 0
    while not LocalPlayer and tries < 50 do
        tries += 1
        task.wait(0.1)
        LocalPlayer = Players.LocalPlayer
    end
end

local ok, err = pcall(function()
    local Etat = {
        AutoWin = false,
        AutoFarm = false,
        AutoQuete = false,
        AutoCollect = false,
        AutoStats = false,
        RadarVisuel = false,
        ZoneSure = false,
        MirageAutoHop = false,
        MirageAutoTp = false,
        MirageAutoGear = false,
        SilentAimPvp = false,
        AntiStun = false,
        GachaLuck = false,
        AutoRollGacha = false,
        InfMoney = false,
        AutoBeliChest = false,
        NoCooldown = false,
        AutoSpamAttaques = false,
        TradeFreeze = false,
        Aimbot = false,
        Triggerbot = false,
        Ragebot = false,
        BallNoclip = false,
        Physique = false,
        SautInfini = false,
        Noclip = false,
        FullBright = false
    }

    local function getHumanoid()
        local char = LocalPlayer.Character
        return char and char:FindFirstChildOfClass("Humanoid")
    end

    local function getRoot()
        local char = LocalPlayer.Character
        return char and char:FindFirstChild("HumanoidRootPart")
    end

    local function deplacerVers(cibleCFrame)
        local root = getRoot()
        if not root then return end
        local distance = (root.Position - cibleCFrame.Position).Magnitude
        local duree = math.clamp(distance / 280, 0.15, 3)
        local tween = TweenService:Create(root, TweenInfo.new(duree), { CFrame = cibleCFrame })
        tween:Play()
    end

    local function rendreDeplacable(objet, poignee)
        objet.Active = true
        local zone = poignee or objet
        zone.Active = true
        local glisser = false
        local aBouge = false
        local debutSouris = nil
        local debutPos = nil

        zone.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                glisser = true
                aBouge = false
                debutSouris = input.Position
                debutPos = objet.Position
            end
        end)

        UserInputService.InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                glisser = false
            end
        end)

        UserInputService.InputChanged:Connect(function(input)
            if glisser and debutSouris and debutPos and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                local delta = input.Position - debutSouris
                if math.abs(delta.X) > 6 or math.abs(delta.Y) > 6 then
                    aBouge = true
                end
                objet.Position = UDim2.new(
                    debutPos.X.Scale,
                    debutPos.X.Offset + delta.X,
                    debutPos.Y.Scale,
                    debutPos.Y.Offset + delta.Y
                )
            end
        end)

        return function()
            return aBouge
        end
    end

    local function creerBoutonToggle(screenGuiParent, cibleInterface)
        local btnToggle = Instance.new("TextButton", screenGuiParent)
        btnToggle.Name = "Toggle"
        btnToggle.Size = UDim2.fromOffset(82, 34)
        btnToggle.Position = UDim2.new(0, 18, 0, 88)
        btnToggle.BackgroundColor3 = Color3.fromRGB(37, 99, 235)
        btnToggle.Text = "Toggle"
        btnToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
        btnToggle.Font = Enum.Font.GothamBold
        btnToggle.TextSize = 13
        btnToggle.ZIndex = 10
        Instance.new("UICorner", btnToggle).CornerRadius = UDim.new(0, 8)
        local toggleStroke = Instance.new("UIStroke", btnToggle)
        toggleStroke.Color = Color3.fromRGB(147, 197, 253)
        toggleStroke.Thickness = 1.2

        local estDeplace = rendreDeplacable(btnToggle)
        btnToggle.MouseButton1Click:Connect(function()
            if estDeplace() then return end
            cibleInterface.Visible = not cibleInterface.Visible
        end)
        return btnToggle
    end

    local parentGui = (pcall(function() return gethui() end) and gethui()) or game:GetService("CoreGui")
    local ancien = parentGui:FindFirstChild("BloxFruits_DeltaHub_GUI")
    if ancien then ancien:Destroy() end

    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "BloxFruits_DeltaHub_GUI"
    screenGui.ResetOnSpawn = false
    screenGui.IgnoreGuiInset = true
    screenGui.Parent = parentGui

    local fenetre = Instance.new("Frame", screenGui)
    fenetre.Name = "FenetrePrincipale"
    fenetre.Size = UDim2.fromOffset(275, 150)
    fenetre.Position = UDim2.new(0, 24, 0.5, -140)
    fenetre.BackgroundColor3 = Color3.fromRGB(15, 23, 42)
    fenetre.Active = true

    local coin = Instance.new("UICorner", fenetre)
    coin.CornerRadius = UDim.new(0, 8)

    local barre = Instance.new("TextLabel", fenetre)
    barre.Name = "BarreTitre"
    barre.Size = UDim2.new(1, 0, 0, 36)
    barre.BackgroundColor3 = Color3.fromRGB(30, 41, 59)
    barre.Text = "  BloxFruits_DeltaHub"
    barre.TextColor3 = Color3.fromRGB(248, 250, 252)
    barre.TextXAlignment = Enum.TextXAlignment.Left
    barre.Font = Enum.Font.GothamBold
    barre.TextSize = 13

    local btnFermer = Instance.new("TextButton", barre)
    btnFermer.Size = UDim2.fromOffset(28, 28)
    btnFermer.Position = UDim2.new(1, -32, 0, 4)
    btnFermer.BackgroundColor3 = Color3.fromRGB(220, 38, 38)
    btnFermer.Text = "X"
    btnFermer.TextColor3 = Color3.fromRGB(255, 255, 255)
    Instance.new("UICorner", btnFermer).CornerRadius = UDim.new(0, 6)
    btnFermer.MouseButton1Click:Connect(function()
        fenetre.Visible = false
    end)

    rendreDeplacable(fenetre, barre)
    local btnToggleHub = creerBoutonToggle(screenGui, fenetre)

    local conteneur = Instance.new("ScrollingFrame", fenetre)
    conteneur.Size = UDim2.new(1, -16, 1, -48)
    conteneur.Position = UDim2.fromOffset(8, 42)
    conteneur.BackgroundTransparency = 1
    conteneur.ScrollBarThickness = 4
    pcall(function() conteneur.CanvasSize = UDim2.new(0, 0, 0, 0); conteneur.AutomaticCanvasSize = Enum.AutomaticSize.Y end)

    local layout = Instance.new("UIListLayout", conteneur)
    layout.Padding = UDim.new(0, 6)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    pcall(function()
        if layout.GetPropertyChangedSignal then
            layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
                conteneur.CanvasSize = UDim2.fromOffset(0, layout.AbsoluteContentSize.Y + 12)
            end)
        end
    end)

    local function creerBouton(libelle, callback)
        local btn = Instance.new("TextButton", conteneur)
        btn.Size = UDim2.new(1, 0, 0, 32)
        btn.BackgroundColor3 = Color3.fromRGB(37, 99, 235)
        btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        btn.Font = Enum.Font.GothamSemibold
        btn.TextSize = 12
        btn.Text = libelle
        local c = Instance.new("UICorner", btn)
        c.CornerRadius = UDim.new(0, 6)
        btn.MouseButton1Click:Connect(function() callback(btn) end)
        return btn
    end

    -- Fake Boutique Robux Blox Fruits (Copie Pixel par Pixel : Fenêtre Shop Blanche, Cubes 3D Fruits, Raretés, Solde R$ Modifiable & Popup Roblox)
    local function creerFakeBoutiqueBloxFruits(conteneurParent)
        local UIS_Shop = game:GetService("UserInputService")
        local Players_Shop = game:GetService("Players")
        local StarterGui_Shop = game:GetService("StarterGui")
        local LocalPlayer_Shop = Players_Shop.LocalPlayer
        do
            local tries = 0
            while not LocalPlayer_Shop and tries < 50 do
                tries += 1
                task.wait(0.1)
                LocalPlayer_Shop = Players_Shop.LocalPlayer
            end
        end
        local estSandboxShop = (identifyexecutor and identifyexecutor() == "DeltaStudio Sandbox")

        local ancienShop = conteneurParent:FindFirstChild("FakeBloxFruitShop")
        if ancienShop then ancienShop:Destroy() end

        local function formaterNombreShop(n)
            local s = tostring(math.max(0, math.floor(tonumber(n) or 0)))
            local res = ""
            local count = 0
            for i = string.len(s), 1, -1 do
                count += 1
                res = string.sub(s, i, i) .. res
                if count % 3 == 0 and i > 1 then
                    res = "," .. res
                end
            end
            return res
        end

        local function extraireNombreRobux(txt)
            local s = tostring(txt or "")
            local digits = ""
            for i = 1, string.len(s) do
                local ch = string.sub(s, i, i)
                if ch >= "0" and ch <= "9" then
                    digits = digits .. ch
                end
            end
            if digits == "" then return nil end
            return math.floor(tonumber(digits) or 0)
        end

        local function lireStatJoueur(nomStat, defaut)
            local data = LocalPlayer_Shop and LocalPlayer_Shop:FindFirstChild("Data")
            local obj = data and data:FindFirstChild(nomStat)
            if obj and tonumber(obj.Value) then
                return math.floor(tonumber(obj.Value))
            end
            return defaut
        end

        local robuxActuel = 100000
        local beliActuel = lireStatJoueur("Beli", 12450000)
        local fragsActuels = lireStatJoueur("Fragments", 25000)
        local fruitEquipeNom = "Buddha"
        local modeGift = false
        local texteRecherche = ""
        local achatEnAttente = nil
        local giftCibleIndex = 2
        local promptEtape = "confirm"

        local function obtenirCiblesGift()
            local liste = {}
            for _, p in ipairs(Players_Shop:GetPlayers()) do
                if p ~= LocalPlayer_Shop then
                    table.insert(liste, p.Name)
                end
            end
            if #liste == 0 then
                table.insert(liste, "Ami_PvP_Pro")
                table.insert(liste, "BountyHunter99")
                table.insert(liste, "Player_Trade01")
            end
            return liste
        end

        local colCommun = Color3.fromRGB(148, 163, 184)
        local colPeuCommun = Color3.fromRGB(59, 130, 246)
        local colRare = Color3.fromRGB(147, 51, 234)
        local colLegendaire = Color3.fromRGB(219, 39, 119)
        local colMythique = Color3.fromRGB(220, 38, 38)
        local colRobuxGold = Color3.fromRGB(251, 191, 36)
        local colGamepass = Color3.fromRGB(217, 119, 6)
        local colPack = Color3.fromRGB(22, 163, 74)
        local colBoost = Color3.fromRGB(14, 165, 233)

        local articlesShop = {
            -- GAMEPASSES
            { id = "gp_2xmastery", cat = "gamepasses", nom = "2x Mastery", badge = "2X", rarete = "Gamepass", prixRobux = 450, possede = false, equipable = false, couleur = colGamepass, accent = Color3.fromRGB(168, 85, 247), moves = "Passif permanent · +100% Mastery XP", desc = "Double la maîtrise gagnée sur tous vos Fruits, Épées, Fusils et Styles de combat." },
            { id = "gp_2xmoney", cat = "gamepasses", nom = "2x Money", badge = "2$", rarete = "Gamepass", prixRobux = 450, possede = false, equipable = false, couleur = Color3.fromRGB(22, 163, 74), accent = Color3.fromRGB(74, 222, 128), moves = "Passif permanent · +100% Beli", desc = "Double tous les Beli obtenus via quêtes, coffres, boss et Sea Beasts." },
            { id = "gp_bossdrops", cat = "gamepasses", nom = "2x Boss Drops", badge = "BD", rarete = "Gamepass", prixRobux = 350, possede = false, equipable = false, couleur = Color3.fromRGB(37, 99, 235), accent = Color3.fromRGB(96, 165, 250), moves = "Passif permanent · Luck Boss x2", desc = "Double la probabilité d'obtenir les accessoires et épées rares des Boss." },
            { id = "gp_fastboats", cat = "gamepasses", nom = "Fast Boats", badge = "FB", rarete = "Gamepass", prixRobux = 350, possede = false, equipable = false, couleur = Color3.fromRGB(2, 132, 199), accent = Color3.fromRGB(56, 189, 248), moves = "Débloque Miracle & The Sentinel", desc = "Permet de faire apparaître les bateaux ultra rapides au Boat Dealer." },
            { id = "gp_darkblade", cat = "gamepasses", nom = "Dark Blade", badge = "DB", rarete = "Mythical Sword", prixRobux = 1200, possede = false, equipable = true, toolNom = "Dark Blade", couleur = Color3.fromRGB(5, 150, 105), accent = Color3.fromRGB(34, 197, 94), moves = "Z: One Thousand Slices · X: Dark Air Slash", desc = "Épée mythique de Mihawk : dégâts massifs, lames vertes et skin V2/V3." },
            { id = "gp_storage", cat = "gamepasses", nom = "+1 Fruit Storage", badge = "+1", rarete = "Gamepass", prixRobux = 400, possede = false, equipable = false, couleur = Color3.fromRGB(219, 39, 119), accent = Color3.fromRGB(244, 114, 182), moves = "Capacité d'inventaire +1 (Cumulable)", desc = "Ajoute +1 emplacement de stockage de Blox Fruits dans votre inventaire." },
            { id = "gp_notifier", cat = "gamepasses", nom = "Fruit Notifier", badge = "FN", rarete = "Gamepass VIP", prixRobux = 2700, possede = false, equipable = false, couleur = Color3.fromRGB(220, 38, 38), accent = Color3.fromRGB(251, 146, 60), moves = "Radar Live · Distance exacte en mètres", desc = "Alerte sonore et distance exacte à chaque apparition d'un Blox Fruit sur le serveur." },

            -- 40 FRUITS PERMANENTS
            { id = "perm_rocket", cat = "fruits", nom = "Rocket", badge = "RO", rarete = "Common · Perm", prixRobux = 50, possede = false, equipable = true, toolNom = "Rocket-Rocket", couleur = colCommun, accent = Color3.fromRGB(203, 213, 225), moves = "Z: Missile Fist · X: Air Strike · C: Crash", desc = "Fruit Permanent équipé à tout moment sans perdre votre fruit actuel." },
            { id = "perm_spin", cat = "fruits", nom = "Spin", badge = "SP", rarete = "Common · Perm", prixRobux = 75, possede = false, equipable = true, toolNom = "Spin-Spin", couleur = colCommun, accent = Color3.fromRGB(203, 213, 225), moves = "Z: Razor Wind · X: Tornado Assault · C: Flight", desc = "Lames rotatives permanentes avec vol stationnaire." },
            { id = "perm_chop", cat = "fruits", nom = "Chop", badge = "CH", rarete = "Common · Perm", prixRobux = 100, possede = false, equipable = true, toolNom = "Chop-Chop", couleur = colCommun, accent = Color3.fromRGB(226, 232, 240), moves = "Z: Tackle · X: Dance · C: Party · F: Helicopter", desc = "Immunité totale permanente aux dégâts d'épées." },
            { id = "perm_spring", cat = "fruits", nom = "Spring", badge = "SG", rarete = "Common · Perm", prixRobux = 180, possede = false, equipable = true, toolNom = "Spring-Spring", couleur = colCommun, accent = Color3.fromRGB(167, 243, 208), moves = "Z: Knock · X: Spring Snipe · C: Cannon", desc = "Rebonds rapides et attaques à ressort." },
            { id = "perm_bomb", cat = "fruits", nom = "Bomb", badge = "BO", rarete = "Common · Perm", prixRobux = 220, possede = false, equipable = true, toolNom = "Bomb-Bomb", couleur = colCommun, accent = Color3.fromRGB(248, 113, 113), moves = "Z: Targeted Bomb · X: Grab · C: Land Mines", desc = "Explosions massives et pièges permanents." },
            { id = "perm_smoke", cat = "fruits", nom = "Smoke", badge = "SM", rarete = "Common · Perm", prixRobux = 250, possede = false, equipable = true, toolNom = "Smoke-Smoke", couleur = colCommun, accent = Color3.fromRGB(148, 163, 184), moves = "Z: Smoke Slam · X: Blast · C: Liberation · F: Bomber", desc = "Logia élémentaire de fumée permanente." },
            { id = "perm_spike", cat = "fruits", nom = "Spike", badge = "SK", rarete = "Common · Perm", prixRobux = 380, possede = false, equipable = true, toolNom = "Spike-Spike", couleur = colCommun, accent = Color3.fromRGB(148, 163, 184), moves = "Z: Summon Spikes · X: Whirlwind · C: Spiky Ball", desc = "Pics tranchants au sol et boule hérissée." },
            { id = "perm_flame", cat = "fruits", nom = "Flame", badge = "FL", rarete = "Uncommon · Perm", prixRobux = 550, possede = false, equipable = true, toolNom = "Flame-Flame", couleur = colPeuCommun, accent = Color3.fromRGB(251, 146, 60), moves = "Z: Fire Bullets · X: Burning Blast · C: Column", desc = "Logia de feu permanent avec boules solaires." },
            { id = "perm_falcon", cat = "fruits", nom = "Falcon", badge = "FA", rarete = "Uncommon · Perm", prixRobux = 650, possede = false, equipable = true, toolNom = "Falcon-Falcon", couleur = colPeuCommun, accent = Color3.fromRGB(125, 211, 252), moves = "Z: Plume Transformation · X: Wind Burst · F: Soar", desc = "Ailes de faucon avec vol rapide." },
            { id = "perm_ice", cat = "fruits", nom = "Ice", badge = "IC", rarete = "Uncommon · Perm", prixRobux = 750, possede = false, equipable = true, toolNom = "Ice-Ice", couleur = colPeuCommun, accent = Color3.fromRGB(103, 232, 249), moves = "Z: Ice Spears · X: Ice Surge · C: Ice Bird · V: Glacial", desc = "Logia de glace permanente avec trident M1 et marche sur l'eau." },
            { id = "perm_sand", cat = "fruits", nom = "Sand", badge = "SA", rarete = "Uncommon · Perm", prixRobux = 850, possede = false, equipable = true, toolNom = "Sand-Sand", couleur = colPeuCommun, accent = Color3.fromRGB(253, 224, 71), moves = "Z: Desert Blade · X: Sand Coffin · V: Sand Tornado", desc = "Logia du désert avec stuns PvP redoutables." },
            { id = "perm_dark", cat = "fruits", nom = "Dark", badge = "DA", rarete = "Uncommon · Perm", prixRobux = 950, possede = false, equipable = true, toolNom = "Dark-Dark", couleur = colPeuCommun, accent = Color3.fromRGB(129, 140, 248), moves = "Z: Dark Rocks · X: Black Spiral · C: Black Hole", desc = "Stuns PvP et trous noirs gravitationnels permanents." },
            { id = "perm_diamond", cat = "fruits", nom = "Diamond", badge = "DI", rarete = "Uncommon · Perm", prixRobux = 1000, possede = false, equipable = true, toolNom = "Diamond-Diamond", couleur = colPeuCommun, accent = Color3.fromRGB(186, 230, 253), moves = "Z: Encrust · X: Diamond Hail · C: Shining", desc = "Armure de cristal offrant une forte réduction de dégâts." },
            { id = "perm_light", cat = "fruits", nom = "Light", badge = "LI", rarete = "Rare · Perm", prixRobux = 1100, possede = false, equipable = true, toolNom = "Light-Light", couleur = colRare, accent = Color3.fromRGB(253, 224, 71), moves = "Z: Light Ray · X: Barrage · C: Reflection · F: Flight", desc = "Logia lumineuse ultra rapide permanente pour farm et vol." },
            { id = "perm_rubber", cat = "fruits", nom = "Rubber", badge = "RB", rarete = "Rare · Perm", prixRobux = 1200, possede = false, equipable = true, toolNom = "Rubber-Rubber", couleur = colRare, accent = Color3.fromRGB(244, 114, 182), moves = "Z: Pistol · X: Smash · C: Rush · V: Transformation", desc = "Immunité contre les attaques électriques et Gear 2." },
            { id = "perm_barrier", cat = "fruits", nom = "Barrier", badge = "BA", rarete = "Rare · Perm", prixRobux = 1250, possede = false, equipable = true, toolNom = "Barrier-Barrier", couleur = colRare, accent = Color3.fromRGB(110, 231, 183), moves = "Z: Wall · X: Surprise Attack · C: Barrier Towers", desc = "Murs et escaliers protecteurs transparents." },
            { id = "perm_ghost", cat = "fruits", nom = "Ghost", badge = "GH", rarete = "Rare · Perm", prixRobux = 1275, possede = false, equipable = true, toolNom = "Ghost-Ghost", couleur = colRare, accent = Color3.fromRGB(196, 181, 253), moves = "Z: Shivering Soul · X: Spectral Slash · V: Ghost Busters", desc = "Seconde vie spectrale et clones fantômes." },
            { id = "perm_magma", cat = "fruits", nom = "Magma", badge = "MA", rarete = "Rare · Perm", prixRobux = 1300, possede = false, equipable = true, toolNom = "Magma-Magma", couleur = colRare, accent = Color3.fromRGB(249, 115, 22), moves = "Z: Magma Clap · X: Eruption · V: Volcanic Storm", desc = "Dégâts bruts permanents les plus élevés contre Sea Beasts." },
            { id = "perm_quake", cat = "fruits", nom = "Quake", badge = "QU", rarete = "Legendary · Perm", prixRobux = 1500, possede = false, equipable = true, toolNom = "Quake-Quake", couleur = colLegendaire, accent = Color3.fromRGB(147, 197, 253), moves = "Z: Quake Punch · X: Crack · C: Crusher · V: Sea Quake", desc = "Tsunamis géants et ondes sismiques permanentes." },
            { id = "perm_buddha", cat = "fruits", nom = "Buddha", badge = "BU", rarete = "Legendary · Perm", prixRobux = 1650, possede = true, equipable = true, toolNom = "Buddha-Buddha", couleur = colLegendaire, accent = Color3.fromRGB(250, 204, 21), moves = "Z: Transform · X: Impact · C: Buddha Leap · V: Twilight", desc = "Transformation colossale dorée permanente imbattable pour le farm et les raids." },
            { id = "perm_love", cat = "fruits", nom = "Love", badge = "LO", rarete = "Legendary · Perm", prixRobux = 1700, possede = false, equipable = true, toolNom = "Love-Love", couleur = colLegendaire, accent = Color3.fromRGB(244, 114, 182), moves = "Z: Heart Shot · X: Cupid's Zone · F: Flamingo Ride", desc = "Réduction des dégâts ennemis et monture flamant rose." },
            { id = "perm_spider", cat = "fruits", nom = "Spider", badge = "SD", rarete = "Legendary · Perm", prixRobux = 1800, possede = false, equipable = true, toolNom = "Spider-Spider", couleur = colLegendaire, accent = Color3.fromRGB(226, 232, 240), moves = "Z: Thermal Laceration · C: Eternal White · F: Spider Highway", desc = "Fils tranchants éveillés et balancement aérien." },
            { id = "perm_sound", cat = "fruits", nom = "Sound", badge = "SO", rarete = "Legendary · Perm", prixRobux = 1900, possede = false, equipable = true, toolNom = "Sound-Sound", couleur = colLegendaire, accent = Color3.fromRGB(251, 191, 36), moves = "Z: Rhapsody Notes · X: Fortissimo · V: Glorious Harmony", desc = "Onde sonore à jauge Tempo buffant vitesse et dégâts." },
            { id = "perm_phoenix", cat = "fruits", nom = "Phoenix", badge = "PX", rarete = "Legendary · Perm", prixRobux = 2000, possede = false, equipable = true, toolNom = "Phoenix-Phoenix", couleur = colLegendaire, accent = Color3.fromRGB(56, 189, 248), moves = "Z: Cannon · X: Regeneration Flames · V: Full Transformation", desc = "Soin infini de flammes bleues et vol immortel." },
            { id = "perm_portal", cat = "fruits", nom = "Portal", badge = "PO", rarete = "Legendary · Perm", prixRobux = 2000, possede = false, equipable = true, toolNom = "Portal-Portal", couleur = colLegendaire, accent = Color3.fromRGB(56, 189, 248), moves = "Z: Portal Dash · X: Parallel · C: World Warp · V: Rift", desc = "Téléportation instantanée permanente vers toutes les îles." },
            { id = "perm_rumble", cat = "fruits", nom = "Rumble", badge = "RU", rarete = "Legendary · Perm", prixRobux = 2100, possede = false, equipable = true, toolNom = "Rumble-Rumble", couleur = colLegendaire, accent = Color3.fromRGB(96, 165, 250), moves = "Z: Lightning Dragon · X: Thunderstorm · C: Judgement", desc = "Éclairs haute vélocité permanents avec 3 dashs électriques." },
            { id = "perm_pain", cat = "fruits", nom = "Pain", badge = "PA", rarete = "Legendary · Perm", prixRobux = 2200, possede = false, equipable = true, toolNom = "Pain-Pain", couleur = colLegendaire, accent = Color3.fromRGB(251, 113, 133), moves = "Z: Heavy Pain · X: Pain Barrage · V: Torture", desc = "Ondes de pression longue portée." },
            { id = "perm_blizzard", cat = "fruits", nom = "Blizzard", badge = "BL", rarete = "Legendary · Perm", prixRobux = 2250, possede = false, equipable = true, toolNom = "Blizzard-Blizzard", couleur = colLegendaire, accent = Color3.fromRGB(186, 230, 253), moves = "Z: Snowflakes · X: White Out · V: Blizzard Domain", desc = "Domaine de tempête givrante permanente." },
            { id = "perm_gravity", cat = "fruits", nom = "Gravity", badge = "GR", rarete = "Mythical · Perm", prixRobux = 2300, possede = false, equipable = true, toolNom = "Gravity-Gravity", couleur = colMythique, accent = Color3.fromRGB(168, 85, 247), moves = "Z: Gravity Push · X: Meteor Rain · V: Meteor Pitch", desc = "Chute de météorites géantes et écrasement gravitationnel." },
            { id = "perm_mammoth", cat = "fruits", nom = "Mammoth", badge = "MM", rarete = "Mythical · Perm", prixRobux = 2350, possede = false, equipable = true, toolNom = "Mammoth-Mammoth", couleur = colMythique, accent = Color3.fromRGB(161, 98, 7), moves = "Z: Ancient Cutter · X: Prehistoric · V: Transform", desc = "Zoan préhistorique permanent avec réduction de dégâts." },
            { id = "perm_trex", cat = "fruits", nom = "T-Rex", badge = "TR", rarete = "Mythical · Perm", prixRobux = 2350, possede = false, equipable = true, toolNom = "T-Rex-T-Rex", couleur = colMythique, accent = Color3.fromRGB(74, 222, 128), moves = "Z: Tail Swipe · X: Predator Screech · V: Transform", desc = "Morsure préhistorique permanente infligeant saignement." },
            { id = "perm_dough", cat = "fruits", nom = "Dough", badge = "DO", rarete = "Mythical · Perm", prixRobux = 2400, possede = false, equipable = true, toolNom = "Dough-Dough", couleur = colMythique, accent = Color3.fromRGB(253, 186, 116), moves = "Z: Missile Jab · X: Pastry River · C: Piercing · V: Fusillade", desc = "Roi permanent des combos PvP éveillés et mobilité." },
            { id = "perm_shadow", cat = "fruits", nom = "Shadow", badge = "SH", rarete = "Mythical · Perm", prixRobux = 2425, possede = false, equipable = true, toolNom = "Shadow-Shadow", couleur = colMythique, accent = Color3.fromRGB(129, 140, 248), moves = "Z: Somber Rebellion · C: Nightmare Leech · V: Corvus Torment", desc = "Nuée de corbeaux d'ombre et vol nocturne." },
            { id = "perm_venom", cat = "fruits", nom = "Venom", badge = "VE", rarete = "Mythical · Perm", prixRobux = 2450, possede = false, equipable = true, toolNom = "Venom-Venom", couleur = colMythique, accent = Color3.fromRGB(192, 132, 252), moves = "Z: Venom Darts · X: Noxious · C: Poison Fog · V: Hydra", desc = "Hydre toxique permanente rongeant les ennemis." },
            { id = "perm_gas", cat = "fruits", nom = "Gas", badge = "GA", rarete = "Mythical · Perm", prixRobux = 2500, possede = false, equipable = true, toolNom = "Gas-Gas", couleur = Color3.fromRGB(79, 70, 229), accent = Color3.fromRGB(96, 165, 250), moves = "Z: Gas Blast · X: Suffocating Fume · V: Noxious Transformation", desc = "Transformation démoniaque bleue permanente avec zone toxique cosmique." },
            { id = "perm_control", cat = "fruits", nom = "Control", badge = "CO", rarete = "Mythical · Perm", prixRobux = 2500, possede = false, equipable = true, toolNom = "Control-Control", couleur = colMythique, accent = Color3.fromRGB(125, 211, 252), moves = "Z: Control Area · X: Levitate · C: Echo Knife · V: Gamma Rush", desc = "Zone télékinétique permanente découpant tout autour." },
            { id = "perm_spirit", cat = "fruits", nom = "Spirit", badge = "SR", rarete = "Mythical · Perm", prixRobux = 2550, possede = false, equipable = true, toolNom = "Spirit-Spirit", couleur = colMythique, accent = Color3.fromRGB(244, 114, 182), moves = "Z: Frostbite · X: Wrath of Ra · C: Endbringer · V: Spirit", desc = "Esprits de feu et de glace permanents invoquant des alliés." },
            { id = "perm_leopard", cat = "fruits", nom = "Leopard", badge = "LE", rarete = "Mythical · Perm", prixRobux = 3000, possede = false, equipable = true, toolNom = "Leopard-Leopard", couleur = colMythique, accent = Color3.fromRGB(251, 191, 36), moves = "Z: Finger Revolver · X: Spiraling Kick · C: Afterimage", desc = "Vitesse féline permanente et combos M1 sans délai." },
            { id = "perm_kitsune", cat = "fruits", nom = "Kitsune", badge = "KI", rarete = "Mythical · Perm", prixRobux = 4000, possede = false, equipable = true, toolNom = "Kitsune-Kitsune", couleur = colMythique, accent = Color3.fromRGB(56, 189, 248), moves = "Z: Accursed Enchantment · X: Wild Assault · V: 9 Tails", desc = "Flamme bleue mythique permanente à 9 queues et course sur l'eau." },
            { id = "perm_dragon", cat = "fruits", nom = "Dragon", badge = "DR", rarete = "Mythical · Perm", prixRobux = 5000, possede = false, equipable = true, toolNom = "Dragon-Dragon", couleur = Color3.fromRGB(217, 119, 6), accent = Color3.fromRGB(250, 204, 21), moves = "Z: Heatwave Beam · X: Draconic Claw · C: Scorching Downfall", desc = "Transformation draconique Est/Ouest permanente avec pluies de feu dorées." },

            -- BELI & FRAGMENTS
            { id = "pack_beli_1", cat = "currency", nom = "15,000 Beli", badge = "$1", rarete = "Pack Beli", prixRobux = 75, possede = false, equipable = false, addBeli = 15000, couleur = colPack, accent = Color3.fromRGB(74, 222, 128), moves = "Crédit immédiat : +$15,000 Beli", desc = "Petit pack de Beli livré instantanément dans votre portefeuille." },
            { id = "pack_beli_2", cat = "currency", nom = "50,000 Beli", badge = "$2", rarete = "Pack Beli", prixRobux = 199, possede = false, equipable = false, addBeli = 50000, couleur = colPack, accent = Color3.fromRGB(74, 222, 128), moves = "Crédit immédiat : +$50,000 Beli", desc = "Pack intermédiaire pour acheter armes et accessoires." },
            { id = "pack_beli_3", cat = "currency", nom = "200,000 Beli", badge = "$3", rarete = "Pack Beli", prixRobux = 699, possede = false, equipable = false, addBeli = 200000, couleur = colPack, accent = Color3.fromRGB(34, 197, 94), moves = "Crédit immédiat : +$200,000 Beli", desc = "Gros sac de Beli pour les enchères et le Blox Fruit Dealer." },
            { id = "pack_beli_4", cat = "currency", nom = "1,000,000 Beli", badge = "$M", rarete = "Mega Pack Beli", prixRobux = 2499, possede = false, equipable = false, addBeli = 1000000, couleur = colPack, accent = Color3.fromRGB(250, 204, 21), moves = "Crédit immédiat : +$1,000,000 Beli", desc = "Coffre d'or de 1 Million de Beli prêt à dépenser." },
            { id = "pack_frag_1", cat = "currency", nom = "1,500 Fragments", badge = "F1", rarete = "Pack Fragments", prixRobux = 100, possede = false, equipable = false, addFrags = 1500, couleur = Color3.fromRGB(147, 51, 234), accent = Color3.fromRGB(192, 132, 252), moves = "Crédit immédiat : +1,500 Fragments", desc = "Fragments violets pour éveils de fruits et achats Sea 2/3." },
            { id = "pack_frag_2", cat = "currency", nom = "5,000 Fragments", badge = "F2", rarete = "Pack Fragments", prixRobux = 299, possede = false, equipable = false, addFrags = 5000, couleur = Color3.fromRGB(147, 51, 234), accent = Color3.fromRGB(216, 180, 254), moves = "Crédit immédiat : +5,000 Fragments", desc = "Idéal pour éveiller un fruit complet ou acheter Race V4." },
            { id = "pack_frag_3", cat = "currency", nom = "15,000 Fragments", badge = "F3", rarete = "Mega Fragments", prixRobux = 799, possede = false, equipable = false, addFrags = 15000, couleur = Color3.fromRGB(126, 34, 206), accent = Color3.fromRGB(233, 213, 255), moves = "Crédit immédiat : +15,000 Fragments", desc = "Méga réserve de Fragments pour éveils et styles de combat V2." },

            -- BOOSTS & REROLLS
            { id = "boost_exp15", cat = "boosts", nom = "2x EXP (15m)", badge = "XP", rarete = "Boost EXP", prixRobux = 25, possede = false, equipable = false, couleur = colBoost, accent = Color3.fromRGB(125, 211, 252), moves = "Durée : 15 minutes · x2 XP", desc = "Double toute l'expérience gagnée sur les quêtes et ennemis pendant 15 min." },
            { id = "boost_exp1h", cat = "boosts", nom = "2x EXP (1h)", badge = "XP", rarete = "Boost EXP", prixRobux = 99, possede = false, equipable = false, couleur = colBoost, accent = Color3.fromRGB(56, 189, 248), moves = "Durée : 1 heure · x2 XP", desc = "Boost d'XP idéal pour monter rapidement de niveau." },
            { id = "boost_exp6h", cat = "boosts", nom = "2x EXP (6h)", badge = "XP", rarete = "Boost EXP", prixRobux = 349, possede = false, equipable = false, couleur = colBoost, accent = Color3.fromRGB(59, 130, 246), moves = "Durée : 6 heures · x2 XP", desc = "Session de farm de 6 h avec XP doublée." },
            { id = "boost_exp12h", cat = "boosts", nom = "2x EXP (12h)", badge = "XP", rarete = "Mega Boost EXP", prixRobux = 499, possede = false, equipable = false, couleur = colBoost, accent = Color3.fromRGB(37, 99, 235), moves = "Durée : 12 heures · x2 XP", desc = "Boost massif de 12 h pour atteindre le niveau max." },
            { id = "boost_refund", cat = "boosts", nom = "Stat Refund", badge = "SR", rarete = "Utilitaire", prixRobux = 75, possede = false, equipable = false, couleur = Color3.fromRGB(234, 88, 12), accent = Color3.fromRGB(253, 186, 116), moves = "Réinitialise tous vos points de Stats", desc = "Rembourse 100% de vos points (Melee, Defense, Sword, Gun, Blox Fruit)." },
            { id = "boost_race", cat = "boosts", nom = "Race Reroll", badge = "RR", rarete = "Utilitaire", prixRobux = 90, possede = false, equipable = false, couleur = Color3.fromRGB(219, 39, 119), accent = Color3.fromRGB(244, 114, 182), moves = "Human · Rabbit · Shark · Angel", desc = "Tire au sort une nouvelle race immédiatement (hors Cyborg/Ghoul)." }
        }

        local function trouverArticle(idVoulu)
            for _, art in ipairs(articlesShop) do
                if art.id == idVoulu then return art end
            end
            return articlesShop[1]
        end

        -- Fenêtre principale identique au Shop officiel Blox Fruits (680 x 470)
        local shopFrame = Instance.new("Frame", conteneurParent)
        shopFrame.Name = "FakeBloxFruitShop"
        shopFrame.Size = UDim2.fromOffset(680, 470)
        shopFrame.Position = UDim2.new(0.5, -340, 0.5, -260)
        shopFrame.BackgroundColor3 = Color3.fromRGB(22, 22, 24)
        shopFrame.BorderSizePixel = 0
        shopFrame.Visible = false
        shopFrame.Active = true

        local shopStroke = Instance.new("UIStroke", shopFrame)
        shopStroke.Color = Color3.fromRGB(0, 0, 0)
        shopStroke.Thickness = 2

        -- Header jaune doré officiel Blox Fruits : UNIQUEMENT "Shop" centré + Gift gris + X rouge à droite
        local topBar = Instance.new("Frame", shopFrame)
        topBar.Size = UDim2.new(1, 0, 0, 48)
        topBar.BackgroundColor3 = Color3.fromRGB(250, 204, 21)
        topBar.BorderSizePixel = 0
        topBar.Active = true

        local topBorder = Instance.new("Frame", topBar)
        topBorder.Size = UDim2.new(1, 0, 0, 2)
        topBorder.Position = UDim2.new(0, 0, 1, -2)
        topBorder.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        topBorder.BorderSizePixel = 0

        do
            local dragShop, shopStartPos, shopStartInput = false, nil, nil
            topBar.InputBegan:Connect(function(inp)
                if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
                    dragShop = true
                    shopStartInput = inp.Position
                    shopStartPos = shopFrame.Position
                end
            end)
            UIS_Shop.InputEnded:Connect(function(inp)
                if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
                    dragShop = false
                end
            end)
            UIS_Shop.InputChanged:Connect(function(inp)
                if dragShop and shopStartInput and shopStartPos and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
                    local d = inp.Position - shopStartInput
                    shopFrame.Position = UDim2.new(shopStartPos.X.Scale, shopStartPos.X.Offset + d.X, shopStartPos.Y.Scale, shopStartPos.Y.Offset + d.Y)
                end
            end)
        end

        local titleLbl = Instance.new("TextLabel", topBar)
        titleLbl.Size = UDim2.new(1, 0, 1, 0)
        titleLbl.BackgroundTransparency = 1
        titleLbl.Text = "Shop"
        titleLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
        titleLbl.Font = Enum.Font.GothamBold
        pcall(function() titleLbl.Font = Enum.Font.GothamBlack end)
        titleLbl.TextSize = 26
        local titleStroke = Instance.new("UIStroke", titleLbl)
        titleStroke.Color = Color3.fromRGB(0, 0, 0)
        titleStroke.Thickness = 2.5

        local topGiftBtn = Instance.new("TextButton", topBar)
        topGiftBtn.Size = UDim2.fromOffset(32, 32)
        topGiftBtn.Position = UDim2.new(1, -78, 0, 8)
        topGiftBtn.BackgroundColor3 = Color3.fromRGB(161, 161, 170)
        topGiftBtn.Text = "🎁"
        topGiftBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        topGiftBtn.Font = Enum.Font.GothamBold
        topGiftBtn.TextSize = 16
        local tgStroke = Instance.new("UIStroke", topGiftBtn)
        tgStroke.Color = Color3.fromRGB(0, 0, 0)
        tgStroke.Thickness = 2

        local closeShop = Instance.new("TextButton", topBar)
        closeShop.Size = UDim2.fromOffset(32, 32)
        closeShop.Position = UDim2.new(1, -40, 0, 8)
        closeShop.BackgroundColor3 = Color3.fromRGB(248, 81, 81)
        closeShop.Text = "X"
        closeShop.TextColor3 = Color3.fromRGB(255, 255, 255)
        closeShop.Font = Enum.Font.GothamBold
        closeShop.TextSize = 17
        local closeStroke = Instance.new("UIStroke", closeShop)
        closeStroke.Color = Color3.fromRGB(0, 0, 0)
        closeStroke.Thickness = 2

        -- Page 1 : Accueil authentique Blox Fruits Shop (scrollable)
        local homeScroll = Instance.new("ScrollingFrame", shopFrame)
        homeScroll.Size = UDim2.new(1, 0, 1, -48)
        homeScroll.Position = UDim2.fromOffset(0, 48)
        homeScroll.BackgroundColor3 = Color3.fromRGB(22, 22, 24)
        homeScroll.BorderSizePixel = 0
        homeScroll.ScrollBarThickness = 6

        local permHeading = Instance.new("TextLabel", homeScroll)
        permHeading.Size = UDim2.new(1, -28, 0, 22)
        permHeading.Position = UDim2.fromOffset(14, 10)
        permHeading.BackgroundTransparency = 1
        permHeading.Text = "✨ PERMANENT FRUITS & SKINS!"
        permHeading.TextColor3 = Color3.fromRGB(245, 197, 66)
        permHeading.TextXAlignment = Enum.TextXAlignment.Left
        permHeading.Font = Enum.Font.GothamBold
        pcall(function() permHeading.Font = Enum.Font.GothamBlack end)
        permHeading.TextSize = 14

        -- Bannière 4 Fruits (Venom | Kitsune | Dragon | Buddha) + bouton vert Open Fruit Shop
        local heroCard = Instance.new("Frame", homeScroll)
        heroCard.Size = UDim2.new(1, -28, 0, 162)
        heroCard.Position = UDim2.fromOffset(14, 36)
        heroCard.BackgroundColor3 = Color3.fromRGB(22, 22, 24)
        heroCard.BorderSizePixel = 0
        local heroStroke = Instance.new("UIStroke", heroCard)
        heroStroke.Color = Color3.fromRGB(255, 255, 255)
        heroStroke.Thickness = 2

        local heroArtFrame = Instance.new("Frame", heroCard)
        heroArtFrame.Size = UDim2.new(1, 0, 0, 126)
        heroArtFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 24)
        heroArtFrame.BorderSizePixel = 0

        local heroSlices = {
            { nom = "VENOM", sub = "Mythical", x = 0, bg = Color3.fromRGB(157, 23, 77), cube = Color3.fromRGB(126, 34, 206) },
            { nom = "KITSUNE", sub = "9 Tails", x = 0.25, bg = Color3.fromRGB(2, 132, 199), cube = Color3.fromRGB(29, 78, 216) },
            { nom = "DRAGON", sub = "East/West", x = 0.5, bg = Color3.fromRGB(22, 101, 52), cube = Color3.fromRGB(16, 185, 129) },
            { nom = "BUDDHA", sub = "Awakened", x = 0.75, bg = Color3.fromRGB(234, 158, 12), cube = Color3.fromRGB(250, 204, 21) }
        }
        for _, sl in ipairs(heroSlices) do
            local panel = Instance.new("Frame", heroArtFrame)
            panel.Size = UDim2.new(0.25, 0, 1, 0)
            panel.Position = UDim2.new(sl.x, 0, 0, 0)
            panel.BackgroundColor3 = sl.bg
            panel.BorderSizePixel = 0

            local miniCube = Instance.new("TextLabel", panel)
            miniCube.Size = UDim2.fromOffset(48, 44)
            miniCube.Position = UDim2.new(0.5, -24, 0, 22)
            miniCube.BackgroundColor3 = sl.cube
            miniCube.Text = sl.nom
            miniCube.TextColor3 = Color3.fromRGB(255, 255, 255)
            miniCube.Font = Enum.Font.GothamBold
            miniCube.TextSize = 9
            Instance.new("UICorner", miniCube).CornerRadius = UDim.new(0, 8)
            local mcStroke = Instance.new("UIStroke", miniCube)
            mcStroke.Color = Color3.fromRGB(255, 255, 255)
            mcStroke.Thickness = 1.5

            local slSub = Instance.new("TextLabel", panel)
            slSub.Size = UDim2.new(1, 0, 0, 18)
            slSub.Position = UDim2.new(0, 0, 1, -24)
            slSub.BackgroundTransparency = 1
            slSub.Text = sl.sub
            slSub.TextColor3 = Color3.fromRGB(255, 255, 255)
            slSub.Font = Enum.Font.GothamBold
            slSub.TextSize = 10
        end

        local btnOpenFruitShop = Instance.new("TextButton", heroCard)
        btnOpenFruitShop.Size = UDim2.new(1, 0, 0, 36)
        btnOpenFruitShop.Position = UDim2.new(0, 0, 1, -36)
        btnOpenFruitShop.BackgroundColor3 = Color3.fromRGB(39, 212, 71)
        btnOpenFruitShop.BorderSizePixel = 0
        btnOpenFruitShop.Text = "Open Fruit Shop"
        btnOpenFruitShop.TextColor3 = Color3.fromRGB(255, 255, 255)
        btnOpenFruitShop.Font = Enum.Font.GothamBold
        pcall(function() btnOpenFruitShop.Font = Enum.Font.GothamBlack end)
        btnOpenFruitShop.TextSize = 16
        local ofsStroke = Instance.new("UIStroke", btnOpenFruitShop)
        ofsStroke.Color = Color3.fromRGB(0, 0, 0)
        ofsStroke.Thickness = 1.5

        local ofsTopLine = Instance.new("Frame", btnOpenFruitShop)
        ofsTopLine.Size = UDim2.new(1, 0, 0, 2)
        ofsTopLine.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        ofsTopLine.BorderSizePixel = 0

        -- Cartes vedettes : Gas (gauche) & Dragon (droite) sans étiquettes prix par-dessus l'art
        local featGasBtn = Instance.new("TextButton", homeScroll)
        featGasBtn.Size = UDim2.new(0.5, -20, 0, 146)
        featGasBtn.Position = UDim2.fromOffset(14, 210)
        featGasBtn.BackgroundColor3 = Color3.fromRGB(16, 14, 48)
        featGasBtn.BorderSizePixel = 0
        featGasBtn.Text = ""
        local fgStroke = Instance.new("UIStroke", featGasBtn)
        fgStroke.Color = Color3.fromRGB(255, 255, 255)
        fgStroke.Thickness = 2

        local featGasBar = Instance.new("TextLabel", featGasBtn)
        featGasBar.Size = UDim2.new(1, 0, 0, 28)
        featGasBar.BackgroundColor3 = Color3.fromRGB(109, 94, 246)
        featGasBar.BorderSizePixel = 0
        featGasBar.Text = "Gas"
        featGasBar.TextColor3 = Color3.fromRGB(255, 255, 255)
        featGasBar.Font = Enum.Font.GothamBold
        featGasBar.TextSize = 15
        local fgTxtStroke = Instance.new("UIStroke", featGasBar)
        fgTxtStroke.Color = Color3.fromRGB(0, 0, 0)
        fgTxtStroke.Thickness = 1.5

        local featGasEmblem = Instance.new("TextLabel", featGasBtn)
        featGasEmblem.Size = UDim2.fromOffset(72, 72)
        featGasEmblem.Position = UDim2.new(0.5, -36, 0, 48)
        featGasEmblem.BackgroundColor3 = Color3.fromRGB(37, 99, 235)
        featGasEmblem.Text = "GAS"
        featGasEmblem.TextColor3 = Color3.fromRGB(224, 242, 254)
        featGasEmblem.Font = Enum.Font.GothamBold
        featGasEmblem.TextSize = 16
        Instance.new("UICorner", featGasEmblem).CornerRadius = UDim.new(0, 14)
        local fgeStroke = Instance.new("UIStroke", featGasEmblem)
        fgeStroke.Color = Color3.fromRGB(147, 197, 253)
        fgeStroke.Thickness = 2

        local featDragonBtn = Instance.new("TextButton", homeScroll)
        featDragonBtn.Size = UDim2.new(0.5, -20, 0, 146)
        featDragonBtn.Position = UDim2.new(0.5, 6, 0, 210)
        featDragonBtn.BackgroundColor3 = Color3.fromRGB(68, 44, 10)
        featDragonBtn.BorderSizePixel = 0
        featDragonBtn.Text = ""
        local fdStroke = Instance.new("UIStroke", featDragonBtn)
        fdStroke.Color = Color3.fromRGB(255, 255, 255)
        fdStroke.Thickness = 2

        local featDragonBar = Instance.new("TextLabel", featDragonBtn)
        featDragonBar.Size = UDim2.new(1, 0, 0, 28)
        featDragonBar.BackgroundColor3 = Color3.fromRGB(234, 179, 8)
        featDragonBar.BorderSizePixel = 0
        featDragonBar.Text = "Dragon"
        featDragonBar.TextColor3 = Color3.fromRGB(255, 255, 255)
        featDragonBar.Font = Enum.Font.GothamBold
        featDragonBar.TextSize = 15
        local fdTxtStroke = Instance.new("UIStroke", featDragonBar)
        fdTxtStroke.Color = Color3.fromRGB(0, 0, 0)
        fdTxtStroke.Thickness = 1.5

        local featDragonEmblem = Instance.new("TextLabel", featDragonBtn)
        featDragonEmblem.Size = UDim2.fromOffset(72, 72)
        featDragonEmblem.Position = UDim2.new(0.5, -36, 0, 48)
        featDragonEmblem.BackgroundColor3 = Color3.fromRGB(16, 185, 129)
        featDragonEmblem.Text = "DRG"
        featDragonEmblem.TextColor3 = Color3.fromRGB(254, 240, 138)
        featDragonEmblem.Font = Enum.Font.GothamBold
        featDragonEmblem.TextSize = 16
        Instance.new("UICorner", featDragonEmblem).CornerRadius = UDim.new(0, 14)
        local fdeStroke = Instance.new("UIStroke", featDragonEmblem)
        fdeStroke.Color = Color3.fromRGB(250, 204, 21)
        fdeStroke.Thickness = 2

        -- Page 2 : Sous-page "Open Fruit Shop" -> 40 Fruits Permanents
        local fruitsPage = Instance.new("Frame", shopFrame)
        fruitsPage.Size = UDim2.new(1, 0, 1, -48)
        fruitsPage.Position = UDim2.fromOffset(0, 48)
        fruitsPage.BackgroundColor3 = Color3.fromRGB(22, 22, 24)
        fruitsPage.BorderSizePixel = 0
        fruitsPage.Visible = false

        local fruitsSubHeader = Instance.new("Frame", fruitsPage)
        fruitsSubHeader.Size = UDim2.new(1, -28, 0, 38)
        fruitsSubHeader.Position = UDim2.fromOffset(14, 8)
        fruitsSubHeader.BackgroundTransparency = 1

        local btnBackHome = Instance.new("TextButton", fruitsSubHeader)
        btnBackHome.Size = UDim2.fromOffset(82, 28)
        btnBackHome.Position = UDim2.fromOffset(0, 5)
        btnBackHome.BackgroundColor3 = Color3.fromRGB(161, 161, 170)
        btnBackHome.Text = "← Back"
        btnBackHome.TextColor3 = Color3.fromRGB(255, 255, 255)
        btnBackHome.Font = Enum.Font.GothamBold
        btnBackHome.TextSize = 12
        local bhStroke = Instance.new("UIStroke", btnBackHome)
        bhStroke.Color = Color3.fromRGB(0, 0, 0)
        bhStroke.Thickness = 1.5

        local fruitsTitleLbl = Instance.new("TextLabel", fruitsSubHeader)
        fruitsTitleLbl.Size = UDim2.fromOffset(230, 28)
        fruitsTitleLbl.Position = UDim2.fromOffset(92, 5)
        fruitsTitleLbl.BackgroundTransparency = 1
        fruitsTitleLbl.TextXAlignment = Enum.TextXAlignment.Left
        fruitsTitleLbl.Text = "PERMANENT FRUITS (40)"
        fruitsTitleLbl.TextColor3 = Color3.fromRGB(245, 197, 66)
        fruitsTitleLbl.Font = Enum.Font.GothamBold
        fruitsTitleLbl.TextSize = 13

        local searchBox = Instance.new("TextBox", fruitsSubHeader)
        searchBox.Size = UDim2.fromOffset(220, 28)
        searchBox.Position = UDim2.new(1, -220, 0, 5)
        searchBox.BackgroundColor3 = Color3.fromRGB(12, 12, 14)
        searchBox.PlaceholderText = "Rechercher un fruit..."
        searchBox.Text = ""
        searchBox.TextColor3 = Color3.fromRGB(248, 250, 252)
        searchBox.PlaceholderColor3 = Color3.fromRGB(113, 113, 122)
        searchBox.Font = Enum.Font.Gotham
        searchBox.TextSize = 11
        searchBox.ClearTextOnFocus = false
        local sbStroke = Instance.new("UIStroke", searchBox)
        sbStroke.Color = Color3.fromRGB(82, 82, 91)
        sbStroke.Thickness = 1

        local fruitsScroll = Instance.new("ScrollingFrame", fruitsPage)
        fruitsScroll.Size = UDim2.new(1, -28, 1, -56)
        fruitsScroll.Position = UDim2.fromOffset(14, 50)
        fruitsScroll.BackgroundColor3 = Color3.fromRGB(22, 22, 24)
        fruitsScroll.BorderSizePixel = 0
        fruitsScroll.ScrollBarThickness = 6

        -- Barre externe discrète SOUS la boutique (Solde R$ libre & Cible Gift sans polluer le Shop)
        local robuxBar = Instance.new("Frame", shopFrame)
        robuxBar.Name = "RobuxBalanceControlStrip"
        robuxBar.Size = UDim2.new(1, 0, 0, 58)
        robuxBar.Position = UDim2.new(0, 0, 1, 8)
        robuxBar.BackgroundColor3 = Color3.fromRGB(13, 19, 31)
        Instance.new("UICorner", robuxBar).CornerRadius = UDim.new(0, 8)
        local rbStroke = Instance.new("UIStroke", robuxBar)
        rbStroke.Color = Color3.fromRGB(51, 65, 85)
        rbStroke.Thickness = 1.5

        local robuxBalBtn = Instance.new("TextLabel", robuxBar)
        robuxBalBtn.Size = UDim2.fromOffset(124, 20)
        robuxBalBtn.Position = UDim2.fromOffset(8, 5)
        robuxBalBtn.BackgroundColor3 = Color3.fromRGB(24, 24, 28)
        robuxBalBtn.Text = "⏣ " .. formaterNombreShop(robuxActuel) .. " R$"
        robuxBalBtn.TextColor3 = colRobuxGold
        robuxBalBtn.Font = Enum.Font.GothamBold
        robuxBalBtn.TextSize = 10
        Instance.new("UICorner", robuxBalBtn).CornerRadius = UDim.new(0, 4)

        local beliLblTop = Instance.new("TextLabel", robuxBar)
        beliLblTop.Size = UDim2.fromOffset(114, 20)
        beliLblTop.Position = UDim2.fromOffset(138, 5)
        beliLblTop.BackgroundColor3 = Color3.fromRGB(12, 42, 28)
        beliLblTop.Text = "$ " .. formaterNombreShop(beliActuel)
        beliLblTop.TextColor3 = Color3.fromRGB(74, 222, 128)
        beliLblTop.Font = Enum.Font.GothamBold
        beliLblTop.TextSize = 10
        Instance.new("UICorner", beliLblTop).CornerRadius = UDim.new(0, 4)

        local fragsLblTop = Instance.new("TextLabel", robuxBar)
        fragsLblTop.Size = UDim2.fromOffset(88, 20)
        fragsLblTop.Position = UDim2.fromOffset(258, 5)
        fragsLblTop.BackgroundColor3 = Color3.fromRGB(36, 20, 60)
        fragsLblTop.Text = "ƒ " .. formaterNombreShop(fragsActuels)
        fragsLblTop.TextColor3 = Color3.fromRGB(192, 132, 252)
        fragsLblTop.Font = Enum.Font.GothamBold
        fragsLblTop.TextSize = 10
        Instance.new("UICorner", fragsLblTop).CornerRadius = UDim.new(0, 4)

        local btnGiftTarget = Instance.new("TextButton", robuxBar)
        btnGiftTarget.Size = UDim2.fromOffset(150, 20)
        btnGiftTarget.Position = UDim2.fromOffset(352, 5)
        btnGiftTarget.BackgroundColor3 = Color3.fromRGB(42, 21, 36)
        btnGiftTarget.Text = "Cible Gift : Ami_PvP_Pro"
        btnGiftTarget.TextColor3 = Color3.fromRGB(244, 114, 182)
        btnGiftTarget.Font = Enum.Font.GothamBold
        btnGiftTarget.TextSize = 10
        Instance.new("UICorner", btnGiftTarget).CornerRadius = UDim.new(0, 4)

        local detailFeedback = Instance.new("TextLabel", robuxBar)
        detailFeedback.Size = UDim2.fromOffset(164, 20)
        detailFeedback.Position = UDim2.fromOffset(508, 5)
        detailFeedback.BackgroundTransparency = 1
        detailFeedback.TextXAlignment = Enum.TextXAlignment.Right
        detailFeedback.Text = "Solde R$ personnalisable"
        detailFeedback.TextColor3 = Color3.fromRGB(96, 165, 250)
        detailFeedback.Font = Enum.Font.GothamSemibold
        detailFeedback.TextSize = 9

        local rbLabel = Instance.new("TextLabel", robuxBar)
        rbLabel.Size = UDim2.fromOffset(122, 24)
        rbLabel.Position = UDim2.fromOffset(8, 30)
        rbLabel.BackgroundTransparency = 1
        rbLabel.Text = "Changer solde ⏣ R$ :"
        rbLabel.TextColor3 = colRobuxGold
        rbLabel.TextXAlignment = Enum.TextXAlignment.Left
        rbLabel.Font = Enum.Font.GothamBold
        rbLabel.TextSize = 10

        local robuxInput = Instance.new("TextBox", robuxBar)
        robuxInput.Size = UDim2.fromOffset(132, 22)
        robuxInput.Position = UDim2.fromOffset(130, 30)
        robuxInput.BackgroundColor3 = Color3.fromRGB(9, 13, 22)
        robuxInput.PlaceholderText = "Ex: 500000"
        robuxInput.Text = tostring(robuxActuel)
        robuxInput.TextColor3 = Color3.fromRGB(255, 255, 255)
        robuxInput.PlaceholderColor3 = Color3.fromRGB(100, 116, 139)
        robuxInput.Font = Enum.Font.Code
        robuxInput.TextSize = 11
        robuxInput.ClearTextOnFocus = false
        Instance.new("UICorner", robuxInput).CornerRadius = UDim.new(0, 4)

        local btnSetRobux = Instance.new("TextButton", robuxBar)
        btnSetRobux.Size = UDim2.fromOffset(66, 22)
        btnSetRobux.Position = UDim2.fromOffset(268, 30)
        btnSetRobux.BackgroundColor3 = Color3.fromRGB(37, 99, 235)
        btnSetRobux.Text = "Définir"
        btnSetRobux.TextColor3 = Color3.fromRGB(255, 255, 255)
        btnSetRobux.Font = Enum.Font.GothamBold
        btnSetRobux.TextSize = 10
        Instance.new("UICorner", btnSetRobux).CornerRadius = UDim.new(0, 4)

        local presetsRobux = {
            { lbl = "0", x = 342, w = 36, mode = "set", val = 0, col = Color3.fromRGB(71, 85, 105) },
            { lbl = "+10K", x = 384, w = 52, mode = "add", val = 10000, col = Color3.fromRGB(5, 150, 105) },
            { lbl = "+100K", x = 442, w = 60, mode = "add", val = 100000, col = Color3.fromRGB(22, 163, 74) },
            { lbl = "1M", x = 508, w = 68, mode = "set", val = 1000000, col = Color3.fromRGB(217, 119, 6) },
            { lbl = "99M", x = 582, w = 88, mode = "set", val = 99999999, col = Color3.fromRGB(147, 51, 234) }
        }

        -- Vrai Popup CoreGui Roblox "Buy Item" / "Achat effectué !"
        local promptOverlay = Instance.new("Frame", shopFrame)
        promptOverlay.Size = UDim2.new(1, 0, 1, 0)
        promptOverlay.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        promptOverlay.BackgroundTransparency = 0.25
        promptOverlay.Visible = false
        promptOverlay.ZIndex = 20

        local promptBox = Instance.new("Frame", promptOverlay)
        promptBox.Size = UDim2.fromOffset(372, 214)
        promptBox.Position = UDim2.new(0.5, -186, 0.5, -107)
        promptBox.BackgroundColor3 = Color3.fromRGB(35, 37, 39)
        promptBox.ZIndex = 21
        Instance.new("UICorner", promptBox).CornerRadius = UDim.new(0, 10)
        local pStroke = Instance.new("UIStroke", promptBox)
        pStroke.Color = Color3.fromRGB(92, 94, 98)
        pStroke.Thickness = 1

        local promptHeader = Instance.new("TextLabel", promptBox)
        promptHeader.Size = UDim2.new(1, 0, 0, 38)
        promptHeader.BackgroundColor3 = Color3.fromRGB(25, 27, 29)
        promptHeader.Text = "Buy Item"
        promptHeader.TextColor3 = Color3.fromRGB(255, 255, 255)
        promptHeader.Font = Enum.Font.GothamBold
        promptHeader.TextSize = 15
        promptHeader.ZIndex = 22
        Instance.new("UICorner", promptHeader).CornerRadius = UDim.new(0, 10)

        local promptCloseX = Instance.new("TextButton", promptBox)
        promptCloseX.Size = UDim2.fromOffset(26, 26)
        promptCloseX.Position = UDim2.new(1, -32, 0, 6)
        promptCloseX.BackgroundTransparency = 1
        promptCloseX.Text = "X"
        promptCloseX.TextColor3 = Color3.fromRGB(203, 213, 225)
        promptCloseX.Font = Enum.Font.GothamBold
        promptCloseX.TextSize = 13
        promptCloseX.ZIndex = 23

        local promptDivider = Instance.new("Frame", promptBox)
        promptDivider.Size = UDim2.new(1, 0, 0, 1)
        promptDivider.Position = UDim2.fromOffset(0, 38)
        promptDivider.BackgroundColor3 = Color3.fromRGB(57, 59, 61)
        promptDivider.BorderSizePixel = 0
        promptDivider.ZIndex = 22

        local promptThumb = Instance.new("TextLabel", promptBox)
        promptThumb.Size = UDim2.fromOffset(66, 66)
        promptThumb.Position = UDim2.fromOffset(18, 52)
        promptThumb.BackgroundColor3 = colGamepass
        promptThumb.Text = "R$"
        promptThumb.TextColor3 = Color3.fromRGB(255, 255, 255)
        promptThumb.Font = Enum.Font.GothamBold
        promptThumb.TextSize = 20
        promptThumb.ZIndex = 22
        Instance.new("UICorner", promptThumb).CornerRadius = UDim.new(0, 10)

        local promptMsg = Instance.new("TextLabel", promptBox)
        promptMsg.Size = UDim2.fromOffset(262, 66)
        promptMsg.Position = UDim2.fromOffset(94, 50)
        promptMsg.BackgroundTransparency = 1
        promptMsg.TextWrapped = true
        promptMsg.TextXAlignment = Enum.TextXAlignment.Left
        promptMsg.Text = "Souhaitez-vous acheter 2x Mastery ?"
        promptMsg.TextColor3 = Color3.fromRGB(245, 245, 245)
        promptMsg.Font = Enum.Font.GothamSemibold
        promptMsg.TextSize = 12
        promptMsg.ZIndex = 22

        local promptBalanceLbl = Instance.new("TextLabel", promptBox)
        promptBalanceLbl.Size = UDim2.new(1, -24, 0, 22)
        promptBalanceLbl.Position = UDim2.fromOffset(12, 128)
        promptBalanceLbl.BackgroundTransparency = 1
        promptBalanceLbl.Text = "Votre solde après cet achat sera de ⏣ 99,550"
        promptBalanceLbl.TextColor3 = Color3.fromRGB(189, 190, 190)
        promptBalanceLbl.Font = Enum.Font.Gotham
        promptBalanceLbl.TextSize = 11
        promptBalanceLbl.ZIndex = 22

        local btnPromptCancel = Instance.new("TextButton", promptBox)
        btnPromptCancel.Size = UDim2.fromOffset(164, 38)
        btnPromptCancel.Position = UDim2.fromOffset(16, 160)
        btnPromptCancel.BackgroundColor3 = Color3.fromRGB(57, 59, 61)
        btnPromptCancel.Text = "Annuler"
        btnPromptCancel.TextColor3 = Color3.fromRGB(255, 255, 255)
        btnPromptCancel.Font = Enum.Font.GothamBold
        btnPromptCancel.TextSize = 13
        btnPromptCancel.ZIndex = 22
        Instance.new("UICorner", btnPromptCancel).CornerRadius = UDim.new(0, 7)

        local btnPromptBuy = Instance.new("TextButton", promptBox)
        btnPromptBuy.Size = UDim2.fromOffset(164, 38)
        btnPromptBuy.Position = UDim2.fromOffset(192, 160)
        btnPromptBuy.BackgroundColor3 = Color3.fromRGB(0, 176, 111)
        btnPromptBuy.Text = "⏣ 450"
        btnPromptBuy.TextColor3 = Color3.fromRGB(255, 255, 255)
        btnPromptBuy.Font = Enum.Font.GothamBold
        btnPromptBuy.TextSize = 13
        btnPromptBuy.ZIndex = 22
        Instance.new("UICorner", btnPromptBuy).CornerRadius = UDim.new(0, 7)

        local cartesHome = {}
        local cartesFruits = {}

        local function appliquerSoldeRobux(nouveauMontant, infoTexte)
            robuxActuel = math.max(0, math.floor(tonumber(nouveauMontant) or 0))
            robuxBalBtn.Text = "⏣ " .. formaterNombreShop(robuxActuel) .. " R$"
            robuxInput.Text = tostring(robuxActuel)
            if infoTexte then
                detailFeedback.Text = infoTexte
            end
        end

        local function donnerOutilSimuleShop(nomTool)
            if estSandboxShop or not LocalPlayer_Shop or not nomTool then return end
            local bp = LocalPlayer_Shop:FindFirstChild("Backpack")
            if bp then
                local deja = bp:FindFirstChild(nomTool)
                if not deja then
                    pcall(function()
                        local tool = Instance.new("Tool")
                        tool.Name = nomTool
                        tool.RequiresHandle = false
                        tool.Parent = bp
                    end)
                end
            end
        end

        local function rafraichirCarteBouton(item)
            local art = item.data
            local estEquipe = art.equipable and art.possede and (
                (art.cat == "fruits" and fruitEquipeNom == art.nom) or
                (art.id == "gp_darkblade" and fruitEquipeNom == "Dark Blade")
            )
            local estPassActif = art.possede and art.cat == "gamepasses" and art.id ~= "gp_storage"
            if item.etatBadge then
                item.etatBadge.Visible = art.possede
                item.etatBadge.Text = estEquipe and "EQUIPPED" or "OWNED"
                item.etatBadge.BackgroundColor3 = estEquipe and Color3.fromRGB(14, 165, 233) or Color3.fromRGB(22, 163, 74)
            end
            if modeGift then
                item.actionBtn.Text = "Gift ⏣ " .. formaterNombreShop(art.prixRobux)
                item.actionBtn.BackgroundColor3 = Color3.fromRGB(219, 39, 119)
            elseif estEquipe then
                item.actionBtn.Text = "EQUIPPED ✓"
                item.actionBtn.BackgroundColor3 = Color3.fromRGB(14, 165, 233)
            elseif art.possede and art.equipable then
                item.actionBtn.Text = "Equip"
                item.actionBtn.BackgroundColor3 = Color3.fromRGB(37, 99, 235)
            elseif estPassActif then
                item.actionBtn.Text = "OWNED ✓"
                item.actionBtn.BackgroundColor3 = Color3.fromRGB(22, 163, 74)
            else
                item.actionBtn.Text = "⏣ " .. formaterNombreShop(art.prixRobux)
                item.actionBtn.BackgroundColor3 = Color3.fromRGB(39, 212, 71)
            end
        end

        local function rafraichirToutesCartes()
            for _, it in ipairs(cartesHome) do rafraichirCarteBouton(it) end
            for _, it in ipairs(cartesFruits) do rafraichirCarteBouton(it) end
        end

        local function relayerGrilleFruits()
            local q = string.lower(tostring(texteRecherche or ""))
            local colW = 318
            local cardH = 112
            local gap = 12
            local idxVis = 0
            for _, item in ipairs(cartesFruits) do
                local art = item.data
                local okSearch = (q == "") or (string.find(string.lower(art.nom), q) ~= nil) or (string.find(string.lower(art.rarete), q) ~= nil)
                item.card.Visible = okSearch
                if okSearch then
                    local col = idxVis % 2
                    local row = math.floor(idxVis / 2)
                    item.card.Position = UDim2.fromOffset(col * (colW + gap), row * (cardH + gap) + 4)
                    idxVis += 1
                end
            end
            local totalRows = math.max(1, math.ceil(idxVis / 2))
            fruitsScroll.CanvasSize = UDim2.fromOffset(0, totalRows * (cardH + gap) + 12)
        end

        local function ouvrirPromptRoblox(art, estGift)
            local cibles = obtenirCiblesGift()
            local cibleNom = cibles[((giftCibleIndex - 1) % #cibles) + 1]
            promptEtape = "confirm"
            achatEnAttente = { art = art, estGift = estGift, cible = cibleNom }
            promptHeader.Text = estGift and "Gift Item" or "Buy Item"
            promptThumb.BackgroundColor3 = art.couleur
            promptThumb.Text = art.badge
            promptMsg.Text = estGift
                and ("Souhaitez-vous offrir \"" .. art.nom .. "\" à " .. cibleNom .. " ?")
                or ("Souhaitez-vous acheter \"" .. art.nom .. "\" (" .. art.rarete .. ") ?")
            local reste = robuxActuel - art.prixRobux
            promptBalanceLbl.Text = reste >= 0
                and ("Votre solde après cet achat sera de ⏣ " .. formaterNombreShop(reste))
                or ("Robux insuffisants : manque ⏣ " .. formaterNombreShop(art.prixRobux - robuxActuel))
            promptBalanceLbl.TextColor3 = reste >= 0 and Color3.fromRGB(163, 230, 53) or Color3.fromRGB(248, 113, 113)
            btnPromptCancel.Visible = true
            btnPromptCancel.Text = "Annuler"
            btnPromptBuy.Size = UDim2.fromOffset(164, 38)
            btnPromptBuy.Position = UDim2.fromOffset(192, 160)
            btnPromptBuy.Text = "⏣ " .. formaterNombreShop(art.prixRobux)
            btnPromptBuy.BackgroundColor3 = reste >= 0 and Color3.fromRGB(0, 176, 111) or Color3.fromRGB(185, 28, 28)
            promptOverlay.Visible = true
        end

        local function gererClicArticle(art)
            if modeGift then
                ouvrirPromptRoblox(art, true)
                return
            end
            if art.possede and art.equipable then
                local cibleEquip = (art.id == "gp_darkblade") and "Dark Blade" or art.nom
                if fruitEquipeNom == cibleEquip then
                    detailFeedback.Text = art.nom .. " déjà équipé !"
                else
                    fruitEquipeNom = cibleEquip
                    donnerOutilSimuleShop(art.toolNom)
                    detailFeedback.Text = art.nom .. " équipé !"
                    rafraichirToutesCartes()
                end
                return
            end
            if art.possede and art.cat == "gamepasses" and art.id ~= "gp_storage" then
                detailFeedback.Text = art.nom .. " déjà actif !"
                return
            end
            ouvrirPromptRoblox(art, false)
        end

        local function creerCarteBoutique(parentScroll, art, w, h, posX, posY, estFruit)
            local card = Instance.new("TextButton", parentScroll)
            card.Size = UDim2.fromOffset(w, h)
            card.Position = UDim2.fromOffset(posX, posY)
            card.BackgroundColor3 = Color3.fromRGB(30, 31, 36)
            card.BorderSizePixel = 0
            card.Text = ""
            local cStroke = Instance.new("UIStroke", card)
            cStroke.Color = Color3.fromRGB(255, 255, 255)
            cStroke.Thickness = 1.5

            local hdr = Instance.new("TextLabel", card)
            hdr.Size = UDim2.new(1, 0, 0, 22)
            hdr.BackgroundColor3 = art.couleur
            hdr.BorderSizePixel = 0
            hdr.Text = art.nom
            hdr.TextColor3 = Color3.fromRGB(255, 255, 255)
            hdr.Font = Enum.Font.GothamBold
            hdr.TextSize = 12
            local hStroke = Instance.new("UIStroke", hdr)
            hStroke.Color = Color3.fromRGB(0, 0, 0)
            hStroke.Thickness = 1.5

            local etatBadge = Instance.new("TextLabel", hdr)
            etatBadge.Size = UDim2.fromOffset(56, 14)
            etatBadge.Position = UDim2.new(1, -60, 0, 4)
            etatBadge.BackgroundColor3 = Color3.fromRGB(22, 163, 74)
            etatBadge.Text = "OWNED"
            etatBadge.TextColor3 = Color3.fromRGB(255, 255, 255)
            etatBadge.Font = Enum.Font.GothamBold
            etatBadge.TextSize = 8
            etatBadge.Visible = art.possede
            Instance.new("UICorner", etatBadge).CornerRadius = UDim.new(0, 3)

            local iconBack = Instance.new("Frame", card)
            iconBack.Size = UDim2.fromOffset(42, 42)
            iconBack.Position = UDim2.fromOffset(10, 30)
            iconBack.BackgroundColor3 = art.couleur
            Instance.new("UICorner", iconBack).CornerRadius = UDim.new(0, 8)
            local ibStroke = Instance.new("UIStroke", iconBack)
            ibStroke.Color = Color3.fromRGB(255, 255, 255)
            ibStroke.Thickness = 1

            if estFruit then
                local miniStem = Instance.new("Frame", iconBack)
                miniStem.Size = UDim2.fromOffset(8, 5)
                miniStem.Position = UDim2.new(0.5, -4, 0, -4)
                miniStem.BackgroundColor3 = Color3.fromRGB(34, 197, 94)
                Instance.new("UICorner", miniStem).CornerRadius = UDim.new(0, 2)
            end

            local badge = Instance.new("TextLabel", iconBack)
            badge.Size = UDim2.new(1, -6, 1, -6)
            badge.Position = UDim2.fromOffset(3, 3)
            badge.BackgroundColor3 = art.accent
            badge.BackgroundTransparency = 0.25
            badge.Text = art.badge
            badge.TextColor3 = Color3.fromRGB(255, 255, 255)
            badge.Font = Enum.Font.GothamBold
            badge.TextSize = 13
            Instance.new("UICorner", badge).CornerRadius = UDim.new(0, 6)

            local rareLbl = Instance.new("TextLabel", card)
            rareLbl.Size = UDim2.new(1, -66, 0, 14)
            rareLbl.Position = UDim2.fromOffset(60, 30)
            rareLbl.BackgroundTransparency = 1
            rareLbl.TextXAlignment = Enum.TextXAlignment.Left
            rareLbl.Text = art.rarete
            rareLbl.TextColor3 = art.accent
            rareLbl.Font = Enum.Font.GothamBold
            rareLbl.TextSize = 10

            local movesLbl = Instance.new("TextLabel", card)
            movesLbl.Size = UDim2.new(1, -66, 0, 26)
            movesLbl.Position = UDim2.fromOffset(60, 45)
            movesLbl.BackgroundTransparency = 1
            movesLbl.TextWrapped = true
            movesLbl.TextXAlignment = Enum.TextXAlignment.Left
            movesLbl.Text = art.moves
            movesLbl.TextColor3 = Color3.fromRGB(212, 212, 216)
            movesLbl.Font = Enum.Font.Gotham
            movesLbl.TextSize = 9

            local actionBtn = Instance.new("TextLabel", card)
            actionBtn.Size = UDim2.new(1, 0, 0, 26)
            actionBtn.Position = UDim2.new(0, 0, 1, -26)
            actionBtn.BackgroundColor3 = Color3.fromRGB(39, 212, 71)
            actionBtn.BorderSizePixel = 0
            actionBtn.Text = "⏣ " .. formaterNombreShop(art.prixRobux)
            actionBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
            actionBtn.Font = Enum.Font.GothamBold
            actionBtn.TextSize = 12
            local abStroke = Instance.new("UIStroke", actionBtn)
            abStroke.Color = Color3.fromRGB(0, 0, 0)
            abStroke.Thickness = 1.5

            card.MouseButton1Click:Connect(function()
                gererClicArticle(art)
            end)

            return { card = card, etatBadge = etatBadge, actionBtn = actionBtn, data = art }
        end

        -- Construction des sections sous Gas & Dragon dans homeScroll
        do
            local yCursor = 374
            local sectionsHome = {
                { cat = "gamepasses", titre = "GAMEPASSES" },
                { cat = "boosts", titre = "BOOSTS & REROLLS" },
                { cat = "currency", titre = "BELI & FRAGMENTS" }
            }
            local colW = 318
            local cardH = 108
            local gap = 12

            for _, sec in ipairs(sectionsHome) do
                local secLbl = Instance.new("TextLabel", homeScroll)
                secLbl.Size = UDim2.new(1, -28, 0, 22)
                secLbl.Position = UDim2.fromOffset(14, yCursor)
                secLbl.BackgroundTransparency = 1
                secLbl.Text = sec.titre
                secLbl.TextColor3 = Color3.fromRGB(245, 197, 66)
                secLbl.TextXAlignment = Enum.TextXAlignment.Left
                secLbl.Font = Enum.Font.GothamBold
                secLbl.TextSize = 13
                yCursor += 26

                local idxSec = 0
                for _, art in ipairs(articlesShop) do
                    if art.cat == sec.cat then
                        local col = idxSec % 2
                        local row = math.floor(idxSec / 2)
                        local posX = 14 + col * (colW + gap)
                        local posY = yCursor + row * (cardH + gap)
                        local rec = creerCarteBoutique(homeScroll, art, colW, cardH, posX, posY, false)
                        table.insert(cartesHome, rec)
                        idxSec += 1
                    end
                end
                local rowsSec = math.max(1, math.ceil(idxSec / 2))
                yCursor += rowsSec * (cardH + gap) + 8
            end
            homeScroll.CanvasSize = UDim2.fromOffset(0, yCursor + 12)
        end

        -- Construction des 40 Fruits Permanents dans fruitsScroll
        for _, art in ipairs(articlesShop) do
            if art.cat == "fruits" then
                local rec = creerCarteBoutique(fruitsScroll, art, 318, 112, 0, 0, true)
                table.insert(cartesFruits, rec)
            end
        end

        closeShop.MouseButton1Click:Connect(function()
            shopFrame.Visible = false
            homeScroll.Visible = true
            fruitsPage.Visible = false
        end)

        btnOpenFruitShop.MouseButton1Click:Connect(function()
            homeScroll.Visible = false
            fruitsPage.Visible = true
            detailFeedback.Text = "Permanent Fruit Shop ouvert (40 Fruits)"
        end)

        btnBackHome.MouseButton1Click:Connect(function()
            fruitsPage.Visible = false
            homeScroll.Visible = true
            detailFeedback.Text = "Boutique Blox Fruits (Accueil)"
        end)

        topGiftBtn.MouseButton1Click:Connect(function()
            modeGift = not modeGift
            topGiftBtn.BackgroundColor3 = modeGift and Color3.fromRGB(236, 72, 153) or Color3.fromRGB(161, 161, 170)
            local cibles = obtenirCiblesGift()
            local cibleNom = cibles[((giftCibleIndex - 1) % #cibles) + 1]
            detailFeedback.Text = modeGift and ("Mode Gift ACTIF -> " .. cibleNom) or "Mode Gift désactivé"
            rafraichirToutesCartes()
        end)

        btnGiftTarget.MouseButton1Click:Connect(function()
            local cibles = obtenirCiblesGift()
            giftCibleIndex = (giftCibleIndex % #cibles) + 1
            btnGiftTarget.Text = "Cible Gift : " .. cibles[giftCibleIndex]
            detailFeedback.Text = "Cible Gift : " .. cibles[giftCibleIndex]
        end)

        featGasBtn.MouseButton1Click:Connect(function()
            gererClicArticle(trouverArticle("perm_gas"))
        end)

        featDragonBtn.MouseButton1Click:Connect(function()
            gererClicArticle(trouverArticle("perm_dragon"))
        end)

        btnSetRobux.MouseButton1Click:Connect(function()
            local val = extraireNombreRobux(robuxInput.Text)
            if val ~= nil then
                appliquerSoldeRobux(val, "Solde : ⏣ " .. formaterNombreShop(val))
            else
                detailFeedback.Text = "Entrez un nombre valide"
            end
        end)

        pcall(function()
            if robuxInput.FocusLost then
                robuxInput.FocusLost:Connect(function()
                    local val = extraireNombreRobux(robuxInput.Text)
                    if val ~= nil then
                        appliquerSoldeRobux(val, "Solde : ⏣ " .. formaterNombreShop(val))
                    end
                end)
            end
        end)

        for _, pr in ipairs(presetsRobux) do
            local pBtn = Instance.new("TextButton", robuxBar)
            pBtn.Size = UDim2.fromOffset(pr.w, 22)
            pBtn.Position = UDim2.fromOffset(pr.x, 30)
            pBtn.BackgroundColor3 = pr.col
            pBtn.Text = pr.lbl
            pBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
            pBtn.Font = Enum.Font.GothamBold
            pBtn.TextSize = 10
            Instance.new("UICorner", pBtn).CornerRadius = UDim.new(0, 4)
            pBtn.MouseButton1Click:Connect(function()
                local nouveau = (pr.mode == "add") and (robuxActuel + pr.val) or pr.val
                appliquerSoldeRobux(nouveau, "Solde : ⏣ " .. formaterNombreShop(nouveau))
            end)
        end

        local function fermerPrompt()
            achatEnAttente = nil
            promptEtape = "confirm"
            promptOverlay.Visible = false
        end

        btnPromptCancel.MouseButton1Click:Connect(function()
            fermerPrompt()
            detailFeedback.Text = "Transaction annulée"
        end)
        promptCloseX.MouseButton1Click:Connect(fermerPrompt)

        btnPromptBuy.MouseButton1Click:Connect(function()
            if promptEtape == "done" then
                fermerPrompt()
                return
            end
            if not achatEnAttente then
                fermerPrompt()
                return
            end
            local art = achatEnAttente.art
            local estGift = achatEnAttente.estGift
            local cible = achatEnAttente.cible

            if robuxActuel < art.prixRobux then
                fermerPrompt()
                detailFeedback.Text = "Robux insuffisants !"
                return
            end

            appliquerSoldeRobux(robuxActuel - art.prixRobux, nil)

            if estGift then
                detailFeedback.Text = "Gift envoyé : " .. art.nom .. " -> " .. cible
                StarterGui_Shop:SetCore("SendNotification", {
                    Title = "Boutique Robux (Gift)",
                    Text = art.nom .. " offert à " .. cible .. " !",
                    Duration = 4
                })
            else
                if art.addBeli then
                    beliActuel += art.addBeli
                    beliLblTop.Text = "$ " .. formaterNombreShop(beliActuel)
                    detailFeedback.Text = "+" .. formaterNombreShop(art.addBeli) .. " Beli !"
                elseif art.addFrags then
                    fragsActuels += art.addFrags
                    fragsLblTop.Text = "ƒ " .. formaterNombreShop(fragsActuels)
                    detailFeedback.Text = "+" .. formaterNombreShop(art.addFrags) .. " Frags !"
                elseif art.cat == "boosts" then
                    detailFeedback.Text = art.nom .. " activé !"
                else
                    art.possede = true
                    if art.equipable then
                        fruitEquipeNom = (art.id == "gp_darkblade") and "Dark Blade" or art.nom
                        donnerOutilSimuleShop(art.toolNom)
                    end
                    detailFeedback.Text = "Achat réussi : " .. art.nom
                end
                StarterGui_Shop:SetCore("SendNotification", {
                    Title = "Blox Fruits Shop",
                    Text = "Achat complété : " .. art.nom .. " !",
                    Duration = 4
                })
                rafraichirToutesCartes()
            end

            promptEtape = "done"
            promptHeader.Text = "Achat effectué !"
            promptMsg.Text = estGift
                and ("Votre cadeau \"" .. art.nom .. "\" a été envoyé à " .. cible .. " !")
                or ("Votre achat de \"" .. art.nom .. "\" a réussi !")
            promptBalanceLbl.Text = "Nouveau solde : ⏣ " .. formaterNombreShop(robuxActuel)
            promptBalanceLbl.TextColor3 = Color3.fromRGB(163, 230, 53)
            btnPromptCancel.Visible = false
            btnPromptBuy.Size = UDim2.fromOffset(340, 38)
            btnPromptBuy.Position = UDim2.fromOffset(16, 160)
            btnPromptBuy.BackgroundColor3 = Color3.fromRGB(0, 176, 111)
            btnPromptBuy.Text = "OK"
        end)

        pcall(function()
            if searchBox.GetPropertyChangedSignal then
                searchBox:GetPropertyChangedSignal("Text"):Connect(function()
                    texteRecherche = searchBox.Text
                    relayerGrilleFruits()
                end)
            end
        end)

        relayerGrilleFruits()
        rafraichirToutesCartes()
        return shopFrame
    end
    local fakeShopFrame = creerFakeBoutiqueBloxFruits(screenGui)
    local btnFakeBoutique = creerBouton("Fake Boutique : FERMÉE", function(btn)
        fakeShopFrame.Visible = not fakeShopFrame.Visible
        btn.Text = fakeShopFrame.Visible and "Fake Boutique : OUVERTE" or "Fake Boutique : FERMÉE"
    end)
    btnFakeBoutique.BackgroundColor3 = Color3.fromRGB(217, 119, 6)

    LocalPlayer.CameraMaxZoomDistance = 400
    if workspace.CurrentCamera then
        workspace.CurrentCamera.FieldOfView = 90
    end

end)
if not ok then
    warn("Erreur dans le script :", err)
end
