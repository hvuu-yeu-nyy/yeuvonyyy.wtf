-- ==========================================
-- VU MODZ CYBERPUNK UI - ĐÚNG VỊ TRÍ HOÀN HẢO
-- ✅ NÚT THU NHỎ = CHỮ "V"
-- ✅ KHÔNG ĐÈ CHỮ / KHÔNG CHỒNG LẤP
-- ✅ LOGO "V" KHÔNG ĐÈ TÊN "VŨ MODZ"
-- ✅ TELEGRAM → DEV → THỐNG KÊ → XUYÊN TƯỜNG: ĐÚNG THỨ TỰ
-- ==========================================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- Xóa UI cũ nếu có
local OldUI = PlayerGui:FindFirstChild("VuModzCyber")
if OldUI then OldUI:Destroy() end

-- =====================
-- KHAI BÁO BIẾN
-- =====================
local Settings = { XuyenTuong = false }
local Character, Humanoid
local Minimized = false
local IsDraggingMini = false
local MiniStartPos, MiniDragStart

-- ==========================================
-- GIAO DIỆN CƠ BẢN
-- ==========================================

-- SCREEN GUI
local UI = Instance.new("ScreenGui")
UI.Name = "VuModzCyber"
UI.Parent = PlayerGui
UI.ResetOnSpawn = false
UI.IgnoreGuiInset = true
UI.DisplayOrder = 9999

-- ✅ NÚT THU NHỎ = CHỮ "V" ĐÚNG Ý
local MiniButton = Instance.new("TextButton")
MiniButton.Parent = UI
MiniButton.Size = UDim2.new(0, 45, 0, 45)
MiniButton.Position = UDim2.new(0.5, -22, 0.1, 0)
MiniButton.BackgroundColor3 = Color3.fromRGB(35,25,75)
MiniButton.BorderSizePixel = 0
MiniButton.Visible = false
MiniButton.ZIndex = 10

local MiniCorner = Instance.new("UICorner")
MiniCorner.CornerRadius = UDim.new(1,0)
MiniCorner.Parent = MiniButton

local MiniStroke = Instance.new("UIStroke")
MiniStroke.Parent = MiniButton
MiniStroke.Color = Color3.fromRGB(180,90,255)
MiniStroke.Thickness = 2

-- ✅ CHỈ HIỂN THỊ CHỮ "V"
local MiniText = Instance.new("TextLabel")
MiniText.Parent = MiniButton
MiniText.BackgroundTransparency = 1
MiniText.Size = UDim2.new(1,0,1,0)
MiniText.Font = Enum.Font.GothamBlack
MiniText.Text = "V"
MiniText.TextSize = 22
MiniText.TextColor3 = Color3.new(1,1,1)

-- MAIN FRAME
local MainFrame = Instance.new("Frame")
MainFrame.Parent = UI
MainFrame.AnchorPoint = Vector2.new(0.5,0.5)
MainFrame.Position = UDim2.new(0.5,0,0.5,0)
MainFrame.Size = UDim2.new(0.80,0, 0.68,0)
MainFrame.BackgroundColor3 = Color3.fromRGB(10,10,20)
MainFrame.BorderSizePixel = 0
MainFrame.ClipsDescendants = true

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0,12)
MainCorner.Parent = MainFrame

-- VIỀN NGOÀI
local Stroke = Instance.new("UIStroke")
Stroke.Parent = MainFrame
Stroke.Thickness = 2
Stroke.Color = Color3.fromRGB(170,80,255)

-- NỀN CHUYỂN MÀU
local MainGradient = Instance.new("UIGradient")
MainGradient.Parent = MainFrame
MainGradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(18,12,40)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(8,8,18))
}
MainGradient.Rotation = 45

-- ÁNH SÁNG NGOÀI
local Glow = Instance.new("ImageLabel")
Glow.Parent = MainFrame
Glow.BackgroundTransparency = 1
Glow.Size = UDim2.new(1.12,0, 1.12,0)
Glow.Position = UDim2.new(-0.06,0, -0.06,0)
Glow.Image = "rbxassetid://6014261993"
Glow.ImageColor3 = Color3.fromRGB(180,90,255)
Glow.ImageTransparency = 0.55
Glow.ScaleType = Enum.ScaleType.Stretch

-- THANH BÊN TRÁI
local Sidebar = Instance.new("Frame")
Sidebar.Parent = MainFrame
Sidebar.Position = UDim2.new(0.02,0, 0.10,0)
Sidebar.Size = UDim2.new(0.20,0, 0.80,0)
Sidebar.BackgroundColor3 = Color3.fromRGB(16,16,28)
Sidebar.BorderSizePixel = 0

