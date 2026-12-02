local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local LogService = game:GetService("LogService")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local REQUIRED_KEY = "requireman038"
local DISCORD_CODE = "https://discord.gg/rYphXpdvz"

-- ESKİ GUI VARSA TEMİZLE
local existingGui = playerGui:FindFirstChild("CustomExecutorGui")
if existingGui then
	existingGui:Destroy()
end

-- ANA SCREENGUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "CustomExecutorGui"
ScreenGui.ResetOnSpawn = false
ScreenGui.DisplayOrder = 999
ScreenGui.Parent = playerGui

-- PANELİ GERİ AÇMAK İÇİN DIŞ BUTON
local ReopenBtn = Instance.new("TextButton")
ReopenBtn.Size = UDim2.new(0, 84, 0, 30)
ReopenBtn.Position = UDim2.new(0, 60, 0, 10)
ReopenBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
ReopenBtn.TextColor3 = Color3.fromRGB(0, 255, 204)
ReopenBtn.Text = "OPEN GUI"
ReopenBtn.TextSize = 11
ReopenBtn.Font = Enum.Font.SourceSansBold
ReopenBtn.Visible = false
ReopenBtn.Parent = ScreenGui
Instance.new("UICorner", ReopenBtn).CornerRadius = UDim.new(0, 6)

-----------------------------------------------------------------
-- 1. KEY SİSTEMİ EKRANI
-----------------------------------------------------------------
local KeyFrame = Instance.new("Frame")
KeyFrame.Size = UDim2.new(0, 320, 0, 180)
KeyFrame.Position = UDim2.new(0.5, -160, 0.5, -90)
KeyFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
KeyFrame.BorderSizePixel = 0
KeyFrame.Parent = ScreenGui
Instance.new("UICorner", KeyFrame).CornerRadius = UDim.new(0, 8)

local KeyTitle = Instance.new("TextLabel")
KeyTitle.Size = UDim2.new(1, 0, 0, 40)
KeyTitle.BackgroundTransparency = 1
KeyTitle.Text = "Giriş Yapmak İçin Key Girin"
KeyTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyTitle.TextSize = 16
KeyTitle.Font = Enum.Font.SourceSansBold
KeyTitle.Parent = KeyFrame

local KeyBox = Instance.new("TextBox")
KeyBox.Size = UDim2.new(0.8, 0, 0, 40)
KeyBox.Position = UDim2.new(0.1, 0, 0.35, 0)
KeyBox.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
KeyBox.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyBox.PlaceholderText = "Key'i buraya yaz..."
KeyBox.Text = ""
KeyBox.ClearTextOnFocus = false
KeyBox.TextSize = 14
KeyBox.Font = Enum.Font.SourceSans
KeyBox.Parent = KeyFrame
Instance.new("UICorner", KeyBox).CornerRadius = UDim.new(0, 6)

local LoginBtn = Instance.new("TextButton")
LoginBtn.Size = UDim2.new(0.8, 0, 0, 35)
LoginBtn.Position = UDim2.new(0.1, 0, 0.68, 0)
LoginBtn.BackgroundColor3 = Color3.fromRGB(0, 170, 127)
LoginBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
LoginBtn.Text = "Giriş Yap"
LoginBtn.TextSize = 14
LoginBtn.Font = Enum.Font.SourceSansBold
LoginBtn.Parent = KeyFrame
Instance.new("UICorner", LoginBtn).CornerRadius = UDim.new(0, 6)

-----------------------------------------------------------------
-- 2. ANA PANEL (Sol Üst - Roblox Menü Tuşunun Yanı)
-----------------------------------------------------------------
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 440, 0, 365)
MainFrame.Position = UDim2.new(0, 60, 0, 10)
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
MainFrame.BorderSizePixel = 0
MainFrame.Visible = false
MainFrame.Parent = ScreenGui
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 8)

-- Üst Bar
local TopBar = Instance.new("Frame")
TopBar.Size = UDim2.new(1, 0, 0, 35)
TopBar.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
TopBar.BorderSizePixel = 0
TopBar.Parent = MainFrame
Instance.new("UICorner", TopBar).CornerRadius = UDim.new(0, 8)

