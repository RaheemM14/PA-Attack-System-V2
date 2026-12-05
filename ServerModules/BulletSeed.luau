-- SETTINGS
local size = Vector3.new(3,3,3) 
local color = BrickColor.new("Pine Cone") 
local transparency = 0
local lifetime = 7





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player, foo, velocity)

	-- Properties setup
	local properties = {
		Size = size,
		BrickColor = color,
		Transparency = transparency
	}

	local damage = helperFuncs.CritDamage(25)      -- This move crits outside of the for-loop, so the whole attack crits here.

	local num = math.random(1, 100)
	local beb = nil
	if num <= 38 then beb = 2
	elseif num > 38 and num <= 75 then beb = 3
	elseif num > 75 and num <= 88 then beb = 4
	elseif num > 88 and num <= 100 then beb = 5 end


	local bodyOfLoop = function(i)
		properties["CFrame"] = player.Character.Torso.CFrame * CFrame.new(0, 0, -7)

		templates.SingleProjectile(player, properties, velocity, lifetime, damage)
	end
	helperFuncs.LoopAttack(bodyOfLoop, beb, 0.05)

end

return Use