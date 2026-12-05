local transparency = 0
local material = "Neon"
local color = BrickColor.new("Pink")
local size = Vector3.new(50, 50, 50)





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

	local damage = helperFuncs.CritDamage(math.round(Stats.GetStat(player, player.Character.BaseStat.Value)*math.random()*1.5), 0)   -- 50 in vanilla
	local range = 25

	templates.AoEAttack(player, properties, range, damage, nil, true)

end

return Use