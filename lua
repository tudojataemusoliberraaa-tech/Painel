-- ============================================================
-- BeamSe Panel | Blox Fruits + Rivals + RHD + Blox Strike + VBL
-- Gradientes: Preto -> Cinza -> Branco (esquerda para direita)
-- ============================================================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local destino = player:WaitForChild("PlayerGui")

-- ============================================================
-- HTTP GET COM FALLBACK
-- ============================================================
local function httpGet(url)
    local ok, res = pcall(function() return game:HttpGet(url, true) end)
    if ok and res and #res > 0 then return res end

    local req = (getgenv and getgenv().request) or (syn and syn.request) or (http and http.request)
    if req then
        local ok2, res2 = pcall(function()
            return req({ Url = url, Method = "GET" })
        end)
        if ok2 and res2 and res2.Body and #res2.Body > 0 then
            return res2.Body
        end
    end
    return nil
end

-- ============================================================
-- JOGOS
-- ============================================================
local JOGOS = {
    {
        nome = "Blox Fruits",
        tag = "RPG",
        desc = "QuantumOnyx — auto farm, ESP and quest utilities for Blox Fruits.",
        img = "rbxassetid://96197832580844",
        url = "https://raw.githubusercontent.com/flazhy/QuantumOnyx/refs/heads/main/QuantumOnyx.lua"
    },
    {
        nome = "Rivals",
        tag = "PVP",
        desc = "ESP, aimbot, triggerbot and auto-shot for Rivals.",
        img = "rbxassetid://96197832580844",
        url = "https://scriptblox.com/raw/RIVALS-Aimbot-Triggerbot-and-ESP-or-School-Hub-KEYLESS-245144"
    },
    {
        nome = "Realistic Home Defense",
        tag = "PVE",
        desc = "Xemo Client with auto-defense and visual utilities.",
        img = "rbxassetid://96197832580844",
        url = "https://scriptblox.com/raw/REALISTIC-HOME-DEFENSE-Xemo-Client-238714"
    },
    {
        nome = "Blox Strike",
        tag = "FPS",
        desc = "Inventory changer and rage/legit utilities for Blox Strike.",
        img = "rbxassetid://96197832580844",
        url = "https://scriptblox.com/raw/UPDATE!-BloxStrike-Bloxscript-INVENTORY-CHANGER-BEST-RAGEandLEGIT-BEST-SCRIPT-229662"
    },
    {
        nome = "Volleyball Legends",
        tag = "SPORTS",
        desc = "CloudX VBL — Hitbox Ball, Air-Redirect and Auto-Slide for Volleyball Legends.",
        img = "rbxassetid://138622173814692",
        inline = true, -- executa inline (script já embutido)
        code = [==[
-- CloudX VBL | Fundo:138622173814692 | Loading:106424410215942 | Som:2375539277
local Players=game:GetService("Players")
local RunService=game:GetService("RunService")
local UIS=game:GetService("UserInputService")
local CS=game:GetService("CollectionService")
local VIM=game:GetService("VirtualInputManager")
local LP=Players.LocalPlayer

local C_BLACK,C_WHITE,C_GREEN=Color3.fromRGB(0,0,0),Color3.fromRGB(255,255,255),Color3.fromRGB(80,220,120)
local CFG={DiscordLink="https://discord.gg/sEvACRY63b",HitboxRadius=12}
local State={Font="cute",HitboxBall=false,HitboxView=false,AirMoveEnabled=false,AutoSlideEnabled=false}
local styledLabels={}
local FONTS={cute=Enum.Font.GothamBold,small=Enum.Font.Code,block=Enum.Font.Creepster}

pcall(function() LP.PlayerGui.CloudXHub:Destroy() end)
pcall(function() LP.PlayerGui.CloudXLoading:Destroy() end)
if getgenv and getgenv().CloudXHubCleanup then pcall(getgenv().CloudXHubCleanup) end

local function corner(o,r) local c=Instance.new("UICorner");c.CornerRadius=UDim.new(0,r or 8);c.Parent=o;return c end
local function stroke(o,c,t) local s=Instance.new("UIStroke");s.Color=c or C_WHITE;s.Thickness=t or 1;s.Parent=o;return s end

local gui=Instance.new("ScreenGui")
gui.Name="CloudXHub";gui.ResetOnSpawn=false;gui.DisplayOrder=10;gui.Enabled=false
local parent=LP:WaitForChild("PlayerGui")
if gethui then pcall(function() local h=gethui();if h then parent=h end end) end
gui.Parent=parent

-- ================= LOADING =================
local splashGui=Instance.new("ScreenGui")
splashGui.Name="CloudXLoading";splashGui.ResetOnSpawn=false;splashGui.DisplayOrder=999;splashGui.Parent=parent
local splashBox=Instance.new("Frame")
splashBox.Size=UDim2.new(0,430,0,290);splashBox.AnchorPoint=Vector2.new(0.5,0.5);splashBox.Position=UDim2.new(0.5,0,0.5,0);splashBox.BackgroundTransparency=1;splashBox.Parent=splashGui
local sImg=Instance.new("ImageLabel")
sImg.Size=UDim2.new(1,0,1,0);sImg.BackgroundTransparency=1;sImg.Image="rbxassetid://106424410215942";sImg.ScaleType=Enum.ScaleType.Fit;sImg.ZIndex=2;sImg.Parent=splashBox
local bTrack=Instance.new("Frame")
bTrack.Size=UDim2.new(0,200,0,10);bTrack.AnchorPoint=Vector2.new(0.5,0.5);bTrack.Position=UDim2.new(0.5,0,0.5,52);bTrack.BackgroundColor3=C_BLACK;bTrack.ZIndex=4;bTrack.Parent=splashBox
corner(bTrack,5);stroke(bTrack,C_WHITE,1.5)
local bFill=Instance.new("Frame")
bFill.Size=UDim2.new(0,0,1,0);bFill.BackgroundColor3=C_BLACK;bFill.ZIndex=5;bFill.Parent=bTrack
corner(bFill,5);stroke(bFill,C_WHITE,1.5)

task.spawn(function()
    local t0=tick()
    while splashGui.Parent do
        local pct=math.clamp((tick()-t0)/5,0,1)
        bFill.Size=UDim2.new(pct,0,1,0)
        if pct>=1 then break end
        task.wait(0.03)
    end
    task.wait(0.35);splashGui:Destroy();gui.Enabled=true
    for _,id in ipairs({"rbxassetid://2375539277","rbxassetid://224478"}) do
        local s=Instance.new("Sound");s.SoundId=id;s.Volume=1;s.Parent=gui;s:Play();task.wait(1.2)
        if s.IsPlaying or s.TimePosition>0 then s.Ended:Wait();s:Destroy();break end
        s:Destroy()
    end
end)

-- ================= PAINEL =================
local main=Instance.new("Frame")
main.Size=UDim2.new(0,570,0,384);main.Position=UDim2.new(0.5,-285,0.5,-192)
main.BackgroundColor3=Color3.fromRGB(14,14,20);main.BackgroundTransparency=0.15;main.Parent=gui
corner(main,14);stroke(main,C_WHITE,2)

local uiScale=Instance.new("UIScale");uiScale.Parent=main
local function updScale()
    local c=workspace.CurrentCamera;if not c then return end
    local v=c.ViewportSize
    uiScale.Scale=math.max(0.45,math.min(1,(v.X-16)/570,(v.Y-16)/384))
end
updScale()
if workspace.CurrentCamera then workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(updScale) end

local bgImage=Instance.new("ImageLabel")
bgImage.Size=UDim2.new(1,0,1,0);bgImage.BackgroundTransparency=1;bgImage.Image="rbxassetid://138622173814692";bgImage.ScaleType=Enum.ScaleType.Crop;bgImage.ZIndex=1;bgImage.Parent=main

local topbar=Instance.new("Frame")
topbar.Size=UDim2.new(1,0,0,44);topbar.BackgroundTransparency=1;topbar.ZIndex=5;topbar.Parent=main
local dragging,dragStart,startPos=false,nil,nil
topbar.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dragging=true;dragStart=i.Position;startPos=main.Position end end)
UIS.InputChanged:Connect(function(i) if dragging and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then local d=i.Position-dragStart;main.Position=UDim2.new(startPos.X.Scale,startPos.X.Offset+d.X,startPos.Y.Scale,startPos.Y.Offset+d.Y) end end)
UIS.InputEnded:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dragging=false end end)

local title=Instance.new("TextLabel")
title.Size=UDim2.new(0,260,0,24);title.AnchorPoint=Vector2.new(0.5,0);title.Position=UDim2.new(0.5,70,0,3);title.BackgroundTransparency=1;title.Text="CloudX";title.TextColor3=C_WHITE;title.Font=Enum.Font.GothamBold;title.TextSize=19;title.TextXAlignment=Enum.TextXAlignment.Center;title.ZIndex=6;title.TextStrokeColor3=C_BLACK;title.TextStrokeTransparency=0.15;title.Parent=topbar

local sub=Instance.new("TextLabel")
sub.Size=UDim2.new(0,260,0,14);sub.AnchorPoint=Vector2.new(0.5,0);sub.Position=UDim2.new(0.5,70,0,27);sub.BackgroundTransparency=1;sub.Text="Volleyball Legends (VBL)";sub.TextColor3=Color3.fromRGB(230,230,230);sub.Font=Enum.Font.Gotham;sub.TextSize=11;sub.TextXAlignment=Enum.TextXAlignment.Center;sub.ZIndex=6;sub.TextStrokeColor3=C_BLACK;sub.TextStrokeTransparency=0.15;sub.Parent=topbar

local closeBtn=Instance.new("TextButton")
closeBtn.Size=UDim2.new(0,32,0,32);closeBtn.Position=UDim2.new(1,-40,0,6)
closeBtn.BackgroundColor3=C_BLACK;closeBtn.BackgroundTransparency=0.35
closeBtn.Text="X";closeBtn.TextColor3=C_BLACK;closeBtn.TextStrokeColor3=C_WHITE;closeBtn.TextStrokeTransparency=0.2
closeBtn.Font=Enum.Font.GothamBold;closeBtn.TextSize=16;closeBtn.ZIndex=8;closeBtn.Parent=topbar
corner(closeBtn,6);stroke(closeBtn,C_WHITE,1.2)

local minBtn=Instance.new("TextButton")
minBtn.Size=UDim2.new(0,32,0,32);minBtn.Position=UDim2.new(1,-80,0,6)
minBtn.BackgroundColor3=C_BLACK;minBtn.BackgroundTransparency=0.35
minBtn.Text="-";minBtn.TextColor3=C_BLACK;minBtn.TextStrokeColor3=C_WHITE;minBtn.TextStrokeTransparency=0.2
minBtn.Font=Enum.Font.GothamBold;minBtn.TextSize=18;minBtn.ZIndex=8;minBtn.Parent=topbar
corner(minBtn,6);stroke(minBtn,C_WHITE,1.2)

local sidebar=Instance.new("Frame")
sidebar.Size=UDim2.new(0,118,1,-100);sidebar.Position=UDim2.new(0,0,0,44);sidebar.BackgroundTransparency=1;sidebar.ZIndex=4;sidebar.Parent=main
local sl=Instance.new("UIListLayout");sl.Padding=UDim.new(0,4);sl.Parent=sidebar
local sp=Instance.new("UIPadding");sp.PaddingTop=UDim.new(0,12);sp.PaddingLeft=UDim.new(0,10);sp.Parent=sidebar

local prof=Instance.new("Frame")
prof.Size=UDim2.new(0,300,0,48);prof.AnchorPoint=Vector2.new(0,1);prof.Position=UDim2.new(0,8,1,-8);prof.BackgroundTransparency=1;prof.ZIndex=8;prof.Parent=main
local pPic=Instance.new("ImageLabel")
pPic.Size=UDim2.new(0,42,0,42);pPic.Position=UDim2.new(0,0,0,3);pPic.BackgroundColor3=C_BLACK;pPic.BackgroundTransparency=0.35;pPic.ZIndex=9;pPic.Parent=prof
corner(pPic,21);stroke(pPic,C_WHITE,1.5)
pcall(function() pPic.Image=Players:GetUserThumbnailAsync(LP.UserId,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.Size100x100) end)
local pName=Instance.new("TextLabel")
pName.Size=UDim2.new(1,-50,0,18);pName.Position=UDim2.new(0,50,0,6);pName.BackgroundTransparency=1;pName.Text=LP.DisplayName~=LP.Name and (LP.DisplayName.." (@"..LP.Name..")") or LP.Name;pName.TextColor3=C_WHITE;pName.Font=Enum.Font.GothamBold;pName.TextSize=12;pName.TextXAlignment=Enum.TextXAlignment.Left;pName.ZIndex=9;pName.Parent=prof
local pDate=Instance.new("TextLabel")
pDate.Size=UDim2.new(1,-50,0,16);pDate.Position=UDim2.new(0,50,0,25);pDate.BackgroundTransparency=1;pDate.TextColor3=Color3.fromRGB(230,230,230);pDate.Font=Enum.Font.Gotham;pDate.TextSize=11;pDate.TextXAlignment=Enum.TextXAlignment.Left;pDate.ZIndex=9;pDate.Parent=prof
task.spawn(function()
    local ok,cr=pcall(function() return LP.Created end)
    if ok and cr then pDate.Text="entrou em "..os.date("%d/%m/%Y",cr) else pDate.Text="entrou ha "..(LP.AccountAge or 0).." dia(s)" end
end)

local content=Instance.new("Frame")
content.Size=UDim2.new(1,-118,1,-100);content.Position=UDim2.new(0,118,0,44);content.BackgroundTransparency=1;content.ZIndex=3;content.Parent=main

local miniBox=Instance.new("Frame")
miniBox.Size=UDim2.new(0,56,0,56);miniBox.AnchorPoint=Vector2.new(1,0);miniBox.Position=UDim2.new(1,-12,0,64)
miniBox.BackgroundTransparency=1;miniBox.Visible=false;miniBox.ZIndex=20;miniBox.Parent=gui

local ballOuter=Instance.new("Frame")
ballOuter.Size=UDim2.new(1,0,1,0);ballOuter.BackgroundColor3=C_WHITE;ballOuter.BorderSizePixel=0;ballOuter.ZIndex=21;ballOuter.Parent=miniBox
local outerCorner=Instance.new("UICorner");outerCorner.CornerRadius=UDim.new(1,0);outerCorner.Parent=ballOuter

local line1=Instance.new("Frame")
line1.Size=UDim2.new(0,3,1,0);line1.Position=UDim2.new(0.5,0,0,0);line1.BackgroundColor3=C_BLACK;line1.BorderSizePixel=0;line1.ZIndex=22;line1.Parent=ballOuter

local line2=Instance.new("Frame")
line2.Size=UDim2.new(1,0,0,3);line2.Position=UDim2.new(0,0,0.5,0);line2.BackgroundColor3=C_BLACK;line2.BorderSizePixel=0;line2.ZIndex=22;line2.Parent=ballOuter

local ballBtn=Instance.new("TextButton")
ballBtn.Size=UDim2.new(1,0,1,0);ballBtn.BackgroundTransparency=1;ballBtn.Text="";ballBtn.ZIndex=23;ballBtn.Parent=miniBox

local function setMin(m)
    sidebar.Visible=not m;content.Visible=not m;topbar.Visible=not m
    miniBox.Visible=m;main.Visible=not m
end
minBtn.MouseButton1Click:Connect(function() setMin(true) end)
ballBtn.MouseButton1Click:Connect(function() setMin(false) end)

local running=true
local conns={}
local balls={}
local function stopAll()
    running=false
    for _,c in ipairs(conns) do pcall(function() c:Disconnect() end) end
    if getgenv and getgenv().CloudXHubCleanup then pcall(getgenv().CloudXHubCleanup) end
    gui:Destroy()
    splashGui:Destroy()
end
closeBtn.MouseButton1Click:Connect(stopAll)

local sparkles={}
local function spawnSparkle(p)
    local s=Instance.new("Frame");local sz=math.random(6,12)
    s.Size=UDim2.new(0,sz,0,sz);s.Position=UDim2.new(0,p.X-sz/2,0,p.Y-sz/2);s.BackgroundColor3=C_WHITE;s.BackgroundTransparency=0.85;s.ZIndex=50;s.Parent=gui
    table.insert(sparkles,{obj=s,life=0,vy=-math.random(18,34)})
end
local lastSp=0
local function maybeSp(i)
    if tick()-lastSp<0.05 then return end;lastSp=tick()
    local rel=main.AbsolutePosition;local p=i.Position;local lp=Vector2.new(p.X-rel.X,p.Y-rel.Y)
    if lp.X>=0 and lp.Y>=0 and lp.X<=main.AbsoluteSize.X and lp.Y<=main.AbsoluteSize.Y then spawnSparkle(lp) end
end
table.insert(conns,UIS.InputChanged:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch then maybeSp(i) end end))
table.insert(conns,UIS.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then maybeSp(i) end end))
table.insert(conns,RunService.RenderStepped:Connect(function(dt)
    for i=#sparkles,1,-1 do
        local sp=sparkles[i]
        if not sp.obj.Parent then table.remove(sparkles,i) else
            sp.life=sp.life+dt
            sp.obj.Position=UDim2.new(sp.obj.Position.X.Scale,sp.obj.Position.X.Offset,sp.obj.Position.Y.Scale,sp.obj.Position.Y.Offset+sp.vy*dt)
            sp.obj.BackgroundTransparency=math.min(1,0.85+sp.life*0.5)
            sp.obj.Rotation=sp.obj.Rotation+dt*120
            if sp.life>0.5 then sp.obj:Destroy();table.remove(sparkles,i) end
        end
    end
end))

