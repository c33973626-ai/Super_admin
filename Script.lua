--// SUPER DEV ADMIN PANEL (FOR YOUR GAME)

local AdminPanel = {}

--====================================================
-- SERVICES
--====================================================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")

AdminPanel.Player = Players.LocalPlayer

--====================================================
-- CONFIG
--====================================================

AdminPanel.Config = {
	Key = "123456789",
	ToggleKey = Enum.KeyCode.RightShift,
	MenuSize = UDim2.new(0, 420, 0, 500),
	MenuPosition = UDim2.new(0.5, -210, 0.5, -250)
}

AdminPanel.State = {
	Open = false
}

--====================================================
-- KEY SYSTEM
--====================================================

function AdminPanel:CreateKeyUI()

	local gui = Instance.new("ScreenGui")
	gui.Name = "KeyUI"
	gui.Parent = self.Player:WaitForChild("PlayerGui")

	local frame = Instance.new("Frame", gui)
	frame.Size = UDim2.new(0,350,0,200)
	frame.Position = UDim2.new(0.5,-175,0.5,-100)
	frame.BackgroundColor3 = Color3.fromRGB(20,20,20)
	Instance.new("UICorner", frame).CornerRadius = UDim.new(0,15)

	local title = Instance.new("TextLabel", frame)
	title.Size = UDim2.new(1,0,0,50)
	title.BackgroundTransparency = 1
	title.Text = "ENTER ADMIN KEY"
	title.TextScaled = true
	title.Font = Enum.Font.GothamBold
	title.TextColor3 = Color3.new(1,1,1)

	local box = Instance.new("TextBox", frame)
	box.Size = UDim2.new(0.8,0,0,40)
	box.Position = UDim2.new(0.1,0,0.4,0)
	box.PlaceholderText = "Enter Key..."
	box.Text = ""
	box.BackgroundColor3 = Color3.fromRGB(35,35,35)
	box.TextColor3 = Color3.new(1,1,1)
	box.ClearTextOnFocus = false
	Instance.new("UICorner", box).CornerRadius = UDim.new(0,10)

	local status = Instance.new("TextLabel", frame)
	status.Size = UDim2.new(1,0,0,30)
	status.Position = UDim2.new(0,0,0.7,0)
	status.BackgroundTransparency = 1
	status.TextScaled = true
	status.TextColor3 = Color3.fromRGB(255,80,80)

	local button = Instance.new("TextButton", frame)
	button.Size = UDim2.new(0.6,0,0,35)
	button.Position = UDim2.new(0.2,0,0.85,0)
	button.Text = "VERIFY"
	button.BackgroundColor3 = Color3.fromRGB(50,50,50)
	button.TextColor3 = Color3.new(1,1,1)
	Instance.new("UICorner", button).CornerRadius = UDim.new(0,10)

	button.MouseButton1Click:Connect(function()
		if box.Text == self.Config.Key then
			status.TextColor3 = Color3.fromRGB(0,255,100)
			status.Text = "ACCESS GRANTED"
			task.wait(1)
			gui:Destroy()
			self:Init()
		else
			status.Text = "INVALID KEY"
		end
	end)
end

--====================================================
-- ADMIN POWERS
--====================================================

function AdminPanel:SetSpeed(value)
	local hum = self.Player.Character and self.Player.Character:FindFirstChild("Humanoid")
	if hum then
		hum.WalkSpeed = value
	end
end

function AdminPanel:SetJump(value)
	local hum = self.Player.Character and self.Player.Character:FindFirstChild("Humanoid")
	if hum then
		hum.JumpPower = value
	end
end

function AdminPanel:ResetCharacter()
	if self.Player.Character then
		self.Player.Character:BreakJoints()
	end
end

function AdminPanel:TeleportToRandom()
	local list = Players:GetPlayers()
	if #list <= 1 then return end

	local target
	repeat
		target = list[math.random(1,#list)]
	until target ~= self.Player

	if target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
		self.Player.Character.HumanoidRootPart.CFrame =
			target.Character.HumanoidRootPart.CFrame * CFrame.new(0,0,-3)
	end
end

--====================================================
-- MENU
--====================================================

function AdminPanel:CreateMenu()

	self.Gui = Instance.new("ScreenGui")
	self.Gui.Name = "AdminMenu"
	self.Gui.Parent = self.Player:WaitForChild("PlayerGui")

	self.Blur = Instance.new("BlurEffect")
	self.Blur.Size = 0
	self.Blur.Parent = Lighting

	self.Main = Instance.new("Frame", self.Gui)
	self.Main.Size = self.Config.MenuSize
	self.Main.Position = UDim2.new(0.5,-210,1.2,0)
	self.Main.BackgroundColor3 = Color3.fromRGB(20,20,20)
	self.Main.Active = true
	self.Main.Draggable = true
	Instance.new("UICorner", self.Main).CornerRadius = UDim.new(0,18)

	local function CreateButton(text, posY, callback)
		local btn = Instance.new("TextButton", self.Main)
		btn.Size = UDim2.new(0.8,0,0,40)
		btn.Position = UDim2.new(0.1,0,0,posY)
		btn.Text = text
		btn.BackgroundColor3 = Color3.fromRGB(40,40,40)
		btn.TextColor3 = Color3.new(1,1,1)
		Instance.new("UICorner", btn).CornerRadius = UDim.new(0,10)
		btn.MouseButton1Click:Connect(callback)
	end

	CreateButton("Speed 60", 60, function()
		self:SetSpeed(60)
	end)

	CreateButton("Super Jump", 110, function()
		self:SetJump(120)
	end)

	CreateButton("Teleport Random", 160, function()
		self:TeleportToRandom()
	end)

	CreateButton("Reset Character", 210, function()
		self:ResetCharacter()
	end)

	self.ToggleButton = Instance.new("TextButton", self.Gui)
	self.ToggleButton.Size = UDim2.new(0,140,0,40)
	self.ToggleButton.Position = UDim2.new(0,20,0,20)
	self.ToggleButton.Text = "OPEN MENU"
	self.ToggleButton.BackgroundColor3 = Color3.fromRGB(35,35,35)
	self.ToggleButton.TextColor3 = Color3.new(1,1,1)
	Instance.new("UICorner", self.ToggleButton).CornerRadius = UDim.new(0,10)

	self.ToggleButton.MouseButton1Click:Connect(function()
		self:Toggle()
	end)

	UserInputService.InputBegan:Connect(function(input, gp)
		if gp then return end
		if input.KeyCode == self.Config.ToggleKey then
			self:Toggle()
		end
	end)
end

function AdminPanel:Toggle()
	if self.State.Open then
		self.State.Open = false
		self.ToggleButton.Text = "OPEN MENU"
		TweenService:Create(self.Main, TweenInfo.new(0.35), {
			Position = UDim2.new(0.5,-210,1.2,0)
		}):Play()
		TweenService:Create(self.Blur, TweenInfo.new(0.35), {Size = 0}):Play()
	else
		self.State.Open = true
		self.ToggleButton.Text = "CLOSE MENU"
		TweenService:Create(self.Main, TweenInfo.new(0.35), {
			Position = self.Config.MenuPosition
		}):Play()
		TweenService:Create(self.Blur, TweenInfo.new(0.35), {Size = 20}):Play()
	end
end

function AdminPanel:Init()
	self:CreateMenu()
end

-- Start
AdminPanel:CreateKeyUI()
