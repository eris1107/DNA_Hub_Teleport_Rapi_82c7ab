-- DNA by Panda Hub V1. Standalone bundle; no remote code loading.
-- Stop ALL previous DNA/Tear scripts before executing.
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui", 10)
if not playerGui then return end
if playerGui:FindFirstChild("DNAUnifiedHub") then warn("[DNA HUB] Panel sudah ada."); return end
local function make(class, props, parent)
    local obj = Instance.new(class)
    for key, value in pairs(props) do obj[key] = value end
    obj.Parent = parent
    return obj
end
local dark = Color3.fromRGB(20, 21, 29)
local soft = Color3.fromRGB(34, 33, 47)
local purple = Color3.fromRGB(117, 77, 195)
local white = Color3.fromRGB(236, 232, 246)
local screen = make("ScreenGui", {Name="DNAUnifiedHub", ResetOnSpawn=false, DisplayOrder=100}, playerGui)
local window = make("Frame", {Name="Window", Size=UDim2.fromOffset(620,450), Position=UDim2.fromOffset(16,80), BackgroundColor3=dark, BorderSizePixel=0},screen)
make("UICorner",{CornerRadius=UDim.new(0,12)},window)
local scale = make("UIScale",{Scale=1},window)
local function resize()
    local camera=workspace.CurrentCamera
    if camera then scale.Scale=math.min(0.7,(camera.ViewportSize.X-24)/620,(camera.ViewportSize.Y-24)/450) end
end
resize()
local header=make("TextLabel",{Size=UDim2.new(1,-100,0,45),Position=UDim2.fromOffset(16,0),Text="DNA by Panda  /  Fish It",Font=Enum.Font.GothamBold,TextSize=18,TextColor3=white,TextXAlignment=Enum.TextXAlignment.Left,BackgroundTransparency=1,Active=true},window)
local minimize=make("TextButton",{Text="—",Size=UDim2.fromOffset(34,28),Position=UDim2.new(1,-84,0,9),BackgroundColor3=soft,TextColor3=white,TextSize=20},window)
local close=make("TextButton",{Text="X",Size=UDim2.fromOffset(34,28),Position=UDim2.new(1,-44,0,9),BackgroundColor3=Color3.fromRGB(115,43,62),TextColor3=white},window)
local panda=make("TextButton",{Name="PandaRestoreIcon",Text="🐼",TextSize=30,Size=UDim2.fromOffset(52,52),Position=UDim2.fromOffset(20,100),Visible=false,BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=false},screen)
make("UICorner",{CornerRadius=UDim.new(1,0)},panda)
local sidebar=make("Frame",{Size=UDim2.new(0,155,1,-57),Position=UDim2.fromOffset(10,49),BackgroundColor3=soft,BorderSizePixel=0},window)
make("UICorner",{CornerRadius=UDim.new(0,8)},sidebar)
local content=make("Frame",{Size=UDim2.fromOffset(430,380),Position=UDim2.fromOffset(178,55),BackgroundTransparency=1},window)
local pages={}
for _,name in ipairs({"Utama","Auto Perfection","Auto Klik","Tear Scan","Teleport Area","Iki Iwak","Log"}) do
    pages[name]=make("Frame",{Name=name,Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Visible=false},content)
end
local hub={screen=screen,alive=true,values={},tearLoaded=false}
local lampOff=Color3.fromRGB(100,100,110)
local pandaLamp=make("Frame",{Name="TearStatus",Size=UDim2.fromOffset(13,13),Position=UDim2.new(1,-15,0,2),BackgroundColor3=lampOff,BorderSizePixel=0,ZIndex=5},panda)
make("UICorner",{CornerRadius=UDim.new(1,0)},pandaLamp)
pandaLamp.Visible=false -- Minimized hub shows only the panda icon; header status remains.
local headerLamp=make("Frame",{Name="TearStatus",Size=UDim2.fromOffset(12,12),Position=UDim2.new(1,-108,0,17),BackgroundColor3=lampOff,BorderSizePixel=0},window)
make("UICorner",{CornerRadius=UDim.new(1,0)},headerLamp)
hub.setTearLamp=function(color)
    if not hub.alive then return end
    pandaLamp.BackgroundColor3=color or lampOff
    headerLamp.BackgroundColor3=color or lampOff
end
local messages={}
local logLabel=make("TextLabel",{Size=UDim2.new(1,-12,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,Text="",TextColor3=white,TextSize=12,Font=Enum.Font.Code,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top},nil)
local logScroll=make("ScrollingFrame",{Size=UDim2.fromScale(1,1),BackgroundColor3=soft,BorderSizePixel=0,ScrollBarThickness=5,CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y},pages.Log)
logLabel.Parent=logScroll
hub.log=function(category,text)
    if not hub.alive then return end
    table.insert(messages, string.format("[%s] %s",category,tostring(text)))
    if #messages>100 then table.remove(messages,1) end
    logLabel.Text=table.concat(messages,"\n\n")
end
local buttons={}
local function show(name)
    for key,page in pairs(pages) do page.Visible=key==name end
    for key,button in pairs(buttons) do button.BackgroundColor3=key==name and purple or soft end
end
for index,name in ipairs({"Utama","Auto Perfection","Auto Klik","Tear Scan","Teleport Area","Iki Iwak","Log"}) do
    local destination=name
    local button=make("TextButton",{Size=UDim2.new(1,-12,0,38),Position=UDim2.fromOffset(6,8+(index-1)*45),Text=name,TextSize=13,Font=Enum.Font.Gotham,TextColor3=white,BackgroundColor3=soft,BorderSizePixel=0},sidebar)
    make("UICorner",{CornerRadius=UDim.new(0,6)},button)
    buttons[name]=button
    button.Activated:Connect(function() show(destination) end)
end
local stopAll=make("TextButton",{Size=UDim2.new(1,-12,0,36),Position=UDim2.new(0,6,1,-44),Text="STOP SEMUA",TextSize=13,BackgroundColor3=Color3.fromRGB(133,42,66),TextColor3=white},sidebar)
local function stopModules()
    if hub.stopToast then hub.stopToast() end
    if hub.stopClick then hub.stopClick() end
    if hub.stopFishing then hub.stopFishing() end
    if hub.stopTear then hub.stopTear() end
    hub.log("HUB","STOP semua diminta. Tunggu proses berhenti sebelum mulai lagi.")
end
stopAll.Activated:Connect(stopModules)
minimize.Activated:Connect(function() window.Visible=false; panda.Visible=true end)
panda.Activated:Connect(function() panda.Visible=false; window.Visible=true end)
local dragConnections={}
local dragging=false
local dragOrigin, windowOrigin
header.InputBegan:Connect(function(input)
    if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
        dragging=true; dragOrigin=input.Position; windowOrigin=window.Position
    end
end)
table.insert(dragConnections,UIS.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType==Enum.UserInputType.MouseMovement or input.UserInputType==Enum.UserInputType.Touch) then
        local delta=input.Position-dragOrigin
        window.Position=UDim2.new(windowOrigin.X.Scale,windowOrigin.X.Offset+delta.X,windowOrigin.Y.Scale,windowOrigin.Y.Offset+delta.Y)
    end
end))
table.insert(dragConnections,UIS.InputEnded:Connect(function(input)
    if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then dragging=false end
end))
close.Activated:Connect(function()
    stopModules(); hub.alive=false
    for _,connection in ipairs(dragConnections) do connection:Disconnect() end
    screen:Destroy()
end)
local function label(parent,text,y,height)
    return make("TextLabel",{Position=UDim2.fromOffset(8,y),Size=UDim2.new(1,-16,0,height),BackgroundTransparency=1,Text=text,TextColor3=white,TextSize=14,TextWrapped=true,Font=Enum.Font.Gotham,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top},parent)
end
label(pages.Utama,"DNA by Panda | Hub V1",8,30)
label(pages.Utama,"Auto Perfection\nCharge ambang 0.999, auto reel, delay 0–10 detik, jeda cutscene berbasis kamera. Tetap menggunakan input mouse PC.",48,90)
label(pages.Utama,"Tear Scan\nPemantau Tear yang terbaca di klien, lampu notifikasi, dan rute 21 titik. START RUTE memindahkan karakter; tidak mengoleksi otomatis.",145,100)
label(pages.Utama,"Jangan jalankan rute dan memancing bersamaan. Minimize panel tidak menghentikan proses. X menghentikan modul lalu menutup hub. Tampilan sentuh tidak menjamin auto-fishing HP bekerja.",255,100)

