-- SETTINGS
local initMelee = game:WaitForChild("ServerStorage"):WaitForChild("Items"):WaitForChild("X-Scissor")
local lifetime = 2





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player)

	local damage = helperFuncs.CritDamage(80)

	local melee = initMelee:Clone()
	melee.Anchored, melee.CanCollide, melee.Massless = false, false, true
	local offset = CFrame.new(0, 0, -4) * CFrame.Angles(0, 0, math.rad(45))

	templates.ServerStorageMelee(player, melee, offset, lifetime, damage)

end

return Use