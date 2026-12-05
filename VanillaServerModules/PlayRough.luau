-- SETTINGS
local size = Vector3.new(7,7,7) 
local color = BrickColor.new("Pink")
local material = "Neon"
local transparency = 0.4
local reflectance = 0
local size2 = Vector3.new(6,6,6) 
local color2 = BrickColor.new("Salmon")
local transparency2 = 0.7
local reflectance2 = 0
local lifetime = 2

-- SCRIPT
function Use(...)
	local args = {...}
	local damage = math.random(1, 10) == 1 and 180 or 90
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
	
	local light = Instance.new("PointLight", part2)
	light.Brightness = 5
	light.Color = Color3.new(37/255, 0, 56/255)
	light.Range = 10
	light.Enabled = true
	light.Shadows = false
	
	local Particle = Instance.new("ParticleEmitter", part2)
	Particle.Color = ColorSequence.new(Color3.new(247/255, 134/255, 1), Color3.new(1,1,1))
	Particle.LightEmission = 0.5
	Particle.LightInfluence = 0.5
	Particle.Rate = 5
	Particle.Lifetime = NumberRange.new(2,3)
	Particle.Speed = NumberRange.new(15,20)
	Particle.EmissionDirection = "Top"
	Particle.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0)})
	Particle.Texture = "http://www.roblox.com/asset/?id=587980890"
	Particle.Transparency = NumberSequence.new(0.1)
	Particle.SpreadAngle = Vector2.new(-90, 90)
	Particle.ZOffset = 0 
	
	local Particle2 = Instance.new("ParticleEmitter", part2)
	Particle2.Color = ColorSequence.new(Color3.new(247/255, 134/255, 1), Color3.new(1,1,1))
	Particle2.LightEmission = 0.5
	Particle2.LightInfluence = 0.5
	Particle2.Rate = 5
	Particle2.Lifetime = NumberRange.new(2,3)
	Particle2.Speed = NumberRange.new(15,20)
	Particle2.EmissionDirection = "Top"
	Particle2.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0)})
	Particle2.Texture = "http://www.roblox.com/asset/?id=695093387"
	Particle2.Transparency = NumberSequence.new(0.1)
	Particle2.SpreadAngle = Vector2.new(-90, 90)
	Particle2.ZOffset = 0 
	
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