local SidebarCorner = Instance.new("UICorner")
SidebarCorner.CornerRadius = UDim.new(0,10)
SidebarCorner.Parent = Sidebar

local SidebarStroke = Instance.new("UIStroke")
SidebarStroke.Parent = Sidebar
SidebarStroke.Color = Color3.fromRGB(120,60,220)
SidebarStroke.Thickness = 1

-- TIÊU ĐỀ THANH BÊN
local SidebarTitle = Instance.new("TextLabel")
SidebarTitle.Parent = Sidebar
SidebarTitle.BackgroundTransparency = 1
SidebarTitle.Position = UDim2.new(0,0, 0.03,0)
SidebarTitle.Size = UDim2.new(1,0, 0,25)
SidebarTitle.Font = Enum.Font.GothamBlack
SidebarTitle.Text = "MENU"
SidebarTitle.TextSize = 13
SidebarTitle.TextColor3 = Color3.fromRGB(220,220,255)

-- HÀM TẠO NÚT TAB
local function CreateTab(Name, Y, Active)
    local Btn = Instance.new("TextButton")
    Btn.Parent = Sidebar
    Btn.Position = UDim2.new(0.08,0, Y,0)
    Btn.Size = UDim2.new(0.85,0, 0,32)
    Btn.BorderSizePixel = 0
    Btn.Font = Enum.Font.GothamSemibold
    Btn.Text = Name
    Btn.TextSize = 12
    Btn.TextColor3 = Color3.new(1,1,1)
    Btn.BackgroundColor3 = Active and Color3.fromRGB(70,40,160) or Color3.fromRGB(28,28,45)
    
    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0,6)
    Corner.Parent = Btn
    return Btn
end

-- NÚT TAB
local HomeTab = CreateTab("HOME", 0.12, true)
local InfoTab = CreateTab("INFO", 0.25, false)

-- KHỐI NỘI DUNG CHÍNH
local ContentHolder = Instance.new("Frame")
ContentHolder.Parent = MainFrame
ContentHolder.Position = UDim2.new(0.24,0, 0.10,0)
ContentHolder.Size = UDim2.new(0.73,0, 0.80,0)
ContentHolder.BackgroundTransparency = 1

-- ==========================================
-- PHẦN ĐẦU: LOGO + TIÊU ĐỀ ✅ KHÔNG ĐÈ NHAU
-- ==========================================
local Header = Instance.new("Frame")
Header.Parent = ContentHolder
Header.BackgroundTransparency = 1
Header.Position = UDim2.new(0,0, 0,0)
Header.Size = UDim2.new(1,0, 0,60)

-- ✅ LOGO "V" BÊN TRÁI
local LogoFrame = Instance.new("Frame")
LogoFrame.Parent = Header
LogoFrame.Size = UDim2.new(0,42, 0,42)
LogoFrame.Position = UDim2.new(0.02,0, 0.05,0) -- ✅ ĐÚNG VỊ TRÍ, KHÔNG ĐÈ
LogoFrame.BackgroundColor3 = Color3.fromRGB(35,25,75)
LogoFrame.BorderSizePixel = 0

local LogoCorner = Instance.new("UICorner")
LogoCorner.CornerRadius = UDim.new(1,0)
LogoCorner.Parent = LogoFrame

local LogoStroke = Instance.new("UIStroke")
LogoStroke.Parent = LogoFrame
LogoStroke.Color = Color3.fromRGB(180,90,255)
LogoStroke.Thickness = 2

local LogoText = Instance.new("TextLabel")
LogoText.Parent = LogoFrame
LogoText.BackgroundTransparency = 1
LogoText.Size = UDim2.new(1,0,1,0)
LogoText.Font = Enum.Font.GothamBlack
LogoText.Text = "V"
LogoText.TextSize = 20
LogoText.TextColor3 = Color3.new(1,1,1)

-- ✅ TÊN "VŨ MODZ" BÊN PHẢI LOGO → KHÔNG ĐÈ
local Title = Instance.new("TextLabel")
Title.Parent = Header
Title.BackgroundTransparency = 1
Title.Position = UDim2.new(0,55, 0,0) -- ✅ CÁCH RA 1 CHÚT
Title.Size = UDim2.new(0.6,0, 0,30)
Title.Font = Enum.Font.GothamBlack
Title.Text = "VŨ MODZ"
Title.TextSize = 20
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.TextColor3 = Color3.fromRGB(220,220,255)