-- Six explicit destinations supplied by the user. These are character-center coordinates.
-- This menu does not change the existing Tear scan route or its reference points.
local destinations = {
    {"Black Market", -9698.827, -74.280, -1738.109},
    {"Lava Basin", 985.778, 85.956, -10242.867},
    {"Mesin Cuaca", -1481.218, 11.407, 1832.173},
    {"Crystal Depth", 5614.175, -903.105, 15345.863},
    {"Labirin", 3349.252, -297.441, 3085.864},
    {"Underwater", -3141.325, -642.977, -10447.790},
    {"Cooper Canyon Luar", -4149.375, 7.947, 622.095},
    {"Cooper Canyon Dalam", -4074.773, -547.175, 526.702},
    
    }
local areaPage = pages["Teleport Area"]
label(areaPage,"TELEPORT AREA",4,26)
local areaInfo=label(areaPage,"",34,0)
areaInfo.Visible=false
local areaList=make("ScrollingFrame",{Name="DaftarArea",Position=UDim2.fromOffset(0,40),Size=UDim2.fromOffset(430,198),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=4,CanvasSize=UDim2.fromOffset(0,math.ceil(#destinations/2)*44),ClipsDescendants=true},areaPage)
local selectedArea=nil
local areaButtons={}
for index,entry in ipairs(destinations) do
    local destination=entry
    local column=(index-1)%2
    local row=math.floor((index-1)/2)
    local choice=make("TextButton",{
        Size=UDim2.fromOffset(201,36),Position=UDim2.fromOffset(8+column*209,row*44),
        Text=destination[1],TextSize=14,Font=Enum.Font.Gotham,
        TextColor3=white,BackgroundColor3=soft,BorderSizePixel=0
    },areaList)
    make("UICorner",{CornerRadius=UDim.new(0,6)},choice)
    areaButtons[index]=choice
    choice.Activated:Connect(function()
        selectedArea=destination
        for key,control in ipairs(areaButtons) do control.BackgroundColor3=key==index and purple or soft end
        areaInfo.Text=string.format("%s | X %.3f  Y %.3f  Z %.3f",destination[1],destination[2],destination[3],destination[4])
    end)
end
local areaStatus=label(areaPage,"",245,36)
local moveButton=make("TextButton",{
    Size=UDim2.fromOffset(414,40),Position=UDim2.fromOffset(8,290),Text="TELEPORT KE AREA TERPILIH",
    TextSize=14,Font=Enum.Font.GothamBold,TextColor3=white,BackgroundColor3=purple,BorderSizePixel=0
},areaPage)
make("UICorner",{CornerRadius=UDim.new(0,6)},moveButton)
-- Static helper text removed; status/errors appear only when relevant.
local areaBusy=false
moveButton.Activated:Connect(function()
    if not hub.alive or areaBusy then return end
    if not selectedArea then areaStatus.Text="Pilih salah satu area dahulu."; return end
    if (hub.fishingRunning and hub.fishingRunning()) or (hub.clickRunning and hub.clickRunning()) then
        areaStatus.Text="STOP Auto Perfection / Auto Klik dahulu, tunggu proses berhenti."; return
    end
    if hub.tearScanning and hub.tearScanning() then
        areaStatus.Text="Tekan JEDA RUTE di Tear Scan dahulu."; return
    end
    local camera=workspace.CurrentCamera
    if not camera or camera.CameraType==Enum.CameraType.Scriptable then
        areaStatus.Text="Tunggu kamera/cutscene kembali normal sebelum teleport."; return
    end
    local character=player.Character
    local root=character and character:FindFirstChild("HumanoidRootPart")
    local humanoid=character and character:FindFirstChildOfClass("Humanoid")
    if not root or not humanoid or humanoid.Health<=0 then
        areaStatus.Text="Karakter belum siap / sedang mati."; return
    end
    local target=selectedArea
    local destination=Vector3.new(target[2],target[3],target[4])
    areaBusy=true
    local ok,err=pcall(function()
        character:PivotTo(CFrame.new(destination))
    end)
    if not ok then
        areaBusy=false
        areaStatus.Text="Perpindahan gagal. Lihat Log."
        hub.log("AREA",tostring(err))
        return
    end
    areaStatus.Text="Perpindahan diminta: "..target[1]
    hub.log("AREA",string.format("Permintaan ke %s | %.3f, %.3f, %.3f",target[1],target[2],target[3],target[4]))
    task.delay(0.5,function()
        areaBusy=false
        if not hub.alive then return end
        if player.Character~=character or not root:IsDescendantOf(character) then
            areaStatus.Text="Karakter berubah setelah permintaan teleport."; return
        end
        local distance=(root.Position-destination).Magnitude
        areaStatus.Text=string.format("%s | Jarak dari koordinat target saat dicek: %.1f stud",target[1],distance)
        hub.log("AREA",areaStatus.Text)
    end)
end)

-- Center-click module: requires executor mousemoveabs/mouse1press/mouse1release.
local clickPage=pages["Auto Klik"]
label(clickPage,"AUTO KLIK | TENGAH LAYAR",4,30)
local clickStatus=label(clickPage,"Siap. Titik klik mengikuti pusat viewport Roblox.",38,45)
local doubleMode=false
local unitMS=false
local clickRunning=false
local clickStop=false
hub.clickRunning=function() return clickRunning end
local modeButton=make("TextButton",{Position=UDim2.fromOffset(8,92),Size=UDim2.fromOffset(201,36),Text="Mode: SINGLE",TextSize=14,BackgroundColor3=soft,TextColor3=white},clickPage)
local unitButton=make("TextButton",{Position=UDim2.fromOffset(221,92),Size=UDim2.fromOffset(201,36),Text="Unit: s (detik)",TextSize=14,BackgroundColor3=soft,TextColor3=white},clickPage)
label(clickPage,"Jeda antar-rangkaian klik:",143,26)
local intervalBox=make("TextBox",{Position=UDim2.fromOffset(8,176),Size=UDim2.fromOffset(414,36),Text="1",ClearTextOnFocus=false,TextSize=16,BackgroundColor3=soft,TextColor3=white},clickPage)
label(clickPage,"Single = 1 klik. Double = 2 klik, jeda lepas 80 ms. Jeda di atas dihitung setelah satu rangkaian selesai. Minimum jeda: 10 ms.",224,62)
local clickStart=make("TextButton",{Position=UDim2.fromOffset(8,296),Size=UDim2.fromOffset(201,38),Text="START AUTO KLIK",TextSize=13,BackgroundColor3=Color3.fromRGB(40,145,90),TextColor3=white},clickPage)
local clickStopButton=make("TextButton",{Position=UDim2.fromOffset(221,296),Size=UDim2.fromOffset(201,38),Text="STOP AUTO KLIK",TextSize=13,BackgroundColor3=Color3.fromRGB(133,42,66),TextColor3=white},clickPage)
label(clickPage,"F6: START | F7: STOP (juga saat minimize). Mulai setelah 3 detik. Roblox tetap di depan; edit setting saat STOP.",342,36)
local marker=make("Frame",{Name="CenterClickPoint",Size=UDim2.fromOffset(6,6),AnchorPoint=Vector2.new(0.5,0.5),BackgroundColor3=Color3.fromRGB(255,90,150),BorderSizePixel=0,Visible=false,ZIndex=20},screen)
make("UICorner",{CornerRadius=UDim.new(1,0)},marker)
modeButton.Activated:Connect(function()
    if clickRunning then clickStatus.Text="STOP dahulu untuk mengganti mode."; return end
    doubleMode=not doubleMode
    modeButton.Text=doubleMode and "Mode: DOUBLE" or "Mode: SINGLE"
end)
unitButton.Activated:Connect(function()
    if clickRunning then clickStatus.Text="STOP dahulu untuk mengganti unit."; return end
    local number=tonumber((intervalBox.Text:gsub(",",".")))
    if not number or number~=number or number<=0 or number==math.huge then clickStatus.Text="Isi jeda dengan angka positif dahulu."; return end
    unitMS=not unitMS
    intervalBox.Text=string.format("%.6g",unitMS and number*1000 or number/1000)
    unitButton.Text=unitMS and "Unit: ms (milidetik)" or "Unit: s (detik)"
end)
hub.stopClick=function()
    clickStop=true
    if clickRunning then pcall(mouse1release) end
    marker.Visible=false
end
clickStopButton.Activated:Connect(hub.stopClick)
local function clickActive() return hub.alive and clickRunning and not clickStop end
local function clickWait(seconds)
    local deadline=os.clock()+seconds
    repeat
        if not clickActive() then return false end
        task.wait()
    until os.clock()>=deadline
    return clickActive()
end
local function centerPoint()
    local camera=workspace.CurrentCamera
    if not camera then return nil end
    local size=camera.ViewportSize
    local x,y=math.floor(size.X/2),math.floor(size.Y/2)
    local inset=game:GetService("GuiService"):GetGuiInset()
    marker.Position=UDim2.fromOffset(x-inset.X,y-inset.Y)
    return x,y
end
local function centerOverHub(x,y)
    for _,obj in ipairs(playerGui:GetGuiObjectsAtPosition(x,y)) do
        if obj~=marker and obj:IsDescendantOf(screen) then return true end
    end
    return false
end
local function startAutoClick()
    if clickRunning or not hub.alive then return end
    if (hub.fishingRunning and hub.fishingRunning()) or (hub.tearScanning and hub.tearScanning()) then
        clickStatus.Text="STOP memancing / JEDA RUTE Tear dahulu."; return
    end
    if type(mousemoveabs)~="function" or type(mouse1press)~="function" or type(mouse1release)~="function" then
        clickStatus.Text="Fungsi input tengah layar tidak tersedia pada executor ini."
        hub.log("KLIK",clickStatus.Text); return
    end
    local number=tonumber((intervalBox.Text:gsub(",",".")))
    local delay=number and (unitMS and number/1000 or number)
    if not delay or delay~=delay or delay<0.01 or delay>3600 then
        clickStatus.Text="Jeda harus 0.01–3600 s atau 10–3600000 ms."; return
    end
    local countPerSequence=doubleMode and 2 or 1
    clickRunning=true; clickStop=false
    task.spawn(function()
        local ok,err=pcall(function()
            clickStatus.Text="Mulai 3 detik lagi. Titik klik di tengah Roblox."
            hub.log("KLIK",string.format("START %s | Jeda %.4f s",countPerSequence==2 and "DOUBLE" or "SINGLE",delay))
            if not clickWait(3) then return end
            while clickActive() do
                local x,y=centerPoint()
                if not x then error("Kamera belum tersedia.") end
                marker.Visible=true
                if UIS:GetFocusedTextBox() or centerOverHub(x,y) then
                    clickStatus.Text="JEDA: ada input teks / panel DNA di tengah. Geser panel ke samping."
                    if not clickWait(0.1) then break end
                else
                    clickStatus.Text="Aktif | "..(countPerSequence==2 and "DOUBLE" or "SINGLE").." | Titik tengah"
                    for index=1,countPerSequence do
                        if not clickActive() then break end
                        local cx,cy=centerPoint()
                        if not cx then error("Kamera tidak tersedia.") end
                        if UIS:GetFocusedTextBox() or centerOverHub(cx,cy) then break end
                        mousemoveabs(cx,cy)
                        if not clickActive() then break end
                        mouse1press()
                        local held=clickWait(0.02)
                        mouse1release()
                        if not held then break end
                        if index<countPerSequence and not clickWait(0.08) then break end
                    end
                    if not clickWait(delay) then break end
                end
            end
        end)
        pcall(mouse1release)
        marker.Visible=false
        clickRunning=false
        clickStatus.Text=ok and "Auto Klik berhenti." or "Error: "..tostring(err)
        hub.log("KLIK",clickStatus.Text)
    end)
end
clickStart.Activated:Connect(startAutoClick)
local clickShortcut=UIS.InputBegan:Connect(function(input,processed)
    if not hub.alive then return end
    -- STOP must work even when a text box is focused or input is processed.
    if input.KeyCode==Enum.KeyCode.F7 then
        hub.stopClick()
        clickStatus.Text="STOP Auto Klik diminta lewat F7."
        return
    end
    if input.KeyCode==Enum.KeyCode.F6 and not processed and not UIS:GetFocusedTextBox() then
        startAutoClick()
    end
end)
table.insert(dragConnections,clickShortcut)

local startTear=make("TextButton",{Position=UDim2.fromOffset(8,310),Size=UDim2.fromOffset(414,40),Text="AKTIFKAN / MULAI ULANG MONITOR TEAR",BackgroundColor3=purple,TextColor3=white,TextSize=12},pages["Tear Scan"])
local function styleModule(host)
    for _,obj in ipairs(host:GetDescendants()) do
        if obj:IsA("TextBox") then obj.BackgroundColor3=soft; obj.TextColor3=white; obj.BorderSizePixel=0
        elseif obj:IsA("TextButton") then
            obj.BorderSizePixel=0
            if obj.BackgroundColor3==Color3.fromRGB(163,162,165) then obj.BackgroundColor3=soft; obj.TextColor3=white end
        end
    end
end
show("Utama")
hub.log("HUB","Siap. Modul tidak memancing atau menjalankan rute sampai START ditekan.")

local function runFishing(host)
-- DNA by Panda V4 - pause for Scriptable camera; never changes camera or skips cutscenes.
-- PC mouse-input test. Stop older scripts before executing.
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local gui = player:WaitForChild("PlayerGui", 10)
if not gui then return end
if type(mouse1press) ~= "function" or type(mouse1release) ~= "function" then
    warn("[DNA V5] Fungsi klik tidak tersedia.")
    return
end
-- Duplicate hub instances are handled by the shared shell.
local function path(names)
    local obj = gui
    for _, name in ipairs(names) do obj = obj and obj:FindFirstChild(name) end
    return obj
end
local function getCharge() return path({"Charge", "Main", "CanvasGroup", "Bar"}) end
local function getReelLabel() return path({"Fishing", "Main", "TopTop", "Top", "ItemName"}) end
local function getThrowLabel() return path({"Indicator", "Box", "Horizontal", "Label"}) end
-- Fishing UI is resolved again when START runs; the hub can open before a rod is equipped.
-- Hiding old panels does NOT stop their running tasks.
for _, name in ipairs({"DNAByPandaV4", "DNAByPandaV3", "DNAByPandaV2", "DNAByPanda", "FishingThresholdTest", "FishingLoopV2", "FishingLoopPanel", "FullFishingTest", "ReelTestPanel", "ReelTestV2", "ReelStageTest", "ReelTestV3"}) do
    local old = gui:FindFirstChild(name)
    if old then old.Enabled = false end
end
local function make(class, properties, parent)
    local obj = Instance.new(class)
    for key, value in pairs(properties) do obj[key] = value end
    obj.Parent = parent
    return obj
end
local screen = hub.screen
local panel = make("Frame", {
    Size = UDim2.fromOffset(320, 370), Position = UDim2.fromOffset(20, 90),
    BackgroundColor3 = Color3.fromRGB(26, 29, 35)
}, host)
panel.Position = UDim2.fromOffset(0, 0)
panel.Size = UDim2.fromOffset(430, 370)
panel.Name = "FishingModule"
make("UICorner", {CornerRadius = UDim.new(0, 12)}, panel)
make("TextLabel", {
    Size = UDim2.new(1, -60, 0, 42), Position = UDim2.fromOffset(12, 0),
    BackgroundTransparency = 1, Text = "DNA by Panda", TextColor3 = Color3.new(1, 1, 1),
    TextSize = 20, Font = Enum.Font.GothamBold, TextXAlignment = Enum.TextXAlignment.Left
}, panel)
local minimize = make("TextButton", {
    Size = UDim2.fromOffset(36, 30), Position = UDim2.new(1, -44, 0, 6), Text = "—", TextSize = 22
}, panel)
local panda = make("TextButton", {
    Size = UDim2.fromOffset(58, 58), Position = UDim2.fromOffset(20, 90), Text = "🐼",
    TextSize = 34, Visible = false, BackgroundColor3 = Color3.fromRGB(35, 39, 47)
}, screen)
make("UICorner", {CornerRadius = UDim.new(1, 0)}, panda)
local status = make("TextLabel", {
    Size = UDim2.new(1, -24, 0, 55), Position = UDim2.fromOffset(12, 42),
    BackgroundTransparency = 1, Text = "Siap | Menunggu START",
    TextColor3 = Color3.fromRGB(190, 230, 210), TextWrapped = true, TextSize = 14
}, panel)
local settings = {cycle = 0.1, click = 0.12, bite = 40, ready = 60}
local boxes, applySettings = {}, {}
local function addSetting(key, caption, y, low, high)
    make("TextLabel", {
        Size = UDim2.fromOffset(205, 32), Position = UDim2.fromOffset(12, y),
        BackgroundTransparency = 1, Text = caption, TextColor3 = Color3.new(1, 1, 1),
        TextXAlignment = Enum.TextXAlignment.Left, TextSize = 13
    }, panel)
    local box = make("TextBox", {
        Size = UDim2.fromOffset(80, 32), Position = UDim2.fromOffset(228, y),
        Text = tostring(settings[key]), ClearTextOnFocus = false, TextSize = 16
    }, panel)
    boxes[key] = box
    local function apply()
        local text = box.Text:gsub(",", ".")
        local value = tonumber(text)
        if value and value == value and value >= low and value <= high then
            settings[key] = value
        else
            local message = "Nilai harus " .. low .. " sampai " .. high .. ". Dipertahankan: " .. settings[key]
            status.Text = message
            warn("[DNA V5] " .. message)
        end
        box.Text = tostring(settings[key])
        hub.values[key] = settings[key]
    end
    local function stepButton(text, x, delta)
        local control = make("TextButton", {Size = UDim2.fromOffset(32, 32), Position = UDim2.fromOffset(x, y), Text = text, TextSize = 18}, panel)
        control.Activated:Connect(function()
            if (hub.fishingRunning and hub.fishingRunning()) or (hub.clickRunning and hub.clickRunning()) then return end
            local value = tonumber((box.Text:gsub(",", "."))) or settings[key]
            box.Text = tostring(math.round(math.clamp(value + delta, low, high) * 100) / 100)
            apply()
        end)
    end
    stepButton("-", 320, key == "cycle" and -0.05 or key == "click" and -0.01 or -1)
    stepButton("+", 358, key == "cycle" and 0.05 or key == "click" and 0.01 or 1)
    hub.values[key] = settings[key]
    applySettings[key] = apply
    box.FocusLost:Connect(apply)
end
addSetting("cycle", "Jeda setelah siap lempar (dtk)", 105, 0, 10)
addSetting("click", "Jeda lepas antar-klik (dtk)", 148, 0.05, 1)
addSetting("bite", "Batas tunggu sambaran (dtk)", 191, 10, 90)
addSetting("ready", "Batas tunggu siap lempar (dtk)", 234, 10, 180)
make("TextLabel", {
    Size = UDim2.new(1, -24, 0, 28), Position = UDim2.fromOffset(12, 277),
    BackgroundTransparency = 1, Text = "Tekan: 0.08 dtk | Ambang charge: 0.999",
    TextColor3 = Color3.fromRGB(180, 185, 195), TextSize = 12
}, panel)
local start = make("TextButton", {
    Size = UDim2.fromOffset(140, 44), Position = UDim2.fromOffset(12, 314), Text = "START",
    BackgroundColor3 = Color3.fromRGB(40, 145, 90), TextColor3 = Color3.new(1, 1, 1)
}, panel)
local stop = make("TextButton", {
    Size = UDim2.fromOffset(140, 44), Position = UDim2.fromOffset(168, 314), Text = "STOP",
    BackgroundColor3 = Color3.fromRGB(170, 55, 65), TextColor3 = Color3.new(1, 1, 1)
}, panel)
minimize.Activated:Connect(function() panel.Visible = false; panda.Visible = true end)
panda.Activated:Connect(function() panda.Visible = false; panel.Visible = true end)
minimize.Visible = false
panda.Visible = false
local running, cancelled = false, false
hub.fishingRunning = function() return running end
local chargeConnection = nil
local function disconnectCharge()
    if chargeConnection then chargeConnection:Disconnect(); chargeConnection = nil end
end
local function report(text) status.Text = text; hub.log("FISH", text); print("[DNA HUB] " .. text) end
local SCENE = "DNA_CAMERA_PAUSE"
local scenePending = false
local function cameraBlocked()
    local camera = workspace.CurrentCamera
    return not camera or camera.CameraType == Enum.CameraType.Scriptable
end
local function check(ignoreScene)
    if cancelled then error("Dihentikan dengan STOP.", 0) end
    if not screen:IsDescendantOf(gui) then error("Panel sudah tidak tersedia.", 0) end
    if not ignoreScene and (scenePending or cameraBlocked()) then
        scenePending = true
        error(SCENE, 0)
    end
end
local function waitScene()
    check(true)
    if not scenePending and not cameraBlocked() then return end
    disconnectCharge()
    pcall(mouse1release)
    report("JEDA kamera cutscene. Menunggu normal + 1 detik...")
    local stableSince = nil
    local deadline = os.clock() + 120
    while os.clock() < deadline do
        check(true)
        if cameraBlocked() then
            stableSince = nil
        else
            stableSince = stableSince or os.clock()
            if os.clock() - stableSince >= 1 then
                scenePending = false
                report("Kamera normal 1 detik. Memeriksa kesiapan lempar kembali.")
                return
            end
        end
        task.wait()
    end
    error("Kamera belum normal setelah 120 detik. Berhenti.", 0)
end
local function waitSafe(seconds)
    local finishAt = os.clock() + seconds
    repeat check(); task.wait() until os.clock() >= finishAt
    check()
end
local function shown(obj)
    if not obj or not obj:IsA("GuiObject") or not obj:IsDescendantOf(gui) then return false end
    local current = obj
    while current and current ~= gui do
        if current:IsA("GuiObject") then
            if not current.Visible or current.AbsoluteSize.X <= 0 or current.AbsoluteSize.Y <= 0 then return false end
            if current:IsA("CanvasGroup") and current.GroupTransparency >= 0.99 then return false end
        elseif current:IsA("ScreenGui") and not current.Enabled then return false end
        current = current.Parent
    end
    local camera = workspace.CurrentCamera
    if not camera then return false end
    local pos, size, view = obj.AbsolutePosition, obj.AbsoluteSize, camera.ViewportSize
    return pos.X < view.X and pos.Y < view.Y and pos.X + size.X > 0 and pos.Y + size.Y > 0
end
local function hasText(obj, first, second)
    if not obj then return false end
    if not (obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox")) then return false end
    local text = string.lower(obj.Text)
    return string.find(text, first, 1, true) ~= nil and string.find(text, second, 1, true) ~= nil
end
local function reelActive()
    local obj = getReelLabel()
    return hasText(obj, "click", "fast") and shown(obj)
end
local function throwReady()
    local obj = getThrowLabel()
    local backpack = gui:FindFirstChild("Backpack")
    local backpackReady = not backpack or not backpack:IsA("ScreenGui") or backpack.Enabled
    return not cameraBlocked() and not scenePending and backpackReady
        and hasText(obj, "click", "throw") and shown(obj) and not reelActive()
end
local function pointerBlocked()
    for _, box in pairs(boxes) do if box:IsFocused() then return true end end
    local mouse = player:GetMouse()
    for _, obj in ipairs(gui:GetGuiObjectsAtPosition(mouse.X, mouse.Y)) do
        if obj:IsDescendantOf(screen) then return true end
    end
    return false
end
local function readyToClick()
    check()
    local deadline = os.clock() + 3
    while pointerBlocked() do
        check()
        if os.clock() >= deadline then error("Kursor atau ketikan masih di panel. Berhenti.", 0) end
        task.wait()
    end
end
local function waitForThrow(useDelay)
    local deadline = os.clock() + settings.ready
    local readySince, previous = nil, nil
    report("Menunggu indikator siap lempar...")
    while os.clock() < deadline do
        check()
        local ready = throwReady()
        if ready ~= previous then previous = ready; print("[DNA V5] Siap lempar:", ready) end
        if ready then
            if not readySince then readySince = os.clock() end
            local pause = useDelay and settings.cycle or 0
            if os.clock() - readySince >= pause then
                readyToClick()
                if throwReady() then return end
                readySince = nil
            else status.Text = "Siap lempar. Jeda " .. pause .. " detik" end
        else
            readySince = nil
            status.Text = "Menunggu indikator siap lempar..."
        end
        task.wait()
    end
    error("Batas waktu menunggu siap lempar tercapai.", 0)
end
local function cast()
    check()
    if not throwReady() then return false end
    local bar = getCharge()
    if not bar or not bar:IsA("GuiObject") then error("Bar charge tidak ditemukan.", 0) end
    local sawLow, triggered, armed = false, false, false
    local releaseError, peak = nil, nil
    local changes, began = 0, os.clock()
    disconnectCharge()
    chargeConnection = bar:GetPropertyChangedSignal("Size"):Connect(function()
        if not armed or triggered or cancelled or scenePending or cameraBlocked() then return end
        local value = bar.Size.Y.Scale
        changes += 1
        peak = peak and math.max(peak, value) or value
        if value < 0.5 then sawLow = true end
        if sawLow and value >= 0.999 then
            triggered = true
            local ok, err = pcall(mouse1release)
            if not ok then releaseError = tostring(err) end
            print(string.format("[DNA V5] Charge lepas %.7f | %.3f detik", value, os.clock() - began))
        end
    end)
    armed = true
    mouse1press()
    local deadline = os.clock() + 6
    while not triggered and os.clock() < deadline do
        check()
        if not bar:IsDescendantOf(gui) then error("Objek charge berubah saat mengisi.", 0) end
        -- No observed charge updates: release instead of holding for six seconds.
        if changes == 0 and os.clock() - began >= 1 then break end
        task.wait()
    end
    armed = false
    disconnectCharge()
    print("[DNA V5] Charge | Perubahan:", changes, "| Puncak:", peak or "tidak ada data", "| SawLow:", sawLow)
    if releaseError then error("Pelepasan klik gagal: " .. releaseError, 0) end
    if not triggered then
        local released, err = pcall(mouse1release)
        if not released then error("Gagal melepas input: " .. tostring(err), 0) end
        check()
        if changes == 0 then
            report("Charge belum mulai. Input dilepas untuk pemulihan.")
            return false
        end
        -- A partially observed charge may have produced a cast; do not blindly recast.
        error("Charge berubah tetapi ambang belum tercapai. Berhenti agar tidak salah lempar.", 0)
    end
    return true
end
local function stopFishing()
    cancelled = true
    disconnectCharge()
    pcall(mouse1release)
    status.Text = "STOP diminta."
end
hub.stopFishing = stopFishing
stop.Activated:Connect(stopFishing)
start.Activated:Connect(function()
    if not hub.alive then return end
    if running then return end
    if hub.clickRunning and hub.clickRunning() then
        report("STOP Auto Klik dahulu sebelum Auto Perfection.")
        return
    end
    if hub.tearScanning and hub.tearScanning() then
        report("Jeda rute Tear dahulu sebelum memancing.")
        return
    end
    for _, box in pairs(boxes) do
        if box:IsFocused() then report("Selesaikan pengisian setting dahulu."); return end
    end
    if reelActive() then report("Tunggu tarikan saat ini selesai sebelum START."); return end
    for _, apply in pairs(applySettings) do apply() end
    running, cancelled = true, false
    scenePending = false
    task.spawn(function()
        local cycles = 0
        local cameraMonitor = game:GetService("RunService").Heartbeat:Connect(function()
            if not cancelled and not scenePending and cameraBlocked() then
                scenePending = true
                disconnectCharge()
                pcall(mouse1release)
                report("Mode kamera cutscene terdeteksi. Input dijeda.")
            end
        end)
        local ok, err = pcall(function()
            report("Mulai 3 detik lagi. Arahkan kursor ke air.")
            local countdown = os.clock() + 3
            repeat check(true); task.wait() until os.clock() >= countdown
            while not cancelled do
                waitScene()
                local cycleOK, cycleError = pcall(function()
                local castAccepted = false
                for attempt = 1, 3 do
                    waitForThrow(cycles > 0 or attempt > 1)
                    report("Siklus " .. (cycles + 1) .. " | Percobaan lempar " .. attempt .. "/3")
                    castAccepted = cast()
                    if castAccepted then break end
                    if attempt < 3 then
                        report("Jeda pemulihan 1 detik. Setelah itu periksa kesiapan lagi.")
                        waitSafe(1)
                        -- Late Click Fast means a cast may already have occurred.
                        if reelActive() then
                            castAccepted = true
                            report("Tarikan aktif terdeteksi saat pemulihan; tidak melempar ulang.")
                            break
                        end
                    end
                end
                if not castAccepted then
                    error("Tiga percobaan belum memulai charge. Berhenti untuk keamanan.", 0)
                end
                report("Menunggu sambaran...")
                local deadline = os.clock() + settings.bite
                while not reelActive() and os.clock() < deadline do check(); task.wait() end
                check()
                if not reelActive() then error("Batas waktu menunggu sambaran tercapai.", 0) end
                report("Menarik...")
                deadline = os.clock() + 10
                local clicks = 0
                while reelActive() and os.clock() < deadline do
                    readyToClick()
                    if not reelActive() then break end
                    mouse1press()
                    waitSafe(0.08)
                    mouse1release()
                    clicks += 1
                    if not reelActive() then break end
                    waitSafe(settings.click)
                end
                check()
                if reelActive() then error("Batas waktu tarikan tercapai.", 0) end
                cycles += 1
                print("[DNA V5] Tahap tarikan berakhir | Siklus:", cycles, "| Perintah klik:", clicks)
                end)
                if not cycleOK then
                    disconnectCharge()
                    pcall(mouse1release)
                    check(true)
                    if cycleError == SCENE or scenePending or cameraBlocked() then
                        scenePending = true
                        waitScene()
                    else
                        error(cycleError, 0)
                    end
                end
            end
        end)
        cameraMonitor:Disconnect()
        disconnectCharge()
        pcall(mouse1release)
        running = false
        if not ok then report(tostring(err)) else report("Dihentikan.") end
        print("[DNA V5] Berhenti | Total tahap tarikan berakhir:", cycles)
    end)
end)
print("[DNA V5] DNA by Panda siap.")

end

local function runTear(host)
-- Tear monitor + manual START route scan.
-- Moves the local character; no automatic collection or anti-cheat bypass.

local W = game:GetService("Workspace")
local Players = game:GetService("Players")
local H = game:GetService("HttpService")
local player = Players.LocalPlayer
local parent = player and player:FindFirstChildOfClass("PlayerGui")
if not parent then
    warn("TEAR_MAP | Karakter/UI belum siap.")
    return
end

local UI_NAME = "TearMapMonitor"
if parent:FindFirstChild(UI_NAME) then
    warn("TEAR_MAP | Pemantau ini masih ada. Tekan STOP dahulu.")
    return
end

local points = {
    {"Fisherman", 43.6, 9.9, 2813.2},
    {"Kohana", -643.8, 16.0, 627.4},
    {"Stringray", -2043.6, 5.8, -587.4},
    {"Coral", -2794.4, 9.3, 2094.1},
    {"Tropical", -2038.5, 6.3, 3666.0},
    {"Crater", 974.1, 7.4, 4892.2},
    {"Highwind", 469.3, 1897.9, -5666.4},
    {"Pirate Cove", 3330.6, 4.2, 3540.4},
    {"Gloomcamp", 5827.2, -860.2, 12328.3},
    {"Planetary Obser", 385.3, 3.3, 2147.3},
    {"Cloudstone Temple", 287.7, 690.1, -5573.2},
    {"Lava Basin", 1022.5, 85.9, -10243.9},
    {"Ancient Jungle", 1313.1, 7.8, -177.6},
    {"Esoteric Groove", 2425.7, -1150.3, 1299.0},
    {"Esoteric", 3195.0, -1302.7, 1457.4},
    {"Canyoon Mines", -4166.6, -554.2, 534.8},
    {"Underwater", -3183.4, -636.6, -10232.1},
    {"Ancient Ruin", 6050.2, -553.0, 4444.1},
    {"Elemental", -664.6, 4.2, 5155.2},
    {"Ruang Tahta", -1235.2, -853.1, 5502.5},
    {"Cooper Canyon", -4145.0, 7.9, 617.4},
}

for _, point in ipairs(points) do
    point.position = Vector3.new(point[2], point[3], point[4])
end

local statusLabel
local started = os.clock()
local running = true
local reason = "MANUAL"
local previous = {}
local first = true
local reports = 0

local function round(n)
    return math.round(n * 10) / 10
end

local function log(kind, data)
    data = data or {}
    data.kind = kind
    data.seconds = math.floor(os.clock() - started)
    local ok, text = pcall(function()
        return H:JSONEncode(data)
    end)
    if ok then print("TEAR_MAP | " .. text); hub.log("TEAR", text) end
end

local function nearest(position)
    local name, distance
    for _, point in ipairs(points) do
        local d = (position - point.position).Magnitude
        if not distance or d < distance then
            name, distance = point[1], d
        end
    end
    return name, distance
end

local function positionOf(object)
    if object:IsA("BasePart") then
        return object.Position
    elseif object:IsA("Model") then
        return object:GetPivot().Position
    elseif object:IsA("Attachment") then
        return object.WorldPosition
    end
end

local function report(kind, position)
    local name, distance = nearest(position)
    reports = reports + 1
    log(kind, {
        nearest_reference = name,
        reference_distance = round(distance),
        x = round(position.X),
        y = round(position.Y),
        z = round(position.Z),
    })
end

local gui = hub.screen

local panel = Instance.new("Frame")
panel.Size = UDim2.fromOffset(260, 215)
panel.Position = UDim2.new(0, 12, 0.5, -75)
panel.BackgroundColor3 = Color3.fromRGB(29, 24, 40)
panel.BorderSizePixel = 0
panel.Parent = host
panel.Name = "TearModule"
panel.Position = UDim2.fromOffset(0, 0)
panel.Size = UDim2.fromOffset(430, 300)
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = panel

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -44, 0, 28)
title.Position = UDim2.fromOffset(10, 2)
title.BackgroundTransparency = 1
title.Text = "DNA by Panda"
title.Font = Enum.Font.GothamBold
title.TextSize = 13
title.TextColor3 = Color3.fromRGB(225, 205, 255)
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = panel

local minimize = Instance.new("TextButton")
minimize.Size = UDim2.fromOffset(28, 24)
minimize.Position = UDim2.new(1, -34, 0, 4)
minimize.BackgroundColor3 = Color3.fromRGB(65, 48, 85)
minimize.TextColor3 = Color3.new(1, 1, 1)
minimize.TextSize = 18
minimize.Text = "-"
minimize.Parent = panel

local panda = Instance.new("TextButton")
panda.Size = UDim2.fromOffset(44, 44)
panda.Position = panel.Position
panda.BackgroundColor3 = Color3.fromRGB(45, 32, 62)
panda.Text = "🐼"
panda.TextSize = 28
panda.Visible = false
panda.Parent = gui
local pandaCorner = Instance.new("UICorner")
pandaCorner.CornerRadius = UDim.new(1, 0)
pandaCorner.Parent = panda

local button = Instance.new("TextButton")
button.Size = UDim2.new(1, -16, 0, 25)
button.Position = UDim2.new(0, 8, 1, -32)
button.Text = "STOP"
button.TextSize = 12
button.BackgroundColor3 = Color3.fromRGB(125, 38, 65)
button.TextColor3 = Color3.new(1, 1, 1)
button.Parent = panel

statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(1, -16, 0, 80)
statusLabel.Position = UDim2.fromOffset(8, 31)
statusLabel.BackgroundTransparency = 1
statusLabel.TextColor3 = Color3.new(1, 1, 1)
statusLabel.Font = Enum.Font.Gotham
statusLabel.TextSize = 11
statusLabel.TextWrapped = true
statusLabel.Text = "Menunggu Tear yang tersedia di klien..."
statusLabel.Parent = panel
-- Lampu notifikasi terpisah dari detektor jarak.
local notificationConnections = {}
local lamp = Instance.new("Frame")
lamp.Name = "LampuNotifikasi"
lamp.Size = UDim2.fromOffset(12, 12)
lamp.Position = UDim2.new(1, -54, 0, 10)
lamp.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
lamp.BorderSizePixel = 0
lamp.Parent = panel
local lampCorner = Instance.new("UICorner", lamp)
lampCorner.CornerRadius = UDim.new(1, 0)
title.Size = UDim2.new(1, -70, 0, 28)
local smallLamp = lamp:Clone()
smallLamp.Position = UDim2.new(1, -13, 0, 1)
smallLamp.Parent = panda
local TextChatService = game:GetService("TextChatService")
local watchedText = setmetatable({}, {__mode = "k"})
local function notificationConnect(signal, callback)
    table.insert(notificationConnections, signal:Connect(callback))
end
local function hasWord(text, words)
    for _, word in ipairs(words) do
        if string.find(text, word, 1, true) then return true end
    end
    return false
end
local function readNotification(raw)
    if not running or type(raw) ~= "string" then return end
    local text = string.lower(raw:gsub("<[^>]->", ""))
    if not string.find(text, "tear", 1, true) then return end
    local color
    if hasWord(text, {"found an anomaly tear", "anomaly tear gave you", "collected", "claimed", "picked up", "diambil", "mengambil", "dikumpulkan"}) then
        color = Color3.fromRGB(220, 40, 45)
    elseif hasWord(text, {"has opened", "spawn", "appeared", "muncul"}) then
        color = Color3.fromRGB(0, 210, 80)
    end
    if color then
        lamp.BackgroundColor3 = color
        smallLamp.BackgroundColor3 = color
        hub.setTearLamp(color)
    end
end
local function textVisible(object)
    local ancestor = object
    while ancestor and ancestor ~= parent do
        if ancestor:IsA("GuiObject") and not ancestor.Visible then return false end
        if ancestor:IsA("ScreenGui") and not ancestor.Enabled then return false end
        ancestor = ancestor.Parent
    end
    return ancestor == parent
end
local function watchText(object, isNew)
    if object:IsDescendantOf(gui) or watchedText[object] then return end
    if not (object:IsA("TextLabel") or object:IsA("TextButton")) then return end
    watchedText[object] = true
    local function inspect()
        if running and object:IsDescendantOf(parent) and textVisible(object) then
            readNotification(object.Text)
        end
    end
    local lastVisibleText
    if not isNew and textVisible(object) then
        lastVisibleText = object.Text -- Jangan putar ulang riwayat lama.
    end
    local function checkChange()
        if not running or not object:IsDescendantOf(parent) then return end
        if textVisible(object) then
            if object.Text ~= lastVisibleText then
                lastVisibleText = object.Text
                inspect()
            end
        else
            lastVisibleText = nil
        end
    end
    notificationConnect(object:GetPropertyChangedSignal("Text"), checkChange)
    notificationConnect(object:GetPropertyChangedSignal("Visible"), checkChange)
    task.spawn(function()
        while running and object:IsDescendantOf(parent) do
            checkChange()
            task.wait(0.25)
        end
    end)
    if isNew then task.defer(checkChange) end
end
notificationConnect(parent.DescendantAdded, function(object) watchText(object, true) end)
for _, object in ipairs(parent:GetDescendants()) do watchText(object, false) end
local chatOK, chatError = pcall(function()
    notificationConnect(TextChatService.MessageReceived, function(message)
        readNotification(message.Text)
    end)
end)
if not chatOK then warn("Chat monitor: " .. tostring(chatError)) end
gui.Parent = parent

local routeButton = Instance.new("TextButton")
routeButton.Size = UDim2.new(1, -16, 0, 25)
routeButton.Position = UDim2.new(0, 8, 1, -62)
routeButton.BackgroundColor3 = Color3.fromRGB(35, 115, 75)
routeButton.TextColor3 = Color3.new(1, 1, 1)
routeButton.TextSize = 12
routeButton.Text = "START"
routeButton.Parent = panel
local routeLabel = Instance.new("TextLabel")
routeLabel.Size = UDim2.new(1, -16, 0, 26)
routeLabel.Position = UDim2.fromOffset(8, 115)
routeLabel.BackgroundTransparency = 1
routeLabel.TextColor3 = Color3.new(1, 1, 1)
routeLabel.TextSize = 10
routeLabel.TextWrapped = true
routeLabel.Text = "Rute siap | jeda 5 detik per titik"
routeLabel.Parent = panel
local scanning = false
local routeGeneration = 0
hub.tearScanning = function() return scanning end
hub.stopTear = function()
    running = false
    scanning = false
    routeGeneration = routeGeneration + 1
    hub.setTearLamp(nil)
end
local selectedTarget = nil
local function freshTearPosition()
    local character = player.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if not root then return nil end
    local bestPosition, bestObject, bestDistance
    local folder = W:FindFirstChild("AnomalyTears")
    if not folder then return nil end
    for _, object in ipairs(folder:GetDescendants()) do
        local okRead, position = pcall(function()
            if not object:IsDescendantOf(folder) then return nil end
            local ancestor = object.Parent
            while ancestor and ancestor ~= folder do
                if ancestor:IsA("Model") then return nil end
                ancestor = ancestor.Parent
            end
            return positionOf(object)
        end)
        if okRead and position then
            local distance = (position - root.Position).Magnitude
            if not bestDistance or distance < bestDistance then
                bestPosition, bestObject, bestDistance = position, object, distance
            end
        end
    end
    return bestPosition, bestObject
end
local function finishRoute(text)
    scanning = false
    routeButton.Text = "START"
    routeLabel.Text = text
end
notificationConnect(routeButton.Activated, function()
    if not hub.alive then return end
    if not scanning and ((hub.fishingRunning and hub.fishingRunning()) or (hub.clickRunning and hub.clickRunning())) then
        routeLabel.Text = "STOP memancing / Auto Klik dahulu sebelum menjalankan rute."
        hub.log("TEAR", "Rute diblokir: memancing masih aktif.")
        return
    end
    routeGeneration = routeGeneration + 1
    if scanning then
        finishRoute("Rute dijeda, detektor tetap berjalan")
        return
    end
    scanning = true
    local generation = routeGeneration
    routeButton.Text = "JEDA RUTE"
    task.spawn(function()
        local function active()
            return running and gui.Parent == parent and scanning and generation == routeGeneration
        end
        local function stopIfDetected()
            local position, object = freshTearPosition()
            if position then
                selectedTarget = object
                report("ROUTE_FOUND", position)
                finishRoute("Tear terbaca! Perpindahan dihentikan")
                return true
            end
            return false
        end
        local routeOK, routeError = pcall(function()
            for index, point in ipairs(points) do
                if not active() then return end
                if stopIfDetected() then return end
                local character = player.Character
                local root = character and character:FindFirstChild("HumanoidRootPart")
                local humanoid = character and character:FindFirstChildOfClass("Humanoid")
                if not root or not humanoid or humanoid.Health <= 0 then
                    finishRoute("Karakter belum siap. Klik START setelah siap")
                    return
                end
                routeLabel.Text = string.format("%d/%d: %s", index, #points, point[1])
                character:PivotTo(CFrame.new(point.position + Vector3.new(0, 5, 0)))
                log("ROUTE_POINT", {index = index, location = point[1]})
                local deadline = os.clock() + 5
                repeat
                    if not active() then return end
                    if player.Character ~= character or humanoid.Health <= 0 then
                        finishRoute("Karakter berubah/mati. Rute dihentikan")
                        return
                    end
                    if stopIfDetected() then return end
                    task.wait(0.2)
                until os.clock() >= deadline
            end
            if active() then finishRoute("Rute selesai; Tear belum terbaca") end
        end)
        if not routeOK and generation == routeGeneration and running then
            finishRoute("Rute error; lihat Output")
            warn("TEAR_ROUTE | " .. tostring(routeError))
        end
    end)
end)

local teleportButton = Instance.new("TextButton")
teleportButton.Size = UDim2.new(1, -16, 0, 36)
teleportButton.Position = UDim2.fromOffset(8, 165)
teleportButton.BackgroundColor3 = Color3.fromRGB(117, 77, 195)
teleportButton.TextColor3 = Color3.new(1, 1, 1)
teleportButton.TextSize = 13
teleportButton.Text = "TELEPORT KE TEAR"
teleportButton.Parent = panel
routeLabel.Size = UDim2.new(1, -16, 0, 42)
notificationConnect(teleportButton.Activated, function()
    if not running or not hub.alive then return end
    if (hub.fishingRunning and hub.fishingRunning()) or (hub.clickRunning and hub.clickRunning()) then
        routeLabel.Text = "STOP memancing / Auto Klik sebelum teleport."
        return
    end
    local target = selectedTarget
    local folder = W:FindFirstChild("AnomalyTears")
    if not target or not folder or not target:IsDescendantOf(folder) then
        selectedTarget = nil
        routeLabel.Text = "Target sudah hilang / belum ditemukan. Tunggu detektor atau scan lagi."
        hub.log("TEAR", routeLabel.Text)
        return
    end
    local character = player.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    if not root or not humanoid or humanoid.Health <= 0 then
        routeLabel.Text = "Karakter belum siap."
        return
    end
    local readOK, position = pcall(positionOf, target)
    if not readOK or not position then
        routeLabel.Text = "Koordinat target tidak bisa dibaca. Teleport dibatalkan."
        return
    end
    routeGeneration = routeGeneration + 1
    finishRoute("Rute dijeda. Menuju Tear...")
    local moveOK, moveError = pcall(function()
        if not target:IsDescendantOf(folder) then error("Target sudah hilang") end
        character:PivotTo(CFrame.new(position + Vector3.new(0, 4, 0)))
    end)
    if moveOK then
        routeLabel.Text = "Perpindahan diminta ke Tear + offset 4 stud. Ambil manual."
        report("TELEPORT_REQUESTED", position)
    else
        routeLabel.Text = "Teleport gagal; lihat Log."
        hub.log("TEAR", tostring(moveError))
    end
end)
local minimizeConnection = minimize.Activated:Connect(function()
    panel.Visible = false
    panda.Visible = true
end)
local restoreConnection = panda.Activated:Connect(function()
    panda.Visible = false
    panel.Visible = true
end)
minimize.Visible = false
panda.Visible = false
button.Text = "STOP MONITOR TEAR"
routeButton.Text = "START RUTE (memindahkan karakter)"
local connection = button.Activated:Connect(function()
    reason = "MANUAL"
    running = false
end)
log("START", {mode = "manual_stop", references = #points, scope = "Client-visible AnomalyTears only"})

local ok, err = pcall(function()
    local waiting = false
    while running do
        if gui.Parent ~= parent then
            reason = "UI_REMOVED"
            break
        end
        local current = {}
        local closestPosition, closestDistance, closestObject
        local observedCount = 0
        local character = player.Character
        local rootPart = character and character:FindFirstChild("HumanoidRootPart")
        local folder = W:FindFirstChild("AnomalyTears")
        if not folder then
            if not waiting then
                log("WAITING_FOLDER")
                waiting = true
            end
        else
            waiting = false
            for _, object in ipairs(folder:GetDescendants()) do
                local readOK, position = pcall(function()
                    if not object:IsDescendantOf(folder) then return nil end
                    local ancestor = object.Parent
                    while ancestor and ancestor ~= folder do
                        if ancestor:IsA("Model") then return nil end
                        ancestor = ancestor.Parent
                    end
                    return positionOf(object)
                end)
                if readOK and position then
                    observedCount = observedCount + 1
                    local distance = rootPart and (position - rootPart.Position).Magnitude or math.huge
                    if not closestPosition or distance < closestDistance then
                        closestPosition, closestDistance, closestObject = position, distance, object
                    end
                    local old = previous[object]
                    if not old then
                        report(first and "EXISTING" or "APPEARED", position)
                        current[object] = position
                    elseif (position - old).Magnitude >= 5 then
                        report("MOVED", position)
                        current[object] = position
                    else
                        -- Keep last reported position for movement comparison.
                        current[object] = old
                    end
                end
            end
        end
        for object, oldPosition in pairs(previous) do
            if not current[object] then
                report("NO_LONGER_OBSERVED", oldPosition)
            end
        end
        if first then
            local count = 0
            for _ in pairs(current) do count = count + 1 end
            log("BASELINE", {objects = count})
            first = false
        end
        selectedTarget = closestObject
        teleportButton.Text = closestObject and "TELEPORT KE TEAR TERDEKAT" or "TELEPORT KE TEAR | belum ada target"
        if closestPosition then
            local name, distanceToReference = nearest(closestPosition)
            local playerDistance = rootPart and string.format("%.1f stud", closestDistance) or "karakter belum siap"
            statusLabel.Text = string.format(
                "Tear terbaca: %d | Terdekat darimu: %s\nAcuan wilayah: %s (%.1f stud)\nX %.1f | Y %.1f | Z %.1f\nAcuan terdekat, bukan batas wilayah pasti.",
                observedCount, playerDistance, name, distanceToReference,
                closestPosition.X, closestPosition.Y, closestPosition.Z
            )
        else
            statusLabel.Text = "Tidak ada Tear berposisi yang terbaca di klien saat ini.\nIni tidak berarti tidak ada Tear di seluruh map."
        end
        previous = current
        task.wait(1)
    end
end)

running = false
for _, notificationConnection in ipairs(notificationConnections) do
    notificationConnection:Disconnect()
end
connection:Disconnect()
minimizeConnection:Disconnect()
restoreConnection:Disconnect()
panel:Destroy()
panda:Destroy()
hub.setTearLamp(nil)
hub.tearLoaded = false
if not ok then
    reason = "ERROR"
    log("ERROR", {message = tostring(err):sub(1, 180)})
end
log("STOP", {reason = reason, reports = reports})

end

local function startTearModule()
    if not hub.alive then return end
    if hub.tearLoaded then hub.log("TEAR","Monitor sudah aktif. Gunakan START RUTE atau Teleport ke Tear."); return end
    hub.tearLoaded = true
    task.spawn(function()
        if not hub.alive then return end
        local ok, err = pcall(runTear, pages["Tear Scan"])
        if not ok then
            hub.tearLoaded = false
            if hub.stopTear then hub.stopTear() end
            local leftover=pages["Tear Scan"]:FindFirstChild("TearModule")
            if leftover then leftover:Destroy() end
            hub.log("ERROR TEAR", tostring(err))
        end
        if hub.alive and not pages["Tear Scan"]:FindFirstChild("TearModule") then hub.tearLoaded=false end
    end)
    task.defer(function() if hub.alive then styleModule(pages["Tear Scan"]) end end)
end
startTear.Activated:Connect(startTearModule)
local ok, err = pcall(runFishing, pages["Auto Perfection"])
if not ok then hub.log("ERROR FISH", tostring(err)) end
styleModule(pages["Auto Perfection"])
hub.log("HUB", "Buka Tear Scan dan aktifkan monitor. START RUTE memindahkan karakter; Teleport ke Tear memakai target yang masih terbaca.")

-- Standalone Iki Iwak module, adapted from confirmed preview 12.
do
local iwakPage = pages["Iki Iwak"]
label(iwakPage,"IKI IWAK | Notifikasi tangkapan",8,32)
label(iwakPage,"Ganti gambar notifikasi tangkapanmu dengan iki iwak :, nama berwarna dan ikon kecil. Maksimal 10 baris, masing-masing 6 detik. Tanda ! dan model pemain lain tidak diubah.",48,100)
local iwakStatus = label(iwakPage,"Status: NONAKTIF",160,45)
local iwakStart = make("TextButton",{Text="AKTIFKAN",Size=UDim2.fromOffset(190,38),Position=UDim2.fromOffset(8,220),BackgroundColor3=purple,TextColor3=white,Font=Enum.Font.Gotham,TextSize=14},iwakPage)
local iwakStop = make("TextButton",{Text="NONAKTIFKAN",Size=UDim2.fromOffset(190,38),Position=UDim2.fromOffset(210,220),BackgroundColor3=soft,TextColor3=white,Font=Enum.Font.Gotham,TextSize=14},iwakPage)
local function startIwak()
if not hub.alive or hub.stopToast then return end
-- Replaces only the local Small Notification. World models, logger and ! unchanged.
local P = game:GetService("Players").LocalPlayer
local G = P and P:FindFirstChildOfClass("PlayerGui")
local N = G and G:FindFirstChild("Small Notification")
local D = N and N:FindFirstChild("Display")
local C = D and D:FindFirstChild("Container")
local I = C and C:FindFirstChild("ItemName")
local R = C and C:FindFirstChild("Rarity")
local V = D and D:FindFirstChild("VectorFrame")
local image = V and V:FindFirstChild("Vector")
if not D or not I or not I:IsA("TextLabel") then warn("[TOAST12] Observed notification unavailable") return end
if G:FindFirstChild("DNA_NameOnly08") or G:FindFirstChild("DNA_NameOnly09") or G:FindFirstChild("DNA_Toast10") then
    warn("[TOAST12] Stop the previous preview first, then run once") return
end
local active, pending, order = true, false, 0
local originalVisible = D.Visible
local connections, rows = {}, {}
local ui = Instance.new("ScreenGui")
ui.Name = "DNA_Toast10"
ui.ResetOnSpawn = false
ui.DisplayOrder = 50
ui.Parent = G
-- Controls live in the Iki Iwak hub page.
local stack = Instance.new("Frame")
stack.Name = "CatchToasts"
stack.AnchorPoint = Vector2.new(0.5,0)
stack.Position = UDim2.new(0.5,0,0,65)
stack.Size = UDim2.new(0.88,0,0,390)
stack.BackgroundTransparency = 1
stack.Parent = ui
local limit = Instance.new("UISizeConstraint")
limit.MaxSize = Vector2.new(430,390)
limit.Parent = stack
local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0,5)
layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Parent = stack
local function escape(s)
    return (s:gsub("&","&amp;"):gsub("<","&lt;"):gsub(">","&gt;"))
end
local function addToast()
    if not active then return end
    -- Capture immediately: do not merge rapid ItemName changes.
    local capturedName = I.Text
    local capturedImage = image and image:IsA("ImageLabel") and image.Image or ""
    local capturedColor = R and R:IsA("TextLabel") and R.TextColor3 or Color3.fromRGB(105,205,255)
    task.defer(function()
        if not active then return end
        local name = capturedName:gsub("%s*%([^()]*kg%)%s*$", "")
        if name == "" then return end
        local color = Color3.fromRGB(105,205,255)
        if R and R:IsA("TextLabel") then
            local c = capturedColor
            if math.max(c.R,c.G,c.B)-math.min(c.R,c.G,c.B) > 0.12 then color = c end
        end
        order += 1
        local row = Instance.new("Frame")
        row.Name = "Catch"
        row.LayoutOrder = order
        row.Size = UDim2.new(1,-4,0,32)
        row.BackgroundColor3 = Color3.fromRGB(28,40,53)
        row.BackgroundTransparency = 0.18
        row.BorderSizePixel = 0
        row.Parent = stack
        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(0,5)
        corner.Parent = row
        local border = Instance.new("UIStroke")
        border.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        border.Color = color
        border.Thickness = 1.5
        border.Parent = row
        local text = Instance.new("TextLabel")
        text.BackgroundTransparency = 1
        text.Position = UDim2.fromOffset(10,0)
        text.Size = UDim2.new(1,-57,1,0)
        text.TextColor3 = Color3.fromRGB(250,250,255)
        text.Font = Enum.Font.Gotham
        text.TextSize = 17
        text.TextWrapped = true
        text.TextStrokeTransparency = 1
        text.RichText = true
        text.Text = 'iki iwak : <font color="#' .. color:ToHex() .. '">' .. escape(name) .. '</font>'
        text.Parent = row
        local icon = Instance.new("ImageLabel")
        icon.BackgroundTransparency = 1
        icon.AnchorPoint = Vector2.new(1,0.5)
        icon.Position = UDim2.new(1,-9,0.5,0)
        icon.Size = UDim2.fromOffset(30,30)
        icon.ScaleType = Enum.ScaleType.Fit
        icon.Image = capturedImage
        icon.Parent = row
        table.insert(rows,row)
        while #rows > 10 do table.remove(rows,1):Destroy() end
        task.delay(6,function()
            if not active then return end
            local index = table.find(rows,row)
            if index then table.remove(rows,index) row:Destroy() end
        end)
        print("[TOAST12] SHOW | " .. name)
    end)
end
local function finish()
    if not active then return end
    active = false
    for _, c in ipairs(connections) do c:Disconnect() end
    pcall(function() D.Visible = originalVisible end)
    ui:Destroy()
    hub.stopToast = nil
    iwakStatus.Text = "Status: NONAKTIF"
    hub.log("IKI IWAK","Nonaktif. Visibilitas notifikasi bawaan dipulihkan.")
end
hub.stopToast = finish
iwakStatus.Text = "Status: AKTIF"
table.insert(connections,I:GetPropertyChangedSignal("Text"):Connect(addToast))
table.insert(connections,D:GetPropertyChangedSignal("Visible"):Connect(function()
    if active and D.Visible then D.Visible = false end
end))
D.Visible = false
hub.log("IKI IWAK","Aktif hingga NONAKTIFKAN, STOP SEMUA, atau X. Maksimal 10 baris.")
end
iwakStart.Activated:Connect(startIwak)
iwakStop.Activated:Connect(function() if hub.stopToast then hub.stopToast() end end)

end

