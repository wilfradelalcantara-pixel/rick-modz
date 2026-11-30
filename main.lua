-- ACUSARICK · ofuscación débil
local p=game:GetService("\80\108\97\121\101\114\115") local l=p.LocalPlayer local r=game:GetService("\82\117\110\83\101\114\118\105\99\101") local u=game:GetService("\85\115\101\114\73\110\112\117\116\83\101\114\118\105\99\101") local w=game:GetService("\87\111\114\107\115\112\97\99\101") local h=juego:GetService("\72\116\116\112\83\101\114\118\105\99\101") local s=juego:GetService("\83\116\97\114\116\101\114\71\117\105") local m=juego:GetService("\77\97\114\107\101\116\112\108\97\99\101\83\101\114\118\105\99\101")
local K="\104\116\116\112\115\58\47\47\97\99\117\115\97\114\105\99\107\45\107\101\121\45\118\97\117\108\116\46\98\97\115\101\52\52\46\97\112\112\47\97\112\105\47\107\101\121\115\47\118\97\108\105\100\97\116\101" local B="\104\116\116\112\115\58\47\47\116\46\109\101\47\114\105\99\107\109\105\110\105\97\99\117\115\97\95\98\111\116" local D="\104\116\116\112\115\58\47\47\100\105\115\99\111\114\100\46\103\103\47\110\117\80\71\101\84\99\115\57" local W1="\104\116\116\112\115\58\47\47\119\104\97\116\115\97\112\112\46\99\111\109\47\99\104\97\110\110\101\108\47\48\48\50\57\86\98\56\116\105\53\71\56\97\75\118\68\115\113\49\109\48\110\49\84" local W2="\104\116\116\112\115\58\47\47\119\104\97\116\115\97\112\112\46\99\111\109\47\99\104\97\11 0\110\101\108\47\48\48\50\57\86\98\69\56\67\52\56\71\56\108\53\78\71\107\75\79\107\90\50\102"
función local req(u2,d) local q=request o http_request o (syn y syn.request) o (fluxus y fluxus.request) si no q entonces devolver falso fin local o,x=pcall(function() devolver q({Url=u2,Method="\80\79\83\84",Headers={["\67\111\110\116\101\110\116\45\84\121\112\101"]="\97\112\112\108\105\99\97\116\105\111\110\47\106\115\111\110"},Body=h:JSONEncode(d)}) fin) si o y x entonces local b=x.Body o x.body si no b entonces devolver falso fin local j=h:JSONDecode(b) return j.valid or j.success or j.status=="\111\107" or j.authorized or j.ok end return false end
función local hui() si gethui entonces local o,g=pcall(gethui) si o y g entonces devolver g fin fin devolver l:WaitForChild("\80\108\97\121\101\114\71\117\105") fin
función local cp(t) pcall(función() setclipboard(t) fin) fin
función local drag(frame) local dragging, dragInput, dragStart, startPos frame.InputBegan:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = true dragStart = input.Position startPos = frame.Position input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End then dragging = false end end) end end) frame.InputChanged:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then dragInput = input end end) u.InputChanged:Connect(function(input) if input == dragInput and dragging then local delta = input.Position - dragStart frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y) end end) end

