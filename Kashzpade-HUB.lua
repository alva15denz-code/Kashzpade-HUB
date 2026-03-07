--[[

KASHSPADE V29 - THE COMPLETE REBUILD

- Smart Mute (Hanya Lagu Game)

- Auto Restore Music on Stop/Close

- Full Script Hub & Custom Songs

- Draggable & Smooth Animations

]]



local UserInputService = game:GetService("UserInputService")

local TweenService = game:GetService("TweenService")

local RunService = game:GetService("RunService")

local player = game.Players.LocalPlayer



local Settings = {WS = 50, WSE = false, Vol = 0.5, Looping = false}

local GameMusicCache = {}



--// 1. CORE LOGIC (Smart Mute)

local gui = Instance.new("ScreenGui", game.CoreGui); gui.Name = "Kashspade_V29"

local bgm = Instance.new("Sound", gui); bgm.Volume = Settings.Vol; bgm.Name = "Kashspade_Audio"



local function ManageGameMusic(mute)

for _, s in pairs(game:GetDescendants()) do

if s:IsA("Sound") and s ~= bgm and s.Name ~= "Kashspade_Audio" then

if s.TimeLength > 25 or s.Looped then

if mute then

if not GameMusicCache[s] then GameMusicCache[s] = s.Volume end

s.Volume = 0

else

if GameMusicCache[s] then s.Volume = GameMusicCache[s] end

end

end

end

end

end



local function Notify(txt, color)

local nF = Instance.new("Frame", gui); nF.Size = UDim2.new(0, 300, 0, 60); nF.Position = UDim2.new(1, 10, 0, 50); nF.BackgroundColor3 = Color3.fromRGB(25, 25, 30); nF.BackgroundTransparency = 0.2; Instance.new("UICorner", nF); local s = Instance.new("UIStroke", nF); s.Color = color or Color3.new(0,1,1); s.Thickness = 2

local nT = Instance.new("TextLabel", nF); nT.Size = UDim2.new(1, -20, 1, 0); nT.Position = UDim2.new(0, 10, 0, 0); nT.Text = txt; nT.TextColor3 = Color3.new(1,1,1); nT.BackgroundTransparency = 1; nT.Font = "GothamBold"; nT.TextSize = 14; nT.TextWrapped = true

TweenService:Create(nF, TweenInfo.new(0.5, Enum.EasingStyle.Back), {Position = UDim2.new(1, -320, 0, 50)}):Play()

task.delay(2.5, function() if nF then TweenService:Create(nF, TweenInfo.new(0.5), {Position = UDim2.new(1, 10, 0, 50)}):Play(); task.wait(0.5); nF:Destroy() end end)

end



--// 2. MAIN UI

local main = Instance.new("Frame", gui); main.Size = UDim2.new(0, 580, 0, 400); main.Position = UDim2.new(0.5, -290, 0.5, -200); main.BackgroundColor3 = Color3.fromRGB(15, 15, 18); main.Visible = false; Instance.new("UICorner", main)

local mGrad = Instance.new("UIGradient", main); mGrad.Color = ColorSequence.new(Color3.fromRGB(0, 200, 255), Color3.fromRGB(0, 50, 150))



-- Dragging System

local d, ds, sp; main.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 then d = true; ds = i.Position; sp = main.Position end end)

UserInputService.InputChanged:Connect(function(i) if d and i.UserInputType == Enum.UserInputType.MouseMovement then local delta = i.Position - ds; main.Position = UDim2.new(sp.X.Scale, sp.X.Offset + delta.X, sp.Y.Scale, sp.Y.Offset + delta.Y) end end)

UserInputService.InputEnded:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 then d = false end end)



-- Title & Buttons

local title = Instance.new("TextLabel", main); title.Text = "KASHSPADE HUB V29"; title.Position = UDim2.new(0, 15, 0, 10); title.Size = UDim2.new(0, 200, 0, 30); title.TextColor3 = Color3.new(1,1,1); title.Font = "GothamBold"; title.TextXAlignment = "Left"; title.BackgroundTransparency = 1

local close = Instance.new("TextButton", main); close.Size = UDim2.new(0, 30, 0, 30); close.Position = UDim2.new(1, -40, 0, 10); close.Text = "X"; close.BackgroundColor3 = Color3.fromRGB(200, 50, 50); Instance.new("UICorner", close)

local mini = Instance.new("TextButton", main); mini.Size = UDim2.new(0, 30, 0, 30); mini.Position = UDim2.new(1, -75, 0, 10); mini.Text = "-"; mini.BackgroundColor3 = Color3.fromRGB(50, 50, 60); Instance.new("UICorner", mini)



mini.MouseButton1Click:Connect(function() main.Visible = false; Notify("CLICK Backspace TO OPEN SCRIPT AGAIN") end)

