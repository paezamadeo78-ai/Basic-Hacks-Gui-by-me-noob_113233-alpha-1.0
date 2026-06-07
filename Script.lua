local ScriptInfo={name="Basics Hacks",version="v1.1 Alpha",author="Noob_113233",updateLog={["v1.0 Alpha"]={"- Lanzamiento inicial","- GUI base con botones y toggles","- Pantalla de bienvenida 10s","- Sistema de idiomas","- Boton de Ajustes","- Boton flotante abrir/cerrar","- Menu arrastrable"},["v1.1 Alpha"]={"- JumpPower con TextBox","- ESP (Nombre+Caja+Distancia)","- InfiniteJump","- Invisible FE","- Godmode","- GUI Customization (colores y fuentes)","- Arabe y Aleman añadidos","- Todos los toggles actualizados"}}}
local Languages={english={welcome="Thank you for using my script,\nmade by Noob_113233.\nSolo project",title="Basics Hacks",settings="Settings",language="Language",close="X",walkspeed="WalkSpeed x2",reset="Reset Character",noclip="Noclip",version="Version: v1.1 Alpha",closing="Closing in ",jumppower="JumpPower",infjump="Infinite Jump",esp="ESP (Name+Box+Distance)",invisible="Invisible FE",godmode="Godmode",guicustom="GUI Customization",color="GUI Color",font="Font Style",updatelog="Update Log"},spanish={welcome="Gracias por usar mi script!\nHecho por Noob_113233.\nProyecto Solo",title="Basics Hacks",settings="Ajustes",language="Idioma",close="X",walkspeed="WalkSpeed x2",reset="Resetear Personaje",noclip="Noclip",version="Version: v1.1 Alpha",closing="Cerrando en ",jumppower="Fuerza de Salto",infjump="Salto Infinito",esp="ESP (Nombre+Caja+Distancia)",invisible="Invisible FE",godmode="Modo Dios",guicustom="Personalizar GUI",color="Color del GUI",font="Estilo de Fuente",updatelog="Registro de Updates"},russian={welcome="Spasibo!\nAvtor: Noob_113233\nSolnyy proekt",title="Basics Hacks",settings="Nastroyki",language="Yazyk",close="X",walkspeed="Skorost x2",reset="Sbros",noclip="Noklip",version="Versiya: v1.1 Alpha",closing="Zakrytie cherez ",jumppower="Sila pryzhka",infjump="Beskonechnyy pryzhok",esp="ESP",invisible="Nevidimyy FE",godmode="Rezhim Boga",guicustom="Nastroyka GUI",color="Tsvet GUI",font="Stil Shrifta",updatelog="Zhurnal obnovleniy"},portuguese={welcome="Obrigado por usar meu script!\nFeito por Noob_113233.\nProjeto Solo",title="Basics Hacks",settings="Configuracoes",language="Idioma",close="X",walkspeed="WalkSpeed x2",reset="Resetar",noclip="Noclip",version="Versao: v1.1 Alpha",closing="Fechando em ",jumppower="Forca de Pulo",infjump="Pulo Infinito",esp="ESP (Nome+Caixa+Distancia)",invisible="Invisivel FE",godmode="Modo Deus",guicustom="Personalizar GUI",color="Cor do GUI",font="Estilo de Fonte",updatelog="Registro de Updates"},hindi={welcome="Dhanyavaad!\nNirmata: Noob_113233\nSolo Project",title="Basics Hacks",settings="Settings",language="Bhasha",close="X",walkspeed="Speed x2",reset="Reset",noclip="Noclip",version="v1.1 Alpha",closing="Band ho raha hai ",jumppower="Jump Shakti",infjump="Anant Jump",esp="ESP",invisible="Andhera FE",godmode="Devta Mode",guicustom="GUI Badlav",color="GUI Rang",font="Font",updatelog="Update Log"},japanese={welcome="Arigatou!\nSakusha: Noob_113233\nSoro seisaku",title="Basics Hacks",settings="Settei",language="Gengo",close="X",walkspeed="Supido x2",reset="Risetto",noclip="Nokurippu",version="v1.1 Alpha",closing="Tojimasu ",jumppower="Janpu Pawaa",infjump="Mugen Janpu",esp="ESP",invisible="Tomei FE",godmode="Kamisama Modo",guicustom="GUI Kasutamu",color="GUI Karaa",font="Fonto",updatelog="Apudeto Rogu"},german={welcome="Danke fuer die Nutzung!\nErstellt von Noob_113233.\nSolo Projekt",title="Basics Hacks",settings="Einstellungen",language="Sprache",close="X",walkspeed="Gehgeschwindigkeit x2",reset="Charakter zuruecksetzen",noclip="Noclip",version="Version: v1.1 Alpha",closing="Schliesst in ",jumppower="Sprungkraft",infjump="Unendlicher Sprung",esp="ESP (Name+Box+Distanz)",invisible="Unsichtbar FE",godmode="Gottmodus",guicustom="GUI Anpassung",color="GUI Farbe",font="Schriftart",updatelog="Update Protokoll"},arabic={welcome="شكرا لاستخدام سكريبتي!\nمن صنع Noob_113233\nمشروع فردي",title="Basics Hacks",settings="الاعدادات",language="اللغة",close="X",walkspeed="سرعة x2",reset="اعادة تشغيل",noclip="نوكليب",version="الاصدار: v1.1 Alpha",closing="الاغلاق خلال ",jumppower="قوة القفز",infjump="قفز لا نهائي",esp="ESP",invisible="الاختفاء FE",godmode="وضع الاله",guicustom="تخصيص الواجهة",color="لون الواجهة",font="نوع الخط",updatelog="سجل التحديثات"}}
local currentLang=Languages.english
local Players=game:GetService("Players")
local LocalPlayer=Players.LocalPlayer
local RunService=game:GetService("RunService")
local Camera=workspace.CurrentCamera