-- Sürüklenebilirlik
local dragging, dragInput, dragStart, startPos
TopBar.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		startPos = MainFrame.Position
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
			end
		end)
	end
end)

TopBar.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
		dragInput = input
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if input == dragInput and dragging then
		local delta = input.Position - dragStart
		MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
	end
end)

-- Pencere Kontrol Butonları
local GreenBtn = Instance.new("TextButton")
GreenBtn.Size = UDim2.new(0, 20, 0, 20)
GreenBtn.Position = UDim2.new(0, 10, 0.5, -10)
GreenBtn.BackgroundColor3 = Color3.fromRGB(46, 204, 113)
GreenBtn.Text = ""
GreenBtn.Parent = TopBar
Instance.new("UICorner", GreenBtn).CornerRadius = UDim.new(1, 0)

local OrangeBtn = Instance.new("TextButton")
OrangeBtn.Size = UDim2.new(0, 20, 0, 20)
OrangeBtn.Position = UDim2.new(0, 38, 0.5, -10)
OrangeBtn.BackgroundColor3 = Color3.fromRGB(243, 156, 18)
OrangeBtn.Text = ""
OrangeBtn.Parent = TopBar
Instance.new("UICorner", OrangeBtn).CornerRadius = UDim.new(1, 0)

local RedBtn = Instance.new("TextButton")
RedBtn.Size = UDim2.new(0, 20, 0, 20)
RedBtn.Position = UDim2.new(1, -30, 0.5, -10)
RedBtn.BackgroundColor3 = Color3.fromRGB(231, 76, 60)
RedBtn.Text = ""
RedBtn.Parent = TopBar
Instance.new("UICorner", RedBtn).CornerRadius = UDim.new(1, 0)

-- Sekme Butonları
local ScriptTabBtn = Instance.new("TextButton")
ScriptTabBtn.Size = UDim2.new(0, 42, 0, 22)
ScriptTabBtn.Position = UDim2.new(1, -252, 0.5, -11)
ScriptTabBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
ScriptTabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ScriptTabBtn.Text = "⚡ Exec"
ScriptTabBtn.TextSize = 10
ScriptTabBtn.Font = Enum.Font.SourceSansBold
ScriptTabBtn.Parent = TopBar
Instance.new("UICorner", ScriptTabBtn).CornerRadius = UDim.new(0, 4)

local BanTabBtn = Instance.new("TextButton")
BanTabBtn.Size = UDim2.new(0, 40, 0, 22)
BanTabBtn.Position = UDim2.new(1, -206, 0.5, -11)
BanTabBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
BanTabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
BanTabBtn.Text = "🔨 Ban"
BanTabBtn.TextSize = 10
BanTabBtn.Font = Enum.Font.SourceSansBold
BanTabBtn.Parent = TopBar
Instance.new("UICorner", BanTabBtn).CornerRadius = UDim.new(0, 4)

local ThemeTabBtn = Instance.new("TextButton")
ThemeTabBtn.Size = UDim2.new(0, 44, 0, 22)
ThemeTabBtn.Position = UDim2.new(1, -162, 0.5, -11)
ThemeTabBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
ThemeTabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ThemeTabBtn.Text = "⚙️ Tema"
ThemeTabBtn.TextSize = 10
ThemeTabBtn.Font = Enum.Font.SourceSansBold
ThemeTabBtn.Parent = TopBar
Instance.new("UICorner", ThemeTabBtn).CornerRadius = UDim.new(0, 4)

local HubTabBtn = Instance.new("TextButton")
HubTabBtn.Size = UDim2.new(0, 40, 0, 22)
HubTabBtn.Position = UDim2.new(1, -114, 0.5, -11)
HubTabBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
HubTabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
HubTabBtn.Text = "📜 Hub"
HubTabBtn.TextSize = 10
HubTabBtn.Font = Enum.Font.SourceSansBold
HubTabBtn.Parent = TopBar
Instance.new("UICorner", HubTabBtn).CornerRadius = UDim.new(0, 4)

local LogTabBtn = Instance.new("TextButton")
LogTabBtn.Size = UDim2.new(0, 38, 0, 22)
LogTabBtn.Position = UDim2.new(1, -70, 0.5, -11)
LogTabBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
LogTabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
LogTabBtn.Text = "💻 Log"
LogTabBtn.TextSize = 10
LogTabBtn.Font = Enum.Font.SourceSansBold
LogTabBtn.Parent = TopBar
Instance.new("UICorner", LogTabBtn).CornerRadius = UDim.new(0, 4)

