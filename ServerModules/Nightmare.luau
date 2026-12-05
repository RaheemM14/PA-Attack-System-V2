local transparency = 0
local material = "Neon"
local color = BrickColor.new("Really black")
local size = Vector3.new(75, 75, 75)





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player, foo, velocity)
	local Stats = require(game.ServerScriptService.Stats)

	-- Properties setup
	local properties = {
		Transparency = transparency,
		Material = material,
		BrickColor = color,
		Size = size
	}

	local damage = 0
	local range = 37.5
	local onHit = function(hit)
		helperFuncs.StunTarget(hit, 5, true)
	end

	templates.AoEAttack(player, properties, range, damage, onHit, true)

end

return Use