-- GUI Color y Font
local guiColor=Color3.fromRGB(100,80,255)
local fontList={Enum.Font.Gotham,Enum.Font.GothamBold,Enum.Font.Arial,Enum.Font.Code,Enum.Font.Cartoon}
local fontNames={"Gotham","Gotham Bold","Arial","Code","Cartoon"}
local currentFont=Enum.Font.Gotham

local ScreenGui=Instance.new("ScreenGui")
ScreenGui.Name="BasicsHacks"
ScreenGui.ResetOnSpawn=false
ScreenGui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
ScreenGui.Parent=game:GetService("CoreGui")

-- WELCOME
local WelcomeFrame=Instance.new("Frame")
WelcomeFrame.Size=UDim2.new(0,300,0,190)
WelcomeFrame.Position=UDim2.new(0.5,-150,0.5,-95)
WelcomeFrame.BackgroundColor3=Color3.fromRGB(15,15,25)
WelcomeFrame.BorderSizePixel=0
WelcomeFrame.ZIndex=20
WelcomeFrame.Parent=ScreenGui
Instance.new("UICorner",WelcomeFrame).CornerRadius=UDim.new(0,14)
local WS=Instance.new("UIStroke",WelcomeFrame)
WS.Color=guiColor
WS.Thickness=2
local WTitle=Instance.new("TextLabel",WelcomeFrame)
WTitle.Size=UDim2.new(1,0,0,35)
WTitle.Position=UDim2.new(0,0,0,8)
WTitle.BackgroundTransparency=1
WTitle.Text="BASICS HACKS"
WTitle.TextColor3=guiColor
WTitle.TextSize=20
WTitle.Font=Enum.Font.GothamBold
WTitle.ZIndex=21
local WMsg=Instance.new("TextLabel",WelcomeFrame)
WMsg.Size=UDim2.new(1,-20,0,90)
WMsg.Position=UDim2.new(0,10,0,50)
WMsg.BackgroundTransparency=1
WMsg.Text="Thank you for using my script,\nmade by Noob_113233.\nSolo project"
WMsg.TextColor3=Color3.fromRGB(220,220,255)
WMsg.TextSize=14
WMsg.Font=Enum.Font.Gotham
WMsg.TextWrapped=true
WMsg.ZIndex=21
local WTimer=Instance.new("TextLabel",WelcomeFrame)
WTimer.Size=UDim2.new(1,0,0,25)
WTimer.Position=UDim2.new(0,0,1,-30)
WTimer.BackgroundTransparency=1
WTimer.TextColor3=Color3.fromRGB(150,150,200)
WTimer.TextSize=12
WTimer.Font=Enum.Font.Gotham
WTimer.ZIndex=21
task.spawn(function()
for i=10,1,-1 do
WTimer.Text=currentLang.closing..i.."..."
task.wait(1)
end
WelcomeFrame:Destroy()
end)

