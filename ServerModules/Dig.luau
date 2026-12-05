local aoeColor = BrickColor.new("Dirt brown")
local aoeTrans = 0.5
local aoeSize = Vector3.new(20, 1.5, 20)     -- visually starts at this
local aoeMaterial = "SmoothPlastic"

local meleeColor1 = Color3.fromRGB(213, 115, 61)
local meleeTrans1 = 0.3
local meleeSize1 = Vector3.new(8,8,8)
local meleeMaterial1 = "SmoothPlastic"
local meleeColor2 = Color3.fromRGB(255, 176, 0)
local meleeTrans2 = 0.5
local meleeSize2 = Vector3.new(9, 9, 9)
local meleeMaterial2 = "Cobblestone"





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player)

	local Stats = require(game:GetService("ServerScriptService"):WaitForChild("Stats"))

	local damage = helperFuncs.CritDamage(80)

	local aoeProperties = {
		BrickColor = aoeColor,
		Transparency = aoeTrans,
		Size = aoeSize*1.5,
		Material = aoeMaterial
	}
	local meleeProperties1 = {
		Color = meleeColor1,
		Transparency = meleeTrans1,
		Size = meleeSize1,
		Material = meleeMaterial1
	}
	local meleeProperties2 = {
		Color = meleeColor2,
		Transparency = meleeTrans2,
		Size = meleeSize2,
		Material = meleeMaterial2
	}

	local particleProperties = { -- The particles for when the user is underground
		Brightness = 1,
		Color = ColorSequence.new(Color3.fromRGB(144, 75, 41), Color3.fromRGB(59, 48, 34)),
		LightEmission = 0,
		LightInfluence = 0,
		Orientation = Enum.ParticleOrientation.FacingCamera,
		Size = NumberSequence.new(2, 0),
		Texture = "rbxassetid://4508304174",
		Transparency = NumberSequence.new(0, 0.5),
		EmissionDirection = Enum.NormalId.Top,
		Lifetime = NumberRange.new(0.5, 1),
		Rate = 100,
		RotSpeed = NumberRange.new(40),
		Speed = NumberRange.new(22),
		SpreadAngle = Vector2.new(70, 80),
		Drag = 0
	}



	templates.AoEAttack(player, aoeProperties, 0, 0) -- Windup
	aoeProperties["Size"] = aoeSize
	templates.AoEAttack(player, aoeProperties, 0, 0)

	helperFuncs.ChangePlayerVisibility(player, 1, false) -- Disappearing
	Stats.SetStat(player, "CanDamage", 0)


	local particles = helperFuncs.GivePartParticles(player.Character.Torso, {particleProperties}) -- Dig particles and speed
	helperFuncs.AddToDebris(particles, 1.2)
	helperFuncs.SuckerSpeedBoost(player, 1.2)

	helperFuncs.ChangePlayerVisibility(player, 0, true) -- Reappearing
	Stats.SetStat(player, "CanDamage", 1)
	templates.AoEAttack(player, aoeProperties, 0, 0)
	templates.NormalSpeedMelee(player, {meleeProperties1, meleeProperties2}, 2.2, damage)

end

return Use