-- PHỤ ĐỀ
local Subtitle = Instance.new("TextLabel")
Subtitle.Parent = Header
Subtitle.BackgroundTransparency = 1
Subtitle.Position = UDim2.new(0,55, 0,28)
Subtitle.Size = UDim2.new(0.7,0, 0,15)
Subtitle.Font = Enum.Font.Gotham
Subtitle.Text = "Cyberpunk Dashboard"
Subtitle.TextSize = 10
Subtitle.TextXAlignment = Enum.TextXAlignment.Left
Subtitle.TextColor3 = Color3.fromRGB(170,170,200)

-- NÚT ✕ DUY NHẤT
local CloseBtn = Instance.new("TextButton")
CloseBtn.Parent = Header
CloseBtn.Size = UDim2.new(0,28,0,28)
CloseBtn.Position = UDim2.new(1,-32,0.5,-14)
CloseBtn.Text = "✕"
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 14
CloseBtn.TextColor3 = Color3.new(1,1,1)
CloseBtn.BackgroundColor3 = Color3.fromRGB(170,60,90)
CloseBtn.BorderSizePixel = 0

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(1,0)
CloseCorner.Parent = CloseBtn

-- ==========================================
-- ✅ SẮP XẾP LẠI: KHÔNG ĐÈ, ĐÚNG THỨ TỰ
-- ==========================================

-- HÀM TẠO KHỐI THÔNG TIN
local function CreateInfoBlock(TitleText, ValueText, YPos)
    local Block = Instance.new("Frame")
    Block.Parent = ContentHolder
    Block.Position = UDim2.new(0.02,0, YPos,0) -- ✅ VỊ TRÍ RIÊNG, KHÔNG ĐÈ
    Block.Size = UDim2.new(0.96,0, 0,48)
    Block.BackgroundColor3 = Color3.fromRGB(18,18,32)
    Block.BorderSizePixel = 0

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0,8)
    Corner.Parent = Block

    local Stroke = Instance.new("UIStroke")
    Stroke.Parent = Block
    Stroke.Color = Color3.fromRGB(120,70,255)
    Stroke.Thickness = 1

    local Title = Instance.new("TextLabel")
    Title.Parent = Block
    Title.BackgroundTransparency = 1
    Title.Position = UDim2.new(0.04,0, 0.10,0)
    Title.Size = UDim2.new(0.4,0, 0,18)
    Title.Font = Enum.Font.GothamBold
    Title.Text = TitleText
    Title.TextSize = 12
    Title.TextColor3 = Color3.new(1,1,1)

    local Value = Instance.new("TextLabel")
    Value.Parent = Block
    Value.BackgroundTransparency = 1
    Value.Position = UDim2.new(0.04,0, 0.45,0)
    Value.Size = UDim2.new(0.5,0, 0,14)
    Value.Font = Enum.Font.Gotham
    Value.Text = ValueText
    Value.TextSize = 10
    Value.TextColor3 = Color3.fromRGB(180,140,255)

    -- ✅ VÙNG BẤM
    local Btn = Instance.new("TextButton")
    Btn.Parent = Block
    Btn.BackgroundTransparency = 1
    Btn.Size = UDim2.new(1,0,1,0)
    Btn.Text = ""
    return Block
end

-- ✅ THỨ TỰ: TELEGRAM → DEVELOPER → ... MỖI CÁI 1 VỊ TRÍ
CreateInfoBlock("TELEGRAM", "@hvudepzai", 0.12)   -- DÒNG 1
CreateInfoBlock("DEVELOPER", "Vũ Modz", 0.23)     -- DÒNG 2 → KHÔNG ĐÈ TELEGRAM

-- ==========================================
-- TRANG HOME + THỐNG KÊ ✅ KHÔNG ĐÈ DEV
-- ==========================================
local HomePage = Instance.new("Frame")
HomePage.Parent = ContentHolder
HomePage.BackgroundTransparency = 1
HomePage.Position = UDim2.new(0,0, 0.35,0) -- ✅ BẮT ĐẦU DƯỚI DEVELOPER
HomePage.Size = UDim2.new(1,0, 0.62,0)