-- FLOAT BTN
local FloatBtn=Instance.new("TextButton")
FloatBtn.Size=UDim2.new(0,55,0,55)
FloatBtn.Position=UDim2.new(0,15,0.5,0)
FloatBtn.BackgroundColor3=guiColor
FloatBtn.Text="B"
FloatBtn.TextSize=24
FloatBtn.Font=Enum.Font.GothamBold
FloatBtn.TextColor3=Color3.fromRGB(255,255,255)
FloatBtn.BorderSizePixel=0
FloatBtn.ZIndex=15
FloatBtn.Parent=ScreenGui
Instance.new("UICorner",FloatBtn).CornerRadius=UDim.new(1,0)
local draggingFloat=false
local dragStartFloat=nil
local btnStartFloat=nil
local wasDragging=false
FloatBtn.InputBegan:Connect(function(input)
if input.UserInputType==Enum.UserInputType.Touch or input.UserInputType==Enum.UserInputType.MouseButton1 then
draggingFloat=true
dragStartFloat=input.Position
btnStartFloat=FloatBtn.Position
wasDragging=false
end
end)
FloatBtn.InputChanged:Connect(function(input)
if draggingFloat and(input.UserInputType==Enum.UserInputType.Touch or input.UserInputType==Enum.UserInputType.MouseMovement)then
local delta=input.Position-dragStartFloat
if math.abs(delta.X)>5 or math.abs(delta.Y)>5 then wasDragging=true end
FloatBtn.Position=UDim2.new(btnStartFloat.X.Scale,btnStartFloat.X.Offset+delta.X,btnStartFloat.Y.Scale,btnStartFloat.Y.Offset+delta.Y)
end
end)
FloatBtn.InputEnded:Connect(function(input)
if input.UserInputType==Enum.UserInputType.Touch or input.UserInputType==Enum.UserInputType.MouseButton1 then
draggingFloat=false
end
end)

-- MAIN FRAME
local MainFrame=Instance.new("Frame")
MainFrame.Name="MainFrame"
MainFrame.Size=UDim2.new(0,290,0,420)
MainFrame.Position=UDim2.new(0.5,-145,0.5,-210)
MainFrame.BackgroundColor3=Color3.fromRGB(20,20,30)
MainFrame.BorderSizePixel=0
MainFrame.Visible=false
MainFrame.ZIndex=10
MainFrame.Parent=ScreenGui
Instance.new("UICorner",MainFrame).CornerRadius=UDim.new(0,12)
local MS=Instance.new("UIStroke",MainFrame)
MS.Color=guiColor
MS.Thickness=2
local dragging=false
local dragStart=nil
local startPos=nil
local TitleBar=Instance.new("Frame")
TitleBar.Size=UDim2.new(1,0,0,42)
TitleBar.BackgroundColor3=guiColor
TitleBar.BorderSizePixel=0
TitleBar.ZIndex=11
TitleBar.Parent=MainFrame
Instance.new("UICorner",TitleBar).CornerRadius=UDim.new(0,12)
TitleBar.InputBegan:Connect(function(input)
if input.UserInputType==Enum.UserInputType.Touch or input.UserInputType==Enum.UserInputType.MouseButton1 then
dragging=true
dragStart=input.Position
startPos=MainFrame.Position
end
end)
TitleBar.InputChanged:Connect(function(input)
if dragging and(input.UserInputType==Enum.UserInputType.Touch or input.UserInputType==Enum.UserInputType.MouseMovement)then
local delta=input.Position-dragStart
MainFrame.Position=UDim2.new(startPos.X.Scale,startPos.X.Offset+delta.X,startPos.Y.Scale,startPos.Y.Offset+delta.Y)
end
end)
TitleBar.InputEnded:Connect(function(input)
if input.UserInputType==Enum.UserInputType.Touch or input.UserInputType==Enum.UserInputType.MouseButton1 then
dragging=false
end
end)
local TitleLabel=Instance.new("TextLabel",TitleBar)
TitleLabel.Name="TitleLabel"
TitleLabel.Size=UDim2.new(1,-50,1,0)
TitleLabel.Position=UDim2.new(0,12,0,0)
TitleLabel.BackgroundTransparency=1
TitleLabel.Text="Basics Hacks"
TitleLabel.TextColor3=Color3.fromRGB(255,255,255)
TitleLabel.TextSize=15
TitleLabel.Font=Enum.Font.GothamBold
TitleLabel.TextXAlignment=Enum.TextXAlignment.Left
TitleLabel.ZIndex=12
local CloseBtn=Instance.new("TextButton",TitleBar)
CloseBtn.Size=UDim2.new(0,32,0,32)
CloseBtn.Position=UDim2.new(1,-37,0,5)
CloseBtn.BackgroundColor3=Color3.fromRGB(200,50,50)
CloseBtn.Text="X"
CloseBtn.TextColor3=Color3.fromRGB(255,255,255)
CloseBtn.TextSize=13
CloseBtn.Font=Enum.Font.GothamBold
CloseBtn.BorderSizePixel=0
CloseBtn.ZIndex=13
Instance.new("UICorner",CloseBtn).CornerRadius=UDim.new(0,6)

