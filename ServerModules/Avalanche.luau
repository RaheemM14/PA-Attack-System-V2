-- SETTINGS
local color = BrickColor.new("Institutional white") 
local material = "Sand"
local transparency = 0
local lifetime = 4





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player, foo, velocity)
	
	-- Properties setup
	local properties = {
		Material = material,
		BrickColor = color,
		Transparency = transparency
	}
	
	local bodyOfLoop = function(i)
		properties["Size"] = Vector3.new(math.random(5,6),math.random(5,6),math.random(5,6))
		properties["CFrame"] = player.Character.Torso.CFrame * CFrame.new(math.random(-6,6), math.random(20,25), math.random(-40,-35))
		local damage = helperFuncs.CritDamage(10, 2)
		
		
		local part = helperFuncs.MakePart(properties)
		helperFuncs.AddToDebris({part}, lifetime)
		helperFuncs.RegisterPartsHitbox(player, {part}, damage)
		part.Parent = workspace
	end
	helperFuncs.LoopAttack(bodyOfLoop, 12)
end

return Use