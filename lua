-- Clean Minimal Dupe UI (🤖 DUPE SYSTEM + All White Text)
-- Para sa Roblox exploits

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "MinimalDupeUI"
ScreenGui.Parent = game:GetService("CoreGui")
ScreenGui.ResetOnSpawn = false

-- ===================== MAIN FRAME =====================
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 280, 0, 140)
MainFrame.Position = UDim2.new(0.5, -140, 0.5, -70)
MainFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
MainFrame.BorderSizePixel = 0
MainFrame.ClipsDescendants = true
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 16)
UICorner.Parent = MainFrame

-- Shadow / Glow
local Shadow = Instance.new("ImageLabel")
Shadow.Size = UDim2.new(1, 40, 1, 40)
Shadow.Position = UDim2.new(0, -20, 0, -20)
Shadow.BackgroundTransparency = 1
Shadow.Image = "rbxassetid://6014261993"
Shadow.ImageColor3 = Color3.fromRGB(0, 0, 0)
Shadow.ImageTransparency = 0.65
Shadow.ScaleType = Enum.ScaleType.Slice
Shadow.SliceCenter = Rect.new(49, 49, 450, 450)
Shadow.ZIndex = -1
Shadow.Parent = MainFrame

-- Gradient Background
local UIGradient = Instance.new("UIGradient")
UIGradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0.00, Color3.fromRGB(35, 35, 45)),
    ColorSequenceKeypoint.new(1.00, Color3.fromRGB(15, 15, 25))
}
UIGradient.Rotation = 90
UIGradient.Parent = MainFrame

-- ===================== TITLE BAR =====================
local TitleBar = Instance.new("Frame")
TitleBar.Size = UDim2.new(1, 0, 0, 45)
TitleBar.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
TitleBar.BorderSizePixel = 0
TitleBar.Parent = MainFrame

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 16)
TitleCorner.Parent = TitleBar

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -50, 1, 0)
Title.Position = UDim2.new(0, 15, 0, 0)
Title.BackgroundTransparency = 1
Title.Font = Enum.Font.GothamBlack
Title.Text = "🤖 DUPE SYSTEM"  -- Updated title with emoji
Title.TextColor3 = Color3.fromRGB(255, 255, 255)  -- Pure White
Title.TextSize = 18
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = TitleBar

-- ===================== DUPE BUTTON =====================
local DupeButton = Instance.new("TextButton")
DupeButton.Size = UDim2.new(0.88, 0, 0, 60)
DupeButton.Position = UDim2.new(0.06, 0, 0, 60)
DupeButton.BackgroundColor3 = Color3.fromRGB(0, 180, 90)
DupeButton.BorderSizePixel = 0
DupeButton.Font = Enum.Font.GothamBold
DupeButton.Text = "DUPE"
DupeButton.TextColor3 = Color3.fromRGB(255, 255, 255)  -- Pure White
DupeButton.TextSize = 24
DupeButton.AutoButtonColor = false
DupeButton.Parent = MainFrame

local ButtonCorner = Instance.new("UICorner")
ButtonCorner.CornerRadius = UDim.new(0, 12)
ButtonCorner.Parent = DupeButton

local ButtonGlow = Instance.new("UIStroke")
ButtonGlow.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
ButtonGlow.Color = Color3.fromRGB(0, 255, 130)
ButtonGlow.Thickness = 2.5
ButtonGlow.Transparency = 0.4
ButtonGlow.Parent = DupeButton

-- ===================== ANIMATIONS =====================
local function hoverIn()
    TweenService:Create(DupeButton, TweenInfo.new(0.25, Enum.EasingStyle.Quint), {
        BackgroundColor3 = Color3.fromRGB(0, 210, 110),
        Size = UDim2.new(0.90, 0, 0, 63)
... (67 lines left)
