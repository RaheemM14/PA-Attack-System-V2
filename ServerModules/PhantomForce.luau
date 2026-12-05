local aoeColor = Color3.new(0.58, 0.44, 0.82)
local aoeTrans = 0.5
local aoeSize = Vector3.new(15, 35, 15)     -- visually starts at this
local aoeMaterial = "SmoothPlastic"

local waveColor = Color3.new(0.38, 0.15, 0.82)
local waveMaterial = "Neon"
local waveTrans = 0





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player)

	local damage = helperFuncs.CritDamage(90)

	local aoeProperties = {
		Color = aoeColor,
		Transparency = aoeTrans,
		Size = aoeSize,
		Material = aoeMaterial
	}
	local waveProperties = {
		Color = waveColor,
		Transparency = waveTrans,
		Material = waveMaterial
	}


	-- Flings nearby players as you reappear
	local onHit = function(hit)
		if hit:IsA("Player") then
			local hitChar = hit.Character
			local hitTorso = hitChar:FindFirstChild("Torso")
			local hitMass = helperFuncs.GetMass(hitChar)

			local vf = Instance.new("VectorForce")
			local att0 = Instance.new("Attachment", hitTorso)
			vf.Attachment0, vf.Force, vf.ApplyAtCenterOfMass, vf.RelativeTo =
				att0, Vector3.new(0, hitMass*1500, hitMass*200), true, Enum.ActuatorRelativeTo.Attachment0
			vf.Parent = hitTorso
			task.wait(0.1)
			vf:Destroy()
			att0:Destroy()
			hitChar.Humanoid.Sit = true
		end
	end



	helperFuncs.ChangePlayerVisibility(player, 1, false) -- Disappearing

	helperFuncs.SuckerSpeedBoost(player, 2.2)

	helperFuncs.ChangePlayerVisibility(player, 0, true) -- Reappearing
	templates.MakeShockwave(player, waveProperties, player.Character.Torso.CFrame, 0.5, 5, 75, 5, damage)
	templates.AoEAttack(player, aoeProperties, 15, 0, onHit)

end

return Use