-- SCROLL para contenido principal
local ScrollFrame=Instance.new("ScrollingFrame")
ScrollFrame.Size=UDim2.new(1,-10,1,-105)
ScrollFrame.Position=UDim2.new(0,5,0,48)
ScrollFrame.BackgroundTransparency=1
ScrollFrame.BorderSizePixel=0
ScrollFrame.ScrollBarThickness=3
ScrollFrame.ScrollBarImageColor3=guiColor
ScrollFrame.CanvasSize=UDim2.new(0,0,0,0)
ScrollFrame.ZIndex=11
ScrollFrame.Parent=MainFrame
local ListLayout=Instance.new("UIListLayout",ScrollFrame)
ListLayout.Padding=UDim.new(0,6)
ListLayout.SortOrder=Enum.SortOrder.LayoutOrder
ListLayout.FillDirection=Enum.FillDirection.Vertical
local UIPadding=Instance.new("UIPadding",ScrollFrame)
UIPadding.PaddingLeft=UDim.new(0,5)
UIPadding.PaddingRight=UDim.new(0,5)
UIPadding.PaddingTop=UDim.new(0,5)

local VersionLabel=Instance.new("TextLabel",ScrollFrame)
VersionLabel.Size=UDim2.new(1,0,0,18)
VersionLabel.BackgroundTransparency=1
VersionLabel.Text=currentLang.version
VersionLabel.TextColor3=Color3.fromRGB(120,100,200)
VersionLabel.TextSize=11
VersionLabel.Font=Enum.Font.Gotham
VersionLabel.ZIndex=12

local buttons={}
local toggles={}
local allLabels={}

local function UpdateCanvasSize()
ListLayout.Parent=nil
ListLayout.Parent=ScrollFrame
local total=ListLayout.AbsoluteContentSize.Y+20
ScrollFrame.CanvasSize=UDim2.new(0,0,0,total)
end

local function CreateButton(id,labelText,callback)
local Btn=Instance.new("TextButton",ScrollFrame)
Btn.Size=UDim2.new(1,-10,0,38)
Btn.BackgroundColor3=Color3.fromRGB(35,35,50)
Btn.Text=labelText
Btn.TextColor3=Color3.fromRGB(220,220,255)
Btn.TextSize=13
Btn.Font=currentFont
Btn.BorderSizePixel=0
Btn.ZIndex=12
Instance.new("UICorner",Btn).CornerRadius=UDim.new(0,7)
local S=Instance.new("UIStroke",Btn)
S.Color=guiColor
S.Thickness=1
Btn.MouseEnter:Connect(function()Btn.BackgroundColor3=Color3.fromRGB(60,55,100)end)
Btn.MouseLeave:Connect(function()Btn.BackgroundColor3=Color3.fromRGB(35,35,50)end)
Btn.MouseButton1Click:Connect(callback)
buttons[id]=Btn
table.insert(allLabels,{obj=Btn,key=id})
UpdateCanvasSize()
return Btn
end

