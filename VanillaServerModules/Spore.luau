-- SETTINGS
local size = Vector3.new(1,1,1) 
local color = BrickColor.new("Olive") 
local material = "SmoothPlastic"
local transparency = 0.7
local lifetime = 15
-- SCRIPT
function Use(...)
	local args = {...}
	for i = 1, 20, 1 do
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
		part.CFrame = args[1].Character.Torso.CFrame * CFrame.new(Vector3.new(math.random(-4,4), math.random(-4,4), math.random(-10,-7)))
		local light = Instance.new("PointLight", part)
		light.Brightness = 3
		light.Color = Color3.new(154/255, 205/255, 50/255)
		light.Enabled = true
		light.Range = 5
		light.Shadows = false
		local sparkles = Instance.new("Smoke", part)
		sparkles.Enabled = true
		sparkles.Color = Color3.new(174/255, 225/255, 70/255)
		sparkles.Opacity = 0.1
		sparkles.Size = 3
		sparkles.RiseVelocity = 3
		local bv = Instance.new("BodyVelocity")
		bv.Parent = part
		bv.maxForce = Vector3.new(math.huge, math.huge, math.huge)
		bv.velocity = args[3]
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