local initFunny = game.ServerStorage.Morphs:WaitForChild("Aerodactyl"):WaitForChild("Chest")

local meleeColor1 = Color3.new(0.9, 0.95, 0.95)
local meleeTrans1 = 0.4
local meleeSize1 = Vector3.new(6, 6, 6)
local meleeMaterial1 = "SmoothPlastic"
local meleeColor2 = Color3.new(0.6, 0.65, 0.65)
local meleeTrans2 = 0.7
local meleeSize2 = Vector3.new(8, 8, 8)
local meleeMaterial2 = "SmoothPlastic"

local baseDamage = 20   -- 1-10 times
local hitDelay = 0.15   -- time between hits
local attackerSpeed = 250
local lifetime = 2





local initAttacker = initFunny:Clone()
local middle = initAttacker.Middle
initAttacker.PrimaryPart = middle

local function iterateAndWeld(target)
	for i, child in ipairs(target:GetChildren()) do
		if child.Name~="Middle" then
			if child:IsA("BasePart") then
				child.Anchored, child.CanCollide = false, false
				local weld = Instance.new("WeldConstraint")
				weld.Part0, weld.Part1 = child, middle
				weld.Parent = child
			elseif child:IsA("Folder") or child:IsA("Model") then
				iterateAndWeld(child)
			end
		end
	end
end
iterateAndWeld(initAttacker)


local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player)

	local TweenService = game:GetService("TweenService")
	local DamageService = require(game:GetService("ServerScriptService"):WaitForChild("Libraries"):WaitForChild("DamageService"))

	local properties1 = {
		Color = meleeColor1,
		Transparency = meleeTrans1,
		Size = meleeSize1,
		Material = meleeMaterial1
	}
	local properties2 = {
		Color = meleeColor2,
		Transparency = meleeTrans2,
		Size = meleeSize2,
		Material = meleeMaterial2
	}

	local usedAtTime = tick() + lifetime

	local onHit = function(hit)
		local hitTorso = hit:IsA("Player") and hit.Character.Torso or hit.Torso
		local count = 1

		while count<=10 and tick()<=usedAtTime do
			local attacker = initAttacker:Clone()
			local primaryPart = attacker.PrimaryPart
			local randRot = hitTorso.CFrame*CFrame.Angles(math.rad(math.random(0, 360)), math.rad(math.random(0, 360)), math.rad(math.random(0, 360)))
			local randSpawnPos = (randRot*CFrame.new(0, 0, -16)).Position
			attacker:PivotTo(CFrame.new(randSpawnPos, hitTorso.Position))
			local tempPath = (hitTorso.Position - primaryPart.Position)
			local desiredRot = CFrame.lookAt(primaryPart.Position, primaryPart.Position+tempPath.Unit).Rotation
			local finalCF = CFrame.new(primaryPart.Position+tempPath.Unit*attackerSpeed)*desiredRot
			local moving = TweenService:Create(primaryPart, TweenInfo.new(3, Enum.EasingStyle.Linear), {CFrame = finalCF})
			moving:Play()
			attacker.Parent = workspace
			coroutine.wrap(function()
				task.wait(tempPath.Magnitude/attackerSpeed)
				DamageService:RegisterDamage(player, hit, baseDamage)
				if moving.PlaybackState == Enum.PlaybackState.Completed then
					attacker:Destroy()
				else
					moving.Completed:Wait()
					attacker:Destroy()
				end
			end)()

			task.wait(hitDelay)
			count+=1
		end
	end


	templates.NormalSpeedMelee(player, {properties1, properties2}, lifetime, 0, onHit)

end

return Use