--[[
    RICK MODZ — Aimbot + ESP Box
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
-- KEY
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
    f.Size = UDim2.new(0, 400, 0, 280)
    f.Position = UDim2.new(0.5, -200, 0.5, -140)
    f.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
    f.BorderSizePixel = 0
    Instance.new("UICorner", f).CornerRadius = UDim.new(0, 10)
    local s = Instance.new("UIStroke", f); s.Color = Color3.fromRGB(255, 50, 50); s.Thickness = 2

    local title = Instance.new("TextLabel", f)
    title.Size = UDim2.new(1, 0, 0, 55); title.BackgroundTransparency = 1
    title.Text = "RICK MODZ"; title.TextColor3 = Color3.fromRGB(255, 50, 50)
    title.Font = Enum.Font.GothamBold; title.TextScaled = true

    local sub = Instance.new("TextLabel", f)
    sub.Size = UDim2.new(1, 0, 0, 22); sub.Position = UDim2.new(0, 0, 0, 52)
    sub.BackgroundTransparency = 1; sub.Text = "Aimbot + ESP Box"
    sub.TextColor3 = Color3.fromRGB(180, 180, 190); sub.Font = Enum.Font.Gotham; sub.TextSize = 14

    local box = Instance.new("TextBox", f)
    box.Size = UDim2.new(0.85, 0, 0, 42); box.Position = UDim2.new(0.075, 0, 0.33, 0)
    box.BackgroundColor3 = Color3.fromRGB(38, 38, 50); box.TextColor3 = Color3.fromRGB(255, 255, 255)
    box.PlaceholderText = "Pega tu key aquí..."; box.PlaceholderColor3 = Color3.fromRGB(130, 130, 140)
    box.Text = ""; box.ClearTextOnFocus = false; box.Font = Enum.Font.Gotham; box.TextSize = 16
    Instance.new("UICorner", box).CornerRadius = UDim.new(0, 6)

    local btn = Instance.new("TextButton", f)
    btn.Size = UDim2.new(0.45, 0, 0, 42); btn.Position = UDim2.new(0.275, 0, 0.52, 0)
    btn.BackgroundColor3 = Color3.fromRGB(255, 50, 50); btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Text = "Validar"; btn.Font = Enum.Font.GothamBold; btn.TextSize = 16
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)

    local status = Instance.new("TextLabel", f)
    status.Size = UDim2.new(0.9, 0, 0, 25); status.Position = UDim2.new(0.05, 0, 0.72, 0)
    status.BackgroundTransparency = 1; status.Text = ""
    status.TextColor3 = Color3.fromRGB(255, 100, 100); status.Font = Enum.Font.Gotham
    status.TextSize = 12; status.TextWrapped = true

    local getKey = Instance.new("TextButton", f)
    getKey.Size = UDim2.new(0.85, 0, 0, 30); getKey.Position = UDim2.new(0.075, 0, 0.83, 0)
    getKey.BackgroundColor3 = Color3.fromRGB(45, 45, 62); getKey.TextColor3 = Color3.fromRGB(200, 200, 255)
    getKey.Text = "Obtener Key en Telegram"; getKey.Font = Enum.Font.Gotham; getKey.TextSize = 14
    Instance.new("UICorner", getKey).CornerRadius = UDim.new(0, 6)

    getKey.MouseButton1Click:Connect(function()
        copy(KEY_BOT)
        status.Text = "Link copiado."
        status.TextColor3 = Color3.fromRGB(100, 255, 100)
    end)

    btn.MouseButton1Click:Connect(function()
        status.Text = "Validando..."
        status.TextColor3 = Color3.fromRGB(255, 255, 100)
        task.spawn(function()
            local ok, msg = validateKey(box.Text)
            if ok then
                status.Text = "Key correcta."
                status.TextColor3 = Color3.fromRGB(100, 255, 100)
                task.wait(0.4); gui:Destroy(); onSuccess()
            else
                status.Text = "Error: " .. tostring(msg)
                status.TextColor3 = Color3.fromRGB(255, 100, 100)
                log("Key inválida: " .. tostring(msg))
            end
        end)
    end)
end

-- ============================================================
-- MENÚ
-- ============================================================
local function startMenu()
    local Rayfield = loadstring(game:HttpGet(
        "https://raw.githubusercontent.com/shlexware/Rayfield/main/source", true))()

    local Players          = game:GetService("Players")
    local RunService       = game:GetService("RunService")
    local UserInputService = game:GetService("UserInputService")
    local Workspace        = game:GetService("Workspace")

    local LocalPlayer = Players.LocalPlayer
    local Camera      = Workspace.CurrentCamera

    if not Drawing then
        log("Executor sin Drawing API. ESP Box no funcionará.")
        return
    end

    -- ---------- Estado ----------
    local S = {
        aimbot = false,
        aimKey = Enum.UserInputType.MouseButton2,
        aimMode = "Enemigos",
        aimPart = "Head",
        aimFOV = 150,
        aimSmooth = 0.25,
        showFOV = true,
        espPlayers = true,
        espEnemies = true,
        espNames = true,
        espHealth = true,
        espDistance = true,
        espMaxDist = 2000,
        espColorPlayers = Color3.fromRGB(0, 200, 255),
        espColorEnemies = Color3.fromRGB(255, 60, 60),
    }

    local aiming = false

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
                if hum and hrp and hum.Health > 0 then
                    table.insert(list, m)
                end
            end
        end
        return list
    end

    local function getTargets()
        local t = {}
        if S.aimMode == "Jugadores" then
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr ~= LocalPlayer and plr.Character then
                    local hum = plr.Character:FindFirstChildOfClass("Humanoid")
                    if hum and hum.Health > 0 then table.insert(t, plr.Character) end
                end
            end
        else
            for _, m in ipairs(getEnemies()) do table.insert(t, m) end
        end
        return t
    end

    -- ---------- FOV Circle ----------
    local fovCircle = Drawing.new("Circle")
    fovCircle.Thickness = 1.5
    fovCircle.NumSides = 64
    fovCircle.Color = Color3.fromRGB(255, 255, 255)
    fovCircle.Filled = false
    fovCircle.Transparency = 1
    fovCircle.Visible = false

    -- ---------- Aimbot ----------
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
        if input.UserInputType == S.aimKey then aiming = true end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == S.aimKey then aiming = false end
    end)

    RunService.RenderStepped:Connect(function()
        if S.showFOV and S.aimbot then
            fovCircle.Position = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
            fovCircle.Radius = S.aimFOV
            fovCircle.Visible = true
        else
            fovCircle.Visible = false
        end

        if not S.aimbot or not aiming then return end
        local target = getAimbotTarget()
        if not target then return end
        local desired = CFrame.new(Camera.CFrame.Position, target.Position)
        Camera.CFrame = Camera.CFrame:Lerp(desired, S.aimSmooth)
    end)

    -- ---------- ESP Box ----------
    local espPool = {}

    local function newDrawing(class)
        local ok, d = pcall(function() return Drawing.new(class) end)
        return ok and d or nil
    end

    local function createEspFor(char)
        if not char or espPool[char] then return end
        local box  = newDrawing("Square")
        local name = newDrawing("Text")
        local hBg  = newDrawing("Line")
        local hFg  = newDrawing("Line")
        local dist = newDrawing("Text")
        if not box then return end

        box.Thickness = 1.5
        box.Filled = false
        box.Transparency = 1

        name.Center = true
        name.Outline = true
        name.Size = 14
        name.Font = 2

        hBg.Thickness = 4
        hFg.Thickness = 4

        dist.Center = true
        dist.Outline = true
        dist.Size = 12
        dist.Font = 2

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
            e.box.Visible = false; e.name.Visible = false
            e.hBg.Visible = false; e.hFg.Visible = false; e.dist.Visible = false
            return
        end

        local distance = (hrp.Position - myHrp.Position).Magnitude
        if distance > S.espMaxDist then
            e.box.Visible = false; e.name.Visible = false
            e.hBg.Visible = false; e.hFg.Visible = false; e.dist.Visible = false
            return
        end

        local topWorld = (head.CFrame * CFrame.new(0, 0.5, 0)).Position
        local botWorld = (hrp.CFrame * CFrame.new(0, -3, 0)).Position
        local topP, onTop = Camera:WorldToViewportPoint(topWorld)
        local botP, onBot = Camera:WorldToViewportPoint(botWorld)

        if not (onTop and onBot) or topP.Z <= 0 or botP.Z <= 0 then
            e.box.Visible = false; e.name.Visible = false
            e.hBg.Visible = false; e.hFg.Visible = false; e.dist.Visible = false
            return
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
        else
            e.name.Visible = false
        end

        if S.espHealth then
            local pct = math.clamp(hum.Health / hum.MaxHealth, 0, 1)
            local barX = x - 6
            local barTop = y
            local barBot = y + height
            e.hBg.From = Vector2.new(barX, barTop)
            e.hBg.To   = Vector2.new(barX, barBot)
            e.hBg.Color = Color3.fromRGB(0, 0, 0)
            e.hBg.Visible = true

            e.hFg.From = Vector2.new(barX, barBot - height * pct)
            e.hFg.To   = Vector2.new(barX, barBot)
            e.hFg.Color = Color3.fromRGB(255 * (1 - pct), 255 * pct, 0)
            e.hFg.Visible = true
        else
            e.hBg.Visible = false; e.hFg.Visible = false
        end

        if S.espDistance then
            e.dist.Text = string.format("%d m", math.floor(distance))
            e.dist.Color = color
            e.dist.Position = Vector2.new(botP.X, botP.Y + 4)
            e.dist.Visible = true
        else
            e.dist.Visible = false
        end
    end

    local function refreshEspPool()
        local wanted = {}
        if S.espPlayers then
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr ~= LocalPlayer and plr.Character then
                    wanted[plr.Character] = false
                end
            end
        end
        if S.espEnemies then
            for _, m in ipairs(getEnemies()) do
                wanted[m] = true
            end
        end

        for char in pairs(espPool) do
            if not wanted[char] then removeEspFor(char) end
        end
        for char in pairs(wanted) do createEspFor(char) end
    end

    RunService.RenderStepped:Connect(function()
        if not (S.espPlayers or S.espEnemies) then
            clearAllEsp(); return
        end
        if tick() - (refreshEspPool._last or 0) > 0.5 then
            refreshEspPool._last = tick()
            refreshEspPool()
        end
        for char, _ in pairs(espPool) do
            local isEnemy = S.espEnemies and char.Parent == Workspace:FindFirstChild("Enemies")
            if S.espPlayers then
                local plr = Players:GetPlayerFromCharacter(char)
                if plr and plr ~= LocalPlayer then isEnemy = false end
            end
            updateEspFor(char, isEnemy)
        end
    end)

    -- ---------- UI ----------
    local Window = Rayfield:CreateWindow({
        Name = "RICK MODZ | Aimbot + ESP",
        LoadingTitle = "RICK MODZ",
        LoadingSubtitle = "Aimbot + ESP Box",
        Theme = "DarkBlue",
        ToggleUIKeybind = Enum.KeyCode.RightShift,
    })

    local tabAim = Window:CreateTab("🎯 Aimbot", nil)
    tabAim:CreateToggle({ Name = "Aimbot", CurrentValue = false, Callback = function(v) S.aimbot = v end })
    tabAim:CreateDropdown({
        Name = "Modo", Options = { "Enemigos", "Jugadores" }, CurrentOption = { "Enemigos" },
        MultipleOptions = false, Callback = function(o) S.aimMode = type(o) == "table" and o[1] or o end,
    })
    tabAim:CreateDropdown({
        Name = "Parte objetivo", Options = { "Head", "HumanoidRootPart", "UpperTorso" }, CurrentOption = { "Head" },
        MultipleOptions = false, Callback = function(o) S.aimPart = type(o) == "table" and o[1] or o end,
    })
    tabAim:CreateSlider({ Name = "FOV", Range = { 20, 800 }, Increment = 5, CurrentValue = 150, Callback = function(v) S.aimFOV = v end })
    tabAim:CreateSlider({ Name = "Suavidad (aim)", Range = { 0.05, 1 }, Increment = 0.05, CurrentValue = 0.25, Callback = function(v) S.aimSmooth = v end })
    tabAim:CreateToggle({ Name = "Mostrar FOV", CurrentValue = true, Callback = function(v) S.showFOV = v end })
    tabAim:CreateToggle({
        Name = "Aim con clic derecho", CurrentValue = true,
        Callback = function(v) S.aimKey = v and Enum.UserInputType.MouseButton2 or Enum.UserInputType.MouseButton1 end,
    })

    local tabEsp = Window:CreateTab("📦 ESP Box", nil)
    tabEsp:CreateToggle({ Name = "ESP Jugadores", CurrentValue = true, Callback = function(v) S.espPlayers = v end })
    tabEsp:CreateToggle({ Name = "ESP Enemigos", CurrentValue = true, Callback = function(v) S.espEnemies = v end })
    tabEsp:CreateToggle({ Name = "Mostrar Nombre", CurrentValue = true, Callback = function(v) S.espNames = v end })
    tabEsp:CreateToggle({ Name = "Mostrar Vida", CurrentValue = true, Callback = function(v) S.espHealth = v end })
    tabEsp:CreateToggle({ Name = "Mostrar Distancia", CurrentValue = true, Callback = function(v) S.espDistance = v end })
    tabEsp:CreateSlider({ Name = "Distancia máxima", Range = { 100, 5000 }, Increment = 100, CurrentValue = 2000, Suffix = " m", Callback = function(v) S.espMaxDist = v end })
    tabEsp:CreateButton({ Name = "Color Jugadores (azul)", Callback = function() S.espColorPlayers = Color3.fromRGB(0, 200, 255) end })
    tabEsp:CreateButton({ Name = "Color Enemigos (rojo)", Callback = function() S.espColorEnemies = Color3.fromRGB(255, 60, 60) end })

    local tabLinks = Window:CreateTab("🔗 Links", nil)
    tabLinks:CreateButton({ Name = "Copiar bot de Keys", Callback = function() copy(KEY_BOT) end })
    tabLinks:CreateButton({ Name = "Copiar Canal 1", Callback = function() copy(UPDATE_CHANNEL_1) end })
    tabLinks:CreateButton({ Name = "Copiar Canal 2", Callback = function() copy(UPDATE_CHANNEL_2) end })

    Rayfield:Notify({
        Title = "RICK MODZ",
        Content = "Aimbot + ESP Box cargado.",
        Duration = 4,
    })
end

showKeyUI(startMenu)
