-- SETTINGS
local size = Vector3.new(8,8,8) 
local color = BrickColor.new("New Yeller")
local transparency = 0.5
local reflectance = 0
local size2 = Vector3.new(9,9,9) 
local color2 = BrickColor.new("Deep orange")
local transparency2 = 0.8
local reflectance2 = 0
local lifetime = 3

-- SCRIPT
function Use(...)
	local args = {...}
	local torsosaved = args[1].Character.Torso.CFrame
	
	local damage = math.random(1, 10) == 1 and 300 or 150
	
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
	light.Color = Color3.new(1, 1, 0)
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
	
	local explosion = Instance.new("Explosion", args[1].Character)
	explosion.DestroyJointRadiusPercent = 0
	explosion.BlastPressure = 0
	explosion.Position = torsosaved.p
	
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
				if game.Workspace ~= nil then
					if args[1].Character:FindFirstChild("Torso") then
						args[1].Character.Torso.Anchored = true
					end
				end
				wait(3)
				if game.Workspace ~= nil then
					if args[1].Character:FindFirstChild("Torso") then
						args[1].Character.Torso.Anchored = false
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