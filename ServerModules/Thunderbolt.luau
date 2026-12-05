-- SETTINGS
local size = Vector3.new(math.random(6,9),math.random(6,9),math.random(6,9)) -- I decided to keep it like this.
local color = BrickColor.new("Gold") 
local transparency = 0.4
local material = "Neon"
local reflectance = 0.3
local lifetime = 7





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player, foo, velocity)

	-- Properties setup
	local properties = {
		BrickColor = color,
		Size = size,
		Material = material,
		Transparency = transparency,
		Reflectance = reflectance
	}
	local lightProperties = {
		Brightness = 13,
		Color = Color3.new(1, 1, 0),
		Range = 13
	}

	local bodyOfLoop = function(i)
		properties["CFrame"] = player.Character.Torso.CFrame * CFrame.new(Vector3.new(0, 0, -7))
		local damage = helperFuncs.CritDamage(10)

		templates.SingleProjectile(player, properties, velocity, lifetime, damage, nil, {lightProperties})
	end
	helperFuncs.LoopAttack(bodyOfLoop, 9)

end

return Use