-----------------------------------------------------------------
-- 3. ÜST KISIM (Avatar, İsim + Kopyalanabilir Discord Kodu)
-----------------------------------------------------------------
local HeaderFrame = Instance.new("Frame")
HeaderFrame.Size = UDim2.new(1, -20, 0, 40)
HeaderFrame.Position = UDim2.new(0, 10, 0, 40)
HeaderFrame.BackgroundTransparency = 1
HeaderFrame.Parent = MainFrame

local AvatarImg = Instance.new("ImageLabel")
AvatarImg.Size = UDim2.new(0, 32, 0, 32)
AvatarImg.Position = UDim2.new(0, 0, 0.5, -16)
AvatarImg.BackgroundTransparency = 1
AvatarImg.Image = "rbxassetid://108151240165761"
AvatarImg.Parent = HeaderFrame
Instance.new("UICorner", AvatarImg).CornerRadius = UDim.new(1, 0)

local NameLabel = Instance.new("TextLabel")
NameLabel.Size = UDim2.new(0.46, -42, 1, 0)
NameLabel.Position = UDim2.new(0, 40, 0, 0)
NameLabel.BackgroundTransparency = 1
NameLabel.Text = "requireman038 >:)"
NameLabel.TextColor3 = Color3.fromRGB(0, 255, 204)
NameLabel.TextSize = 14
NameLabel.Font = Enum.Font.SourceSansBold
NameLabel.TextXAlignment = Enum.TextXAlignment.Left
NameLabel.Parent = HeaderFrame

local DiscordBox = Instance.new("TextBox")
DiscordBox.Size = UDim2.new(0.36, -4, 0, 28)
DiscordBox.Position = UDim2.new(0.47, 0, 0.5, -14)
DiscordBox.BackgroundColor3 = Color3.fromRGB(36, 39, 48)
DiscordBox.TextColor3 = Color3.fromRGB(235, 240, 248)
DiscordBox.Text = DISCORD_CODE
DiscordBox.ClearTextOnFocus = false
DiscordBox.TextSize = 10
DiscordBox.Font = Enum.Font.Code
DiscordBox.Parent = HeaderFrame
Instance.new("UICorner", DiscordBox).CornerRadius = UDim.new(0, 6)

local CopyDcBtn = Instance.new("TextButton")
CopyDcBtn.Size = UDim2.new(0.17, 0, 0, 28)
CopyDcBtn.Position = UDim2.new(0.83, 2, 0.5, -14)
CopyDcBtn.BackgroundColor3 = Color3.fromRGB(88, 101, 242)
CopyDcBtn.TextColor3 = Color3.new(1, 1, 1)
CopyDcBtn.Text = "DC"
CopyDcBtn.TextSize = 11
CopyDcBtn.Font = Enum.Font.SourceSansBold
CopyDcBtn.Parent = HeaderFrame
Instance.new("UICorner", CopyDcBtn).CornerRadius = UDim.new(0, 6)

CopyDcBtn.MouseButton1Click:Connect(function()
	local dcText = DiscordBox.Text ~= "" and DiscordBox.Text or DISCORD_CODE
	if setclipboard then
		pcall(setclipboard, dcText)
		print("Discord kopyalandı: " .. dcText)
	else
		warn("Clipboard desteklenmiyor, kod: " .. dcText)
	end
end)

-----------------------------------------------------------------
-- 4. ANA İÇERİK SEKMELERİ
-----------------------------------------------------------------

-- A. Executor Sekmesi
local ExecutorContainer = Instance.new("Frame")
ExecutorContainer.Size = UDim2.new(1, 0, 1, -85)
ExecutorContainer.Position = UDim2.new(0, 0, 0, 85)
ExecutorContainer.BackgroundTransparency = 1
ExecutorContainer.Parent = MainFrame

