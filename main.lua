local p=game:GetService("Players") local l=p.LocalPlayer local r=game:GetService("RunService") local u=game:GetService("UserInputService") local w=game:GetService("Workspace") local h=game:GetService("HttpService") local s=game:GetService("StarterGui")
local K="https://acusarick-key-vault.base44.app/api/keys/validate" local B="https://t.me/rickminiacusa_bot" local D="https://discord.gg/nuPGeTcs9" local W1="https://whatsapp.com/channel/0029Vb8ti5G8aKvDsq1m0n1T" local W2="https://whatsapp.com/channel/0029VbE8C48G8l5NGkKOkZ2f"
local function req(u2,d) local q=request or http_request or (syn and syn.request) or (fluxus and fluxus.request) if not q then return false end local o,x=pcall(function() return q({Url=u2,Method="POST",Headers={["Content-Type"]="application/json"},Body=h:JSONEncode(d)}) end) if o and x then local b=x.Body or x.body if not b then return false end local j=h:JSONDecode(b) return j.valid or j.success or j.status=="ok" or j.authorized or j.ok end return false end
local function hui() if gethui then local o,g=pcall(gethui) if o and g then return g end end return l:WaitForChild("PlayerGui") end
local function cp(t) pcall(function() setclipboard(t) end) end
local function drag(frame) local dragging, dragInput, dragStart, startPos frame.InputBegan:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = true dragStart = input.Position startPos = frame.Position input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End then dragging = false end end) end end) frame.InputChanged:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then dragInput = input end end) u.InputChanged:Connect(function(input) if input == dragInput and dragging then local delta = input.Position - dragStart frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y) end end) end
local g=Instance.new("ScreenGui") g.Parent=hui() g.ResetOnSpawn=false g.DisplayOrder=999
local f=Instance.new("Frame",g) f.Size=UDim2.new(0,300,0,200) f.Position=UDim2.new(0.5,-150,0.5,-100) f.BackgroundColor3=Color3.fromRGB(15,15,20) Instance.new("UICorner",f).CornerRadius=UDim.new(0,10) Instance.new("UIStroke",f).Color=Color3.fromRGB(255,50,50) drag(f)
local t=Instance.new("TextLabel",f) t.Size=UDim2.new(1,0,0,40) t.BackgroundTransparency=1 t.Text="RICK MODZ" t.TextColor3=Color3.fromRGB(255,50,50) t.Font=Enum.Font.GothamBold t.TextSize=20
local b=Instance.new("TextBox",f) b.Size=UDim2.new(0.8,0,0,35) b.Position=UDim2.new(0.1,0,0.3,0) b.BackgroundColor3=Color3.fromRGB(25,25,35) b.PlaceholderText="Pega tu key..." Instance.new("UICorner",b).CornerRadius=UDim.new(0,5)
local btn=Instance.new("TextButton",f) btn.Size=UDim2.new(0.8,0,0,35) btn.Position=UDim2.new(0.1,0,0.55,0) btn.BackgroundColor3=Color3.fromRGB(255,50,50) btn.Text="Acceder" btn.TextColor3=Color3.new(1,1,1) Instance.new("UICorner",btn).CornerRadius=UDim.new(0,5)
local st=Instance.new("TextLabel",f) st.Size=UDim2.new(1,0,0,20) st.Position=UDim2.new(0,0,0.8,0) st.BackgroundTransparency=1 st.TextColor3=Color3.new(1,1,1) st.TextSize=12
local gk=Instance.new("TextButton",f) gk.Size=UDim2.new(0.8,0,0,25) gk.Position=UDim2.new(0.1,0,0.9,0) gk.BackgroundColor3=Color3.fromRGB(30,30,45) gk.TextColor3=Color3.fromRGB(100,200,255) gk.Text="Obtener Key (Telegram)" gk.TextSize=12 Instance.new("UICorner",gk).CornerRadius=UDim.new(0,5)
gk.MouseButton1Click:Connect(function() cp(B) st.Text="Copiado" end)