local function CreateToggle(id,labelText,callback)
local state=false
local TFrame=Instance.new("Frame",ScrollFrame)
TFrame.Size=UDim2.new(1,-10,0,38)
TFrame.BackgroundColor3=Color3.fromRGB(35,35,50)
TFrame.BorderSizePixel=0
TFrame.ZIndex=12
Instance.new("UICorner",TFrame).CornerRadius=UDim.new(0,7)
local FS=Instance.new("UIStroke",TFrame)
FS.Color=guiColor
FS.Thickness=1
local Lbl=Instance.new("TextLabel",TFrame)
Lbl.Size=UDim2.new(1,-60,1,0)
Lbl.Position=UDim2.new(0,10,0,0)
Lbl.BackgroundTransparency=1
Lbl.Text=labelText
Lbl.TextColor3=Color3.fromRGB(220,220,255)
Lbl.TextSize=13
Lbl.Font=currentFont
Lbl.TextXAlignment=Enum.TextXAlignment.Left
Lbl.ZIndex=13
local TBtn=Instance.new("TextButton",TFrame)
TBtn.Size=UDim2.new(0,45,0,24)
TBtn.Position=UDim2.new(1,-52,0.5,-12)
TBtn.BackgroundColor3=Color3.fromRGB(80,80,80)
TBtn.Text=""
TBtn.BorderSizePixel=0
TBtn.ZIndex=13
Instance.new("UICorner",TBtn).CornerRadius=UDim.new(1,0)
local Circle=Instance.new("Frame",TBtn)
Circle.Size=UDim2.new(0,18,0,18)
Circle.Position=UDim2.new(0,3,0.5,-9)
Circle.BackgroundColor3=Color3.fromRGB(255,255,255)
Circle.BorderSizePixel=0
Circle.ZIndex=14
Instance.new("UICorner",Circle).CornerRadius=UDim.new(1,0)
TBtn.MouseButton1Click:Connect(function()
state=not state
TBtn.BackgroundColor3=state and guiColor or Color3.fromRGB(80,80,80)
Circle.Position=state and UDim2.new(1,-21,0.5,-9)or UDim2.new(0,3,0.5,-9)
callback(state)
end)
toggles[id]={frame=TFrame,label=Lbl,toggle=TBtn}
UpdateCanvasSize()
return TFrame
end

local function CreateTextBox(id,labelText,placeholder,callback)
local TFrame=Instance.new("Frame",ScrollFrame)
TFrame.Size=UDim2.new(1,-10,0,65)
TFrame.BackgroundColor3=Color3.fromRGB(35,35,50)
TFrame.BorderSizePixel=0
TFrame.ZIndex=12
Instance.new("UICorner",TFrame).CornerRadius=UDim.new(0,7)
local FS=Instance.new("UIStroke",TFrame)
FS.Color=guiColor
FS.Thickness=1
local Lbl=Instance.new("TextLabel",TFrame)
Lbl.Size=UDim2.new(1,-10,0,22)
Lbl.Position=UDim2.new(0,10,0,4)
Lbl.BackgroundTransparency=1
Lbl.Text=labelText
Lbl.TextColor3=Color3.fromRGB(220,220,255)
Lbl.TextSize=12
Lbl.Font=currentFont
Lbl.TextXAlignment=Enum.TextXAlignment.Left
Lbl.ZIndex=13
local TB=Instance.new("TextBox",TFrame)
TB.Size=UDim2.new(1,-15,0,26)
TB.Position=UDim2.new(0,8,0,28)
TB.BackgroundColor3=Color3.fromRGB(25,25,40)
TB.Text=""
TB.PlaceholderText=placeholder
TB.TextColor3=Color3.fromRGB(220,220,255)
TB.PlaceholderColor3=Color3.fromRGB(120,120,160)
TB.TextSize=13
TB.Font=currentFont
TB.BorderSizePixel=0
TB.ZIndex=13
Instance.new("UICorner",TB).CornerRadius=UDim.new(0,5)
TB.FocusLost:Connect(function(enter)
if enter then callback(TB.Text) end
end)
buttons[id]={frame=TFrame,label=Lbl}
UpdateCanvasSize()
return TFrame
end

-- SEPARATOR
local function CreateSeparator(text)
local F=Instance.new("Frame",ScrollFrame)
F.Size=UDim2.new(1,-10,0,22)
F.BackgroundTransparency=1
F.ZIndex=12
local L=Instance.new("TextLabel",F)
L.Size=UDim2.new(1,0,1,0)
L.BackgroundTransparency=1
L.Text="── "..text.." ──"
L.TextColor3=guiColor
L.TextSize=11
L.Font=Enum.Font.GothamBold
L.ZIndex=13
UpdateCanvasSize()
return F
end

-- FUNCIONES DEL JUEGO
local espActive=false
local espObjects={}

local function ClearESP()
for _,v in pairs(espObjects)do
if v and v.Parent then v:Destroy() end
end
espObjects={}
end