local CodeBox = Instance.new("TextBox")
CodeBox.Size = UDim2.new(1, -20, 0, 135)
CodeBox.Position = UDim2.new(0, 10, 0, 0)
CodeBox.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
CodeBox.TextColor3 = Color3.fromRGB(255, 255, 255)
CodeBox.PlaceholderText = "-- Buraya Lua kodunu yaz..."
CodeBox.Text = ""
CodeBox.TextSize = 13
CodeBox.Font = Enum.Font.Code
CodeBox.MultiLine = true
CodeBox.ClearTextOnFocus = false
CodeBox.TextXAlignment = Enum.TextXAlignment.Left
CodeBox.TextYAlignment = Enum.TextYAlignment.Top
CodeBox.Parent = ExecutorContainer
Instance.new("UICorner", CodeBox).CornerRadius = UDim.new(0, 6)

local ExeBtn = Instance.new("TextButton")
ExeBtn.Size = UDim2.new(0, 78, 0, 40)
ExeBtn.Position = UDim2.new(0, 10, 1, -50)
ExeBtn.BackgroundColor3 = Color3.fromRGB(52, 152, 219)
ExeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ExeBtn.Text = "EXE"
ExeBtn.TextSize = 12
ExeBtn.Font = Enum.Font.SourceSansBold
ExeBtn.Parent = ExecutorContainer
Instance.new("UICorner", ExeBtn).CornerRadius = UDim.new(0, 6)

local ClearBtn = Instance.new("TextButton")
ClearBtn.Size = UDim2.new(0, 76, 0, 40)
ClearBtn.Position = UDim2.new(0, 92, 1, -50)
ClearBtn.BackgroundColor3 = Color3.fromRGB(127, 140, 141)
ClearBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ClearBtn.Text = "CLEAR"
ClearBtn.TextSize = 11
ClearBtn.Font = Enum.Font.SourceSansBold
ClearBtn.Parent = ExecutorContainer
Instance.new("UICorner", ClearBtn).CornerRadius = UDim.new(0, 6)

local FeInjectBtn = Instance.new("TextButton")
FeInjectBtn.Size = UDim2.new(0, 86, 0, 40)
FeInjectBtn.Position = UDim2.new(0, 172, 1, -50)
FeInjectBtn.BackgroundColor3 = Color3.fromRGB(155, 89, 182)
FeInjectBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
FeInjectBtn.Text = "🔥 REAL FE"
FeInjectBtn.TextSize = 10
FeInjectBtn.Font = Enum.Font.SourceSansBold
FeInjectBtn.Parent = ExecutorContainer
Instance.new("UICorner", FeInjectBtn).CornerRadius = UDim.new(0, 6)

local C4ReqBtn = Instance.new("TextButton")
C4ReqBtn.Size = UDim2.new(0, 82, 0, 40)
C4ReqBtn.Position = UDim2.new(0, 262, 1, -50)
C4ReqBtn.BackgroundColor3 = Color3.fromRGB(231, 76, 60)
C4ReqBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
C4ReqBtn.Text = "💣 C4 REQ"
C4ReqBtn.TextSize = 10
C4ReqBtn.Font = Enum.Font.SourceSansBold
C4ReqBtn.Parent = ExecutorContainer
Instance.new("UICorner", C4ReqBtn).CornerRadius = UDim.new(0, 6)

local InfoBtn = Instance.new("TextButton")
InfoBtn.Size = UDim2.new(0, 76, 0, 40)
InfoBtn.Position = UDim2.new(1, -86, 1, -50)
InfoBtn.BackgroundColor3 = Color3.fromRGB(46, 204, 113)
InfoBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
InfoBtn.Text = "FPS: 60"
InfoBtn.TextSize = 11
InfoBtn.Font = Enum.Font.SourceSansBold
InfoBtn.Parent = ExecutorContainer
Instance.new("UICorner", InfoBtn).CornerRadius = UDim.new(0, 6)

-- FPS Döngüsü
local lastTick = os.clock()
local frameCount = 0
RunService.RenderStepped:Connect(function()
	frameCount += 1
	local now = os.clock()
	if now - lastTick >= 1 then
		InfoBtn.Text = "FPS: " .. tostring(frameCount)
		frameCount = 0
		lastTick = now
	end
end)

-- B. Hedef Ban Sekmesi
local BanContainer = Instance.new("Frame")
BanContainer.Size = UDim2.new(1, -20, 1, -95)
BanContainer.Position = UDim2.new(0, 10, 0, 85)
BanContainer.BackgroundTransparency = 1
BanContainer.Visible = false
BanContainer.Parent = MainFrame