close.MouseButton1Click:Connect(function() ManageGameMusic(false); gui:Destroy() end)

UserInputService.InputBegan:Connect(function(i, g) if not g and i.KeyCode == Enum.KeyCode.Backspace then main.Visible = not main.Visible end end)



--// 3. TABS SYSTEM

local side = Instance.new("Frame", main); side.Size = UDim2.new(0, 130, 1, -140); side.Position = UDim2.new(0, 15, 0, 55); side.BackgroundTransparency = 1; Instance.new("UIListLayout", side).Padding = UDim.new(0, 8)

local cont = Instance.new("Frame", main); cont.Size = UDim2.new(1, -170, 1, -160); cont.Position = UDim2.new(0, 155, 0, 55); cont.BackgroundTransparency = 1



local tabs = {}

local function AddTab(name)

local f = Instance.new("ScrollingFrame", cont); f.Size = UDim2.new(1, 0, 1, 0); f.BackgroundTransparency = 1; f.Visible = false; f.ScrollBarThickness = 2; Instance.new("UIListLayout", f).Padding = UDim.new(0, 6)

local b = Instance.new("TextButton", side); b.Size = UDim2.new(1, 0, 0, 40); b.Text = name; b.BackgroundColor3 = Color3.fromRGB(30, 30, 40); b.TextColor3 = Color3.new(1,1,1); b.Font = "Gotham"; Instance.new("UICorner", b)

b.MouseButton1Click:Connect(function() for _, t in pairs(tabs) do t.Visible = false end f.Visible = true end)

tabs[name] = f; return f

end



local tWS = AddTab("Player"); local tSH = AddTab("Scripts"); local tMU = AddTab("Music")



-- WalkSpeed

local wsIn = Instance.new("TextBox", tWS); wsIn.Size = UDim2.new(1,-10,0,40); wsIn.PlaceholderText = "Speed (Default 50)"; wsIn.Text = "50"; wsIn.BackgroundColor3 = Color3.fromRGB(40,40,50); wsIn.TextColor3 = Color3.new(1,1,1); Instance.new("UICorner", wsIn)

local wsTog = Instance.new("TextButton", tWS); wsTog.Size = UDim2.new(1,-10,0,40); wsTog.Text = "Enable Speed: OFF"; wsTog.BackgroundColor3 = Color3.fromRGB(200, 50, 50); wsTog.TextColor3 = Color3.new(1,1,1); Instance.new("UICorner", wsTog)

wsTog.MouseButton1Click:Connect(function() Settings.WSE = not Settings.WSE; wsTog.Text = "Enable Speed: "..(Settings.WSE and "ON" or "OFF"); wsTog.BackgroundColor3 = Settings.WSE and Color3.fromRGB(0, 200, 150) or Color3.fromRGB(200, 50, 50) end)



-- Script Hub

local scripts = {

{"Basketball Legends", "https://raw.githubusercontent.com/SETHHHX/.../Basketball%20legends"},

{"Infinite Yield", "https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source"},

{"Dex Explorer", "https://raw.githubusercontent.com/infyiff/backup/main/dex.lua"},

{"All Emotes", "https://raw.githubusercontent.com/7yd7/Hub/refs/heads/Branch/GUIS/Emotes.lua"},

{"Boat Builder Hub", "https://raw.githubusercontent.com/catblox1346/StensUIReMake/refs/heads/main/Script/boatbuilderhub_B1"}

}

for _, s in pairs(scripts) do

local b = Instance.new("TextButton", tSH); b.Size = UDim2.new(1,-10,0,40); b.Text = s[1]; b.BackgroundColor3 = Color3.fromRGB(30, 30, 40); b.TextColor3 = Color3.new(1,1,1); Instance.new("UICorner", b)

b.MouseButton1Click:Connect(function() loadstring(game:HttpGet(s[2]))(); Notify("Executed: "..s[1]) end)

end



-- Music List

local songs = {

{"Low Cholesterol Remix", "119589720384457"}, {"Low Cholesterol Original", "110919391228823"}, {"Lofi Chill", "1848354536"}, {"Night Drive", "9043887091"}, {"Dreamscape", "1837467332"}, {"Relax Beat", "9123458821"}, {"Ambient Flow", "7029017448"}, {"Calm Study", "1839402450"}, {"Soft Piano", "1843529943"}, {"Deep Focus", "1837014512"}, {"Ocean Waves", "1838020021"}, {"Peaceful Beat", "1840302911"}, {"Lofi Night", "1842348832"}, {"Sky Dreams", "1848309382"}, {"Space Chill", "1838842010"}, {"Future Bass", "9043889821"}, {"Night Vibes", "1837234512"}

}

for _, s in pairs(songs) do

local b = Instance.new("TextButton", tMU); b.Size = UDim2.new(1,-10,0,40); b.Text = s[1]; b.BackgroundColor3 = Color3.fromRGB(30, 30, 40); b.TextColor3 = Color3.new(1,1,1); Instance.new("UICorner", b)