local function CreateESP(player)
if player==LocalPlayer then return end
local char=player.Character
if not char then return end
local root=char:FindFirstChild("HumanoidRootPart")
if not root then return end
local bill=Instance.new("BillboardGui")
bill.Name="ESP_"..player.Name
bill.Size=UDim2.new(0,100,0,100)
bill.StudsOffset=Vector3.new(0,3,0)
bill.AlwaysOnTop=true
bill.Parent=root
local nameL=Instance.new("TextLabel",bill)
nameL.Size=UDim2.new(1,0,0,20)
nameL.Position=UDim2.new(0,0,0,0)
nameL.BackgroundTransparency=1
nameL.Text=player.Name
nameL.TextColor3=Color3.fromRGB(255,50,50)
nameL.TextSize=13
nameL.Font=Enum.Font.GothamBold
local distL=Instance.new("TextLabel",bill)
distL.Size=UDim2.new(1,0,0,16)
distL.Position=UDim2.new(0,0,0,0.22)
distL.BackgroundTransparency=1
distL.TextColor3=Color3.fromRGB(255,200,50)
distL.TextSize=11
distL.Font=Enum.Font.Gotham
local box=Instance.new("SelectionBox")
box.Color3=Color3.fromRGB(255,50,50)
box.LineThickness=0.05
box.SurfaceTransparency=0.8
box.SurfaceColor3=Color3.fromRGB(255,50,50)
box.Adornee=char
box.Parent=workspace
table.insert(espObjects,bill)
table.insert(espObjects,box)
task.spawn(function()
while espActive and player.Character and player.Character:FindFirstChild("HumanoidRootPart") do
local dist=math.floor((LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") and (LocalPlayer.Character.HumanoidRootPart.Position-root.Position).Magnitude)or 0)
distL.Text=dist.."m"
task.wait(0.5)
end
end)
end

local function EnableESP()
ClearESP()
for _,p in pairs(Players:GetPlayers())do CreateESP(p) end
Players.PlayerAdded:Connect(function(p)
p.CharacterAdded:Connect(function()task.wait(1)if espActive then CreateESP(p)end end)
end)
end

local infJumpConn=nil
local function SetInfJump(state)
if infJumpConn then infJumpConn:Disconnect()infJumpConn=nil end
if state then
infJumpConn=game:GetService("UserInputService").JumpRequest:Connect(function()
if LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")then
LocalPlayer.Character:FindFirstChildOfClass("Humanoid"):ChangeState(Enum.HumanoidStateType.Jumping)
end
end)
end
end

local godConn=nil
local function SetGodmode(state)
if godConn then godConn:Disconnect()godConn=nil end
if state and LocalPlayer.Character then
local hum=LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
if hum then
hum.MaxHealth=math.huge
hum.Health=math.huge
godConn=hum.HealthChanged:Connect(function()hum.Health=math.huge end)
end
end
end

local function SetInvisible(state)
if LocalPlayer.Character then
for _,part in pairs(LocalPlayer.Character:GetDescendants())do
if part:IsA("BasePart")and part.Name~="HumanoidRootPart"then
part.LocalTransparencyModifier=state and 1 or 0
end
end
end
end

-- BOTONES PRINCIPALES
CreateSeparator("Movement")
CreateButton("walkspeed",currentLang.walkspeed,function()
if LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")then
LocalPlayer.Character:FindFirstChildOfClass("Humanoid").WalkSpeed=32
end
end)
CreateTextBox("jumppower",currentLang.jumppower,"Ej: 100",function(val)
local n=tonumber(val)
if n and LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")then
LocalPlayer.Character:FindFirstChildOfClass("Humanoid").JumpPower=n
end
end)
CreateToggle("infjump",currentLang.infjump,function(state)SetInfJump(state)end)
CreateToggle("noclip",currentLang.noclip,function(state)
if LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")then
LocalPlayer.Character:FindFirstChildOfClass("Humanoid").CollisionGroupId=state and 1 or 0
end
end)

CreateSeparator("Visual")
CreateToggle("esp",currentLang.esp,function(state)
espActive=state
if state then EnableESP()else ClearESP()end
end)
CreateToggle("invisible",currentLang.invisible,function(state)SetInvisible(state)end)

CreateSeparator("Player")
CreateToggle("godmode",currentLang.godmode,function(state)SetGodmode(state)end)
CreateButton("reset",currentLang.reset,function()
if LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")then
LocalPlayer.Character:FindFirstChildOfClass("Humanoid").Health=0
end
end)

UpdateCanvasSize()

-- SETTINGS BTN
local SettingsBtn=Instance.new("TextButton",MainFrame)
SettingsBtn.Size=UDim2.new(1,-20,0,32)
SettingsBtn.Position=UDim2.new(0,10,1,-40)
SettingsBtn.BackgroundColor3=Color3.fromRGB(40,35,70)
SettingsBtn.Text=currentLang.settings
SettingsBtn.TextColor3=Color3.fromRGB(200,180,255)
SettingsBtn.TextSize=13
SettingsBtn.Font=Enum.Font.GothamBold
SettingsBtn.BorderSizePixel=0
S