local BanTargetBox = Instance.new("TextBox")
BanTargetBox.Size = UDim2.new(0.68, -4, 0, 34)
BanTargetBox.Position = UDim2.new(0, 0, 0, 0)
BanTargetBox.BackgroundColor3 = Color3.fromRGB(38, 38, 44)
BanTargetBox.TextColor3 = Color3.new(1, 1, 1)
BanTargetBox.PlaceholderText = "Banlanacak kişinin adı..."
BanTargetBox.Text = ""
BanTargetBox.ClearTextOnFocus = false
BanTargetBox.Font = Enum.Font.SourceSans
BanTargetBox.TextSize = 12
BanTargetBox.Parent = BanContainer
Instance.new("UICorner", BanTargetBox).CornerRadius = UDim.new(0, 6)

local BanHoursBox = Instance.new("TextBox")
BanHoursBox.Size = UDim2.new(0.32, 0, 0, 34)
BanHoursBox.Position = UDim2.new(0.68, 4, 0, 0)
BanHoursBox.BackgroundColor3 = Color3.fromRGB(38, 38, 44)
BanHoursBox.TextColor3 = Color3.new(1, 1, 1)
BanHoursBox.PlaceholderText = "Saat (24)"
BanHoursBox.Text = "24"
BanHoursBox.ClearTextOnFocus = false
BanHoursBox.Font = Enum.Font.SourceSans
BanHoursBox.TextSize = 12
BanHoursBox.Parent = BanContainer
Instance.new("UICorner", BanHoursBox).CornerRadius = UDim.new(0, 6)

local BanReasonBox = Instance.new("TextBox")
BanReasonBox.Size = UDim2.new(1, 0, 0, 56)
BanReasonBox.Position = UDim2.new(0, 0, 0, 42)
BanReasonBox.BackgroundColor3 = Color3.fromRGB(38, 38, 44)
BanReasonBox.TextColor3 = Color3.new(1, 1, 1)
BanReasonBox.PlaceholderText = "Ban yazısını buraya yaz (örn: 24 saat boyunca banlandınız)"
BanReasonBox.Text = "24 saat boyunca banlandınız."
BanReasonBox.ClearTextOnFocus = false
BanReasonBox.MultiLine = true
BanReasonBox.TextXAlignment = Enum.TextXAlignment.Left
BanReasonBox.TextYAlignment = Enum.TextYAlignment.Top
BanReasonBox.Font = Enum.Font.SourceSans
BanReasonBox.TextSize = 12
BanReasonBox.Parent = BanContainer
Instance.new("UICorner", BanReasonBox).CornerRadius = UDim.new(0, 6)

local ApplyBanBtn = Instance.new("TextButton")
ApplyBanBtn.Size = UDim2.new(1, 0, 0, 38)
ApplyBanBtn.Position = UDim2.new(0, 0, 0, 108)
ApplyBanBtn.BackgroundColor3 = Color3.fromRGB(231, 76, 60)
ApplyBanBtn.TextColor3 = Color3.new(1, 1, 1)
ApplyBanBtn.Text = "HEDEF KİŞİYİ BANLA"
ApplyBanBtn.Font = Enum.Font.SourceSansBold
ApplyBanBtn.TextSize = 13
ApplyBanBtn.Parent = BanContainer
Instance.new("UICorner", ApplyBanBtn).CornerRadius = UDim.new(0, 6)

ApplyBanBtn.MouseButton1Click:Connect(function()
	local folder = ReplicatedStorage:FindFirstChild("CustomGameBanSystem")
	local banEvent = folder and folder:FindFirstChild("BanPlayerEvent")
	if not banEvent then
		warn("[BAN]: ServerScriptService tarafında CustomGameBanSystem bulunamadı.")
		return
	end
	banEvent:FireServer(BanTargetBox.Text, BanHoursBox.Text, BanReasonBox.Text)
end)

