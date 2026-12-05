-- SETTINGS

local color = BrickColor.new("Institutional white") 
local material = "Neon"
local transparency = 0.8
local lifetime = 7





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player, foo, velocity)

	-- Properties setup
	local properties = {
		BrickColor = color,
		Transparency = transparency,
		Material = material
	}
	local lightProperties = {
		Brightness = 10,
		Color = Color3.new(1,1,1),
		Range = 10
	}
	local particlesProperties = { -- replacement for smoke
		Texture = "rbxassetid://254959503",
		Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.1, 0.3), NumberSequenceKeypoint.new(1, 1)}),
		Size = NumberSequence.new(10),
		Rate = 5,
		Speed = NumberRange.new(1),
		Color = ColorSequence.new(Color3.new(1,1,1))
	}

	local bodyOfLoop = function(i)
		properties["Size"] = Vector3.new(math.random(12,14),math.random(12,14),math.random(12,14))
		properties["CFrame"] = player.Character.Torso.CFrame * CFrame.new(math.random(-3,3), math.random(-3,3), -7)
		local damage = helperFuncs.CritDamage(10, 0)

		templates.SingleProjectile(player, properties, velocity, lifetime, damage, nil, {lightProperties}, {particlesProperties})
	end
	helperFuncs.LoopAttack(bodyOfLoop, 9)

end

return Use