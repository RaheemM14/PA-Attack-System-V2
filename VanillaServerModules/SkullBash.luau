-- SETTINGS
local size = Vector3.new(6,6,6) 
local color = BrickColor.new("Medium stone grey")
local transparency = 0.4
local reflectance = 0
local size2 = Vector3.new(7,7,7) 
local color2 = BrickColor.new("Mid gray")
local transparency2 = 0.7
local reflectance2 = 0
local lifetime = 3
-- SCRIPT
function Use(...)
	local args = {...}
	args[1].Character.Torso.Anchored = true

	local p = Instance.new("Part")
	p.Parent = game.Workspace
	p.CanCollide = false
	p.Anchored = true
	p.Size = Vector3.new(15, 15, 15)
	p.BrickColor = BrickColor.new("White")
	p.Transparency = 0
	p.Reflectance = 0
	p.TopSurface = "Smooth"
	p.BottomSurface = "Smooth"
	p.Shape = "Block"
	p.CFrame = args[1].Character.Torso.CFrame * CFrame.new(Vector3.new(0, -2, 0))
	local light = Instance.new("PointLight", p)
	light.Brightness = 1
	light.Color = Color3.new(1,1,1)
	light.Enabled = true
	light.Range = 1
	light.Shadows = false
	game:GetService("Debris"):AddItem(p, 10)
	local z = Instance.new("SpecialMesh")
	z.MeshType = "Brick"
	z.Scale = Vector3.new(0, 0, 0)
	z.Parent = p
	wait(1)
	local RESTORETABLE = {}
	local function UpdateChildrens(...)
		local args = {...}
		if args[1] ~= nil and args[2] ~= nil then
			for _, i in pairs(args[1]:GetChildren()) do
				if (i:IsA'Part' or i:IsA'UnionOperation' or i:IsA'CornerWedgePart' or i:IsA'MeshPart' or i:IsA'TrussPart' or i:IsA'WedgePart') then
					if args[4] then
						if args[2] == "BrickColor" then
							if args[4][args[2]] == nil then args[4][args[2]] = {} end
							if args[4][args[2]][tostring(i[args[2]])] == nil then args[4][args[2]][tostring(i[args[2]])] = {} end
							table.insert(args[4][args[2]][tostring(i[args[2]])], i)
						else
							if args[4][args[2]] == nil then args[4][args[2]] = {} end
							if args[4][args[2]][i[args[2]]] == nil then args[4][args[2]][i[args[2]]] = {} end
							table.insert(args[4][args[2]][i[args[2]]], i)
						end
					end
					if args[3] ~= nil then
						i[args[2]] = args[3]
					end
				end
				UpdateChildrens(i, args[2], args[3])
			end
		end
	end
	local function RestoreProperties(...)
		local args = {...}
		if args[1] ~= nil then
			if args[1][args[2]] ~= nil then
				for i, t in pairs(args[1][args[2]]) do
					for _, v in pairs(t) do
						if args[2] == "BrickColor" then
							v[args[2]] = BrickColor.new(i)
						else
							v[args[2]] = i
						end
					end
				end
			end
		end
	end
	UpdateChildrens(args[1]:FindFirstChild("Chest"), "Reflectance", nil, RESTORETABLE)
	UpdateChildrens(args[1]:FindFirstChild("Arm1"), "Reflectance", nil, RESTORETABLE)
	UpdateChildrens(args[1]:FindFirstChild("Arm2"), "Reflectance", nil, RESTORETABLE)
	UpdateChildrens(args[1]:FindFirstChild("Leg1"), "Reflectance", nil, RESTORETABLE)
	UpdateChildrens(args[1]:FindFirstChild("Leg2"), "Reflectance", nil, RESTORETABLE)
	for i = 1 , 10 do
		UpdateChildrens(args[1]:FindFirstChild("Chest"), "Reflectance", i/10)
		UpdateChildrens(args[1]:FindFirstChild("Arm1"), "Reflectance", i/10)
		UpdateChildrens(args[1]:FindFirstChild("Arm2"), "Reflectance", i/10)
		UpdateChildrens(args[1]:FindFirstChild("Leg1"), "Reflectance", i/10)
		UpdateChildrens(args[1]:FindFirstChild("Leg2"), "Reflectance", i/10)
		z.Scale = z.Scale + Vector3.new(0.1,0.1,0.1) 
		p.CFrame = args[1].Character.Torso.CFrame * CFrame.new(Vector3.new(0, -2, 0))
		wait(0.01)
	end
	
	args[1].Character.BaseHP.Value = args[1].Character.BaseHP.Value + 10
	args[1].Character.Humanoid.MaxHealth = args[1].Character.Humanoid.MaxHealth + 10
	args[1].Character.Humanoid.Health = args[1].Character.Humanoid.Health + 10
	
	wait(0.01)
	for i = 1 , 10 do
		UpdateChildrens(args[1]:FindFirstChild("Chest"), "Reflectance", i/10)
		UpdateChildrens(args[1]:FindFirstChild("Arm1"), "Reflectance", i/10)
		UpdateChildrens(args[1]:FindFirstChild("Arm2"), "Reflectance", i/10)
		UpdateChildrens(args[1]:FindFirstChild("Leg1"), "Reflectance", i/10)
		UpdateChildrens(args[1]:FindFirstChild("Leg2"), "Reflectance", i/10)
		z.Scale = z.Scale - Vector3.new(0.1,0.1,0.1) 
		p.CFrame = args[1].Character.Torso.CFrame * CFrame.new(Vector3.new(0, -2, 0))
		wait(0.01)
	end
	RestoreProperties(RESTORETABLE, "Reflectance")
	p.Anchored = true
	p:remove()
	wait(1)
	
	args[1].Character.Torso.Anchored = false
	local args = {...}
	local damage = math.random(1, 10) == 1 and 260 or 130
	local part = Instance.new("Part")
	part.Parent = game.Workspace
	part.Shape = "Block"
	part.CanCollide = false
	part.BrickColor = color
	part.Size = size
	part.Transparency = transparency
	part.TopSurface = "Smooth"
	part.BottomSurface = "Smooth"
	part.CFrame = args[1].Character.Torso.CFrame
	
	local part2 = Instance.new("Part")
	part2.Parent = game.Workspace
	part2.Shape = "Block"
	part2.CanCollide = false
	part2.BrickColor = color2
	part2.Size = size2
	part2.Transparency = transparency2
	part2.TopSurface = "Smooth"
	part2.BottomSurface = "Smooth"
	
	local oplib = require(game.ServerScriptService.Libraries.Optimalization)
	
	oplib(part2)	
	
	local light = Instance.new("PointLight", part2)
	light.Brightness = 1
	light.Color = Color3.new(85/255, 1, 1)
	light.Enabled = true
	light.Range = 5
	light.Shadows = false
	part2.CFrame = args[1].Character.Torso.CFrame
	
	local weld = Instance.new("Weld") 
	weld.Part0 = args[1].Character.Torso
	weld.Part1 = part
	weld.Parent = part
	weld.C0 = CFrame.new(0, 0, 0)*CFrame.fromEulerAnglesXYZ(0, 0, 0)
	
	local weld = Instance.new("Weld") 
	weld.Part0 = args[1].Character.Torso
	weld.Part1 = part2
	weld.Parent = part2
	weld.C0 = CFrame.new(0, 0, 0)*CFrame.fromEulerAnglesXYZ(0, 0, 0)
	
	local Stats = require(game:GetService("ServerScriptService"):WaitForChild("Stats"))
	
	if game.Workspace ~= nil then
		if args[1].Character:FindFirstChild("BaseSpeed") and args[1].Character:FindFirstChild("BaseStat") and args[1].Character:FindFirstChild("Humanoid") then
			if Stats.GetStat(args[1], args[1].Character.BaseStat.Value) then
				args[1].Character.Humanoid.WalkSpeed = (args[1].Character.BaseSpeed.Value * 0.25 + Stats.GetStat(args[1], args[1].Character.BaseStat.Value) * args[1].Character.BaseSpeed.Value * 0.0025) * 2
			end
			spawn(function()
				for i = 0, lifetime * 10, 1 do
					if game.Workspace ~= nil and Stats.GetStat(args[1], args[1].Character.BaseStat.Value) then
						if args[1].Character:FindFirstChild("BaseSpeed") and args[1].Character:FindFirstChild("Humanoid") and args[1].Character:FindFirstChild("BaseStat") then
							args[1].Character.Humanoid.WalkSpeed = (args[1].Character.BaseSpeed.Value * 0.25 + Stats.GetStat(args[1], args[1].Character.BaseStat.Value) * args[1].Character.BaseSpeed.Value * 0.0025) * 2
						end
					end
					wait(0.1)
				end
				if game.Workspace ~= nil and Stats.GetStat(args[1], args[1].Character.BaseStat.Value) then
					if args[1].Character:FindFirstChild("BaseSpeed") and args[1].Character:FindFirstChild("Humanoid") and args[1].Character:FindFirstChild("BaseStat") then
						args[1].Character.Humanoid.WalkSpeed = args[1].Character.BaseSpeed.Value * 0.25 + Stats.GetStat(args[1], args[1].Character.BaseStat.Value) * args[1].Character.BaseSpeed.Value * 0.0025
					end
				end
			end)
		end
	end
	local debounce = true
	local DamageMod = require(game.ServerScriptService.Libraries.DamageService)
		DamageMod:RegisterWeaponPart(args[1], {part, part2}, damage)
	game:GetService("Debris"):AddItem(part, lifetime)
	game:GetService("Debris"):AddItem(part2, lifetime)
end

return Use