b.MouseButton1Click:Connect(function() bgm.SoundId = "rbxassetid://"..s[2]; bgm:Play(); ManageGameMusic(true); Notify("Playing: "..s[1]) end)

end



--// 4. BOTTOM CONTROL PANEL

local pnl = Instance.new("Frame", main); pnl.Size = UDim2.new(1, -30, 0, 100); pnl.Position = UDim2.new(0, 15, 1, -115); pnl.BackgroundColor3 = Color3.fromRGB(25, 25, 30); Instance.new("UICorner", pnl)

local stopB = Instance.new("TextButton", pnl); stopB.Size = UDim2.new(0, 70, 0, 35); stopB.Position = UDim2.new(0.05, 0, 0.15, 0); stopB.Text = "STOP"; stopB.BackgroundColor3 = Color3.fromRGB(200, 50, 50); Instance.new("UICorner", stopB)

local pausB = Instance.new("TextButton", pnl); pausB.Size = UDim2.new(0, 70, 0, 35); pausB.Position = UDim2.new(0.30, 0, 0.15, 0); pausB.Text = "PAUSE"; pausB.BackgroundColor3 = Color3.fromRGB(200, 150, 50); Instance.new("UICorner", pausB)

local loopB = Instance.new("TextButton", pnl); loopB.Size = UDim2.new(0, 70, 0, 35); loopB.Position = UDim2.new(0.55, 0, 0.15, 0); loopB.Text = "LOOP: OFF"; loopB.BackgroundColor3 = Color3.fromRGB(200, 50, 50); Instance.new("UICorner", loopB)



stopB.MouseButton1Click:Connect(function() bgm:Stop(); ManageGameMusic(false); Notify("Music Stopped") end)

pausB.MouseButton1Click:Connect(function() if bgm.IsPlaying then bgm:Pause(); pausB.Text = "RESUME" else bgm:Resume(); pausB.Text = "PAUSE" end end)

loopB.MouseButton1Click:Connect(function() Settings.Looping = not Settings.Looping; bgm.Looped = Settings.Looping; loopB.Text = "LOOP: "..(Settings.Looping and "ON" or "OFF"); loopB.BackgroundColor3 = Settings.Looping and Color3.fromRGB(0, 200, 150) or Color3.fromRGB(200, 50, 50) end)



-- Volume Slider

local vS = Instance.new("Frame", pnl); vS.Size = UDim2.new(0, 200, 0, 6); vS.Position = UDim2.new(0.5, -100, 0.75, 0); vS.BackgroundColor3 = Color3.fromRGB(50, 50, 60); Instance.new("UICorner", vS)

local vB = Instance.new("Frame", vS); vB.Size = UDim2.new(0.5, 0, 1, 0); vB.BackgroundColor3 = Color3.new(0, 1, 1); Instance.new("UICorner", vB)

local knob = Instance.new("TextButton", vB); knob.Size = UDim2.new(0, 16, 0, 16); knob.Position = UDim2.new(1, -8, 0.5, -8); knob.Text = ""; knob.BackgroundColor3 = Color3.new(1, 1, 1); Instance.new("UICorner", knob)

local holding = false; knob.MouseButton1Down:Connect(function() holding = true end)

UserInputService.InputEnded:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 then holding = false end end)

UserInputService.InputChanged:Connect(function(i) if holding and i.UserInputType == Enum.UserInputType.MouseMovement then local p = math.clamp((i.Position.X - vS.AbsolutePosition.X) / vS.AbsoluteSize.X, 0, 1); vB.Size = UDim2.new(p, 0, 1, 0); bgm.Volume = p; Settings.Vol = p end end)



--// 5. VERIFY

local vf = Instance.new("Frame", gui); vf.Size = UDim2.new(0, 260, 0, 120); vf.Position = UDim2.new(0.5, -130, 0.5, -60); vf.BackgroundColor3 = Color3.fromRGB(20, 20, 25); Instance.new("UICorner", vf)

local vb = Instance.new("TextButton", vf); vb.Size = UDim2.new(0, 140, 0, 40); vb.Position = UDim2.new(0.5, -70, 0.5, -20); vb.Text = "VERIFY"; vb.BackgroundColor3 = Color3.fromRGB(0, 200, 150); vb.TextColor3 = Color3.new(1,1,1); Instance.new("UICorner", vb)

vb.MouseButton1Click:Connect(function() vf:Destroy(); main.Visible = true; tabs["Player"].Visible = true end)



RunService.Heartbeat:Connect(function() if Settings.WSE and player.Character and player.Character:FindFirstChild("Humanoid") then player.Character.Humanoid.WalkSpeed = tonumber(wsIn.Text) or 16 end end)

