-- SETTINGS

local color = BrickColor.new("Brown") 
local transparency = 0
local material = "SmoothPlastic"
local lifetime = 7





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player, foo, velocity)

	-- Properties setup
	local properties = {
		BrickColor = color,
		Transparency = transparency,
		Material = material
	}
	
	
	local onHit = function(hit) 
		if player.Character:FindFirstChild("Humanoid") then
			player.Character.Humanoid.Health += 3
		end
	end
	

	local bodyOfLoop = function(i)
		properties["Size"] = Vector3.new(math.random(2,3),math.random(2,3),math.random(2,3))
		properties["CFrame"] = player.Character.Torso.CFrame * CFrame.new(0, 0, -7)
		local damage = helperFuncs.CritDamage(5)

		templates.SingleProjectile(player, properties, velocity, lifetime, damage, onHit)
	end
	helperFuncs.LoopAttack(bodyOfLoop, 10)

end

return Use