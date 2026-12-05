local size = Vector3.new(12, 12, 12)
local color = BrickColor.new("Bright yellow")
local transparency = 0.6
local reflectance = 0.6
local material = "Neon"





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player)

	local stunTime = 4
	local effect = function()
		coroutine.wrap(function()
			task.wait(8)
			helperFuncs.ChangeCurrentHealth(player, player.Character.Humanoid.MaxHealth/2)
		end)()
	end

	-- Properties setup
	local properties = {
		BrickColor = color,
		Transparency = transparency,
		Reflectance = reflectance,
		Material = material
	}
	local lightProperties = {
		Brightness = 1,
		Color = Color3.new(1,1,1),
		Range = 1
	}
	local particleProperties = {
		Color = ColorSequence.new(Color3.new(1,1,1)),
		LightEmission = 1,
		Size = NumberSequence.new(1),
		Texture = "rbxasset://textures/particles/sparkles_main.dds",
		Transparency = NumberSequence.new(0),
		ZOffset = 0
	}

	templates.SelfStun(player, properties, size, stunTime, effect, {lightProperties}, {particleProperties})

end

return Use