local pages,tabButtons={},{}
local function registerLabel(l,t)
    l.Text=t
    table.insert(styledLabels,{obj=l,text=t})
    if l:IsA("TextLabel") or l:IsA("TextButton") then
        l.TextStrokeColor3=C_BLACK;l.TextStrokeTransparency=0.15
    end
end
local function createPage(name)
    local s=Instance.new("ScrollingFrame")
    s.Size=UDim2.new(1,-14,1,-14);s.Position=UDim2.new(0,7,0,7);s.BackgroundTransparency=1;s.BorderSizePixel=0;s.ScrollBarThickness=3;s.ScrollBarImageColor3=C_WHITE;s.AutomaticCanvasSize=Enum.AutomaticSize.Y;s.Visible=false;s.ZIndex=4;s.Parent=content
    local l=Instance.new("UIListLayout");l.Padding=UDim.new(0,7);l.Parent=s
    local p=Instance.new("UIPadding");p.PaddingTop=UDim.new(0,2);p.PaddingBottom=UDim.new(0,8);p.PaddingRight=UDim.new(0,4);p.Parent=s
    pages[name]=s;return s
end
local function addTab(name)
    local b=Instance.new("TextButton")
    b.Size=UDim2.new(1,-6,0,32);b.BackgroundTransparency=1;b.TextColor3=Color3.fromRGB(205,205,205);b.Font=Enum.Font.GothamBold;b.TextSize=14;b.TextXAlignment=Enum.TextXAlignment.Left;b.AutoButtonColor=false;b.ZIndex=5;b.Parent=sidebar
    registerLabel(b,name);tabButtons[name]=b
    b.MouseButton1Click:Connect(function()
        for n,pg in pairs(pages) do pg.Visible=(n==name) end
        for n,bt in pairs(tabButtons) do bt.TextColor3=(n==name) and C_WHITE or Color3.fromRGB(205,205,205) end
    end)
    return b
