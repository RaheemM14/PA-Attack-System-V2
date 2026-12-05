local size = Vector3.new(12, 12, 12)
local color = BrickColor.new("Pastel light blue")
local transparency = 0.6
local reflectance = 0.6
local material = "Neon"





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player)

	local stunTime = 6
	local effect = function() helperFuncs.ChangeCurrentHealth(player, player.Character.Humanoid.MaxHealth/2) end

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
		Color = ColorSequence.new(Color3.new(1,1,1)),
		LightEmission = 0,
		Size = NumberSequence.new(1.5),
		Texture = "http://www.roblox.com/asset/?id=242842525",
		Transparency = NumberSequence.new(0.2),
		ZOffset = 0,
		SpreadAngle = Vector2.new(0,90),
		RotSpeed = NumberRange.new(45,60),
		Rate = 8,
		Speed = NumberRange.new(5,6) ,
		Lifetime = NumberRange.new(2) 
	}

	templates.SelfStun(player, properties, size, stunTime, effect, {lightProperties}, {particleProperties})

end

return Use