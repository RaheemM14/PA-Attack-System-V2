-- SETTINGS
local size = Vector3.new(9,9,9) 
local color = BrickColor.new("Forest green")
local transparency = 0.7
local reflectance = 0.5
local material = "Neon"
local size2 = Vector3.new(4,4,4) 
local color2 = BrickColor.new("Pastel green")
local transparency2 = 0.3
local reflectance2 = 0
local material2 = "Neon"
local lifetime = 7





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player, foo, velocity)

	local damage = helperFuncs.CritDamage(40, 0)

	-- Properties setup
	local properties1 = {
		Size = size,
		BrickColor = color,
		Transparency = transparency,
		Reflectance = reflectance,
		Material = material,
		CFrame = player.Character.Torso.CFrame * CFrame.new(0, 0, -7)
	}
	local properties2 = {
		Size = size2,
		BrickColor = color2,
		Transparency = transparency2,
		Reflectance = reflectance2,
		Material = material2,
		CFrame = player.Character.Torso.CFrame * CFrame.new(Vector3.new(0, 0, -7))
	}
	local lightProperties = {
		Brightness = 50,
		Color = Color3.new(0,0,1),
		Range = 5
	}

	local onHit = function(hit) 
		if player.Character:FindFirstChild("Humanoid") then
			player.Character.Humanoid.Health += 20
		end
	end


	templates.SingleProjectile(player, properties1, velocity, lifetime, damage, onHit)
	templates.SingleProjectile(player, properties2, velocity, lifetime, damage, nil, {lightProperties})

end

return Use