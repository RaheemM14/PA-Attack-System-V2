-- SETTINGS
local size = Vector3.new(1,1,1) 
local color = BrickColor.new("White") 
local transparency = 0.5
local material = "SmoothPlastic"
local lifetime = 7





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


	local onHit = function(hit)
		helperFuncs.StunTarget(hit, 5, true)
	end

	local bodyOfLoop = function(i)
		properties["CFrame"] = player.Character.Torso.CFrame * CFrame.new(0, 0, -7)

		templates.SingleProjectile(player, properties, velocity, lifetime, 0, onHit)
	end
	helperFuncs.LoopAttack(bodyOfLoop, 5)

end

return Use