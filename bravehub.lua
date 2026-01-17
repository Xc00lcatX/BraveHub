-- Brave Hub V2 - c00lgui style

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local plr = Players.LocalPlayer
local char = plr.Character or plr.CharacterAdded:Wait()
local hum = char:WaitForChild("Humanoid")
local hrp = char:WaitForChild("HumanoidRootPart")

-- ================= GUI =================
local gui = Instance.new("ScreenGui")
gui.Name = "BraveHub"
gui.ResetOnSpawn = false
gui.Parent = plr.PlayerGui

local main = Instance.new("Frame", gui)
main.Size = UDim2.new(0, 260, 0, 220)
main.Position = UDim2.new(0, 20, 0, 200)
main.BackgroundColor3 = Color3.fromRGB(40,40,40)
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true

local top = Instance.new("Frame", main)
top.Size = UDim2.new(1,0,0,25)
top.BackgroundColor3 = Color3.fromRGB(25,25,25)
top.BorderSizePixel = 0

local title = Instance.new("TextLabel", top)
title.Size = UDim2.new(1,-30,1,0)
title.Position = UDim2.new(0,5,0,0)
title.BackgroundTransparency = 1
title.Text = "Brave Hub"
title.Font = Enum.Font.ArialBold
title.TextSize = 14
title.TextColor3 = Color3.new(1,1,1)
title.TextXAlignment = Enum.TextXAlignment.Left

local close = Instance.new("TextButton", top)
close.Size = UDim2.new(0,25,1,0)
close.Position = UDim2.new(1,-25,0,0)
close.Text = "X"
close.Font = Enum.Font.ArialBold
close.TextSize = 14
close.TextColor3 = Color3.new(1,1,1)
close.BackgroundColor3 = Color3.fromRGB(120,0,0)
close.BorderSizePixel = 0

local content = Instance.new("Frame", main)
content.Position = UDim2.new(0,0,0,25)
content.Size = UDim2.new(1,0,1,-25)
content.BackgroundTransparency = 1

local layout = Instance.new("UIListLayout", content)
layout.Padding = UDim.new(0,6)

-- ============ MINIMIZE ============
local mini = Instance.new("TextButton", gui)
mini.Size = UDim2.new(0,40,0,40)
mini.Position = UDim2.new(0,20,0,200)
mini.Text = "B"
mini.Visible = false
mini.BackgroundColor3 = Color3.fromRGB(25,25,25)
mini.TextColor3 = Color3.new(1,1,1)
mini.Font = Enum.Font.ArialBold
mini.TextSize = 16
mini.BorderSizePixel = 0

close.MouseButton1Click:Connect(function()
	main.Visible = false
	mini.Visible = true
end)

mini.MouseButton1Click:Connect(function()
	main.Visible = true
	mini.Visible = false
end)

-- ============ STATES ============
local flying = false
local noclip = false
local invisible = false
local flyBV

-- ============ HELPERS ============
local function button(text)
	local b = Instance.new("TextButton", content)
	b.Size = UDim2.new(1,-10,0,25)
	b.Position = UDim2.new(0,5,0,0)
	b.Text = text
	b.Font = Enum.Font.Arial
	b.TextSize = 13
	b.TextColor3 = Color3.new(1,1,1)
	b.BackgroundColor3 = Color3.fromRGB(60,60,60)
	b.BorderSizePixel = 0
	return b
end

local function slider(text, min, max, callback)
	local holder = Instance.new("Frame", content)
	holder.Size = UDim2.new(1,-10,0,40)
	holder.BackgroundTransparency = 1

	local lbl = Instance.new("TextLabel", holder)
	lbl.Size = UDim2.new(1,0,0,15)
	lbl.BackgroundTransparency = 1
	lbl.Text = text
	lbl.Font = Enum.Font.Arial
	lbl.TextSize = 12
	lbl.TextColor3 = Color3.new(1,1,1)

	local bar = Instance.new("Frame", holder)
	bar.Position = UDim2.new(0,0,0,22)
	bar.Size = UDim2.new(1,0,0,10)
	bar.BackgroundColor3 = Color3.fromRGB(80,80,80)
	bar.BorderSizePixel = 0

	local fill = Instance.new("Frame", bar)
	fill.Size = UDim2.new(0,0,1,0)
	fill.BackgroundColor3 = Color3.fromRGB(150,150,150)
	fill.BorderSizePixel = 0

	local dragging = false
	bar.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 then dragging = true end
	end)
	UIS.InputEnded:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
	end)
	UIS.InputChanged:Connect(function(i)
		if dragging and i.UserInputType == Enum.UserInputType.MouseMovement then
			local x = math.clamp((i.Position.X - bar.AbsolutePosition.X)/bar.AbsoluteSize.X,0,1)
			fill.Size = UDim2.new(x,0,1,0)
			callback(min + (max-min)*x)
		end
	end)
end

-- ============ TP1 FLY ============
button("TP1 - Fly").MouseButton1Click:Connect(function()
	flying = not flying
	if flying then
		flyBV = Instance.new("BodyVelocity", hrp)
		flyBV.MaxForce = Vector3.new(9e9,9e9,9e9)
		RunService.RenderStepped:Connect(function()
			if flying then
				flyBV.Velocity = hum.MoveDirection * 80
			end
		end)
	else
		if flyBV then flyBV:Destroy() end
	end
end)

-- ============ TP2 NOCLIP ============
button("TP2 - NoClip").MouseButton1Click:Connect(function()
	noclip = not noclip
end)

RunService.Stepped:Connect(function()
	if noclip then
		for _,v in pairs(char:GetDescendants()) do
			if v:IsA("BasePart") then v.CanCollide = false end
		end
	end
end)

-- ============ TP3 INVISIBLE ============
button("TP3 - Invisible").MouseButton1Click:Connect(function()
	invisible = not invisible
	for _,v in pairs(char:GetDescendants()) do
		if v:IsA("BasePart") then
			v.Transparency = invisible and 1 or 0
		end
	end
end)

-- ============ TP4 SPEED ============
slider("TP4 - Speed",16,120,function(v)
	hum.WalkSpeed = v
end)

-- ============ TP5 SIZE ============
slider("TP5 - Size",1,4,function(v)
	hum.BodyHeightScale.Value = v
	hum.BodyWidthScale.Value = v
	hum.BodyDepthScale.Value = v
	hum.HeadScale.Value = v
end)
