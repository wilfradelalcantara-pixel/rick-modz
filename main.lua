--[[
    RICK MODZ — Modern Edition (Aimbot + ESP)
    Key API : https://acusarick-key-vault.base44.app/api/keys/validate
    Bot     : https://t.me/rickminiacusa_bot
    Canal 1 : https://whatsapp.com/channel/0029Vb8ti5G8aKvDsq1m0n1T
    Canal 2 : https://whatsapp.com/channel/0029VbE8C48G8l5NGkKOkZ2f
]]

local KEY_API          = "https://acusarick-key-vault.base44.app/api/keys/validate"
local KEY_BOT          = "https://t.me/rickminiacusa_bot"
local UPDATE_CHANNEL_1 = "https://whatsapp.com/channel/0029Vb8ti5G8aKvDsq1m0n1T"
local UPDATE_CHANNEL_2 = "https://whatsapp.com/channel/0029VbE8C48G8l5NGkKOkZ2f"

local HttpService = game:GetService("HttpService")

local function log(msg)
    warn("[RICK MODZ] " .. tostring(msg))
end

local function HUI()
    if gethui then local ok, h = pcall(gethui); if ok and h then return h end end
    return game:GetService("CoreGui")
end

local function getHttp()
    return request or http_request or (syn and syn.request) or (fluxus and fluxus.request)
end

local function copy(t)
    if setclipboard then pcall(setclipboard, t); return true end
    if toclipboard then pcall(toclipboard, t); return true end
    return false
end

-- ============================================================
-- SISTEMA DE KEY
-- ============================================================
local function validateKey(key)
    if not key or key == "" then return false, "Key vacía" end
    local http = getHttp()
    if not http then return false, "HTTP deshabilitado en el executor" end

    local ok, response = pcall(function()
        return http({
            Url = KEY_API, Method = "POST",
            Headers = { ["Content-Type"] = "application/json" },
            Body = HttpService:JSONEncode({ key = key })
        })
    end)
    if not ok or not response then return false, "Error de conexión" end

    local body = response.Body or response.body
    if not body or body == "" then return false, "Respuesta vacía" end

    local decOk, decoded = pcall(function() return HttpService:JSONDecode(body) end)
    if not decOk or type(decoded) ~= "table" then return false, "Respuesta inválida" end

    local valid = decoded.valid == true or decoded.success == true
        or decoded.status == "ok" or decoded.authorized == true
    return valid, decoded.message or decoded.error or (valid and "OK" or "Key inválida")
end