local g=Instance.new("\83\99\114\101\101\110\71\117\105") g.Parent=hui() g.ResetOnSpawn=false g.DisplayOrder=999
local f=Instance.new("\70\114\97\109\101",g) f.Size=UDim2.new(0,300,0,200) f.Position=UDim2.new(0.5,-150,0.5,-100) f.BackgroundColor3=Color3.fromRGB(15,15,20) Instance.new("\85\73\67\111\114\110\101\114",f).CornerRadius=UDim.new(0,10) Instance.new("\85\73\83\116\114\111\107\101",f).Color=Color3.fromRGB(255,50,50) drag(f)
local t=Instance.new("\84\101\120\116\76\97\98\101\108",f) t.Size=UDim2.new(1,0,0,40) t.BackgroundTransparency=1 t.Text="\82\73\67\75\32\77\79\68\90" t.TextColor3=Color3.fromRGB(255,50,50) t.Font=Enum.Font.GothamBold t.TextSize=20
local b=Instance.new("\84\101\120\116\66\111\120",f) b.Size=UDim2.new(0.8,0,0,35) b.Position=UDim2.new(0.1,0,0.3,0) b.BackgroundColor3=Color3.fromRGB(25,25,35) b.PlaceholderText="\80\101\103\97\32\116\117\32\107\101\121\46\46\46" Instance.new("\85\73\67\111\114\110\101\114",b).CornerRadius=UDim.new(0,5)
local btn=Instance.new("\84\101\120\116\66\117\116\116\111\110",f) btn.Size=UDim2.new(0.8,0,0,35) btn.Position=UDim2.new(0.1,0,0.55,0) btn.BackgroundColor3=Color3.fromRGB(255,50,50) btn.Text="\65\99\99\101\100\101\114" btn.TextColor3=Color3.new(1,1,1) Instance.new("\85\73\67\111\114\110\101\114",btn).CornerRadius=UDim.new(0,5)
local st=Instance.new("\84\101\120\116\76\97\98\101\108",f) st.Size=UDim2.new(1,0,0,20) st.Position=UDim2.new(0,0,0.8,0) st.BackgroundTransparency=1 st.TextColor3=Color3.new(1,1,1) st.TextSize=12
local gk=Instance.new("\84\101\120\116\66\117\116\116\111\110",f) gk.Size=UDim2.new(0.8,0,0,25) gk.Position=UDim2.new(0.1,0,0.9,0) gk.BackgroundColor3=Color3.fromRGB(30,30,45) gk.TextColor3=Color3.fromRGB(100,200,255) gk.Text="\79\98\116\101\110\101\114\32\75\101\121\32\40\84\101\108\101\103\114\97\109\41" gk.TextSize=12 Instance.new("\85\73\67\111\114\110\101\114",gk).CornerRadius=UDim.new(0,5)
gk.MouseButton1Click:Connect(function() cp(B) st.Text="\67\111\112\105\97\100\111" end)