-- HÀM TẠO KHỐI THỐNG KÊ
local function CreateStatBlock(TitleText, ValueText, XPos)
    local Block = Instance.new("Frame")
    Block.Parent = HomePage
    Block.Position = UDim2.new(XPos,0, 0,0)
    Block.Size = UDim2.new(0.31,0, 0,56)
    Block.BackgroundColor3 = Color3.fromRGB(20,20,35)
    Block.BorderSizePixel = 0

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0,8)
    Corner.Parent = Block

    local Stroke = Instance.new("UIStroke")
    Stroke.Parent = Block
    Stroke.Color = Color3.fromRGB(130,70,255)
    Stroke.Thickness = 1

    local Title = Instance.new("TextLabel")
    Title.Parent = Block
    Title.BackgroundTransparency = 1
    Title.Position = UDim2.new(0.06,0, 0.12,0)
    Title.Size = UDim2.new(0.9,0, 0,14)
    Title.Font = Enum.Font.Gotham
    Title.Text = TitleText
    Title.TextSize = 10
    Title.TextColor3 = Color3.fromRGB(170,170,200)

    local Value = Instance.new("TextLabel")
    Value.Parent = Block
    Value.BackgroundTransparency = 1
    Value.Position = UDim2.new(0.06,0, 0.35,0)
    Value.Size = UDim2.new(0.9,0, 0,24)
    Value.Font = Enum.Font.GothamBlack
    Value.Text = ValueText
    Value.TextSize = 16
    Value.TextColor3 = Color3.new(1,1,1)

    -- ✅ BẤM ĐƯỢC
    local Btn = Instance.new("TextButton")
    Btn.Parent = Block
    Btn.BackgroundTransparency = 1
    Btn.Size = UDim2.new(1,0,1,0)
    Btn.Text = ""
    return Block
end

-- ✅ 3 KHỐI STATUS / VERSION / BUILD → NẰM NGANG, KHÔNG ĐÈ NHAU
CreateStatBlock("STATUS", "ONLINE", 0)
CreateStatBlock("VERSION", "v1.0", 0.34)
CreateStatBlock("BUILD", "2025", 0.68)

-- ✅ KHỐI XUYÊN TƯỜNG: DƯỚI 3 KHỐI TRÊN, RIÊNG BIỆT
local WallBlock = Instance.new("Frame")
WallBlock.Parent = HomePage
WallBlock.Position = UDim2.new(0,0, 0.52,0)
WallBlock.Size = UDim2.new(1,0, 0,56)
WallBlock.BackgroundColor3 = Color3.fromRGB(20,20,35)
WallBlock.BorderSizePixel = 0

local WallCorner = Instance.new("UICorner")
WallCorner.CornerRadius = UDim.new(0,8)
WallCorner.Parent = WallBlock

local WallStroke = Instance.new("UIStroke")
WallStroke.Parent = WallBlock
WallStroke.Color = Color3.fromRGB(130,70,255)
WallStroke.Thickness = 1

-- NỘI DUNG XUYÊN TƯỜNG
local WallIcon = Instance.new("TextLabel")
WallIcon.Parent = WallBlock
WallIcon.BackgroundTransparency = 1
WallIcon.Position = UDim2.new(0.03,0, 0.15,0)
WallIcon.Size = UDim2.new(0,26, 0,26)
WallIcon.Font = Enum.Font.GothamBold
WallIcon.Text = "👁️"
WallIcon.TextSize = 20

local WallTitle = Instance.new("TextLabel")
WallTitle.Parent = WallBlock
WallTitle.BackgroundTransparency = 1
WallTitle.Position = UDim2.new(0.12,0, 0.12,0)
WallTitle.Size = UDim2.new(0.6,0, 0,18)
WallTitle.Font = Enum.Font.GothamBold
WallTitle.Text = "XUYÊN TƯỜNG"
WallTitle.TextSize = 13
WallTitle.TextColor3 = Color3.new(1,1,1)

local WallDesc = Instance.new("TextLabel")
WallDesc.Parent = WallBlock
WallDesc.BackgroundTransparency = 1
WallDesc.Position = UDim2.new(0.12,0, 0.48,0)
WallDesc.Size = UDim2.new(0.6,0, 0,12)
WallDesc.Font = Enum.Font.Gotham
WallDesc.Text = "See through walls"
WallDesc.TextSize = 9
WallDesc.TextColor3 = Color3.fromRGB(160,140,200)

-- NÚT CHUYỂN ĐỔI
local ToggleBG = Instance.new("Frame")
ToggleBG.Parent = WallBlock
ToggleBG.BackgroundColor3 = Color3.fromRGB(50,30,100)
ToggleBG.Position = UDim2.new(0.82,0, 0.25,0)
ToggleBG.Size = UDim2.new(0,30, 0,16)