end
local function sectionTitle(parent,text)
    local l=Instance.new("TextLabel")
    l.Size=UDim2.new(1,0,0,19);l.BackgroundTransparency=1;l.TextColor3=C_WHITE;l.Font=Enum.Font.GothamBold;l.TextSize=13.5;l.TextXAlignment=Enum.TextXAlignment.Left;l.ZIndex=5;l.Parent=parent
    registerLabel(l,text);return l
end
local function addLabel(parent,text,size)
    local l=Instance.new("TextLabel")
    l.Size=UDim2.new(1,0,0,26);l.BackgroundTransparency=1;l.TextColor3=Color3.fromRGB(238,238,238);l.Font=Enum.Font.Gotham;l.TextSize=size or 11.5;l.TextXAlignment=Enum.TextXAlignment.Left;l.TextWrapped=true;l.ZIndex=5;l.Parent=parent
    registerLabel(l,text);return l
end
local function funcRow(parent,text,desc)
    local row=Instance.new("Frame")
    row.Size=UDim2.new(1,0,0,44);row.BackgroundTransparency=1;row.ZIndex=4;row.Parent=parent
    local line=Instance.new("Frame")
    line.Size=UDim2.new(1,0,0,1);line.Position=UDim2.new(0,0,1,-1);line.BackgroundColor3=C_WHITE;line.BackgroundTransparency=0.75;line.ZIndex=4;line.Parent=row
    local l=Instance.new("TextLabel")
    l.Size=UDim2.new(1,-110,0,20);l.Position=UDim2.new(0,2,0,2);l.BackgroundTransparency=1;l.TextColor3=C_WHITE;l.Font=Enum.Font.GothamBold;l.TextSize=12.5;l.TextXAlignment=Enum.TextXAlignment.Left;l.ZIndex=5;l.Parent=row
    registerLabel(l,text)
    local d=Instance.new("TextLabel")
    d.Size=UDim2.new(1,-110,0,16);d.Position=UDim2.new(0,2,0,23);d.BackgroundTransparency=1;d.TextColor3=Color3.fromRGB(240,240,240);d.Font=Enum.Font.Gotham;d.TextSize=10.5;d.TextXAlignment=Enum.TextXAlignment.Left;d.ZIndex=5;d.Parent=row
    registerLabel(d,desc or "")
    return row,l
