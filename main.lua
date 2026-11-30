local p=game:GetService("Players") local l=p.LocalPlayer local r=game:GetService("RunService") local u=game:GetService("UserInputService") local w=game:GetService("Workspace") local h=game:GetService("HttpService") local s=game:GetService("StarterGui")
local K="https://acusarick-key-vault.base44.app/api/keys/validate" local B="https://t.me/rickminiacusa_bot" local D="https://discord.gg/nuPGeTcs9" local W1="https://whatsapp.com/channel/0029Vb8ti5G8aKvDsq1m0n1T" local W2="https://whatsapp.com/channel/0029VbE8C48G8l5NGkKOkZ2f"
función local req(u2,d) local q=request o http_request o (syn y syn.request) o (fluxus y fluxus.request) si no q entonces devolver falso fin local o,x=pcall(function() devolver q({Url=u2,Method="POST",Headers={["Content-Type"]="application/json"},Body=h:JSONEncode(d)}) fin) si oyx entonces local b=x.Body o x.body si no b entonces devolver falso fin local j=h:JSONDecode(b) devolver j.valid o j.success o j.status=="ok" o j.authorized o j.ok fin devolver falso fin
función local hui() si gethui entonces local o,g=pcall(gethui) si oyg entonces devolver g fin fin devolver l:WaitForChild("PlayerGui") fin
función local cp(t) pcall(función() setclipboard(t) fin) fin
función local drag(frame) local dragging, dragInput, dragStart, startPos frame.InputBegan:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = true dragStart = input.Position startPos = frame.Position input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End then dragging = false end end) end end) frame.InputChanged:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then dragInput = input end end) u.InputChanged:Connect(function(input) if input == dragInput and dragging then local delta = input.Position - dragStart frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y) end end) end
local g=Instance.new("ScreenGui") g.Parent=hui() g.ResetOnSpawn=false g.DisplayOrder=999
local f=Instance.new("Frame",g) f.Size=UDim2.new(0,300,0,200) f.Position=UDim2.new(0.5,-150,0.5,-100) f.BackgroundColor3=Color3.fromRGB(15,15,20) Instance.new("UICorner",f).CornerRadius=UDim.new(0,10) Instance.new("UIStroke",f).Color=Color3.fromRGB(255,50,50) drag(f)
local t=Instance.new("TextLabel",f) t.Size=UDim2.new(1,0,0,40) t.BackgroundTransparency=1 t.Text="RICK MODZ" t.TextColor3=Color3.fromRGB(255,50,50) t.Font=Enum.Font.GothamBold t.TextSize=20
local b=Instance.new("TextBox",f) b.Size=UDim2.new(0.8,0,0,35) b.Position=UDim2.new(0.1,0,0.3,0) b.BackgroundColor3=Color3.fromRGB(25,25,35) b.PlaceholderText="Pega tu key..." Instance.new("UICorner",b).CornerRadius=UDim.new(0,5)
local btn=Instance.new("TextButton",f) btn.Size=UDim2.new(0.8,0,0,35) btn.Position=UDim2.new(0.1,0,0.55,0) btn.BackgroundColor3=Color3.fromRGB(255,50,50) btn.Text="Acceder" btn.TextColor3=Color3.new(1,1,1) Instance.new("UICorner",btn).CornerRadius=UDim.new(0,5)
local st=Instance.new("TextLabel",f) st.Size=UDim2.new(1,0,0,20) st.Position=UDim2.new(0,0,0.8,0) st.BackgroundTransparency=1 st.TextColor3=Color3.new(1,1,1) st.TextSize=12
local gk=Instance.new("TextButton",f) gk.Size=UDim2.new(0.8,0,0,25) gk.Position=UDim2.new(0.1,0,0.9,0) gk.BackgroundColor3=Color3.fromRGB(30,30,45) gk.TextColor3=Color3.fromRGB(100,200,255) gk.Text="Obtener clave (Telegrama)" gk.TextSize=12 Instance.new("UICorner",gk).CornerRadius=UDim.new(0,5)
gk.MouseButton1Click:Connect(function() cp(B) st.Text="Copiado" end)