-- C. Script Hub Sekmesi
local HubContainer = Instance.new("ScrollingFrame")
HubContainer.Size = UDim2.new(1, -20, 1, -95)
HubContainer.Position = UDim2.new(0, 10, 0, 85)
HubContainer.BackgroundTransparency = 1
HubContainer.Visible = false
HubContainer.CanvasSize = UDim2.new(0, 0, 0, 385)
HubContainer.ScrollBarThickness = 4
HubContainer.Parent = MainFrame

local function createHubButton(name, desc, codeSnippet, posY)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(1, 0, 0, 45)
	btn.Position = UDim2.new(0, 0, 0, posY)
	btn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
	btn.TextColor3 = Color3.fromRGB(255, 255, 255)
	btn.Text = ""
	btn.Parent = HubContainer
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)

	local titleLbl = Instance.new("TextLabel")
	titleLbl.Size = UDim2.new(1, -10, 0, 22)
	titleLbl.Position = UDim2.new(0, 10, 0, 2)
	titleLbl.BackgroundTransparency = 1
	titleLbl.Text = name
	titleLbl.TextColor3 = Color3.fromRGB(0, 255, 204)
	titleLbl.TextSize = 13
	titleLbl.Font = Enum.Font.SourceSansBold
	titleLbl.TextXAlignment = Enum.TextXAlignment.Left
	titleLbl.Parent = btn

	local descLbl = Instance.new("TextLabel")
	descLbl.Size = UDim2.new(1, -10, 0, 18)
	descLbl.Position = UDim2.new(0, 10, 0, 22)
	descLbl.BackgroundTransparency = 1
	descLbl.Text = desc
	descLbl.TextColor3 = Color3.fromRGB(180, 180, 180)
	descLbl.TextSize = 11
	descLbl.Font = Enum.Font.SourceSans
	descLbl.TextXAlignment = Enum.TextXAlignment.Left
	descLbl.Parent = btn

	btn.MouseButton1Click:Connect(function()
		CodeBox.Text = codeSnippet
		HubContainer.Visible = false
		BanContainer.Visible = false
		ExecutorContainer.Visible = true
		HeaderFrame.Visible = true
		MainFrame.Size = UDim2.new(0, 440, 0, 365)
	end)
end

createHubButton("Sigma Fly v2", "Kusursuz uçuş scripti", "loadstring(game:HttpGet('https://pastebin.com/raw/Z3x3Z3x3'))()", 0)
createHubButton("Infinite Yield", "Admin komutları paketi", "loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()", 55)
createHubButton("Anti-Lag / FPS Booster", "FPS artırıcı optimizasyon", "for _, v in ipairs(workspace:GetDescendants()) do if v:IsA('BasePart') then v.Material = Enum.Material.SmoothPlastic end end", 110)
createHubButton("Noclip Pro", "Duvarlardan geçme scripti", "game:GetService('RunService').Stepped:Connect(function() local c = game:GetService('Players').LocalPlayer.Character if c then for _, v in ipairs(c:GetDescendants()) do if v:IsA('BasePart') then v.CanCollide = false end end end end)", 165)
createHubButton("ESP / Player Tracer", "Oyuncuları duvar arkasından gösterir", "loadstring(game:HttpGet('https://raw.githubusercontent.com/ic3w0lf22/Unnamed-ESP/master/UnnamedESP.lua'))()", 220)
createHubButton("💣 C4 Require Template", "Kod kutusuna require şablonu yükler", "require(1234567890)", 275)

-- D. Tema Sekmesi
local ThemeContainer = Instance.new("Frame")
ThemeContainer.Size = UDim2.new(1, -20, 1, -95)
ThemeContainer.Position = UDim2.new(0, 10, 0, 85)
ThemeContainer.BackgroundTransparency = 1
ThemeContainer.Visible = false
ThemeContainer.Parent = MainFrame

local ThemeTitle = Instance.new("TextLabel")
ThemeTitle.Size = UDim2.new(1, 0, 0, 30)
ThemeTitle.BackgroundTransparency = 1
ThemeTitle.Text = "Panel Vurgu Rengini Seç:"
ThemeTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
ThemeTitle.TextSize = 14
ThemeTitle.Font = Enum.Font.SourceSansBold
ThemeTitle.TextXAlignment = Enum.TextXAlignment.Left
ThemeTitle.Parent = ThemeContainer

