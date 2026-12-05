-- SETTINGS
local size = Vector3.new(5,5,5) 
local color = BrickColor.new("Carnation pink") 
local material = "Neon"
local transparency = 0.3
local lifetime = 20
-- SCRIPT
function Use(...)
	local args = {...}
	for i = 1, 1, 1 do
		local part = Instance.new("Part")
		part.Parent = game.Workspace
		part.CanCollide = false
		part.Size = size
		part.Material = material
		part.BrickColor = color
		part.Transparency = transparency
		part.TopSurface = "Smooth"
		part.BottomSurface = "Smooth"
		part.Shape = "Block"
		part.CFrame = args[1].Character.Torso.CFrame * CFrame.new(Vector3.new(0, 0, -7))
		local light = Instance.new("PointLight", part)
		light.Brightness = 5
		light.Color = Color3.new(85/255, 0, 127/255)
		light.Enabled = true
		light.Range = 5
		light.Shadows = false
		local sparkles = Instance.new("Sparkles", part)
		sparkles.Enabled = true
		sparkles.SparkleColor = Color3.new(1, 85/255, 1)
		local bv = Instance.new("BodyVelocity")
		bv.Parent = part
		bv.maxForce = Vector3.new(math.huge, math.huge, math.huge)
		bv.velocity = args[3]
		local bg = Instance.new("BodyGyro")
		bg.Parent = part
		bg.maxTorque = Vector3.new(math.huge, math.huge, math.huge)
		bg.cframe = CFrame.fromEulerAnglesXYZ(0, 0, 0)
		local debounce = true
		local Stats = require(game:GetService("ServerScriptService"):WaitForChild("Stats"))
		local DamageMod = require(game.ServerScriptService.Libraries.DamageService)
		DamageMod:RegisterWeaponPart(args[1], {part}, 0, function(hit)
			if hit:IsA'Player' then
				if Stats.GetStat(hit, "SLP") == nil or Stats.GetStat(hit, "SLP") == 1 then return end
				Stats.SetStat(hit, "SLP", 1)
				if hit.Character then
					hit.Character.Torso.Anchored = true
				end
				wait(5)
				Stats.SetStat(hit, "SLP", 0)
				if hit.Character then
					hit.Character.Torso.Anchored = false
				end
			else
				if hit:FindFirstChild("SLP") then
					if hit.SLP.Value == 1 then return end
					hit.SLP.Value = 1
					wait(5)
					if hit:FindFirstChild("SLP") then
						hit.SLP.Value = 0
					end
				end
			end
		end)
		game:GetService("Debris"):AddItem(part, lifetime) 
		wait(0.01)
	end
end

return Use