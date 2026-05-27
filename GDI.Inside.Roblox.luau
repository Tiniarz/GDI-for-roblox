local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
local Frame = Instance.new("Frame", ScreenGui)
Frame.Size = UDim2.new(0, 300, 0, 150)
Frame.Position = UDim2.new(0.5, -150, 0.5, -75)
Frame.BackgroundColor3 = Color3.new(0.2, 0.2, 0.2)

local Label = Instance.new("TextLabel", Frame)
Label.Size = UDim2.new(1, 0, 0.6, 0)
Label.Text = "This will cause your gameplay to be laggy. If you want to continue with your gameplay press no. If you wanna proceed with the script. Press yes"
Label.TextWrapped = true

local YesBtn = Instance.new("TextButton", Frame)
YesBtn.Size = UDim2.new(0.5, 0, 0.4, 0)
YesBtn.Position = UDim2.new(0, 0, 0.6, 0)
YesBtn.Text = "Yes"

local NoBtn = Instance.new("TextButton", Frame)
NoBtn.Size = UDim2.new(0.5, 0, 0.4, 0)
NoBtn.Position = UDim2.new(0.5, 0, 0.6, 0)
NoBtn.Text = "No"

NoBtn.MouseButton1Click:Connect(function()
ScreenGui:Destroy()
end)

YesBtn.MouseButton1Click:Connect(function()
ScreenGui:Destroy()

local RunService = game:GetService("RunService")
local Camera = workspace.CurrentCamera
local shapes = {}

local function spawnShape(type)
local sh = {
pos = Vector2.new(math.random(100, 400), math.random(100, 400)),
vel = Vector2.new(math.random(10, 20), math.random(10, 20)),
type = type,
obj = Drawing.new(type == "Square" and "Square" or "Circle")
}
if type == "Square" then
sh.obj.Size = Vector2.new(20, 20)
else
sh.obj.Radius = 10
end
sh.obj.Filled = true
sh.obj.Visible = true
sh.obj.Color = Color3.fromHSV(math.random(), 1, 1)
table.insert(shapes, sh)
end

local S1 = Instance.new("Sound", workspace)
S1.SoundId = "rbxassetid://132500340825928"
S1.Looped = true
S1:Play()
spawnShape("Square")

task.spawn(function()
while true do
task.wait(5)
spawnShape("Square")
end
end)

task.delay(60, function()
S1:Stop()
local S2 = Instance.new("Sound", workspace)
S2.SoundId = "rbxassetid://98557335488781"
S2.PlaybackSpeed = 0.25
S2.Looped = true
S2:Play()

spawnShape("Circle")
task.spawn(function()
while true do
task.wait(5)
spawnShape("Circle")
end
end)
end)

RunService.RenderStepped:Connect(function()
for _, s in pairs(shapes) do
s.pos = s.pos + s.vel
if s.pos.X <= 0 or s.pos.X >= Camera.ViewportSize.X - 20 then s.vel = Vector2.new(-s.vel.X, s.vel.Y) end
if s.pos.Y <= 0 or s.pos.Y >= Camera.ViewportSize.Y - 20 then s.vel = Vector2.new(s.vel.X, -s.vel.Y) end
s.obj.Position = s.pos

local trail = Drawing.new(s.type == "Square" and "Square" or "Circle")
if s.type == "Square" then trail.Size = Vector2.new(20, 20) else trail.Radius = 10 end
trail.Filled = true
trail.Visible = true
trail.Color = s.obj.Color
trail.Position = s.pos
end
end)
end)