end
local function addToggle(parent,text,desc,default,callback)
    local row,lbl=funcRow(parent,text,desc)
    local state=default or false
    local track=Instance.new("TextButton")
    track.Size=UDim2.new(0,48,0,24);track.Position=UDim2.new(1,-56,0,10);track.BackgroundColor3=state and C_WHITE or C_BLACK;track.Text="";track.AutoButtonColor=false;track.ZIndex=6;track.Parent=row
    corner(track,12);stroke(track,C_WHITE,1.5)
    local knob=Instance.new("Frame")
    knob.Size=UDim2.new(0,18,0,18);knob.Position=state and UDim2.new(1,-21,0,3) or UDim2.new(0,3,0,3);knob.BackgroundColor3=state and C_BLACK or C_WHITE;knob.ZIndex=7;knob.Parent=track
    corner(knob,9)
    local function upd()
        track.BackgroundColor3=state and C_WHITE or C_BLACK
        knob.BackgroundColor3=state and C_BLACK or C_WHITE
        knob.Position=state and UDim2.new(1,-21,0,3) or UDim2.new(0,3,0,3)
        if lbl then lbl.TextColor3=state and C_GREEN or C_WHITE end
    end
    upd()
    track.MouseButton1Click:Connect(function() state=not state;upd();pcall(callback,state) end)
    return row