local function createColorThemeBtn(colorName, colorVal, posX, posY)
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(0, 125, 0, 40)
	b.Position = UDim2.new(0, posX, 0, posY)
	b.BackgroundColor3 = colorVal
	b.TextColor3 = Color3.fromRGB(255, 255, 255)
	b.Text = colorName
	b.TextSize = 12
	b.Font = Enum.Font.SourceSansBold
	b.Parent = ThemeContainer
	Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)

	b.MouseButton1Click:Connect(function()
		ExeBtn.BackgroundColor3 = colorVal
		NameLabel.TextColor3 = colorVal
		LoginBtn.BackgroundColor3 = colorVal
		ReopenBtn.TextColor3 = colorVal
	end)
end

createColorThemeBtn("Sigma Cyan", Color3.fromRGB(0, 255, 204), 0, 40)
createColorThemeBtn("Cyber Blue", Color3.fromRGB(52, 152, 219), 140, 40)
createColorThemeBtn("Hacker Green", Color3.fromRGB(46, 204, 113), 280, 40)
createColorThemeBtn("Royal Purple", Color3.fromRGB(155, 89, 182), 0, 95)
createColorThemeBtn("Warning Orange", Color3.fromRGB(243, 156, 18), 140, 95)
createColorThemeBtn("Crimson Red", Color3.fromRGB(231, 76, 60), 280, 95)

-- E. Log Sekmesi
local LogContainer = Instance.new("ScrollingFrame")
LogContainer.Size = UDim2.new(1, -20, 1, -95)
LogContainer.Position = UDim2.new(0, 10, 0, 85)
LogContainer.BackgroundTransparency = 1
LogContainer.Visible = false
LogContainer.CanvasSize = UDim2.new(0, 0, 0, 0)
LogContainer.ScrollBarThickness = 4
LogContainer.Parent = MainFrame

local logListLayout = Instance.new("UIListLayout")
logListLayout.SortOrder = Enum.SortOrder.LayoutOrder
logListLayout.Padding = UDim.new(0, 4)
logListLayout.Parent = LogContainer

LogService.MessageOut:Connect(function(message, messageType)
	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(1, 0, 0, 20)
	lbl.BackgroundTransparency = 1
	lbl.Text = "• " .. message
	lbl.TextSize = 12
	lbl.Font = Enum.Font.Code
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.TextWrapped = true
	lbl.AutomaticSize = Enum.AutomaticSize.Y

	if messageType == Enum.MessageType.MessageOutput then
		lbl.TextColor3 = Color3.fromRGB(200, 200, 200)
	elseif messageType == Enum.MessageType.MessageWarning then
		lbl.TextColor3 = Color3.fromRGB(243, 156, 18)
	elseif messageType == Enum.MessageType.MessageError then
		lbl.TextColor3 = Color3.fromRGB(231, 76, 60)
	else
		lbl.TextColor3 = Color3.fromRGB(0, 255, 204)
	end

	lbl.Parent = LogContainer
	LogContainer.CanvasSize = UDim2.new(0, 0, 0, logListLayout.AbsoluteContentSize.Y + 12)
end)

-----------------------------------------------------------------
-- 5. KONTROL VE İŞLEVLER
-----------------------------------------------------------------
local function switchTab(activeContainer)
	ExecutorContainer.Visible = (activeContainer == ExecutorContainer)
	BanContainer.Visible = (activeContainer == BanContainer)
	HubContainer.Visible = (activeContainer == HubContainer)
	ThemeContainer.Visible = (activeContainer == ThemeContainer)
	LogContainer.Visible = (activeContainer == LogContainer)
	HeaderFrame.Visible = (activeContainer == ExecutorContainer)

	if activeContainer == ExecutorContainer then
		MainFrame.Size = UDim2.new(0, 440, 0, 365)
	else
		MainFrame.Size = UDim2.new(0, 440, 0, 310)
	end
end

ScriptTabBtn.MouseButton1Click:Connect(function() switchTab(ExecutorContainer) end)
BanTabBtn.MouseButton1Click:Connect(function() switchTab(BanContainer) end)
HubTabBtn.MouseButton1Click:Connect(function() switchTab(HubContainer) end)
ThemeTabBtn.MouseButton1Click:Connect(function() switchTab(ThemeContainer) end)
LogTabBtn.MouseButton1Click:Connect(function() switchTab

