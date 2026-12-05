local damage = 85
local selfdamage = 0

local size = Vector3.new(6,6,6) 
local color = BrickColor.new("Pastel light blue")
local transparency = 0.4
local size2 = Vector3.new(7,7,7) 
local color2 = BrickColor.new("Quill grey")
local transparency2 = 0.7
local lifetime = 4





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player)

	local damage = helperFuncs.CritDamage(85, 0)

	-- Properties setup
	local properties1 = {
		Size = size,
		BrickColor = color,
		Transparency = transparency
	}
	local properties2 = {
		Size = size2,
		BrickColor = color2,
		Transparency = transparency2
	}

	templates.NormalSpeedMelee(player, {properties1, properties2}, lifetime, damage, function(hit)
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
	end)

end

return Use