end
local function addButton(parent,text,desc,cb)
    local row=funcRow(parent,text,desc)
    local b=Instance.new("TextButton")
    b.Size=UDim2.new(0,92,0,28);b.Position=UDim2.new(1,-100,0,8);b.BackgroundColor3=C_BLACK;b.TextColor3=C_WHITE;b.Text="ativar";b.Font=Enum.Font.GothamBold;b.TextSize=12;b.ZIndex=6;b.Parent=row
    corner(b,8);stroke(b,C_WHITE,1.5)
    b.MouseButton1Click:Connect(function() pcall(cb) end)
    return row
end
local function addSlider(parent,text,desc,minv,maxv,default,cb)
    local row=Instance.new("Frame")
    row.Size=UDim2.new(1,0,0,56);row.BackgroundTransparency=1;row.ZIndex=4;row.Parent=parent
    local l=Instance.new("TextLabel")
    l.Size=UDim2.new(1,-8,0,18);l.Position=UDim2.new(0,2,0,1);l.BackgroundTransparency=1;l.TextColor3=C_WHITE;l.Font=Enum.Font.GothamBold;l.TextSize=12.5;l.TextXAlignment=Enum.TextXAlignment.Left;l.ZIndex=5;l.Parent=row
    registerLabel(l,text..": "..tostring(default))
    local bg=Instance.new("Frame")
    bg.Size=UDim2.new(1,-8,0,10);bg.Position=UDim2.new(0,2,0,40);bg.BackgroundColor3=C_BLACK;bg.ZIndex=5;bg.Parent=row
    corner(bg,5);stroke(bg,C_WHITE,1)
    local fill=Instance.new("Frame")
    fill.Size=UDim2.new((default-minv)/(maxv-minv),0,1,0);fill.BackgroundColor3=C_WHITE;fill.ZIndex=6;fill.Parent=bg
    corner(fill,5)
    local function set(x)
        local rel=math.clamp((x-bg.AbsolutePosition.X)/math.max(bg.AbsoluteSize.X,1),0,1)
        local val=math.floor(minv+rel*(maxv-minv)+0.5)
        fill.Size=UDim2.new(rel,0,1,0);l.Text=text..": "..val
        pcall(cb,val)
    end
    bg.InputBegan:Connect(function(i)
        if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then
            set(i.Position.X)
            local c,e
            c=UIS.InputChanged:Connect(function(inp) if inp.UserInputType==Enum.UserInputType.MouseMovement or inp.UserInputType==Enum.UserInputType.Touch then set(inp.Position.X) end end)
            e=UIS.InputEnded:Connect(function(inp) if inp.UserInputType==Enum.UserInputType.MouseButton1 or inp.UserInputType==Enum.UserInputType.Touch then if c then c:Disconnect() end;if e then e:Disconnect() end end end)
        end
    end)
    return row
end

local function ballRoot(b) return b and (b.PrimaryPart or b:FindFirstChildWhichIsA("BasePart",true)) end
local function refresh()
    for _,d in pairs(balls) do
        if d.box then d.box.CanQuery=State.HitboxBall;d.box.Size=Vector3.new(CFG.HitboxRadius*2,CFG.HitboxRadius*2,CFG.HitboxRadius*2) end
        if d.view then d.view.Size=Vector3.new(CFG.HitboxRadius*2,CFG.HitboxRadius*2,CFG.HitboxRadius*2) end
        if d.hl then d.hl.Enabled=State.HitboxView end
    end
end
local function addBall(ball)
    if balls[ball] or not ball:IsDescendantOf(workspace) then return end
    local r=ballRoot(ball);if not r then return end
    local box=Instance.new("Part")
    box.Shape=Enum.PartType.Ball;box.Size=Vector3.new(CFG.HitboxRadius*2,CFG.HitboxRadius*2,CFG.HitboxRadius*2);box.CFrame=r.CFrame;box.Transparency=1;box.CanCollide=false;box.Anchored=true;box.Parent=ball
    local view=Instance.new("Part")
    view.Shape=Enum.PartType.Ball;view.Size=box.Size;view.CFrame=r.CFrame;view.Color=C_WHITE;view.Transparency=0.85;view.CanCollide=false;view.Anchored=true;view.Parent=ball
    local hl=Instance.new("Highlight")
    hl.Adornee=view;hl.FillTransparency=1;hl.OutlineColor=C_WHITE;hl.OutlineSize=2;hl.Enabled=State.HitboxView;hl.Parent=view
    balls[ball]={box=box,view=view,hl=hl}
end
local function remBall(b) local d=balls[b];if not d then return end;for _,o in pairs(d) do pcall(function() o:Destroy() end) end;balls[b]=nil end
table.insert(conns,CS:GetInstanceAddedSignal("Ball"):Connect(addBall))
table.insert(conns,CS:GetInstanceRemovedSignal("Ball"):Connect(remBall))
for _,b in ipairs(CS:GetTagged("Ball")) do addBall(b) end
table.insert(conns,RunService.RenderStepped:Connect(function()
    for b,d in pairs(balls) do
        local r=ballRoot(b)
        if not r or not b.Parent then remBall(b) else
            if d.box then d.box.CFrame=r.CFrame end
            if d.view then d.view.CFrame=r.CFrame end
        end
    end
end))

table.insert(conns,RunService.Heartbeat:Connect(function()
    if not State.AirMoveEnabled or not running then return end
    local char=LP.Character;if not char then return end
    local hrp=char:FindFirstChild("HumanoidRootPart");local hum=char:FindFirstChildOfClass("Humanoid")
    if not hrp or not hum then return end
    if hum.FloorMaterial~=Enum.Material.Air then return end
    local m=hum.MoveDirection;if m.Magnitude<0.1 then return end
    local u=Vector3.new(m.X,0,m.Z).Unit
    local v=hrp.AssemblyLinearVelocity
    local speed=math.max(hum.WalkSpeed, math.sqrt(v.X*v.X+v.Z*v.Z))
    hrp.AssemblyLinearVelocity=Vector3.new(u.X*speed,v.Y,u.Z*speed)
end))

