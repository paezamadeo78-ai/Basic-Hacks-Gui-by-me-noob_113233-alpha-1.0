local ScriptInfo={name="Basics Hacks",version="v1.0 Alpha",author="Noob_113233",updateLog={["v1.0 Alpha"]={"- Lanzamiento inicial","- GUI base con botones y toggles","- Pantalla de bienvenida 10s","- Sistema de idiomas","- Boton de Ajustes","- Boton flotante abrir/cerrar","- Menu arrastrable"}}}
local Languages={english={welcome="Thank you for using my script,\nmade by Noob_113233.\nSolo project",title="Basics Hacks",settings="Ajustes",language="Language",close="X",walkspeed="WalkSpeed x2",reset="Reset Character",noclip="Noclip",version="Version: v1.0 Alpha",closing="Closing in "},spanish={welcome="Gracias por usar mi script!\nHecho por Noob_113233.\nProyecto Solo",title="Basics Hacks",settings="Ajustes",language="Idioma",close="X",walkspeed="WalkSpeed x2",reset="Resetear Personaje",noclip="Noclip",version="Version: v1.0 Alpha",closing="Cerrando en "},russian={welcome="Spasibo za ispolzovanie!\nAvtor: Noob_113233\nSolnyy proekt",title="Basics Hacks",settings="Nastroyki",language="Yazyk",close="X",walkspeed="Skorost x2",reset="Sbros personazha",noclip="Noklip",version="Versiya: v1.0 Alpha",closing="Zakrytie cherez "},portuguese={welcome="Obrigado por usar meu script!\nFeito por Noob_113233.\nProjeto Solo",title="Basics Hacks",settings="Configuracoes",language="Idioma",close="X",walkspeed="WalkSpeed x2",reset="Resetar Personagem",noclip="Noclip",version="Versao: v1.0 Alpha",closing="Fechando em "},hindi={welcome="Mere script ke liye dhanyavaad!\nNirmata: Noob_113233\nSolo Project",title="Basics Hacks",settings="Settings",language="Bhasha",close="X",walkspeed="Speed x2",reset="Reset",noclip="Noclip",version="Sanskaran: v1.0 Alpha",closing="Band ho raha hai "},japanese={welcome="Go-riyou arigatou gozaimasu!\nSakusha: Noob_113233\nSoro seisaku",title="Basics Hacks",settings="Settei",language="Gengo",close="X",walkspeed="Supido x2",reset="Risetto",noclip="Nokurippu",version="Bajon: v1.0 Alpha",closing="Tojimasu "}}
local currentLang=Languages.english
local Players=game:GetService("Players")
local LocalPlayer=Players.LocalPlayer
local ScreenGui=Instance.new("ScreenGui")
ScreenGui.Name="BasicsHacks"
ScreenGui.ResetOnSpawn=false
ScreenGui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
ScreenGui.Parent=game:GetService("CoreGui")
local WelcomeFrame=Instance.new("Frame")
WelcomeFrame.Size=UDim2.new(0,300,0,190)
WelcomeFrame.Position=UDim2.new(0.5,-150,0.5,-95)
WelcomeFrame.BackgroundColor3=Color3.fromRGB(15,15,25)
WelcomeFrame.BorderSizePixel=0
WelcomeFrame.ZIndex=20
WelcomeFrame.Parent=ScreenGui
Instance.new("UICorner",WelcomeFrame).CornerRadius=UDim.new(0,14)
local WS=Instance.new("UIStroke",WelcomeFrame)
WS.Color=Color3.fromRGB(100,80,255)
WS.Thickness=2
local WTitle=Instance.new("TextLabel",WelcomeFrame)
WTitle.Size=UDim2.new(1,0,0,35)
WTitle.Position=UDim2.new(0,0,0,8)
WTitle.BackgroundTransparency=1
WTitle.Text="BASICS HACKS"
WTitle.TextColor3=Color3.fromRGB(120,90,255)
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
local FloatBtn=Instance.new("TextButton")
FloatBtn.Size=UDim2.new(0,55,0,55)
FloatBtn.Position=UDim2.new(0,15,0.5,0)
FloatBtn.BackgroundColor3=Color3.fromRGB(100,80,255)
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
local MainFrame=Instance.new("Frame")
MainFrame.Name="MainFrame"
MainFrame.Size=UDim2.new(0,280,0,370)
MainFrame.Position=UDim2.new(0.5,-140,0.5,-185)
MainFrame.BackgroundColor3=Color3.fromRGB(20,20,30)
MainFrame.BorderSizePixel=0
MainFrame.Visible=false
MainFrame.ZIndex=10
MainFrame.Parent=ScreenGui
Instance.new("UICorner",MainFrame).CornerRadius=UDim.new(0,12)
local MS=Instance.new("UIStroke",MainFrame)
MS.Color=Color3.fromRGB(100,80,255)
MS.Thickness=2
local dragging=false
local dragStart=nil
local startPos=nil
local TitleBar=Instance.new("Frame")
TitleBar.Size=UDim2.new(1,0,0,42)
TitleBar.BackgroundColor3=Color3.fromRGB(100,80,255)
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
local ContentFrame=Instance.new("Frame",MainFrame)
ContentFrame.Size=UDim2.new(1,-20,1,-105)
ContentFrame.Position=UDim2.new(0,10,0,50)
ContentFrame.BackgroundTransparency=1
ContentFrame.ZIndex=11
local ListLayout=Instance.new("UIListLayout",ContentFrame)
ListLayout.Padding=UDim.new(0,8)
ListLayout.SortOrder=Enum.SortOrder.LayoutOrder
local VersionLabel=Instance.new("TextLabel",ContentFrame)
VersionLabel.Size=UDim2.new(1,0,0,18)
VersionLabel.BackgroundTransparency=1
VersionLabel.Text=currentLang.version
VersionLabel.TextColor3=Color3.fromRGB(120,100,200)
VersionLabel.TextSize=11
VersionLabel.Font=Enum.Font.Gotham
VersionLabel.ZIndex=12
local buttons={}
local toggles={}
local function CreateButton(id,labelText,callback)
local Btn=Instance.new("TextButton",ContentFrame)
Btn.Size=UDim2.new(1,0,0,40)
Btn.BackgroundColor3=Color3.fromRGB(35,35,50)
Btn.Text=labelText
Btn.TextColor3=Color3.fromRGB(220,220,255)
Btn.TextSize=13
Btn.Font=Enum.Font.Gotham
Btn.BorderSizePixel=0
Btn.ZIndex=12
Instance.new("UICorner",Btn).CornerRadius=UDim.new(0,7)
local S=Instance.new("UIStroke",Btn)
S.Color=Color3.fromRGB(70,60,180)
S.Thickness=1
Btn.MouseEnter:Connect(function()Btn.BackgroundColor3=Color3.fromRGB(60,55,100)end)
Btn.MouseLeave:Connect(function()Btn.BackgroundColor3=Color3.fromRGB(35,35,50)end)
Btn.MouseButton1Click:Connect(callback)
buttons[id]=Btn
return Btn
end
local function CreateToggle(id,labelText,callback)
local state=false
local TFrame=Instance.new("Frame",ContentFrame)
TFrame.Size=UDim2.new(1,0,0,40)
TFrame.BackgroundColor3=Color3.fromRGB(35,35,50)
TFrame.BorderSizePixel=0
TFrame.ZIndex=12
Instance.new("UICorner",TFrame).CornerRadius=UDim.new(0,7)
local FS=Instance.new("UIStroke",TFrame)
FS.Color=Color3.fromRGB(70,60,180)
FS.Thickness=1
local Lbl=Instance.new("TextLabel",TFrame)
Lbl.Size=UDim2.new(1,-60,1,0)
Lbl.Position=UDim2.new(0,10,0,0)
Lbl.BackgroundTransparency=1
Lbl.Text=labelText
Lbl.TextColor3=Color3.fromRGB(220,220,255)
Lbl.TextSize=13
Lbl.Font=Enum.Font.Gotham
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
TBtn.BackgroundColor3=state and Color3.fromRGB(100,80,255)or Color3.fromRGB(80,80,80)
Circle.Position=state and UDim2.new(1,-21,0.5,-9)or UDim2.new(0,3,0.5,-9)
callback(state)
end)
toggles[id]={frame=TFrame,label=Lbl}
return TFrame
end
CreateButton("walkspeed",currentLang.walkspeed,function()
LocalPlayer.Character.Humanoid.WalkSpeed=32
end)
CreateToggle("noclip",currentLang.noclip,function(state)
LocalPlayer.Character.Humanoid.CollisionGroupId=state and 1 or 0
end)
CreateButton("reset",currentLang.reset,function()
LocalPlayer.Character.Humanoid.Health=0
end)
local SettingsBtn=Instance.new("TextButton",MainFrame)
SettingsBtn.Size=UDim2.new(1,-20,0,35)
SettingsBtn.Position=UDim2.new(0,10,1,-45)
SettingsBtn.BackgroundColor3=Color3.fromRGB(40,35,70)
SettingsBtn.Text=currentLang.settings
SettingsBtn.TextColor3=Color3.fromRGB(200,180,255)
SettingsBtn.TextSize=13
SettingsBtn.Font=Enum.Font.GothamBold
SettingsBtn.BorderSizePixel=0
SettingsBtn.ZIndex=12
Instance.new("UICorner",SettingsBtn).CornerRadius=UDim.new(0,7)
local SettingsPanel=Instance.new("Frame",ScreenGui)
SettingsPanel.Size=UDim2.new(0,260,0,295)
SettingsPanel.Position=UDim2.new(0.5,-130,0.5,-147)
SettingsPanel.BackgroundColor3=Color3.fromRGB(18,18,28)
SettingsPanel.BorderSizePixel=0
SettingsPanel.Visible=false
SettingsPanel.ZIndex=15
Instance.new("UICorner",SettingsPanel).CornerRadius=UDim.new(0,12)
local SPS=Instance.new("UIStroke",SettingsPanel)
SPS.Color=Color3.fromRGB(100,80,255)
SPS.Thickness=2
local SPTitle=Instance.new("TextLabel",SettingsPanel)
SPTitle.Size=UDim2.new(1,0,0,40)
SPTitle.BackgroundTransparency=1
SPTitle.Text=currentLang.settings
SPTitle.TextColor3=Color3.fromRGB(200,180,255)
SPTitle.TextSize=15
SPTitle.Font=Enum.Font.GothamBold
SPTitle.ZIndex=16
local SPClose=Instance.new("TextButton",SettingsPanel)
SPClose.Size=UDim2.new(0,30,0,30)
SPClose.Position=UDim2.new(1,-35,0,5)
SPClose.BackgroundColor3=Color3.fromRGB(200,50,50)
SPClose.Text="X"
SPClose.TextColor3=Color3.fromRGB(255,255,255)
SPClose.TextSize=12
SPClose.Font=Enum.Font.GothamBold
SPClose.BorderSizePixel=0
SPClose.ZIndex=17
Instance.new("UICorner",SPClose).CornerRadius=UDim.new(0,6)
local LangLabel=Instance.new("TextLabel",SettingsPanel)
LangLabel.Size=UDim2.new(1,-20,0,25)
LangLabel.Position=UDim2.new(0,10,0,45)
LangLabel.BackgroundTransparency=1
LangLabel.Text=currentLang.language..":"
LangLabel.TextColor3=Color3.fromRGB(180,180,220)
LangLabel.TextSize=13
LangLabel.Font=Enum.Font.Gotham
LangLabel.TextXAlignment=Enum.TextXAlignment.Left
LangLabel.ZIndex=16
local LangListFrame=Instance.new("Frame",SettingsPanel)
LangListFrame.Size=UDim2.new(1,-20,0,215)
LangListFrame.Position=UDim2.new(0,10,0,75)
LangListFrame.BackgroundTransparency=1
LangListFrame.ZIndex=16
Instance.new("UIListLayout",LangListFrame).Padding=UDim.new(0,5)
local langList={{key="english",label="English"},{key="spanish",label="Espanol"},{key="russian",label="Russkiy"},{key="portuguese",label="Portugues"},{key="hindi",label="Hindi"},{key="japanese",label="Nihongo"}}
local function UpdateLanguage(langKey)
currentLang=Languages[langKey]
TitleLabel.Text="Basics Hacks"
SettingsBtn.Text=currentLang.settings
SPTitle.Text=currentLang.settings
LangLabel.Text=currentLang.language..":"
VersionLabel.Text=currentLang.version
if buttons["walkspeed"]then buttons["walkspeed"].Text=currentLang.walkspeed end
if buttons["reset"]then buttons["reset"].Text=currentLang.reset end
if toggles["noclip"]then toggles["noclip"].label.Text=currentLang.noclip end
end
for _,lang in ipairs(langList)do
local LBtn=Instance.new("TextButton",LangListFrame)
LBtn.Size=UDim2.new(1,0,0,30)
LBtn.BackgroundColor3=Color3.fromRGB(35,35,55)
LBtn.Text=lang.label
LBtn.TextColor3=Color3.fromRGB(210,210,255)
LBtn.TextSize=13
LBtn.Font=Enum.Font.Gotham
LBtn.BorderSizePixel=0
LBtn.ZIndex=17
Instance.new("UICorner",LBtn).CornerRadius=UDim.new(0,6)
LBtn.MouseEnter:Connect(function()LBtn.BackgroundColor3=Color3.fromRGB(60,55,100)end)
LBtn.MouseLeave:Connect(function()LBtn.BackgroundColor3=Color3.fromRGB(35,35,55)end)
LBtn.MouseButton1Click:Connect(function()
UpdateLanguage(lang.key)
SettingsPanel.Visible=false
end)
end
FloatBtn.MouseButton1Click:Connect(function()
if not wasDragging then
MainFrame.Visible=not MainFrame.Visible
SettingsPanel.Visible=false
end
wasDragging=false
end)
CloseBtn.MouseButton1Click:Connect(function()
MainFrame.Visible=false
SettingsPanel.Visible=false
end)
SettingsBtn.MouseButton1Click:Connect(function()
SettingsPanel.Visible=not SettingsPanel.Visible
end)
SPClose.MouseButton1Click:Connect(function()
SettingsPanel.Visible=false
end)
print("Basics Hacks v1.0 Alpha cargado - By Noob_113233")
