-- SETTINGS
local size = Vector3.new(4,4,5) 
local color = BrickColor.new("White") 
local transparency = 0
local material = "SmoothPlastic"
local lifetime = 20





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player, foo, velocity)


	-- Properties setup
	local properties = {
		Size = size,
		BrickColor = color,
		Transparency = transparency,
		Material = material,
		CFrame = player.Character.Torso.CFrame * CFrame.new(0, 0, -7)
	}
	local lightProperties = { -- why lol
		Brightness = 0,
		Color = Color3.new(85/255, 0, 127/255),
		Range = 0
	}
	local particlesProperties = { -- replacement for smoke
		Texture = "rbxassetid://254959503",
		Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.1, 0.3), NumberSequenceKeypoint.new(1, 1)}),
		Size = NumberSequence.new(10),
		Rate = 5,
		Speed = NumberRange.new(1),
		Color = ColorSequence.new(Color3.new(1,1,1))
	}


	local onHit = function(hit)
		helperFuncs.StunTarget(hit, 5, true)
	end

	templates.SingleProjectile(player, properties, velocity, lifetime, 0, onHit, {lightProperties}, {particlesProperties})

end

return Use