local lastSlide=0
table.insert(conns,RunService.Heartbeat:Connect(function()
    if not State.AutoSlideEnabled or not running then return end
    if tick()-lastSlide<5 then return end
    local char=LP.Character;if not char then return end
    local hrp=char:FindFirstChild("HumanoidRootPart");local hum=char:FindFirstChildOfClass("Humanoid")
    if not hrp or not hum then return end
    if hum.FloorMaterial==Enum.Material.Air then return end
    for _,b in ipairs(CS:GetTagged("Ball")) do
        local r=ballRoot(b)
        if r and (r.Position-hrp.Position).Magnitude<=CFG.HitboxRadius+3 then
            lastSlide=tick()
            VIM:SendKeyEvent(true,Enum.KeyCode.LeftControl,false,game)
            task.wait(0.05)
            VIM:SendKeyEvent(false,Enum.KeyCode.LeftControl,false,game)
            break
        end
    end
end))

if getgenv then
    getgenv().CloudXHubCleanup=function()
        for _,c in ipairs(conns) do pcall(function() c:Disconnect() end) end
        for b,_ in pairs(balls) do remBall(b) end
    end
end

addTab("menu");addTab("painel");addTab("settings")
local pMenu=createPage("menu")
local pPainel=createPage("painel")
local pSettings=createPage("settings")

sectionTitle(pMenu,"menu")
addButton(pMenu,"Discord","copiar link do servidor",function() pcall(function() setclipboard(CFG.DiscordLink) end) end)

sectionTitle(pPainel,"funcoes do painel")
addToggle(pPainel,"Hitbox Ball","aumentar area de acerto da bola",false,function(v) State.HitboxBall=v;refresh() end)
addSlider(pPainel,"Tamanho da Hitbox","tamanho da hitbox da bola",4,25,CFG.HitboxRadius,function(v) CFG.HitboxRadius=v;refresh() end)
addToggle(pPainel,"Hitbox View","mostrar hitbox redonda da bola",false,function(v) State.HitboxView=v;refresh() end)
addToggle(pPainel,"Air-Redirect","andar no ar controlando direcao",false,function(v) State.AirMoveEnabled=v end)
addToggle(pPainel,"Auto-Slide","dive automatico ao encostar na bola (1 a cada 5s)",false,function(v) State.AutoSlideEnabled=v end)

sectionTitle(pSettings,"settings")
addLabel(pSettings,"fonte das letras - escolha o estilo do painel inteiro",12)
local function addFontBtn(parent,labelText,fontName)
    local row=funcRow(parent,labelText,"estilo "..fontName)
    local b=Instance.new("TextButton")
    b.Size=UDim2.new(0,92,0,28);b.Position=UDim2.new(1,-100,0,8);b.BackgroundColor3=(State.Font==fontName) and C_WHITE or C_BLACK;b.TextColor3=(State.Font==fontName) and C_BLACK or C_WHITE;b.Text=labelText;b.Font=Enum.Font.GothamBold;b.TextSize=12;b.ZIndex=6;b.Parent=row
    corner(b,8);stroke(b,C_WHITE,1.5);b.Name="FontBtn_"..fontName
    b.MouseButton1Click:Connect(function()
        State.Font=fontName
        for _,e in ipairs(styledLabels) do if e.obj and e.obj.Parent then e.obj.Text=e.text;e.obj.Font=FONTS[fontName] end end
        for _,d in ipairs(parent:GetDescendants()) do
            if d:IsA("TextButton") and d.Name:sub(1,8)=="FontBtn_" then
                d.BackgroundColor3=(d==b) and C_WHITE or C_BLACK
                d.TextColor3=(d==b) and C_BLACK or C_WHITE
            end
        end
    end)
    return b
end
addFontBtn(pSettings,"cute","cute")
addFontBtn(pSettings,"small","small")
addFontBtn(pSettings,"block","block")
addLabel(pSettings,"jogo do painel: Volleyball Legends (VBL) - Roblox",12)

pages.painel.Visible=true
if tabButtons.painel then tabButtons.painel.TextColor3=C_WHITE end
        ]==]
    }
}

-- ============================================================
-- CORES
-- ============================================================
local BG        = Color3.fromRGB(8, 8, 8)
local CARD      = Color3.fromRGB(18, 18, 18)
local LINE      = Color3.fromRGB(45, 45, 45)
local GRAY      = Color3.fromRGB(140, 140, 140)
local WHITE     = Color3.fromRGB(245, 245, 245)
local PINK      = Color3.fromRGB(230, 120, 165)
local ERROR     = Color3.fromRGB(230, 90, 90)
local SUCCESS   = Color3.fromRGB(100, 220, 140)

-- ============================================================
-- HELPERS
-- ============================================================
local function criar(classe, props, pai)
    local o = Instance.new(classe)
    for k, v in pairs(props) do o[k] = v end
    o.Parent = pai
    return o
end

local function corner(o, r) criar("UICorner", { CornerRadius = UDim.new(0, r) }, o) end

local function stroke(o, color, thickness, trans)
    criar("UIStroke", {
        Color = color or LINE,
        Thickness = thickness or 1,
        Transparency = trans or 0
    }, o)
end

local function gradPtoCtoB(o, transparency)
    local g = Instance.new("UIGradient")
    g.Rotation = 0
    g.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(128, 128, 128)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)),
    })
    if transparency then g.Transparency = transparency end
    g.Parent = o
    return g
end

local function texto(pai, props)
    local padrao = {
        BackgroundTransparency = 1,
        TextColor3 = WHITE,
        Font = Enum.Font.Gotham,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center
    }
    for k, v in pairs(props) do padrao[k] = v end
    return criar("TextLabel", padrao, pai)
end

