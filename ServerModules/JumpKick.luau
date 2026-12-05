-- SETTINGS
local size = Vector3.new(6,6,6) 
local color = BrickColor.new("Bright red")
local transparency = 0.4
local size2 = Vector3.new(7,7,7) 
local color2 = BrickColor.new("Dusty Rose")
local transparency2 = 0.7
local lifetime = 2





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player)

	local damage = helperFuncs.CritDamage(100, 0)
	local selfDamage = -30
	local dealSelfDamage = true
	local onHit = function(hit)
		dealSelfDamage = false
		if hit:IsA'Player' then
			local bv = Instance.new("BodyVelocity", hit.Character.Torso)
			bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
			bv.Velocity = player.Character.Torso.CFrame.lookVector * 50
			game:GetService("Debris"):AddItem(bv, 0.15)
		else
			local bv = Instance.new("BodyVelocity", hit.Torso)
			bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
			bv.Velocity = player.Character.Torso.CFrame.lookVector * 50
			game:GetService("Debris"):AddItem(bv, 0.15)
		end
	end
	helperFuncs.ChangeJumpPower(player, 30)

	-- Properties setup
	local properties1 = {
		Size = size,
		BrickColor = color,
		Transparency = transparency,
	}
	local properties2 = {
		Size = size2,
		BrickColor = color2,
		Transparency = transparency2,
	}

	local parts = templates.MeleeInterrupted(player, {properties1, properties2}, lifetime)
	helperFuncs.RegisterPartsHitbox(player, parts, damage, onHit)
	helperFuncs.NormalSpeedBoost(player, lifetime)

	if dealSelfDamage then helperFuncs.ChangeCurrentHealth(player, selfDamage) end
	helperFuncs.ChangeJumpPower(player, -30)
end

return Use



























-- I'm keeping the original script because it's funny
--[[
local damage = 100
local selfdamage = 30

local size = Vector3.new(6,6,6) 
local color = BrickColor.new("Bright red")
local transparency = 0.4
local size2 = Vector3.new(7,7,7) 
local color2 = BrickColor.new("Dusty Rose")
local transparency2 = 0.7
local lifetime = 2
-- SCRIPT
function Use(...)
	local args = {...}
	local part = Instance.new("Part")
	part.Parent = game.Workspace
	part.Shape = "Block"
	part.CanCollide = false
	part.Size = size
	part.Transparency = transparency
	part.BrickColor = color
	part.TopSurface = "Smooth"
	part.BottomSurface = "Smooth"
	part.CFrame = args[1].Character.Torso.CFrame
	
	local part2 = Instance.new("Part")
	part2.Parent = game.Workspace
	part2.Shape = "Block"
	part2.CanCollide = false
	part2.Size = size2
	part2.Transparency = transparency2
	part2.BrickColor = color2
	part2.TopSurface = "Smooth"
	part2.BottomSurface = "Smooth"
	part2.CFrame = args[1].Character.Torso.CFrame
	
	local weld = Instance.new("Weld") 
	weld.Part0 = args[1].Character.Torso
	weld.Part1 = part
	weld.Parent = part
	weld.C0 = CFrame.new(0, 0, 0)*CFrame.fromEulerAnglesXYZ(0, 0, 0)
	
	local weld = Instance.new("Weld") 
	weld.Part0 = args[1].Character.Torso
	weld.Part1 = part2
	weld.Parent = part2
	weld.C0 = CFrame.new(0, 0, 0)*CFrame.fromEulerAnglesXYZ(0, 0, 0)
	
	local Stats = require(game:GetService("ServerScriptService"):WaitForChild("Stats"))
	
	if game.Workspace ~= nil then
		if args[1].Character:FindFirstChild("BaseSpeed") and args[1].Character:FindFirstChild("BaseJP") and args[1].Character:FindFirstChild("BaseStat") and args[1].Character:FindFirstChild("Humanoid") then
			if Stats.GetStat(args[1], args[1].Character.BaseStat.Value) then
				args[1].Character.Humanoid.WalkSpeed = (args[1].Character.BaseSpeed.Value * 0.25 + Stats.GetStat(args[1], args[1].Character.BaseStat.Value) * args[1].Character.BaseSpeed.Value * 0.0025) * 2
				args[1].Character.Humanoid.JumpPower = args[1].Character.BaseJP.Value + 25
				for i = 0, lifetime * 10, 1 do
					if game.Workspace ~= nil and Stats.GetStat(args[1], args[1].Character.BaseStat.Value) then
						if args[1].Character:FindFirstChild("BaseSpeed") and args[1].Character:FindFirstChild("BaseJP") and args[1].Character:FindFirstChild("Humanoid") and args[1].Character:FindFirstChild("BaseStat") then
							args[1].Character.Humanoid.WalkSpeed = (args[1].Character.BaseSpeed.Value * 0.25 + Stats.GetStat(args[1], args[1].Character.BaseStat.Value) * args[1].Character.BaseSpeed.Value * 0.0025) * 2
							args[1].Character.Humanoid.JumpPower = args[1].Character.BaseJP.Value + 25
						end
					end
					wait(0.1)
				end
				if game.Workspace ~= nil and Stats.GetStat(args[1], args[1].Character.BaseStat.Value) then
					if args[1].Character:FindFirstChild("BaseSpeed") and args[1].Character:FindFirstChild("BaseJP") and args[1].Character:FindFirstChild("Humanoid") and args[1].Character:FindFirstChild("BaseStat") then
						args[1].Character.Humanoid.WalkSpeed = args[1].Character.BaseSpeed.Value * 0.25 + Stats.GetStat(args[1], args[1].Character.BaseStat.Value) * args[1].Character.BaseSpeed.Value * 0.0025
						args[1].Character.Humanoid.JumpPower = args[1].Character.BaseJP.Value
					end
				end
			end
		end
	end
	
	local debounce = true
	local DamageMod = require(game.ServerScriptService.Libraries.DamageService)
	DamageMod:RegisterWeaponPart(args[1], {part, part2}, damage, function(hit)
		debounce = false
		if hit:IsA'Player' then
			local bv = Instance.new("BodyVelocity", hit.Character.Torso)
			bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
			bv.Velocity = args[1].Character.Torso.CFrame.lookVector * 50
			game:GetService("Debris"):AddItem(bv, 0.15)
		else
			local bv = Instance.new("BodyVelocity", hit.Torso)
			bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
			bv.Velocity = args[1].Character.Torso.CFrame.lookVector * 50
			game:GetService("Debris"):AddItem(bv, 0.15)
		end
	end)
	
	game:GetService("Debris"):AddItem(part, lifetime)
	game:GetService("Debris"):AddItem(part2, lifetime)
	spawn(function()
		wait(lifetime)
		if debounce then
			if game.Workspace ~= nil then
				if args[1].Character:FindFirstChild("Humanoid") then
					args[1].Character.Humanoid.Health = args[1].Character.Humanoid.Health - selfdamage
				end
			end
		end
	end)
end

return Use]]