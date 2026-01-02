print("Tho Hud OK")

local player = game.Players.LocalPlayer
local gui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))
gui.Name = "ThoHud"

local t = Instance.new("TextLabel", gui)
t.Size = UDim2.new(0,300,0,100)
t.Position = UDim2.new(0.5,-150,0.4,0)
t.Text = "THỌ HUD ĐÃ CHẠY"
t.TextScaled = true