-- ============================================================
-- REMOVE ANTIGO
-- ============================================================
local antigo = destino:FindFirstChild("BeamSePanel")
if antigo then antigo:Destroy() end

-- ============================================================
-- SCREEN GUI
-- ============================================================
local gui = criar("ScreenGui", {
    Name = "BeamSePanel",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    DisplayOrder = 100
}, destino)

-- ============================================================
-- PAINEL PRINCIPAL
-- ============================================================
local painel = criar("Frame", {
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(860, 520),
    BackgroundColor3 = BG,
    BorderSizePixel = 0,
    Active = true
}, gui)
corner(painel, 16)
stroke(painel, Color3.fromRGB(60, 60, 60), 1, 0.2)

local escala = criar("UIScale", {}, painel)
local camera = workspace.CurrentCamera
local function ajustar()
    local t = camera.ViewportSize
    escala.Scale = math.min(1, (t.X - 20) / 860, (t.Y - 20) / 520)
end
camera:GetPropertyChangedSignal("ViewportSize"):Connect(ajustar)
ajustar()

-- ============================================================
-- DRAG
-- ============================================================
local dragging, dragStart, startPos = false, nil, nil
painel.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = painel.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local d = input.Position - dragStart
        painel.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
    end
end)

-- ============================================================
-- HEADER: BeamSe + Execute
-- ============================================================
local logo = criar("Frame", {
    Size = UDim2.fromOffset(20, 20),
    Position = UDim2.fromOffset(28, 22),
    BackgroundTransparency = 1,
    Rotation = -35
}, painel)

criar("ImageLabel", {
    Size = UDim2.fromScale(1, 1),
    BackgroundTransparency = 1,
    Image = "rbxassetid://11760658395",
    ImageColor3 = PINK
}, logo)

texto(painel, {
    Text = "BeamSe",
    Font = Enum.Font.GothamBold,
    TextSize = 18,
    Position = UDim2.fromOffset(60, 14),
    Size = UDim2.fromOffset(200, 22)
})

texto(painel, {
    Text = "Execute",
    Font = Enum.Font.Gotham,
    TextSize = 11,
    TextColor3 = GRAY,
    Position = UDim2.fromOffset(60, 34),
    Size = UDim2.fromOffset(200, 14)
})

local avatar = criar("Frame", {
    AnchorPoint = Vector2.new(0.5, 0),
    Position = UDim2.new(0.5, 0, 0, 4),
    Size = UDim2.fromOffset(56, 56),
    BackgroundColor3 = Color3.fromRGB(20, 20, 20),
    BorderSizePixel = 0
}, painel)
corner(avatar, 28)
stroke(avatar, Color3.fromRGB(45, 120, 220), 2, 0)

local avatarImg = criar("ImageLabel", {
    Size = UDim2.fromScale(1, 1),
    BackgroundTransparency = 1,
    ZIndex = 2
}, avatar)
corner(avatarImg, 28)

task.spawn(function()
    local ok, content = pcall(function()
        return Players:GetUserThumbnailAsync(player.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)
    end)
    if ok and content then avatarImg.Image = content end
end)

local fechar = criar("TextButton", {
    Text = "x",
    Font = Enum.Font.GothamBold,
    TextSize = 18,
    TextColor3 = GRAY,
    BackgroundTransparency = 1,
    Position = UDim2.new(1, -42, 0, 14),
    Size = UDim2.fromOffset(28, 28),
    Active = true
}, painel)

fechar.MouseEnter:Connect(function() fechar.TextColor3 = WHITE end)
fechar.MouseLeave:Connect(function() fechar.TextColor3 = GRAY end)
fechar.Activated:Connect(function() gui:Destroy() end)

-- ============================================================
-- ABAS
-- ============================================================
local abasHolder = criar("ScrollingFrame", {
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    Position = UDim2.fromOffset(28, 86),
    Size = UDim2.new(1, -56, 0, 46),
    CanvasSize = UDim2.new(),
    AutomaticCanvasSize = Enum.AutomaticSize.X,
    ScrollingDirection = Enum.ScrollingDirection.X,
    ScrollBarThickness = 2,
    ScrollBarImageColor3 = GRAY
}, painel)

criar("UIListLayout", {
    FillDirection = Enum.FillDirection.Horizontal,
    Padding = UDim.new(0, 18),
    VerticalAlignment = Enum.VerticalAlignment.Center
}, abasHolder)

criar("Frame", {
    BackgroundColor3 = LINE,
    BorderSizePixel = 0,
    Position = UDim2.fromOffset(28, 140),
    Size = UDim2.new(1, -56, 0, 1)
}, painel)

-- ============================================================
-- ESQUERDA: ÍCONE + NOME + PLAYING
-- ============================================================
local ladoEsq = criar("Frame", {
    BackgroundTransparency = 1,
    Position = UDim2.fromOffset(28, 160),
    Size = UDim2.fromOffset(220, 260)
}, painel)

local jogoIcone = criar("ImageLabel", {
    Size = UDim2.fromOffset(84, 84),
    Position = UDim2.fromOffset(0, 0),
    BackgroundColor3 = Color3.fromRGB(25, 25, 25),
    BorderSizePixel = 0,
    Image = "",
    ScaleType = Enum.ScaleType.Crop
}, ladoEsq)
corner(jogoIcone, 12)

local jogoNomeGrande = texto(ladoEsq, {
    Text = "",
    Font = Enum.Font.GothamBold,
    TextSize = 28,
    Position = UDim2.fromOffset(0, 104),
    Size = UDim2.fromOffset(220, 36),
    TextWrapped = true
})

local playingDot = criar("Frame", {
    Size = UDim2.fromOffset(6, 6),
    Position = UDim2.fromOffset(0, 160),
    BackgroundColor3 = PINK,
    BorderSizePixel = 0
}, ladoEsq)
corner(playingDot, 3)

texto(ladoEsq, {
    Text = "PLAYING",
    Font = Enum.Font.GothamBold,
    TextSize = 11,
    TextColor3 = PINK,
    Position = UDim2.fromOffset(12, 152),
    Size = UDim2.fromOffset(120, 20)
})

