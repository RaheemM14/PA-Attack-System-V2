-- SETTINGS

local color = BrickColor.new("Bright violet") 
local transparency = 0.7
local material = "Neon"

local color2 = BrickColor.new("Medium stone grey")
local transparency2 = 0.3
local material2 = "Neon"
local lifetime = 7




local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player, foo, velocity)
	-- This move has a small quirk. Only the purple part will deal damage. The white part does nothing, but has a light.

	-- Properties setup
	local properties1 = {
		BrickColor = color,
		Material = material,
		Transparency = transparency
	}
	local properties2 = {
		BrickColor = color2,
		Material = material2,
		Transparency = transparency2
	}
	local lightProperties = {
		Brightness = 2,
		Color = Color3.new(179/255, 179/255, 179/255),
		Range = 10
	}

	local bodyOfLoop = function(i)
		properties1["Size"] = Vector3.new(math.random(5,6),math.random(5,6),math.random(5,6))
		properties2["Size"] = Vector3.new(math.random(3, 4), math.random(3, 4), math.random(3, 4))
		
		properties1["CFrame"] = player.Character.Torso.CFrame * CFrame.new(Vector3.new(0, 0, -7))
		properties2["CFrame"] = player.Character.Torso.CFrame * CFrame.new(Vector3.new(0, 0, -7))
		
		local damage = helperFuncs.CritDamage(5)

		templates.SingleProjectile(player, properties1, velocity, lifetime, damage)
		templates.SingleProjectile(player, properties2, velocity, lifetime, 0, nil, {lightProperties})
	end
	helperFuncs.LoopAttack(bodyOfLoop, 17)

end

return Use