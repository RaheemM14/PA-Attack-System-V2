-- SETTINGS
local stunSize = Vector3.new(14, 14, 14) 
local stunColor = BrickColor.new("Bright yellow")
local stunTransparency = 0.4
local stunReflectance = 0
local stunMaterial = "Neon"

local stunSize2 = Vector3.new(16, 16, 16) 
local stunColor2 = BrickColor.new("White")
local stunTransparency2 = 0.8
local stunReflectance2 = 0
local stunMaterial2 = "Neon"

local stunDur = 0.9


local projSize = Vector3.new(15, 15, 15) 
local projColor = BrickColor.new("Bright yellow")
local projTransparency = 0.2
local projReflectance = 0
local projMaterial = "Neon"
local lifetime = 30





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player, foo, velocity)
	
	local TweenService = game:GetService("TweenService")

	local damage = helperFuncs.CritDamage(120)
	
	
	-- Properties setup
	local stunProperties1 = {
		Size = stunSize,
		BrickColor = stunColor,
		Transparency = stunTransparency,
		Reflectance = stunReflectance,
		Material = stunMaterial,
		CFrame = player.Character.Torso.CFrame
	}
	local stunProperties2 = {
		Size = stunSize2,
		BrickColor = stunColor2,
		Transparency = stunTransparency2,
		Reflectance = stunReflectance2,
		Material = stunMaterial2,
		CFrame = player.Character.Torso.CFrame
	}
	local projectileProperties = {
		Size = projSize,
		BrickColor = projColor,
		Transparency = projTransparency,
		Reflectance = projReflectance,
		Material = projMaterial,
		CFrame = player.Character.Torso.CFrame * CFrame.new(0, 0, -17.5)
	}
	local lightProperties = {
		Brightness = 1,
		Color = Color3.new(1,1,14/255),
		Range = 18
	}


	coroutine.wrap(function() helperFuncs.StunTarget(player, stunDur+0.1, false) end)()
	
	local innerCharge = helperFuncs.MakePart(stunProperties1)
	innerCharge.Anchored = true
	local outerCharge = helperFuncs.MakePart(stunProperties2)
	outerCharge.Anchored = true
	helperFuncs.AddToDebris({innerCharge, outerCharge}, stunDur+5)
	
	local projectile = helperFuncs.MakePart(projectileProperties)
	projectile.Anchored = true
	helperFuncs.AddToDebris({projectile}, lifetime+stunDur)
	helperFuncs.GivePartLight(projectile, {lightProperties})
	local mesh = Instance.new("SpecialMesh")
	mesh.MeshType = "Brick"
	mesh.Scale = Vector3.zero
	mesh.Parent = projectile
	
	task.wait(stunDur/2)
	
	local growing = TweenService:Create(mesh, TweenInfo.new(stunDur/2, Enum.EasingStyle.Linear), {Scale = Vector3.new(1,1,1)})
	growing:Play()
	growing.Completed:Wait()
	
	projectile.Anchored = false
	helperFuncs.GivePartVelocity(projectile, velocity)
	helperFuncs.GivePartGyro(projectile, CFrame.Angles(1.57, 0, 0)) -- this is present in the original
	helperFuncs.RegisterPartsHitbox(player, {projectile}, damage)
	
	innerCharge:Destroy()
	outerCharge:Destroy()

end

return Use