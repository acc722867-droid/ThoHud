-- THỌ HUD v1
-- By Thọ 😎

print("Thọ HUD đã chạy")

local Players = game:GetService("Players")
local player = Players.LocalPlayer

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "ThoHud"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

-- Main Frame
local main = Instance.new("Frame", gui)
main.Size = UDim2.new(0, 260, 0, 200)
main.Position = UDim2.new(0, 50, 0.3, 0)
main.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true

-- Title
local title = Instance.new("TextLabel", main)
title.Size = UDim2.new(1, 0, 0, 35)
title.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
title.Text = "🔥 THỌ HUD 🔥"
title.TextColor3 = Color3.new(1,1,1)
title.Font = Enum.Font.GothamBold
title.TextSize = 18

-- Speed Button
local speedBtn = Instance.new("TextButton", main)
speedBtn.Size = UDim2.new(1, -20, 0, 40)
speedBtn.Position = UDim2.new(0, 10, 0, 50)
speedBtn.Text = "⚡ SPEED x2"
speedBtn.Font = Enum.Font.Gotham
speedBtn.TextSize = 16
speedBtn.BackgroundColor3 = Color3.fromRGB(50,50,50)
speedBtn.TextColor3 = Color3.new(1,1,1)

local speedOn = false
speedBtn.MouseButton1Click:Connect(function()
	speedOn = not speedOn
	if speedOn then
		player.Character.Humanoid.WalkSpeed = 32
		speedBtn.Text = "⚡ SPEED: ON"
	else
		player.Character.Humanoid.WalkSpeed = 16
		speedBtn.Text = "⚡ SPEED: OFF"
	end
end)

-- Jump Button
local jumpBtn = Instance.new("TextButton", main)
jumpBtn.Size = UDim2.new(1, -20, 0, 40)
jumpBtn.Position = UDim2.new(0, 10, 0, 100)
jumpBtn.Text = "🦘 JUMP x2"
jumpBtn.Font = Enum.Font.Gotham
jumpBtn.TextSize = 16
jumpBtn.BackgroundColor3 = Color3.fromRGB(50,50,50)
jumpBtn.TextColor3 = Color3.new(1,1,1)

local jumpOn = false
jumpBtn.MouseButton1Click:Connect(function()
	jumpOn = not jumpOn
	if jumpOn then
		player.Character.Humanoid.JumpPower = 100
		jumpBtn.Text = "🦘 JUMP: ON"
	else
		player.Character.Humanoid.JumpPower = 50
		jumpBtn.Text = "🦘 JUMP: OFF"
	end
end)

-- Close Button
local close = Instance.new("TextButton", title)
close.Size = UDim2.new(0, 35, 0, 35)
close.Position = UDim2.new(1, -35, 0, 0)
close.Text = "X"
close.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
close.TextColor3 = Color3.new(1,1,1)
close.Font = Enum.Font.GothamBold
close.TextSize = 16

close.MouseButton1Click:Connect(function()
	gui:Destroy()
end)
