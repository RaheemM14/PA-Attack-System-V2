-- SETTINGS
local color = BrickColor.new("Bright violet") 
local transparency = 0.3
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
		Material = material,
		CFrame = player.Character.Torso.CFrame * CFrame.new(0, 0, -7)
	}
	local lightProperties = {
		Brightness = 5,
		Color = Color3.new(85/255, 0, 127/255),
		Range = 1
	}
	local particlesProperties = { -- replacement for smoke
		Texture = "rbxassetid://254959503",
		Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.1, 0.3), NumberSequenceKeypoint.new(1, 1)}),
		Size = NumberSequence.new(10),
		Rate = 5,
		Speed = NumberRange.new(1),
		Color = ColorSequence.new(Color3.new(97/255, 41/255, 116/255))
	}


	local onHit = function(hit)
		local hitPos = hit:IsA("Player") and hit.Character.Torso.Position or hit.Torso.Position
		
		helperFuncs.Explosion(hitPos)
	end
	
	
	
	local bodyOfLoop = function(i)
		properties["Size"] = Vector3.new(math.random(5,7),math.random(5,7),math.random(5,7))
		properties["CFrame"] = player.Character.Torso.CFrame * CFrame.new(Vector3.new(0, 0, -7))
		local damage = helperFuncs.CritDamage(5)

		templates.SingleProjectile(player, properties, velocity, lifetime, damage, onHit, {lightProperties}, {particlesProperties})
	end
	helperFuncs.LoopAttack(bodyOfLoop, 13)

end

return Use