local ToggleBGCorner = Instance.new("UICorner")
ToggleBGCorner.CornerRadius = UDim.new(1,0)
ToggleBGCorner.Parent = ToggleBG

local ToggleDot = Instance.new("Frame")
ToggleDot.Parent = ToggleBG
ToggleDot.BackgroundColor3 = Color3.new(1,1,1)
ToggleDot.Position = UDim2.new(0.05,0, 0.05,0)
ToggleDot.Size = UDim2.new(0,12, 0,12)

local ToggleDotCorner = Instance.new("UICorner")
ToggleDotCorner.CornerRadius = UDim.new(1,0)
ToggleDotCorner.Parent = ToggleDot

-- HIỆU ỨNG CHUYỂN ĐỔI
local TweenOn = TweenService:Create(ToggleBG, TweenInfo.new(0.3), {BackgroundColor3 = Color3.fromRGB(140,40,255)})
local MoveOn = TweenService:Create(ToggleDot, TweenInfo.new(0.3), {Position = UDim2.new(0.55,0, 0.05,0)})
local TweenOff = TweenService:Create(ToggleBG, TweenInfo.new(0.3), {BackgroundColor3 = Color3.fromRGB(50,30,100)})
local MoveOff = TweenService:Create(ToggleDot, TweenInfo.new(0.3), {Position = UDim2.new(0.05,0, 0.05,0)})

-- ✅ NÚT BẤM HOẠT ĐỘNG
local WallBtn = Instance.new("TextButton")
WallBtn.Parent = WallBlock
WallBtn.BackgroundTransparency = 1
WallBtn.Size = UDim2.new(1,0,1,0)
WallBtn.Text = ""
WallBtn.MouseButton1Click:Connect(function()
    Settings.XuyenTuong = not Settings.XuyenTuong
    if Settings.XuyenTuong then TweenOn:Play() MoveOn:Play() else TweenOff:Play() MoveOff:Play() end
end)

-- ==========================================
-- TRANG THÔNG TIN
-- ==========================================
local InfoPage = Instance.new("Frame")
InfoPage.Parent = ContentHolder
InfoPage.BackgroundTransparency = 1
InfoPage.Position = UDim2.new(0,0, 0.35,0)
InfoPage.Size = UDim2.new(1,0, 0.62,0)
InfoPage.Visible = false

local InfoCard = Instance.new("Frame")
InfoCard.Parent = InfoPage
InfoCard.Size = UDim2.new(1,0, 0,130)
InfoCard.BackgroundColor3 = Color3.fromRGB(18,18,30)
InfoCard.BorderSizePixel = 0

local InfoCorner = Instance.new("UICorner")
InfoCorner.CornerRadius = UDim.new(0,8)
InfoCorner.Parent = InfoCard

local InfoStroke = Instance.new("UIStroke")
InfoStroke.Parent = InfoCard
InfoStroke.Color = Color3.fromRGB(130,70,255)

local InfoTitle = Instance.new("TextLabel")
InfoTitle.Parent = InfoCard
InfoTitle.BackgroundTransparency = 1
InfoTitle.Position = UDim2.new(0.04,0, 0.06,0)
InfoTitle.Size = UDim2.new(0.9,0, 0,20)
InfoTitle.Font = Enum.Font.GothamBlack
InfoTitle.Text = "PROJECT INFORMATION"
InfoTitle.TextSize = 13
InfoTitle.TextColor3 = Color3.new(1,1,1)
InfoTitle.TextXAlignment = Enum.TextXAlignment.Left

local InfoText = Instance.new("TextLabel")
InfoText.Parent = InfoCard
InfoText.BackgroundTransparency = 1
InfoText.Position = UDim2.new(0.04,0, 0.22,0)
InfoText.Size = UDim2.new(0.92,0, 0.7,0)
InfoText.Font = Enum.Font.Gotham
InfoText.TextWrapped = true
InfoText.TextXAlignment = Enum.TextXAlignment.Left
InfoText.TextYAlignment = Enum.TextYAlignment.Top
InfoText.TextSize = 11
InfoText.TextColor3 = Color3.fromRGB(185,185,220)
InfoText.Text = [[Developer: Vũ Modz
Telegram: @hvudepzai
Cyberpunk Dashboard UI
Version: 1.0
Designed for Roblox mobile & PC]]

-- ==========================================
-- CHUYỂN TAB
-- ==========================================
local function SetTab(TabName)
	if TabName == "HOME" then
		HomePage.Visible = true
		InfoPage.Visible = false
		HomeTab.BackgroundColor3 = Color3.fromRGB(70,40,16