btn.MouseButton1Click:Connect(function()
    st.Text="Validando..." task.spawn(function()
        si req(K,{key=b.Text}) entonces
            st.Text="OK" _G.RickKeyTime = os.time() task.wait(0.5) g:Destroy()
            local g2=Instance.new("ScreenGui") g2.Parent=hui() g2.ResetOnSpawn=false g2.DisplayOrder=998
            local fb=Instance.new("ImageButton",g2) fb.Size=UDim2.new(0,60,0,60) fb.Position=UDim2.new(0,20,0.5,-30) fb.BackgroundTransparency=1 fb.Image="rbxassetid://1827609663" fb.Visible=false Instance.new("UICorner",fb).CornerRadius=UDim.new(1,0) local fbs=Instance.new("UIStroke",fb) fbs.Color=Color3.fromRGB(255,50,50) fbs.Thickness=2 drag(fb)
            local m=Instance.new("Frame",g2) m.Size=UDim2.new(0,320,0,400) m.Position=UDim2.new(0.5,-160,0.5,-200) m.BackgroundColor3=Color3.fromRGB(10,10,15) Instance.new("UICorner",m).CornerRadius=UDim.new(0,10) Instance.new("UIStroke",m).Color=Color3.fromRGB(255,50,50) drag(m)
            local ti=Instance.new("TextLabel",m) ti.Size=UDim2.new(1,0,0,40) ti.BackgroundTransparency=1 ti.Text="RICK MODZ" ti.TextColor3=Color3.fromRGB(255,50,50) ti.Font=Enum.Font.GothamBold ti.TextSize=20
            local timeLbl=Instance.new("TextLabel",m) timeLbl.Size=UDim2.new(0,100,0,20) timeLbl.Position=UDim2.new(0,10,0,35) timeLbl.BackgroundTransparency=1 timeLbl.Text="Clave: 24h 0m" timeLbl.TextColor3=Color3.fromRGB(100,255,100) timeLbl.Font=Enum.Font.Gotham timeLbl.TextSize=11 timeLbl.TextXAlignment=Enum.TextXAlignment.Left
            local x=Instance.new("TextButton",m) x.Size=UDim2.new(0,30,0,30) x.Position=UDim2.new(1,-35,0,5) x.BackgroundColor3=Color3.fromRGB(200,30,30) x.Text="X" x.TextColor3=Color3.new(1,1,1) x.Font=Enum.Font.GothamBold Instance.new("UICorner",x).CornerRadius=UDim.new(0,5)
            x.MouseButton1Click:Connect(function() m.Visible=false fb.Visible=true end) fb.MouseButton1Click:Connect(function() m.Visible=true fb.Visible=false end)
            
            local sc=Instance.new("ScrollingFrame",m) sc.Size=UDim2.new(1,-20,1,-65) sc.Position=UDim2.new(0,10,0,60) sc.BackgroundTransparency=1 sc.AutomaticCanvasSize=Enum.AutomaticSize.Y sc.ScrollBarThickness=3 Instance.new("UIListLayout",sc).Padding=UDim.new(0,6)
            local S={aimbot=false,silentAim=false,autoShoot=false,espP=false,espN=false,aimFOV=150,aimSmooth=0.2,aimPart="Head",wallCheck=false,teamCheck=true,names=true,health=true,dist=true,maxDist=1000,speed=16,jump=50,fly=false,noclip=false,espC1=Color3.fromRGB(255,0,0),espC2=Color3.fromRGB(0,255,0),legit=false}
            objetivo local,npc,esp,apuntando=nil,{},{},falso

            local sec=function(t) local l2=Instance.new("TextLabel",sc) l2.Size=UDim2.new(1,0,0,22) l2.BackgroundTransparency=1 l2.Text=t l2.TextColor3=Color3.fromRGB(255,50,50) l2.Font=Enum.Font.GothamBold l2.TextSize=13 l2.TextXAlignment=Enum.TextXAlignment.Left end
            local tg=function(n,fl,cb) local b2=Instance.new("TextButton",sc) b2.Size=UDim2.new(1,0,0,30) b2.BackgroundColor3=Color3.fromRGB(20,20,30) b2.Text=" "..n b2.TextColor3=S[fl] and Color3.fromRGB(0,255,0) or Color3.fromRGB(200,200,200) b2.TextXAlignment=Enum.TextXAlignment.Left b2.Font=Enum.Font.Gotham b2.TextSize=12 Instance.new("UICorner",b2).CornerRadius=UDim.new(0,5) b2.MouseButton1Click:Connect(function() S[fl]=not S[fl] b2.TextColor3=S[fl] and Color3.fromRGB(0,255,0) o Color3.fromRGB(200,200,200) si cb entonces cb(S[fl]) fin fin) fin
            local sl=function(n,fl,mi,ma,cb) local c=Instance.new("Frame",sc) c.Size=UDim2.new(1,0,0,35) c.BackgroundTransparency=1 local l2=Instance.new("TextLabel",c) l2.Size=UDim2.new(1,0,0,15) l2.BackgroundTransparency=1 l2.Text=n..": "..S[fl] l2.TextColor3=Color3.new(1,1,1) l2.Font=Enum.Font.Gotham l2.TextSize=12 l2.TextXAlignment=Enum.TextXAlignment.Left local b2=Instance.new("Frame",c) b2.Size=UDim2.new(1,0,0,10) b2.Position=UDim2.new(0,0,0,20) b2.BackgroundColor3=Color3.fromRGB(30,30,45) Instance.new("UICorner",b2).CornerRadius=UDim.new(1,0) local fi=Instance.new("Frame",b2) fi.Size=UDim2.new((S[fl]-mi)/(ma-mi),0,1,0) fi.BackgroundColor3=Color3.fromRGB(255,50,50) Instance.new("UICorner",fi).CornerRadius=UDim.new(1,0) b2.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then local p2=math.clamp((i.Position.X-b2.AbsolutePosition.X)/b2.AbsoluteSize.X,0,1) local v=math.floor(mi+(ma-mi)*p2) fi.Size=UDim2.new(p2,0,1,0) l2.Text=n..": "..v S[fl]=v if cb then cb(v) end end end) end
            local opt=function(n,fl,options) local row=Instance.new("Frame",sc) row.Size=UDim2.new(1,0,0,55) row.BackgroundTransparency=1 local l2=Instance.new("TextLabel",row) l2.Size=UDim2.new(1,0,0,15) l2.BackgroundTransparency=1 l2.Text=n l2.TextColor3=Color3.new(1,1,1) l2.Font=Enum.Font.Gotham l2.TextSize=12 l2.TextXAlignment=Enum.TextXAlignment.Left local hb=Instance.new("Frame",row) hb.Size=UDim2.new(1,0,0,30) hb.Position=UDim2.new(0,0,0,20) hb.BackgroundTransparency=1 local hl=Instance.new("UIListLayout",hb) hl.FillDirection=Enum.FillDirection.Horizontal hl.Padding=UDim.new(0,5) for _,o in ipairs(options) do local btn=Instance.new("TextButton",hb) btn.Size=UDim2.new(0,60,1,0) btn.BackgroundColor3=S[fl]==o[1] and Color3.fromRGB(255,50,50) or Color3.fromRGB(30,30,45) btn.Text=o[2] btn.TextColor3=Color3.new(1,1,1) btn.Font=Enum.Font.Gotham btn.TextSize=11 Instance.new("UICorner",btn).CornerRadius=UDim.new(0,5) btn.MouseButton1Click:Connect(function() S[fl]=o[1] for _,c2 in ipairs(hb:GetChildren()) do if c2:IsA("TextButton") then c2.BackgroundColor3=Color3.fromRGB(30,30,45) end end btn.BackgroundColor3=Color3.fromRGB(255,50,50) end) end end

            sec("ANTI-SOSPECHA") tg("Modo Legit (Anti-Ban)","legit")
            sec("AIMBOT") tg("Activar Aimbot","aimbot") tg("Silent Aim","silentAim") tg("Auto Disparo","autoShoot") tg("Team Check","teamCheck") tg("Wall Check","wallCheck") opt("Parte Objetivo","aimPart",{{"Head","Head"},{"HumanoidRootPart","HRP"},{"Torso","Torso"}}) sl("FOV","aimFOV",30,500) sl("Suavizado x100","aimSmooth",1,100)
            sec("ESP") tg("ESP Jugadores","espP") tg("ESP NPCs","espN") tg("Nombres","names") tg("Vida","health") tg("Distancia","dist") sl("Distancia Máx","maxDist",100,5000) opt("Color Jugador","espC1",{{Color3.fromRGB(255,0,0),"Rojo"},{Color3.fromRGB(0,255,0),"Verde"},{Color3.fromRGB(0,150,255),"Azul"},{Color3.fromRGB(255,255,0),"Amarillo"}}) opt("Color NPC","espC2",{{Color3.fromRGB(255,0,0),"Rojo"},{Color3.fromRGB(0,255,0),"Verde"},{Color3.fromRGB(255,0,255),"Rosa"},{Color3.fromRGB(255,150,0),"Naranja"}})
            sec("VELOCIDAD") sl("VelocidadDeCaminata","velocidad",16,500) sl("PotenciaDeSalto","salto",50,500) tg("Volar","volar",function(v) if v then local hr=l.Character and l.Character:FindFirstChild("HumanoidRootPart") if hr then local bv=Instance.new("VelocidadDelCuerpo",hr) bv.MaxForce=Vector3.new(9e9,9e9,9e9) local bg=Instance.new("GiroscopioDelCuerpo",hr) bg.MaxTorque=Vector3.new(9e9,9e9,9e9) bg.P=9e4 task.spawn(function() while S.fly and bv and bg do local c=w.CurrentCamera local dir=Vector3.zero if u:IsKeyDown(Enum.KeyCode.W) entonces dir+=c.CFrame.LookVector fin si u:IsKeyDown(Enum.KeyCode.S) entonces dir-=c.CFrame.LookVector fin si u:IsKeyDown(Enum.KeyCode.A) entonces dir-=c.CFrame.RightVector fin si u:IsKeyDown(Enum.KeyCode.D) entonces dir+=c.CFrame.RightVector fin si u:IsKeyDown(Enum.KeyCode.Space) entonces dir+=Vector3.yAxis fin si u:IsKeyDown(Enum.KeyCode.LeftControl) entonces dir-=Vector3.yAxis fin bv.Velocity=dir.Magnitude>0 y dir.Unit*S.speed o Vector3.zero bg.CFrame=c.CFrame task.wait() fin si bv entonces bv:Destroy() fin si bg entonces bg:Destroy() fin fin) fin fin fin) tg("Noclip","noclip")
            sec("ENLACES") función local ln(n,url) local b2=Instance.new("TextButton",sc) b2.Size=UDim2.new(1,0,0,30) b2.BackgroundColor3=Color3.fromRGB(30,30,45) b2.Text="Link: "..n b2.TextColor3=Color3.fromRGB(100,200,255) b2.Font=Enum.Font.GothamBold b2.TextSize=12 Instance.new("UICorner",b2).CornerRadius=UDim.new(0,5) b2.MouseButton1Click:Connect(function() cp(url) end) end ln("Discord",D) ln("WhatsApp 1",W1) ln("WhatsApp 2",W2)

            local hrp=function() local c=l.Character return c and c:FindFirstChild("HumanoidRootPart") end
            
            pcall(función()
                antiguo local
                antiguo=hookmetamethod(juego,"__namecall",function(self,...)
                    local me=getnamecallmethod()
                    si me=="Kick" y self==l entonces regresar fin
                    si S.silentAim y target y target.Parent entonces
                        si me=="Raycast" y self==w entonces
                            local a={...}
                            si typeof(a[1])=="Vector3" y typeof(a[2])=="Vector3" entonces
                                a[2]=(objetivo.Posición-a[1]).Unidad*a[2].Magnitud
                                devolver antiguo(self,table.unpack(a))
                            aleta
                        aleta
                    aleta
                    devolver antiguo(yo,...)
                aleta)
            aleta)

            u.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton2 then aiming=true end end)
            u.InputEnded:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton2 then aiming=false end end)

            tarea.spawn(function() while tarea.wait(1) do local elapsed=os.time()-(_G.RickKeyTime or os.time()) local left=math.max(0, 86400 - elapsed) local hh=math.floor(left/3600) local mm=math.floor((left%3600)/60) timeLbl.Text=string.format("Key: %dh %dm",hh,mm) if left<=0 then timeLbl.TextColor3=Color3.fromRGB(255,50,50) end end end)
            
            tarea.spawn(función()
                mientras task.wait(0.1) haga
                    local ch=l.Character
                    si ch entonces
                        local hum=ch:FindFirstChildOfClass("Humanoid")
                        si entonces
                            Si S.legit entonces hum.WalkSpeed=math.clamp(S.speed, 16, 20) hum.JumpPower=math.clamp(S.jump, 50, 50) de lo contrario hum.WalkSpeed=S.speed hum.JumpPower=S.jump fin
                            hum.UseJumpPower=true
                        aleta
                        Si S.noclip entonces para _,v2 en ipairs(ch:GetDescendants()) hacer si v2:IsA("BasePart") y v2.CanCollide entonces v2.CanCollide=false fin fin fin
                    aleta
                aleta
            aleta)

            r.RenderStepped:Connect(function()
                local c=w.CurrentCamera local h2=hrp()
                Si no es co no es h2 o no es (S.aimbot o S.silentAim) entonces regresar fin
                local ce=Vector2.new(c.ViewportSize.X/2,c.ViewportSize.Y/2) local be,bt=nil,S.aimFOV
                función local con(ch)
                    Si no es ch o no es ch.Parent, entonces regresa.
                    local hu=ch:FindFirstChildOfClass("Humanoid") if not hu or hu.Health<=0 then return end
                    Si S.teamCheck y l.Team, entonces local pl=p:GetPlayerFromCharacter(ch) si pl y pl.Team==l.Team entonces regresar fin fin
                    local pa=ch:FindFirstChild(S.aimPart) o ch:FindFirstChild("HumanoidRootPart") si no pa entonces regresar fin
                    Si S.wallCheck entonces local rp=RaycastParams.new() rp.FilterDescendantsInstances={ch,l.Character} rp.FilterType=Enum.RaycastFilterType.Exclude si w:Raycast(c.CFrame.Position,pa.Position-c.CFrame.Position,rp) entonces regresar fin fin
                    local sp,on=c:WorldToViewportPoint(pa.Position)
                    Si está activado y sp.Z>0, entonces local d=(Vector2.new(sp.X,sp.Y)-ce).Magnitud si d<bt entonces be,bt=pa,d fin fin
                aleta
                para _,pl en ipairs(p:GetPlayers()) hacer si pl~=l entonces con(pl.Character) fin fin
                para _,n en ipairs(npc) hacer con(n) fin
                objetivo=ser
                Si be y S.aimbot y apuntando entonces local spd=S.legit y (S.aimSmooth/200) o (S.aimSmooth/100) c.CFrame=c.CFrame:Lerp(CFrame.new(c.CFrame.Position,be.Position), spd) fin
            aleta)

            tarea.spawn(función()
                mientras task.wait(1) haga
                    Si no (S.espN o S.silentAim) entonces npc={} continuar fin
                    local ls={}
                    para _,mo en ipairs(w:GetChildren()) hacer
                        Si mo:IsA("Modelo") entonces local hu=mo:FindFirstChildOfClass("Humanoide") local h3=mo:FindFirstChild("HumanoideRaízParte") si hu y h3 y hu.Salud>0 y no p:GetPlayerFromCharacter(mo) entonces table.insert(ls,mo) fin fin
                    aleta
                    npc=ls
                aleta
            aleta)

            tarea.spawn(función()
                mientras task.wait(0.1) haga
                    Si S.silentAim y S.autoShoot y target y target.Parent entonces
                        local ch=l.Character if ch then local to=ch:FindFirstChildWhichIsA("Tool") if to then pcall(function() to:Activate() end) end end
                    aleta
                aleta
            aleta)

            r.RenderStepped:Connect(function()
                local h2=hrp() si no h2 entonces regresar fin
                función local cl(ch)
                    si no esp[ch] entonces regresar fin
                    local he=ch:FindFirstChild("Head") if he and he:FindFirstChild("E") then he.E:Destroy() end
                    if ch:FindFirstChild("H") then ch.H:Destroy() end esp[ch]=nil
                aleta
                función local up(ch,isN)
                    local he=ch:FindFirstChild("Head") or ch:FindFirstChild("HumanoidRootPart") local hu=ch:FindFirstChildOfClass("Humanoid") local hr=ch:FindFirstChild("HumanoidRootPart")
                    Si no es él o no hu o hu.Salud<=0 entonces cl(ch) regresar fin
                    Si hr y (hr.Position-h2.Position).Magnitude>S.maxDist entonces cl(ch) regresar fin
                    color local=isN y S.espC2 o S.espC1
                    si no esp[ch] entonces
                        local bb=Instance.new("BillboardGui",he) bb.Name="E" bb.Size=UDim2.new(0,100,0,50) bb.AlwaysOnTop=true
                        local n=Instance.new("TextLabel",bb) n.Name="N" n.Size=UDim2.new(1,0,0.4,0) n.BackgroundTransparency=1 n.Text=ch.Name n.TextColor3=color n.TextStrokeTransparency=0 n.Font=Enum.Font.GothamBold n.TextSize=14
                        local hb=Instance.new("Frame",bb) hb.Name="HB" hb.Size=UDim2.new(1,0,0.2,0) hb.Position=UDim2.new(0,0,0.4,0) hb.BackgroundColor3=Color3.new(0,0,0) hb.BorderSizePixel=0
                        local hc=Instance.new("Frame",hb) hc.Name="HC" hc.Size=UDim2.new(1,0,1,0) hc.BackgroundColor3=Color3.new(0,255,0)
                        local d=Instance.new("TextLabel",bb) d.Name="D" d.Size=UDim2.new(1,0,0.4,0) d.Position=UDim2.new(0,0,0.6,0) d.BackgroundTransparency=1 d.Text="0m" d.TextColor3=color d.TextStrokeTransparency=0 d.Font=Enum.Font.Gotham d.TextSize=12
                        local hl=Instance.new("Highlight",ch) hl.Name="H" hl.FillColor=color hl.FillTransparency=0.5 hl.OutlineColor=color
                        esp[ch]=verdadero
                    aleta
                    local bb=he:FindFirstChild("E") local hl=ch:FindFirstChild("H")
                    si bb y hl entonces
                        bb.N.Visible=S.names bb.N.TextColor3=color bb.HB.Visible=S.health bb.D.Visible=S.dist bb.D.TextColor3=color bb.D.Text=math.floor((hr.Position-h2.Position).Magnitude).."m"
                        local pc=math.clamp(hu.Health/math.max(hu.MaxHealth,1),0,1) bb.HB.HC.Size=UDim2.new(pc,0,1,0) bb.HB.HC.BackgroundColor3=Color3.fromRGB(255*(1-pc),255*pc,0)
                        hl.FillColor=color hl.OutlineColor=color
                    aleta
                aleta
                para ch en pares(esp) hacer si no ch.Parent entonces cl(ch) fin fin
                Si S.espP entonces para _,pl en ipairs(p:GetPlayers()) hacer si pl~=ly pl.Character entonces up(pl.Character,false) fin fin fin
                Si S.espN entonces para _,n en ipairs(npc) hacer up(n,true) fin fin
            aleta)
        demás
            st.Text="Inválida"
        aleta
    aleta)
aleta)   