local function showKeyUI(onSuccess)
    local gui = Instance.new("ScreenGui")
    gui.Name = "RM_KeyUI_" .. tostring(math.random(1, 1e9))
    gui.ResetOnSpawn = false
    gui.Parent = HUI()

    local f = Instance.new("Frame", gui)
    f.Size = UDim2.new(0, 400, 0, 260)
    f.Position = UDim2.new(0.5, -200, 0.5, -130)
    f.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
    f.BorderSizePixel = 0
    Instance.new("UICorner", f).CornerRadius = UDim.new(0, 12)
    local s = Instance.new("UIStroke", f); s.Color = Color3.fromRGB(255, 50, 50); s.Thickness = 1.5

    local title = Instance.new("TextLabel", f)
    title.Size = UDim2.new(1, 0, 0, 55); title.BackgroundTransparency = 1
    title.Text = "RICK MODZ"; title.TextColor3 = Color3.fromRGB(255, 50, 50)
    title.Font = Enum.Font.GothamBold; title.TextScaled = true

    local sub = Instance.new("TextLabel", f)
    sub.Size = UDim2.new(1, 0, 0, 22); sub.Position = UDim2.new(0, 0, 0, 50)
    sub.BackgroundTransparency = 1; sub.Text = "Verificación de Seguridad"
    sub.TextColor3 = Color3.fromRGB(150, 150, 160); sub.Font = Enum.Font.Gotham; sub.TextSize = 13

    local box = Instance.new("TextBox", f)
    box.Size = UDim2.new(0.85, 0, 0, 42); box.Position = UDim2.new(0.075, 0, 0.33, 0)
    box.BackgroundColor3 = Color3.fromRGB(25, 25, 35); box.TextColor3 = Color3.fromRGB(255, 255, 255)
    box.PlaceholderText = "Pega tu key aquí..."; box.PlaceholderColor3 = Color3.fromRGB(100, 100, 110)
    box.Text = ""; box.ClearTextOnFocus = false; box.Font = Enum.Font.Gotham; box.TextSize = 15
    Instance.new("UICorner", box).CornerRadius = UDim.new(0, 8)

    local btn = Instance.new("TextButton", f)
    btn.Size = UDim2.new(0.45, 0, 0, 42); btn.Position = UDim2.new(0.275, 0, 0.52, 0)
    btn.BackgroundColor3 = Color3.fromRGB(255, 50, 50); btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Text = "Acceder"; btn.Font = Enum.Font.GothamBold; btn.TextSize = 15
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)

    local status = Instance.new("TextLabel", f)
    status.Size = UDim2.new(0.9, 0, 0, 25); status.Position = UDim2.new(0.05, 0, 0.72, 0)
    status.BackgroundTransparency = 1; status.Text = ""
    status.TextColor3 = Color3.fromRGB(255, 100, 100); status.Font = Enum.Font.Gotham
    status.TextSize = 12; status.TextWrapped = true

    local getKey = Instance.new("TextButton", f)
    getKey.Size = UDim2.new(0.85, 0, 0, 30); getKey.Position = UDim2.new(0.075, 0, 0.83, 0)
    getKey.BackgroundColor3 = Color3.fromRGB(30, 30, 45); getKey.TextColor3 = Color3.fromRGB(180, 180, 220)
    getKey.Text = "Obtener Key en Telegram"; getKey.Font = Enum.Font.Gotham; getKey.TextSize = 13
    Instance.new("UICorner", getKey).CornerRadius = UDim.new(0, 8)

    getKey.MouseButton1Click:Connect(function()
        copy(KEY_BOT)
        status.Text = "Link copiado al portapapeles."
        status.TextColor3 = Color3.fromRGB(100, 255, 100)
    end)

    btn.MouseButton1Click:Connect(function()
        status.Text = "Validando..."
        status.TextColor3 = Color3.fromRGB(255, 255, 100)
        task.spawn(function()
            local ok, msg = validateKey(box.Text)
            if ok then
                status.Text = "Acceso concedido."
                status.TextColor3 = Color3.fromRGB(100, 255, 100)
                task.wait(0.5); gui:Destroy(); onSuccess()
            else
                status.Text = "Error: " .. tostring(msg)
                status.TextColor3 = Color3.fromRGB(255, 100, 100)
            end
        end)
    end)
end

