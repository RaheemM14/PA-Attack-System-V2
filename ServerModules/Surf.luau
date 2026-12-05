-- SETTINGS
local color1 = BrickColor.new("Medium blue")
local color2 = BrickColor.new("Steel blue")
local color3 = BrickColor.new("Pastel Blue")
local material = "SmoothPlastic"
local transparency = 0.4
local lifetime = 3
local width = 32
local height = 15.5





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player, foo, velocity)

	-- Properties setup
	local properties = {
		Transparency = transparency,
		Material = material
	}


	local bodyOfLoop = function(i)
		
		local roll = math.random(1,3)
		if roll==1 then
			properties["BrickColor"] = color1
		elseif roll==2 then
			properties["BrickColor"] = color2
		else
			properties["BrickColor"] = color3
		end
		properties["Size"] = Vector3.new(width-2*i, height-0.5*i, 2)
		properties["CFrame"] = player.Character.Torso.CFrame * CFrame.new(0, 0, -7)
		local damage = helperFuncs.CritDamage(10)

		templates.SingleProjectile(player, properties, velocity, lifetime, damage, nil, nil, nil, true)
		
	end
	helperFuncs.LoopAttack(bodyOfLoop, 9)

end

return Use