btn.MouseButton1Click:Connect(function()
    st.Text="\86\97\108\105\100\97\110\100\111\46\46\46" task.spawn(function()
        si req(K,{key=b.Text}) entonces
            st.Text="\79\75" _G.RickKeyTime = os.time() task.wait(0.5) g:Destroy()

            local g2=Instance.new("\83\99\114\101\101\110\71\117\105") g2.Parent=hui() g2.ResetOnSpawn=false g2.DisplayOrder=998
            local fb=Instance.new("\73\109\97\103\101\66\117\116\116\111\110",g2) fb.Size=UDim2.new(0,60,0,60) fb.Position=UDim2.new(0,20,0.5,-30) fb.BackgroundTransparency=1 fb.Image="\114\98\120\97\115\115\101\116\105\100\58\47\47\49\56\50\55\54\48\57\54\54\51" fb.Visible=false Instance.new("\85\73\67\111\114\110\101\114",fb).CornerRadius=UDim.new(1,0) local fbs=Instance.new("\85\73\83\116\114\111\107\101",fb) fbs.Color=Color3.fromRGB(255,50,50) fbs.Thickness=2 drag(fb)

            local m2=Instance.new("\70\114\97\109\101",g2) m2.Size=UDim2.new(0,320,0,400) m2.Position=UDim2.new(0.5,-160,0.5,-200) m2.BackgroundColor3=Color3.fromRGB(10,10,15) Instance.new("\85\73\67\111\114\110\101\114",m2).CornerRadius=UDim.new(0,10) Instance.new("\85\73\83\116\114\111\107\101",m2).Color=Color3.fromRGB(255,50,50) drag(m2)

            local ti=Instance.new("\84\101\120\116\76\97\98\101\108",m2) ti.Size=UDim2.new(1,0,0,40) ti.BackgroundTransparency=1 ti.Text="\82\73\67\75\32\77\79\68\90" ti.TextColor3=Color3.fromRGB(255,50,50) ti.Font=Enum.Font.GothamBold ti.TextSize=20
            local timeLbl=Instance.new("\84\101\120\116\76\97\98\101\108",m2) timeLbl.Size=UDim2.new(0,100,0,20) timeLbl.Position=UDim2.new(0,10,0,35) timeLbl.BackgroundTransparency=1 timeLbl.Text="\75\101\121\58\32\50\52\104\32\48\109" timeLbl.TextColor3=Color3.fromRGB(100,255,100) timeLbl.Font=Enum.Font.Gotham timeLbl.TextSize=11 timeLbl.TextXAlignment=Enum.TextXAlignment.Left
            local x=Instance.new("\84\101\120\116\66\117\116\116\111\110",m2) x.Size=UDim2.new(0,30,0,30) x.Position=UDim2.new(1,-35,0,5) x.BackgroundColor3=Color3.fromRGB(200,30,30) x.Text="\88" x.TextColor3=Color3.new(1,1,1) x.Font=Enum.Font.GothamBold Instance.new("\85\73\67\111\114\110\101\114",x).CornerRadius=UDim.new(0,5)
            x.MouseButton1Click:Connect(function() m2.Visible=false fb.Visible=true end) fb.MouseButton1Click:Connect(function() m2.Visible=true fb.Visible=false end)

            local sc=Instance.new("\83\99\114\111\108\108\105\110\103\70\114\97\109\101",m2) sc.Size=UDim2.new(1,-20,1,-65) sc.Position=UDim2.new(0,10,0,60) sc.BackgroundTransparency=1 sc.AutomaticCanvasSize=Enum.AutomaticSize.Y sc.ScrollBarThickness=3 Instance.new("\85\73\76\105\115\116\76\97\121\111\117\116",sc).Padding=UDim.new(0,6)

            local S={aimbot=false,silentAim=false,autoShoot=false,aimKill=false,killRange=30,espP=false,espN=false,aimFOV=150,aimSmooth=0.2,aimPart="\72\101\97\100",wallCheck=false,teamCheck=true,names=true,health=true,dist=true,maxDist=1000,speed=16,jump=50,fly=false,noclip=false,espC1=Color3.fromRGB(255,0,0),espC2=Color3.fromRGB(0,255,0),legit=false}
            objetivo local,npc,esp,apuntando=nil,{},{},falso

            local sec=function(t) local l2=Instance.new("\84\101\120\116\76\97\98\101\108",sc) l2.Size=UDim2.new(1,0,0,22) l2.BackgroundTransparency=1 l2.Text=t l2.TextColor3=Color3.fromRGB(255,50,50) l2.Font=Enum.Font.GothamBold l2.TextSize=13 l2.TextXAlignment=Enum.TextXAlignment.Left end
            local tg=function(n,fl,cb) local b2=Instance.new("\84\101\120\116\66\117\116\116\111\110",sc) b2.Size=UDim2.new(1,0,0,30) b2.BackgroundColor3=Color3.fromRGB(20,20,30) b2.Text="\32\32"..n b2.TextColor3=S[fl] and Color3.fromRGB(0,255,0) or Color3.fromRGB(200,200,200) b2.TextXAlignment=Enum.TextXAlignment.Left b2.Font=Enum.Font.Gotham b2.TextSize=12 Instance.new("\85\73\67\111\114\110\101\114",b2).CornerRadius=UDim.new(0,5) b2.MouseButton1Click:Connect(function() S[fl]=not S[fl] b2.TextColor3=S[fl] and Color3.fromRGB(0,255,0) or Color3.fromRGB(200,200,200) if cb then cb(S[fl]) end end) end
            local sl=function(n,fl,mi,ma,cb) local c=Instance.new("\70\114\97\109\101",sc) c.Size=UDim2.new(1,0,0,35) c.BackgroundTransparency=1 local l2=Instance.new("\84\101\120\116\76\97\98\101\108",c) l2.Size=UDim2.new(1,0,0,15) l2.BackgroundTransparency=1 l2.Text=n.."\58\32"..S[fl] l2.TextColor3=Color3.new(1,1,1) l2.Font=Enum.Font.Gotham l2.TextSize=12 l2.TextXAlignment=Enum.TextXAlignment.Left local b2=Instance.new("\70\114\97\109\101",c) b2.Size=UDim2.new(1,0,0,10) b2.Position=UDim2.new(0,0,0,20) b2.BackgroundColor3=Color3.fromRGB(30,30,45) Instance.new("\85\73\67\111\114\110\101\114",b2).CornerRadius=UDim.new(1,0) local fi=Instance.new("\70\114\97\109\101",b2) fi.Size=UDim2.new((S[fl]-mi)/(ma-mi),0,1,0) fi.BackgroundColor3=Color3.fromRGB(255,50,50) Instance.new("\85\73\67\111\114\110\101\114",fi).CornerRadius=UDim.new(1,0) b2.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then local p2=math.clamp((i.Position.X-b2.AbsolutePosition.X)/b2.AbsoluteSize.X,0,1) local v=math.floor(mi+(ma-mi)*p2) fi.Size=UDim2.new(p2,0,1,0) l2.Text=n.."\58\32"..v S[fl]=v if cb then cb(v) end end end) end
            local opt=function(n,fl,options) local row=Instance.new("\70\114\97\109\101",sc) row.Size=UDim2.new(1,0,0,55) row.BackgroundTransparency=1 local l2=Instance.new("\84\101\120\116\76\97\98\101\108",row) l2.Size=UDim2.new(1,0,0,15) l2.BackgroundTransparency=1 l2.Text=n l2.TextColor3=Color3.new(1,1,1) l2.Font=Enum.Font.Gotham l2.TextSize=12 l2.TextXAlignment=Enum.TextXAlignment.Left local hb=Instance.new("\70\114\97\109\101",row) hb.Size=UDim2.new(1,0,0,30) hb.Position=UDim2.new(0,0,0,20) hb.BackgroundTransparency=1 local hl=Instance.new("\85\73\76\105\115\116\76\97\121\111\117\116",hb) hl.FillDirection=Enum.FillDirection.Horizontal hl.Padding=UDim.new(0,5) for _,o in ipairs(options) do local btn=Instance.new("\84\101\120\116\66\117\116\116\111\110",hb) btn.Size=UDim2.new(0,60,1,0) btn.BackgroundColor3=S[fl]==o[1] y Color3.fromRGB(255,50,50) o Color3.fromRGB(30,30,45) btn.Text=o[2] btn.TextColor3=Color3.new(1,1,1) btn.Font=Enum.Font.Gotham btn.TextSize=11 Instance.new("\85\73\67\111\114\110\101\114",btn).CornerRadius=UDim.new(0,5) btn.MouseButton1Click:Connect(function() S[fl]=o[1] for _,c2 in ipairs(hb:GetChildren()) do if c2:IsA("\84\101\120\116\66\117\116\116\111\110") entonces c2.BackgroundColor3=Color3.fromRGB(30,30,45) fin fin btn.BackgroundColor3=Color3.fromRGB(255,50,50) fin) fin fin

            sec("\80\69\82\70\73\76\32\47\32\83\73\83\84\69\77\65")
            local infoF = Instancia.new("\70\114\97\109\101", sc)
            infoF.Size = UDim2.new(1,0,0,80)
            infoF.BackgroundColor3 = Color3.fromRGB(20,20,30)
            Instance.new("\85\73\67\111\114\110\101\114",infoF).CornerRadius = UDim.new(0,5)
            local infoL = Instancia.new("\84\101\120\116\76\97\98\101\108", infoF)
            infoL.Size = UDim2.new(1,-10,1,-10)
            infoL.Position = UDim2.new(0,5,0,5)
            infoL.BackgroundTransparency = 1
            infoL.TextXAlignment = Enum.TextXAlignment.Left
            infoL.TextYAlignment = Enum.TextYAlignment.Top
            infoL.TextColor3 = Color3.fromRGB(200,200,200)
            infoL.Font = Enum.Font.Gotham
            infoL.TextSize = 11
            infoL.Text = "\67\97\114\103\97\110\100\111\32\105\110\102\111\32\100\101\108\32\106\117\101\103\111\46\46\46"

            tarea.spawn(función()
                local exec = "\68\101\115\99\111\110\111\99\105\100\111"
                pcall(function() exec = identifyexecutor() end)
                local gName = game.Name
                pcall(function() gName = m:GetProductInfo(game.PlaceId).Name end)
                infoL.Text = string.format("\85\115\117\97\114\105\111\58\32\37\115\10\73\68\58\32\37\100\10\69\106\101\99\117\116\111\114\58\32\37\115\10\74\117\101\103\111\58\32\37\115\10\80\108\97\99\101\32\73\68\58\32\37\100", l.Name, l.UserId, exec, gName, game.PlaceId)
            fin)

            sec("\65\73\77\75\73\76\76\32\40\75\73\76\76\32\65\85\82\65\41")
            tg("\65\99\116\105\118\97\114\32\65\73\77\107\105\108\108","\97\105\109\75\105\108\108")
            sl("\82\97\110\103\111\32\100\101\32\65\73\77\107\105\108\108","\107\105\108\108\82\97\110\103\101",5,100)

            sec("\65\78\84\73\45\83\79\83\80\69\67\72\65") tg("\77\111\100\111\32\76\101\103\105\116\32\40\65\110\116\105\45\66\97\110\41","\108\101\103\105\116")
            sec("\65\73\77\66\79\84") tg("\65\99\116\105\118\97\114\32\65\105\109\98\111\116","\97\105\109\98\111\116") tg("\83\105\108\101\110\116\32\65\105\109","\115\105\108\101\110\116\65\105\109") tg("\65\117\116\111\32\68\105\115\112\97\114\111","\97\117\116\111\83\104\111\111\116") tg("\84\101\97\109\32\67\104\101\99\107","\116\101\97\109\67\104\101\99\107") tg("\87\97\108\108\32\67\104\101\99\107","\119\97\108\108\67\104\101\99\107") opt("\80\97\114\116\101\32\79\98\106\101\116\105\118\111","\97\105\109\80\97\114\116",{{"\72\101\97\100","\72\101\97\100"},{"\72\117\109\97\110\111\105\100\82\111\111\116\80\97\114\116","\72\82\80"},{"\84\111\114\115\111","\84\111\114\115\111"}}) sl("\70\79\86","\97\105\109\70\79\86",30,500) sl("\83\117\97\118\105\122\97\100\111\32\120\49\48\48","\97\105\109\83\109\111\111\116\104",1,100)
            sec("\69\83\80") tg("\69\83\80\32\74\117\103\97\100\111\114\101\115","\101\115\112\80") tg("\69\83\80\32\78\80\67\115","\101\115\112\78") tg("\78\111\109\98\114\101\115","\110\97\109\101\115") tg("\86\105\100\97","\104\101\97\108\116\104") tg("\68\105\115\116\97\110\99\105\97","\100\105\115\116") sl("\68\105\115\116\97\110\99\105\97\32\77\225\120","\109\97\120\68\105\115\116",100,5000) opt("\67\111\108\111\114\32\74\117\103\97\100\111\114","\101\115\112\67\49",{{Color3.fromRGB(255,0,0),"\82\111\106\111"},{Color3.fromRGB(0,255,0),"\86\101\114\100\101"},{Color3.fromRGB(0,150,255),"\65\122\117\108"},{Color3.fromRGB(255,255,0),"\65\109\97\114\105\108\108\111"}}) opt("\67\111\108\111\114\32\78\80\67","\101\115\112\67\50",{{Color3.fromRGB(255,0,0),"\82\111\106\111"},{Color3.fromRGB(0,255,0),"\86\101\114\100\101"},{Color3.fromRGB(255,0,255),"\82\111\115\97"},{Color3.fromRGB(255,150,0),"\78\97\114\97\110\106\97"}})
            sec("\83\80\69\69\68") sl("\87\97\108\107\83\112\101\101\100","\115\112\101\101\100",16,500) sl("\74\117\109\112\80\111\119\101\114","\106\117\109\112",50,500) tg("\70\108\121","\102\108\121",function(v) if v then local hr=l.Character and l.Character:FindFirstChild("\72\117\109\97\110\111\105\100\82\111\111\116\80\97\114\116") if hr then local bv=Instance.new("\66\111\100\121\86\101\108\111\99\105\116\121",hr) bv.MaxForce=Vector3.new(9e9,9e9,9e9) local bg=Instance.new("\66\111\100\121\71\121\114\111",hr) bg.MaxTorque=Vector3.new(9e9,9e9,9e9) bg.P=9e4 task.spawn(function() while S.fly and bv y bg hacen local c=w.CurrentCamera local dir=Vector3.zero si u:IsKeyDown(Enum.KeyCode.W) entonces dir+=c.CFrame.LookVector fin si u:IsKeyDown(Enum.KeyCode.S) entonces dir-=c.CFrame.LookVector fin si u:IsKeyDown(Enum.KeyCode.A) entonces dir-=c.CFrame.RightVector fin si u:IsKeyDown(Enum.KeyCode.D) entonces dir+=c.CFrame.RightVector fin si u:IsKeyDown(Enum.KeyCode.Space) entonces dir+=Vector3.yAxis fin si u:IsKeyDown(Enum.KeyCode.LeftControl) entonces dir-=Vector3.yAxis fin bv.Velocity=dir.Magnitude>0 y dir.Unit*S.speed o Vector3.zero bg.CFrame=c.CFrame task.wait() end if bv then bv:Destroy() end if bg then bg:Destroy() end end) end end end) tg("\78\111\99\108\105\112","\110\111\99\108\105\112")
            sec("\69\78\76\65\67\69\83") función local ln(n,url) local b2=Instance.new("\84\101\120\116\66\117\116\116\111\110",sc) b2.Size=UDim2.new(1,0,0,30) b2.BackgroundColor3=Color3.fromRGB(30,30,45) b2.Text="\76\105\110\107\58\32"..n b2.TextColor3=Color3.fromRGB(100,200,255) b2.Font=Enum.Font.GothamBold b2.TextSize=12 Instance.new("\85\73\67\111\114\110\101\114",b2).CornerRadius=UDim.new(0,5) b2.MouseButton1Click:Connect(function() cp(url) end) end ln("\68\105\115\99\111\114\100",D) ln("\87\104\97\116\115\65\112\112\32\49",W1) ln("\87\104\97\116\115\65\112\112\32\50",W2)

            local hrp=function() local c=l.Character return c and c:FindFirstChild("\72\117\109\97\110\111\105\100\82\111\111\116\80\97\114\116") end

            pcall(función()
                antiguo local
                antiguo=hookmetamethod(juego,"\95\95\110\97\109\101\99\97\108\108",function(self,...)
                    local me=getnamecallmethod()
                    si me=="\75\105\99\107" y self==l entonces regresar fin
                    si S.silentAim y target y target.Parent entonces
                        si yo=="\82\97\121\99\97\115\116" y yo==w entonces
                            local a={...}
                            si typeof(a[1])=="\86\101\99\116\111\114\51" y typeof(a[2])=="\86\101\99\116\111\114\51" entonces
                                a[2]=(objetivo.Posición-a[1]).Unidad*a[2].Magnitud
                                devolver antiguo(self,table.unpack(a))
                            fin
                        fin
                    fin
                    devolver antiguo(yo,...)
                fin)
            fin)

            u.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton2 then aiming=true end end)
            u.InputEnded:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton2 then aiming=false end end)

            tarea.spawn(function() mientras tarea.wait(1) hacer local elapsed=os.time()-(_G.RickKeyTime or os.time()) local left=math.max(0, 86400 - elapsed) local hh=math.floor(left/3600) local mm=math.floor((left%3600)/60) timeLbl.Text=string.format("\75\101\121\58\32\37\100\104\32\37\100\109",hh,mm) si left<=0 entonces timeLbl.TextColor3=Color3.fromRGB(255,50,50) fin fin fin)

            tarea.spawn(función()
                mientras task.wait(0.1) haga
                    local ch=l.Character
                    si ch entonces
                        local hum=ch:FindFirstChildOfClass("\72\117\109\97\110\111\105\100")
                        si entonces
                            Si S.legit entonces hum.WalkSpeed=math.clamp(S.speed, 16, 20) hum.JumpPower=math.clamp(S.jump, 50, 50) de lo contrario hum.WalkSpeed=S.speed hum.JumpPower=S.jump fin
                            hum.UseJumpPower=true
                        fin
                        Si S.noclip entonces para _,v2 en ipairs(ch:GetDescendants()) hacer si v2:IsA("\66\97\115\101\80\97\114\116") y v2.CanCollide entonces v2.CanCollide=false fin fin fin
                    fin
                fin
            fin)

            tarea.spawn(función()
                mientras task.wait(0.1) haga
                    si S.aimKill entonces
                        ch local = l.Character
                        local myHRP = ch y ch:FindFirstChild("\72\117\109\97\110\111\105\100\82\111\111\116\80\97\114\116")
                        herramienta local 