-- ============================================================
-- MENÚ PRINCIPAL (FLUENT UI)
-- ============================================================
local function startMenu()
    -- Cargar Fluent UI (La interfaz más moderna para Roblox)
    local Fluent = loadstring(game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"))()
    local SaveManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua"))()
    local InterfaceManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua"))()

    local Players          = game:GetService("Players")
    local RunService       = game:GetService("RunService")
    local UserInputService = game:GetService("UserInputService")
    local Workspace        = game:GetService("Workspace")

    local LocalPlayer = Players.LocalPlayer
    local Camera      = Workspace.CurrentCamera

    if not Drawing then
        log("Executor sin Drawing API. El ESP no funcionará.")
    end

    -- Configuración Global
    local S = {
        -- Aimbot
        aimbot = false,
        aimKey = "Clic Derecho",
        aimMode = "Jugadores", -- Por defecto en Jugadores para Rivals
        aimPart = "Head",
        aimFOV = 150,
        aimSmooth = 0.25,
        showFOV = true,
        teamCheck = true,
        wallCheck = true,
        -- ESP
        espPlayers = true,
        espEnemies = false, -- Apagado por defecto para PvP
        espNames = true,
        espHealth = true,
        espDistance = true,
        espMaxDist = 1000,
        espColorPlayers = Color3.fromRGB(0, 200, 255),
        espColorEnemies = Color3.fromRGB(255, 60, 60),
    }

    local aiming = false

    -- Helpers
    local function getChar() return LocalPlayer.Character end
    local function getHRP()
        local c = getChar(); return c and c:FindFirstChild("HumanoidRootPart")
    end

    local function getEnemies()
        local folder = Workspace:FindFirstChild("Enemies")
        local list = {}
        if folder then
            for _, m in ipairs(folder:GetChildren()) do
                local hum = m:FindFirstChildOfClass("Humanoid")
                local hrp = m:FindFirstChild("HumanoidRootPart")
                if hum and hrp and hum.Health > 0 then table.insert(list, m) end
            end
        end
        return list
    end

    -- Búsqueda de objetivos (CORREGIDO PARA RIVALS / PVP)
    local function getTargets()
        local t = {}
        if S.aimMode == "Jugadores" then
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr ~= LocalPlayer and plr.Character then
                    local hum = plr.Character:FindFirstChildOfClass("Humanoid")
                    local hrp = plr.Character:FindFirstChild("HumanoidRootPart")
                    local part = plr.Character:FindFirstChild(S.aimPart) or hrp
                    
                    if hum and hum.Health > 0 and hrp and part then
                        local validTarget = true
                        
                        -- Team Check
                        if S.teamCheck and plr.Team and LocalPlayer.Team then
                            if plr.Team == LocalPlayer.Team then validTarget = false end
                        end
                        
                        -- Wall Check
                        if validTarget and S.wallCheck then
                            local rayParams = RaycastParams.new()
                            rayParams.FilterDescendantsInstances = {plr.Character, LocalPlayer.Character}
                            rayParams.FilterType = Enum.RaycastFilterType.Exclude
                            local origin = Camera.CFrame.Position
                            local direction = (part.Position - origin)
                            local ray = Workspace:Raycast(origin, direction, rayParams)
                            if ray then validTarget = false end
                        end
                        
                        if validTarget then table.insert(t, plr.Character) end
                    end
                end
            end
        else
            for _, m in ipairs(getEnemies()) do table.insert(t, m) end
        end
        return t
    end

    -- FOV Circle
    local fovCircle = Drawing.new("Circle")
    fovCircle.Thickness = 1.5
    fovCircle.NumSides = 64
    fovCircle.Color = Color3.fromRGB(255, 255, 255)
    fovCircle.Filled = false
    fovCircle.Transparency = 1
    fovCircle.Visible = false

    -- Aimbot Logic
    local function getAimbotTarget()
        local hrp = getHRP()
        if not hrp then return nil end
        local center = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
        local best, bestDist = nil, S.aimFOV

        for _, char in ipairs(getTargets()) do
            local part = char:FindFirstChild(S.aimPart) or char:FindFirstChild("HumanoidRootPart")
            if part then
                local sp, onScreen = Camera:WorldToViewportPoint(part.Position)
                if onScreen and sp.Z > 0 then
                    local d = (Vector2.new(sp.X, sp.Y) - center).Magnitude
                    if d < bestDist then best, bestDist = part, d end
                end
            end
        end
        return best
    end

    UserInputService.InputBegan:Connect(function(input, gp)
        if gp then return end
        if (S.aimKey == "Clic Derecho" and input.UserInputType == Enum.UserInputType.MouseButton2) or
           (S.aimKey == "Clic Izquierdo" and input.UserInputType == Enum.UserInputType.MouseButton1) then
            aiming = true
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if (S.aimKey == "Clic Derecho" and input.UserInputType == Enum.UserInputType.MouseButton2) or
           (S.aimKey == "Clic Izquierdo" and input.UserInputType == Enum.UserInputType.MouseButton1) then
            aiming = false
        end
    end)

    RunService.RenderStepped:Connect(function()
        if S.showFOV and S.aimbot then
            fovCircle.Position = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
            fovCircle.Radius = S.aimFOV
            fovCircle.Visible = true
        else
            fovCircle.Visible = false
        end

        if S.aimbot and aiming then
            local target = getAimbotTarget()
            if target then
                local desired = CFrame.new(Camera.CFrame.Position, target.Position)
                Camera.CFrame = Camera.CFrame:Lerp(desired, S.aimSmooth)
            end
        end
    end)

    -- ESP Box Logic
    local espPool = {}
    
    local function createEspFor(char)
        if not char or espPool[char] or not Drawing then return end
        local box  = Drawing.new("Square")
        local name = Drawing.new("Text")
        local hBg  = Drawing.new("Line")
        local hFg  = Drawing.new("Line")
        local dist = Drawing.new("Text")

        box.Thickness = 1.5; box.Filled = false; box.Transparency = 1
        name.Center = true; name.Outline = true; name.Size = 14; name.Font = 2
        hBg.Thickness = 4; hFg.Thickness = 4
        dist.Center = true; dist.Outline = true; dist.Size = 12; dist.Font = 2

        espPool[char] = { box = box, name = name, hBg = hBg, hFg = hFg, dist = dist }
    end

    local function removeEspFor(char)
        local e = espPool[char]
        if not e then return end
        for _, d in pairs(e) do pcall(function() d:Remove() end) end
        espPool[char] = nil
    end

    local function clearAllEsp()
        for char in pairs(espPool) do removeEspFor(char) end
    end

    local function updateEspFor(char, isEnemy)
        local e = espPool[char]
        if not e then return end
        local hrp = char:FindFirstChild("HumanoidRootPart")
        local head = char:FindFirstChild("Head")
        local hum = char:FindFirstChildOfClass("Humanoid")
        local myHrp = getHRP()

        if not hrp or not head or not hum or hum.Health <= 0 or not myHrp then
            for _, d in pairs(e) do d.Visible = false end; return
        end

        local distance = (hrp.Position - myHrp.Position).Magnitude
        if distance > S.espMaxDist then
            for _, d in pairs(e) do d.Visible = false end; return
        end

        local topP, onTop = Camera:WorldToViewportPoint((head.CFrame * CFrame.new(0, 0.5, 0)).Position)
        local botP, onBot = Camera:WorldToViewportPoint((hrp.CFrame * CFrame.new(0, -3, 0)).Position)

        if not (onTop and onBot) or topP.Z <= 0 or botP.Z <= 0 then
            for _, d in pairs(e) do d.Visible = false end; return
        end

        local height = math.abs(botP.Y - topP.Y)
        local width  = height * 0.5
        local x = botP.X - width / 2
        local y = topP.Y
        local color = isEnemy and S.espColorEnemies or S.espColorPlayers

        e.box.Position = Vector2.new(x, y)
        e.box.Size = Vector2.new(width, height)
        e.box.Color = color
        e.box.Visible = true

        if S.espNames then
            e.name.Text = char.Name
            e.name.Color = color
            e.name.Position = Vector2.new(topP.X, y - 16)
            e.name.Visible = true
        else e.name.Visible = false end

        if S.espHealth then
            local pct = math.clamp(hum.Health / hum.MaxHealth, 0, 1)
            local barX = x - 6
            e.hBg.From = Vector2.new(barX, y); e.hBg.To = Vector2.new(barX, y + height)
            e.hBg.Color = Color3.fromRGB(0, 0, 0); e.hBg.Visible = true
            e.hFg.From = Vector2.new(barX, y + height - height * pct); e.hFg.To = Vector2.new(barX, y + height)
            e.hFg.Color = Color3.fromRGB(255 * (1 - pct), 255 * pct, 0); e.hFg.Visible = true
        else e.hBg.Visible = false; e.hFg.Visible = false end

        if S.espDistance then
            e.dist.Text = string.format("%d m", math.floor(distance))
            e.dist.Color = color
            e.dist.Position = Vector2.new(botP.X, botP.Y + 4)
            e.dist.Visible = true
        else e.dist.Visible = false end
    end

    local function refreshEspPool()
        local wanted = {}
        if S.espPlayers then
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr ~= LocalPlayer and plr.Character then wanted[plr.Character] = false end
            end
        end
        if S.espEnemies then
            for _, m in ipairs(getEnemies()) do wanted[m] = true end
        end
        for char in pairs(espPool) do if not wanted[char] then removeEspFor(char) end end
        for char in pairs(wanted) do createEspFor(char) end
    end

    RunService.RenderStepped:Connect(function()
        if not Drawing then return end
        if not (S.espPlayers or S.espEnemies) then clearAllEsp(); return end
        if tick() - (refreshEspPool._last or 0) > 0.5 then
            refreshEspPool._last = tick()
            refreshEspPool()
        end
        for char, _ in pairs(espPool) do
            local isEnemy = false
            if S.espEnemies and char.Parent == Workspace:FindFirstChild("Enemies") then isEnemy = true end
            updateEspFor(char, isEnemy)
        end
    end)

    -- ============================================================
    -- CREACIÓN DE LA INTERFAZ FLUENT (MODERNA)
    -- ============================================================
    local Window = Fluent:CreateWindow({
        Title = "RICK MODZ",
        SubTitle = "Modern UI",
        TabWidth = 160,
        Size = UDim2.fromOffset(580, 460),
        Acrylic = true, -- Efecto cristal esmerilado
        Theme = "Dark",
        MinimizeKey = Enum.KeyCode.RightControl
    })

    local Tabs = {
        Aimbot = Window:AddTab({ Title = "Aimbot", Icon = "crosshair" }),
        Visuals = Window:AddTab({ Title = "Visuales", Icon = "eye" }),
        Settings = Window:AddTab({ Title = "Ajustes", Icon = "settings" }),
    }

    -- --- TAB AIMBOT ---
    local aimSection = Tabs.Aimbot:AddSection("Configuración de Puntería")

    aimSection:AddToggle("AimbotToggle", { Title = "Activar Aimbot", Default = false }):OnChanged(function(v)
        S.aimbot = v
    end)

    aimSection:AddDropdown("AimMode", {
        Title = "Modo de Objetivo",
        Values = { "Jugadores", "Enemigos (NPCs)" },
        Multi = false,
        Default = "Jugadores",
    }):OnChanged(function(v) S.aimMode = (v == "Jugadores") and "Jugadores" or "Enemigos" end)

    aimSection:AddDropdown("AimPart", {
        Title = "Parte del Cuerpo",
        Values = { "Head", "HumanoidRootPart", "UpperTorso" },
        Multi = false,
        Default = "Head",
    }):OnChanged(function(v) S.aimPart = v end)

    aimSection:AddDropdown("AimKey", {
        Title = "Botón de Apuntado",
        Values = { "Clic Derecho", "Clic Izquierdo" },
        Multi = false,
        Default = "Clic Derecho",
    }):OnChanged(function(v) S.aimKey = v end)

    aimSection:AddSlider("AimFOV", {
        Title = "FOV (Área de búsqueda)",
        Default = 150, Min = 20, Max = 800, Rounding = 1,
    }):OnChanged(function(v) S.aimFOV = v end)

    aimSection:AddSlider("AimSmooth", {
        Title = "Suavidad",
        Default = 25, Min = 5, Max = 100, Rounding = 1,
    }):OnChanged(function(v) S.aimSmooth = v / 100 end)

    aimSection:AddToggle("ShowFOV", { Title = "Mostrar Círculo FOV", Default = true }):OnChanged(function(v) S.showFOV = v end)

    aimSection:AddToggle("TeamCheck", { Title = "Ignorar Compañeros (Team Check)", Default = true }):OnChanged(function(v) S.teamCheck = v end)

    aimSection:AddToggle("WallCheck", { Title = "No apuntar a través de paredes", Default = true }):OnChanged(function(v) S.wallCheck = v end)


    -- --- TAB VISUALS ---
    local espSection = Tabs.Visuals:AddSection("ESP Box")

    espSection:AddToggle("EspPlayers", { Title = "ESP Jugadores", Default = true }):OnChanged(function(v) S.espPlayers = v end)
    espSection:AddToggle("EspEnemies", { Title = "ESP Enemigos", Default = false }):OnChanged(function(v) S.espEnemies = v end)
    espSection:Add
