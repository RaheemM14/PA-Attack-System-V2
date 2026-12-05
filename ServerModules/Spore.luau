-- SETTINGS
local size = Vector3.new(1,1,1) 
local color = BrickColor.new("Olive") 
local material = "SmoothPlastic"
local transparency = 0.7
local lifetime = 15





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player, foo, velocity)

	-- Properties setup
	local properties = {
		Size = size,
		BrickColor = color,
		Transparency = transparency,
		Material = material
	}
	local lightProperties = {
		Brightness = 3,
		Color = Color3.new(154/255, 205/255, 50/255),
		Range = 5
	}
	local particlesProperties = { -- replacement for sparkles
		Color = ColorSequence.new(Color3.new(174/255, 225/255, 70/255)),
		SpreadAngle = Vector2.new(360, 360)
	}
	

	local onHit = function(hit)
		helperFuncs.StunTarget(hit, 5, true)
	end

	local bodyOfLoop = function(i)
		properties["CFrame"] = player.Character.Torso.CFrame * CFrame.new(math.random(-4,4), math.random(-4,4), math.random(-10,-7))

		templates.SingleProjectile(player, properties, velocity, lifetime, 0, onHit, {lightProperties}, {particlesProperties})
	end
	helperFuncs.LoopAttack(bodyOfLoop, 20)

end

return Use