btn.MouseButton1Click:Connect(function()
    st.Text="Validando..." task.spawn(function()
        if req(K,{key=b.Text}) then
            st.Text="OK" _G.RickKeyTime = os.time() task.wait(0.5) g:Destroy()
            local g2=Instance.new("ScreenGui") g2.Parent=hui() g2.ResetOnSpawn=false g2.DisplayOrder=998
            local fb=Instance.new("ImageButton",g2) fb.Size=UDim2.new(0,60,0,60) fb.Position=UDim2.new(0,20,0.5,-30) fb.BackgroundTransparency=1 fb.Image="rbxassetid://1827609663" fb.Visible=false Instance.new("UICorner",fb).CornerRadius=UDim.new(1,0) local fbs=Instance.new("UIStroke",fb) fbs.Color=Color3.fromRGB(255,50,50) fbs.Thickness=2 drag(fb)
            local m=Instance.new("Frame",g2) m.Size=UDim2.new(0,320,0,400) m.Position=UDim2.new(0.5,-160,0.5,-200) m.BackgroundColor3=Color3.fromRGB(10,10,15) Instance.new("UICorner",m).CornerRadius=UDim.new(0,10) Instance.new("UIStroke",m).Color=Color3.fromRGB(255,50,50) drag(m)
            local ti=Instance.new("TextLabel",m) ti.Size=UDim2.new(1,0,0,40) ti.BackgroundTransparency=1 ti.Text="RICK MODZ" ti.TextColor3=Color3.fromRGB(255,50,50) ti.Font=Enum.Font.GothamBold ti.TextSize=20
            local timeLbl=Instance.new("TextLabel",m) timeLbl.Size=UDim2.new(0,100,0,20) timeLbl.Position=UDim2.new(0,10,0,35) timeLbl.BackgroundTransparency=1 timeLbl.Text="Key: 24h 0m" timeLbl.TextColor3=Color3.fromRGB(100,255,100) timeLbl.Font=Enum.Font.Gotham timeLbl.TextSize=11 timeLbl.TextXAlignment=Enum.TextXAlignment.Left
            local x=Instance.new("TextButton",m) x.Size=UDim2.new(0,30,0,30) x.Position=UDim2.new(1,-35,0,5) x.BackgroundColor3=Color3.fromRGB(200,30,30) x.Text="X" x.TextColor3=Color3.new(1,1,1) x.Font=Enum.Font.GothamBold Instance.new("UICorner",x).CornerRadius=UDim.new(0,5)
            x.MouseButton1Click:Connect(function() m.Visible=false fb.Visible=true end) fb.MouseButton1Click:Connect(function() m.Visible=true fb.Visible=false end)
            
            local sc=Instance.new("ScrollingFrame",m) sc.Size=UDim2.new(1,-20,1,-65) sc.Position=UDim2.new(0,10,0,60) sc.BackgroundTransparency=1 sc.AutomaticCanvasSize=Enum.AutomaticSize.Y sc.ScrollBarThickness=3 Instance.new("UIListLayout",sc).Padding=UDim.new(0,6)
            local S={aimbot=false,silentAim=false,autoShoot=false,espP=false,espN=false,aimFOV=150,aimSmooth=0.2,aimPart="Head",wallCheck=false,teamCheck=true,names=true,health=true,dist=true,maxDist=1000,speed=16,jump=50,fly=false,noclip=false,espC1=Color3.fromRGB(255,0,0),espC2=Color3.fromRGB(0,255,0),legit=false}
            local target,npc,esp,aiming=nil,{},{},false

            local sec=function(t) local l2=Instance.new("TextLabel",sc) l2.Size=UDim2.new(1,0,0,22) l2.BackgroundTransparency=1 l2.Text=t l2.TextColor3=Color3.fromRGB(255,50,50) l2.Font=Enum.Font.GothamBold l2.TextSize=13 l2.TextXAlignment=Enum.TextXAlignment.Left end
            local tg=function(n,fl,cb) local b2=Instance.new("TextButton",sc) b2.Size=UDim2.new(1,0,0,30) b2.BackgroundColor3=Color3.fromRGB(20,20,30) b2.Text="  "..n b2.TextColor3=S[fl] and Color3.fromRGB(0,255,0) or Color3.fromRGB(200,200,200) b2.TextXAlignment=Enum.TextXAlignment.Left b2.Font=Enum.Font.Gotham b2.TextSize=12 Instance.new("UICorner",b2).CornerRadius=UDim.new(0,5) b2.MouseButton1Click:Connect(function() S[fl]=not S[fl] b2.TextColor3=S[fl] and Color3.fromRGB(0,255,0) or Color3.fromRGB(200,200,200) if cb then cb(S[fl]) end end) end
            local sl=function(n,fl,mi,ma,cb) local c=Instance.new("Frame",sc) c.Size=UDim2.new(1,0,0,35) c.BackgroundTransparency=1 local l2=Instance.new("TextLabel",c) l2.Size=UDim2.new(1,0,0,15) l2.BackgroundTransparency=1 l2.Text=n..": "..S[fl] l2.TextColor3=Color3.new(1,1,1) l2.Font=Enum.Font.Gotham l2.TextSize=12 l2.TextXAlignment=Enum.TextXAlignment.Left local b2=Instance.new("Frame",c) b2.Size=UDim2.new(1,0,0,10) b2.Position=UDim2.new(0,0,0,20) b2.BackgroundColor3=Color3.fromRGB(30,30,45) Instance.new("UICorner",b2).CornerRadius=UDim.new(1,0) local fi=Instance.new("Frame",b2) fi.Size=UDim2.new((S[fl]-mi)/(ma-mi),0,1,0) fi.BackgroundColor3=Color3.fromRGB(255,50,50) Instance.new("UICorner",fi).CornerRadius=UDim.new(1,0) b2.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then local p2=math.clamp((i.Position.X-b2.AbsolutePosition.X)/b2.AbsoluteSize.X,0,1) local v=math.floor(mi+(ma-mi)*p2) fi.Size=UDim2.new(p2,0,1,0) l2.Text=n..": "..v S[fl]=v if cb then cb(v) end end end) end
            local opt=function(n,fl,options) local row=Instance.new("Frame",sc) row.Size=UDim2.new(1,0,0,55) row.BackgroundTransparency=1 local l2=Instance.new("TextLabel",row) l2.Size=UDim2.new(1,0,0,15) l2.BackgroundTransparency=1 l2.Text=n l2.TextColor3=Color3.new(1,1,1) l2.Font=Enum.Font.Gotham l2.TextSize=12 l2.TextXAlignment=Enum.TextXAlignment.Left local hb=Instance.new("Frame",row) hb.Size=UDim2.new(1,0,0,30) hb.Position=UDim2.new(0,0,0,20) hb.BackgroundTransparency=1 local hl=Instance.new("UIListLayout",hb) hl.FillDirection=Enum.FillDirection.Horizontal hl.Padding=UDim.new(0,5) for _,o in ipairs(options) do local btn=Instance.new("TextButton",hb) btn.Size=UDim2.new(0,60,1,0) btn.BackgroundColor3=S[fl]==o[1] and Color3.fromRGB(255,50,50) or Color3.fromRGB(30,30,45) btn.Text=o[2] btn.TextColor3=Color3.new(1,1,1) btn.Font=Enum.Font.Gotham btn.TextSize=11 Instance.new("UICorner",btn).CornerRadius=UDim.new(0,5) btn.MouseButton1Click:Connect(function() S[fl]=o[1] for _,c2 in ipairs(hb:GetChildren()) do if c2:IsA("TextButton") then c2.BackgroundColor3=Color3.fromRGB(30,30,45) end end btn.BackgroundColor3=Color3.fromRGB(255,50,50) end) end end

            sec("ANTI-SOSPECHA") tg("Modo Legit (Anti-Ban)","legit")
            sec("AIMBOT") tg("Activar Aimbot","aimbot") tg("Silent Aim","silentAim") tg("Auto Disparo","autoShoot") tg("Team Check","teamCheck") tg("Wall Check","wallCheck") opt("Parte Objetivo","aimPart",{{"Head","Head"},{"HumanoidRootPart","HRP"},{"Torso","Torso"}}) sl("FOV","aimFOV",30,500) sl("Suavizado x100","aimSmooth",1,100)
            sec("ESP") tg("ESP Jugadores","espP") tg("ESP NPCs","espN") tg("Nombres","names") tg("Vida","health") tg("Distancia","dist") sl("Distancia Máx","maxDist",100,5000) opt("Color Jugador","espC1",{{Color3.fromRGB(255,0,0),"Rojo"},{Color3.fromRGB(0,255,0),"Verde"},{Color3.fromRGB(0,150,255),"Azul"},{Color3.fromRGB(255,255,0),"Amarillo"}}) opt("Color NPC","espC2",{{Color3.fromRGB(255,0,0),"Rojo"},{Color3.fromRGB(0,255,0),"Verde"},{Color3.fromRGB(255,0,255),"Rosa"},{Color3.fromRGB(255,150,0),"Naranja"}})
            sec("SPEED") sl("WalkSpeed","speed",16,500) sl("JumpPower","jump",50,500) tg("Fly","fly",function(v) if v then local hr=l.Character and l.Character:FindFirstChild("HumanoidRootPart") if hr then local bv=Instance.new("BodyVelocity",hr) bv.MaxForce=Vector3.new(9e9,9e9,9e9) local bg=Instance.new("BodyGyro",hr) bg.MaxTorque=Vector3.new(9e9,9e9,9e9) bg.P=9e4 task.spawn(function() while S.fly and bv and bg do local c=w.CurrentCamera local dir=Vector3.zero if u:IsKeyDown(Enum.KeyCode.W) then dir+=c.CFrame.LookVector end if u:IsKeyDown(Enum.KeyCode.S) then dir-=c.CFrame.LookVector end if u:IsKeyDown(Enum.KeyCode.A) then dir-=c.CFrame.RightVector end if u:IsKeyDown(Enum.KeyCode.D) then dir+=c.CFrame.RightVector end if u:IsKeyDown(Enum.KeyCode.Space) then dir+=Vector3.yAxis end if u:IsKeyDown(Enum.KeyCode.LeftControl) then dir-=Vector3.yAxis end bv.Velocity=dir.Magnitude>0 and dir.Unit*S.speed or Vector3.zero bg.CFrame=c.CFrame task.wait() end if bv then bv:Destroy() end if bg then bg:Destroy() end end) end end end) tg("Noclip","noclip")
            sec("ENLACES") local function ln(n,url) local b2=Instance.new("TextButton",sc) b2.Size=UDim2.new(1,0,0,30) b2.BackgroundColor3=Color3.fromRGB(30,30,45) b2.Text="Link: "..n b2.TextColor3=Color3.fromRGB(100,200,255) b2.Font=Enum.Font.GothamBold b2.TextSize=12 Instance.new("UICorner",b2).CornerRadius=UDim.new(0,5) b2.MouseButton1Click:Connect(function() cp(url) end) end ln("Discord",D) ln("WhatsApp 1",W1) ln("WhatsApp 2",W2)

            local hrp=function() local c=l.Character return c and c:FindFirstChild("HumanoidRootPart") end
            
            pcall(function()
                local old
                old=hookmetamethod(game,"__namecall",function(self,...)
                    local me=getnamecallmethod()
                    if me=="Kick" and self==l then return end
                    if S.silentAim and target and target.Parent then
                        if me=="Raycast" and self==w then
                            local a={...}
                            if typeof(a[1])=="Vector3" and typeof(a[2])=="Vector3" then
                                a[2]=(target.Position-a[1]).Unit*a[2].Magnitude
                                return old(self,table.unpack(a))
                            end
                        end
                    end
                    return old(self,...)
                end)
            end)

            u.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton2 then aiming=true end end)
            u.InputEnded:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton2 then aiming=false end end)

            task.spawn(function() while task.wait(1) do local elapsed=os.time()-(_G.RickKeyTime or os.time()) local left=math.max(0, 86400 - elapsed) local hh=math.floor(left/3600) local mm=math.floor((left%3600)/60) timeLbl.Text=string.format("Key: %dh %dm",hh,mm) if left<=0 then timeLbl.TextColor3=Color3.fromRGB(255,50,50) end end end)
            
            task.spawn(function()
                while task.wait(0.1) do
                    local ch=l.Character
                    if ch then
                        local hum=ch:FindFirstChildOfClass("Humanoid")
                        if hum then
                            if S.legit then hum.WalkSpeed=math.clamp(S.speed, 16, 20) hum.JumpPower=math.clamp(S.jump, 50, 50) else hum.WalkSpeed=S.speed hum.JumpPower=S.jump end
                            hum.UseJumpPower=true
                        end
                        if S.noclip then for _,v2 in ipairs(ch:GetDescendants()) do if v2:IsA("BasePart") and v2.CanCollide then v2.CanCollide=false end end end
                    end
                end
            end)

            r.RenderStepped:Connect(function()
                local c=w.CurrentCamera local h2=hrp()
                if not c or not h2 or not (S.aimbot or S.silentAim) then return end
                local ce=Vector2.new(c.ViewportSize.X/2,c.ViewportSize.Y/2) local be,bt=nil,S.aimFOV
                local function con(ch)
                    if not ch or not ch.Parent then return end
                    local hu=ch:FindFirstChildOfClass("Humanoid") if not hu or hu.Health<=0 then return end
                    if S.teamCheck and l.Team then local pl=p:GetPlayerFromCharacter(ch) if pl and pl.Team==l.Team then return end end
                    local pa=ch:FindFirstChild(S.aimPart) or ch:FindFirstChild("HumanoidRootPart") if not pa then return end
                    if S.wallCheck then local rp=RaycastParams.new() rp.FilterDescendantsInstances={ch,l.Character} rp.FilterType=Enum.RaycastFilterType.Exclude if w:Raycast(c.CFrame.Position,pa.Position-c.CFrame.Position,rp) then return end end
                    local sp,on=c:WorldToViewportPoint(pa.Position)
                    if on and sp.Z>0 then local d=(Vector2.new(sp.X,sp.Y)-ce).Magnitude if d<bt then be,bt=pa,d end end
                end
                for _,pl in ipairs(p:GetPlayers()) do if pl~=l then con(pl.Character) end end
                for _,n in ipairs(npc) do con(n) end
                target=be
                if be and S.aimbot and aiming then local spd=S.legit and (S.aimSmooth/200) or (S.aimSmooth/100) c.CFrame=c.CFrame:Lerp(CFrame.new(c.CFrame.Position,be.Position), spd) end
            end)

            task.spawn(function()
                while task.wait(1) do
                    if not (S.espN or S.silentAim) then npc={} continue end
                    local ls={}
                    for _,mo in ipairs(w:GetChildren()) do
                        if mo:IsA("Model") then local hu=mo:FindFirstChildOfClass("Humanoid") local h3=mo:FindFirstChild("HumanoidRootPart") if hu and h3 and hu.Health>0 and not p:GetPlayerFromCharacter(mo) then table.insert(ls,mo) end end
                    end
                    npc=ls
                end
            end)

            task.spawn(function()
                while task.wait(0.1) do
                    if S.silentAim and S.autoShoot and target and target.Parent then
                        local ch=l.Character if ch then local to=ch:FindFirstChildWhichIsA("Tool") if to then pcall(function() to:Activate() end) end end
                    end
                end
            end)

            r.RenderStepped:Connect(function()
                local h2=hrp() if not h2 then return end
                local function cl(ch)
                    if not esp[ch] then return end
                    local he=ch:FindFirstChild("Head") if he and he:FindFirstChild("E") then he.E:Destroy() end
                    if ch:FindFirstChild("H") then ch.H:Destroy() end esp[ch]=nil
                end
                local function up(ch,isN)
                    local he=ch:FindFirstChild("Head") or ch:FindFirstChild("HumanoidRootPart") local hu=ch:FindFirstChildOfClass("Humanoid") local hr=ch:FindFirstChild("HumanoidRootPart")
                    if not he or not hu or hu.Health<=0 then cl(ch) return end
                    if hr and (hr.Position-h2.Position).Magnitude>S.maxDist then cl(ch) return end
                    local color=isN and S.espC2 or S.espC1
                    if not esp[ch] then
                        local bb=Instance.new("BillboardGui",he) bb.Name="E" bb.Size=UDim2.new(0,100,0,50) bb.AlwaysOnTop=true
                        local n=Instance.new("TextLabel",bb) n.Name="N" n.Size=UDim2.new(1,0,0.4,0) n.BackgroundTransparency=1 n.Text=ch.Name n.TextColor3=color n.TextStrokeTransparency=0 n.Font=Enum.Font.GothamBold n.TextSize=14
                        local hb=Instance.new("Frame",bb) hb.Name="HB" hb.Size=UDim2.new(1,0,0.2,0) hb.Position=UDim2.new(0,0,0.4,0) hb.BackgroundColor3=Color3.new(0,0,0) hb.BorderSizePixel=0
                        local hc=Instance.new("Frame",hb) hc.Name="HC" hc.Size=UDim2.new(1,0,1,0) hc.BackgroundColor3=Color3.new(0,255,0)
                        local d=Instance.new("TextLabel",bb) d.Name="D" d.Size=UDim2.new(1,0,0.4,0) d.Position=UDim2.new(0,0,0.6,0) d.BackgroundTransparency=1 d.Text="0m" d.TextColor3=color d.TextStrokeTransparency=0 d.Font=Enum.Font.Gotham d.TextSize=12
                        local hl=Instance.new("Highlight",ch) hl.Name="H" hl.FillColor=color hl.FillTransparency=0.5 hl.OutlineColor=color
                        esp[ch]=true
                    end
                    local bb=he:FindFirstChild("E") local hl=ch:FindFirstChild("H")
                    if bb and hl then
                        bb.N.Visible=S.names bb.N.TextColor3=color bb.HB.Visible=S.health bb.D.Visible=S.dist bb.D.TextColor3=color bb.D.Text=math.floor((hr.Position-h2.Position).Magnitude).."m"
                        local pc=math.clamp(hu.Health/math.max(hu.MaxHealth,1),0,1) bb.HB.HC.Size=UDim2.new(pc,0,1,0) bb.HB.HC.BackgroundColor3=Color3.fromRGB(255*(1-pc),255*pc,0)
                        hl.FillColor=color hl.OutlineColor=color
                    end
                end
                for ch in pairs(esp) do if not ch.Parent then cl(ch) end end
                if S.espP then for _,pl in ipairs(p:GetPlayers()) do if pl~=l and pl.Character then up(pl.Character,false) end end end
                if S.espN then for _,n in ipairs(npc) do up(n,true) end end
            end)
        else
            st.Text="Invalida"
        end
    end)
end)
