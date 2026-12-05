-- SETTINGS

local color = BrickColor.new("Black") 
local material = "SmoothPlastic"
local transparency = 0.5

local color2 = BrickColor.new("Really red")
local material2 = "Neon"
local transparency2 = 0.5
local lifetime = 7




local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player, foo, velocity)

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
		Color = Color3.new(1, 0, 0),
		Range = 10
	}
	local particlesProperties = { -- replacement for smoke
		Texture = "rbxassetid://254959503",
		Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.1, 0.3), NumberSequenceKeypoint.new(1, 1)}),
		Size = NumberSequence.new(10),
		Rate = 5,
		Speed = NumberRange.new(1),
		Color = ColorSequence.new(Color3.new(0,0,0))
	}

	local bodyOfLoop = function(i)
		properties1["Size"] = Vector3.new(math.random(5,7),math.random(5,7),math.random(5,7))
		properties2["Size"] = Vector3.new(math.random(3, 5), math.random(3, 5), math.random(3, 5))

		properties1["CFrame"] = player.Character.Torso.CFrame * CFrame.new(Vector3.new(0, 0, -7))
		properties2["CFrame"] = player.Character.Torso.CFrame * CFrame.new(Vector3.new(0, 0, -7))

		local damage = helperFuncs.CritDamage(5)

		templates.SingleProjectile(player, properties1, velocity, lifetime, damage)
		templates.SingleProjectile(player, properties2, velocity, lifetime, damage, nil, {lightProperties}, {particlesProperties})
	end
	helperFuncs.LoopAttack(bodyOfLoop, 8)

end

return Use