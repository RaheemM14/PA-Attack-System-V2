-- SETTINGS
local size = Vector3.new(6,6,6) 
local color = BrickColor.new("Crimson")
local transparency = 0.4
local size2 = Vector3.new(7,7,7) 
local color2 = BrickColor.new("Dusty Rose")
local transparency2 = 0.7
local lifetime = 2





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player)

	local damage = helperFuncs.CritDamage(130, 0)
	local selfDamage = -50
	local dealSelfDamage = true
	local onHit = function(hit)
		dealSelfDamage = false
		if hit:IsA'Player' then
			local bv = Instance.new("BodyVelocity", hit.Character.Torso)
			bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
			bv.Velocity = player.Character.Torso.CFrame.lookVector * 50
			game:GetService("Debris"):AddItem(bv, 0.15)
		else
			local bv = Instance.new("BodyVelocity", hit.Torso)
			bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
			bv.Velocity = player.Character.Torso.CFrame.lookVector * 50
			game:GetService("Debris"):AddItem(bv, 0.15)
		end
	end
	helperFuncs.ChangeJumpPower(player, 30)

	-- Properties setup
	local properties1 = {
		Size = size,
		BrickColor = color,
		Transparency = transparency,
	}
	local properties2 = {
		Size = size2,
		BrickColor = color2,
		Transparency = transparency2,
	}

	local parts = templates.MeleeInterrupted(player, {properties1, properties2}, lifetime)
	helperFuncs.RegisterPartsHitbox(player, parts, damage, onHit)
	helperFuncs.NormalSpeedBoost(player, lifetime)
	
	if dealSelfDamage then helperFuncs.ChangeCurrentHealth(player, selfDamage) end
	helperFuncs.ChangeJumpPower(player, -30)
end

return Use