-- ============================================================
-- DIREITA: CARTÃO
-- ============================================================
local cartao = criar("Frame", {
    BackgroundColor3 = CARD,
    BorderSizePixel = 0,
    Position = UDim2.fromOffset(280, 156),
    Size = UDim2.new(1, -308, 0, 190)
}, painel)
corner(cartao, 12)
stroke(cartao, Color3.fromRGB(35, 35, 35), 1, 0.2)

local jogoTag = texto(cartao, {
    Text = "PVP",
    Font = Enum.Font.Gotham,
    TextSize = 11,
    TextColor3 = PINK,
    TextXAlignment = Enum.TextXAlignment.Right,
    Position = UDim2.new(1, -70, 0, 14),
    Size = UDim2.fromOffset(56, 18)
})

local jogoTitulo = texto(cartao, {
    Text = "",
    Font = Enum.Font.GothamBold,
    TextSize = 20,
    Position = UDim2.fromOffset(20, 62),
    Size = UDim2.new(1, -40, 0, 26)
})

criar("Frame", {
    BackgroundColor3 = PINK,
    BorderSizePixel = 0,
    Position = UDim2.fromOffset(20, 92),
    Size = UDim2.fromOffset(30, 2)
}, cartao)

local jogoDesc = texto(cartao, {
    Text = "",
    Font = Enum.Font.Gotham,
    TextSize = 13,
    TextColor3 = GRAY,
    TextWrapped = true,
    Position = UDim2.fromOffset(20, 104),
    Size = UDim2.new(1, -40, 0, 70)
})

-- ============================================================
-- RODAPÉ (SEM KEY — apenas Launch centralizado)
-- ============================================================
criar("Frame", {
    BackgroundColor3 = LINE,
    BorderSizePixel = 0,
    Position = UDim2.fromOffset(28, 362),
    Size = UDim2.new(1, -56, 0, 1)
}, painel)

local avisoLabel = texto(painel, {
    Text = "",
    Font = Enum.Font.Gotham,
    TextSize = 12,
    TextColor3 = PINK,
    TextXAlignment = Enum.TextXAlignment.Center,
    Position = UDim2.new(0, 28, 0, 380),
    Size = UDim2.new(1, -56, 0, 24)
})

local launchBtn = criar("TextButton", {
    Text = "Launch",
    Font = Enum.Font.GothamBold,
    TextSize = 16,
    TextColor3 = BG,
    BackgroundColor3 = WHITE,
    BorderSizePixel = 0,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 1, -48),
    Size = UDim2.fromOffset(220, 46),
    AutoButtonColor = false,
    Active = true
}, painel)
corner(launchBtn, 10)
gradPtoCtoB(launchBtn, NumberSequence.new({
    NumberSequenceKeypoint.new(0, 0.45),
    NumberSequenceKeypoint.new(0.5, 0.1),
    NumberSequenceKeypoint.new(1, 0),
}))

-- ============================================================
-- SELEÇÃO
-- ============================================================
local selecionado = nil
local abasBotoes = {}

local function selecionar(i)
    selecionado = JOGOS[i]
    jogoIcone.Image = selecionado.img
    jogoNomeGrande.Text = selecionado.nome
    jogoTitulo.Text = selecionado.nome
    jogoTag.Text = selecionado.tag
    jogoDesc.Text = selecionado.desc
    avisoLabel.Text = ""

    for idx, b in ipairs(abasBotoes) do
        local ativo = (idx == i)
        b.nome.TextColor3 = ativo and WHITE or GRAY
        TweenService:Create(b.barra, TweenInfo.new(0.15), {
            BackgroundTransparency = ativo and 0 or 1
        }):Play()
    end
end

for i, jogo in ipairs(JOGOS) do
    local aba = criar("TextButton", {
        Text = "",
        BackgroundTransparency = 1,
        Size = UDim2.fromOffset(160, 42),
        Active = true
    }, abasHolder)

    local icone = criar("ImageLabel", {
        Size = UDim2.fromOffset(24, 24),
        Position = UDim2.fromOffset(0, 9),
        BackgroundTransparency = 1,
        Image = jogo.img,
        ScaleType = Enum.ScaleType.Crop
    }, aba)
    corner(icone, 5)

    local nome = texto(aba, {
        Text = jogo.nome,
        Font = Enum.Font.Gotham,
        TextSize = 12,
        Position = UDim2.fromOffset(32, 0),
        Size = UDim2.new(1, -32, 1, 0)
    })

    local barra = criar("Frame", {
        BackgroundColor3 = WHITE,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 1, -2),
        Size = UDim2.new(1, 0, 0, 2)
    }, aba)

    abasBotoes[i] = { nome = nome, barra = barra }
    aba.Activated:Connect(function() selecionar(i) end)
end

selecionar(1)

-- ============================================================
-- EXECUÇÃO
-- ============================================================
local executando = false

launchBtn.Activated:Connect(function()
    if executando or not selecionado then return end
    executando = true
    launchBtn.Text = "Loading..."
    avisoLabel.TextColor3 = GRAY
    avisoLabel.Text = "Loading..."

    task.wait(0.1)

    local sucesso, erro = pcall(function()
        if selecionado.inline and selecionado.code then
            loadstring(selecionado.code)()
        else
            local src = httpGet(selecionado.url)
            if not src then error("Falha ao baixar script") end
            loadstring(src)()
        end
    end)

    executando = false
    launchBtn.Text = "Launch"

    if sucesso then
        avisoLabel.Text = "Loaded!"
        avisoLabel.TextColor3 = SUCCESS
        task.wait(0.8)
        gui:Destroy()
    else
        avisoLabel.Text = tostring(erro)
        avisoLabel.TextColor3 = ERROR
        warn("[BeamSe] Erro: " .. tostring(erro))
    end
end)