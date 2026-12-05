-- SETTINGS
local size = Vector3.new(5,5,5) 
local color = BrickColor.new("Carnation pink") 
local material = "Neon"
local transparency = 0.3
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
	local lightProperties = {
		Brightness = 5,
		Color = Color3.new(85/255, 0, 127/255),
		Range = 5
	}
	local particlesProperties = { -- replacement for sparkles
		Color = ColorSequence.new(Color3.new(1, 85/255, 1)),
		SpreadAngle = Vector2.new(360, 360)
	}
	

	local onHit = function(hit)
		helperFuncs.StunTarget(hit, 5, true)
	end

	templates.SingleProjectile(player, properties, velocity, lifetime, 0, onHit, {lightProperties}, {particlesProperties})

end

return Use