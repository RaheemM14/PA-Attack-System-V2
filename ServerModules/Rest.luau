local size = Vector3.new(15, 15, 15)
local color = BrickColor.new("Pink")
local transparency = 0.6
local reflectance = 0
local material = "Neon"





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player)

	local stunTime = 10
	local effect = function() helperFuncs.ChangeCurrentHealth(player, player.Character.Humanoid.MaxHealth) end

	-- Properties setup
	local properties = {
		BrickColor = color,
		Transparency = transparency,
		Reflectance = reflectance,
		Material = material
	}
	local lightProperties = {
		Brightness = 1,
		Color = Color3.new(0, 170/255, 1),
		Range = 1
	}
	local particleProperties = {
		Color = ColorSequence.new(Color3.new(0.4,0.5,1)),
		LightEmission = 0.5,
		Size = NumberSequence.new(4),
		Texture = "rbxassetid://254959503",
		Transparency = NumberSequence.new(0),
		ZOffset = 0 
	}

	templates.SelfStun(player, properties, size, stunTime, effect, {lightProperties}, {particleProperties})

end

return Use