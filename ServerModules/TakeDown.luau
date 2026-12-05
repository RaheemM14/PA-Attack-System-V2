-- SETTINGS
local size = Vector3.new(7,7,7) 
local color = BrickColor.new("Medium stone grey")
local transparency = 0.4
local reflectance = 0
local size2 = Vector3.new(8,8,8) 
local color2 = BrickColor.new("Mid gray")
local transparency2 = 0.7
local reflectance2 = 0
local material = "SmoothPlastic"
local lifetime = 2





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player)

	local damage = helperFuncs.CritDamage(90)

	-- Properties setup
	local properties1 = {
		Size = size,
		BrickColor = color,
		Transparency = transparency,
		Reflectance = reflectance,
		Material = material
	}
	local properties2 = {
		Size = size2,
		BrickColor = color2,
		Transparency = transparency2,
		Reflectance = reflectance2,
		Material = material
	}
	local lightProperties = {
		Brightness = 1,
		Color = Color3.new(85/255, 1, 1),
		Range = 5
	}


	coroutine.wrap(function()
		for i = 1, 20 do
			helperFuncs.ChangeCurrentHealth(player, -1)
			task.wait(0.1)
		end
	end)()

	templates.NormalSpeedMelee(player, {properties1, properties2}, lifetime, damage, nil, {lightProperties})

end

return Use