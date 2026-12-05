-- SETTINGS
local size = Vector3.new(5,5,5) 
local color = BrickColor.new("Bright Blue")
local transparency = 0.5
local reflectance = 0
local size2 = Vector3.new(6,6,6) 
local color2 = BrickColor.new("Pastel blue-green")
local transparency2 = 0.8
local reflectance2 = 0
local lifetime = 10

-- SCRIPT
function Use(...)
	local args = {...}
	
	local Stats = require(game:GetService("ServerScriptService"):WaitForChild("Stats"))
	
	if game.Workspace ~= nil then
		if args[1].Character:FindFirstChild("BaseSpeed") and args[1].Character:FindFirstChild("BaseStat") and args[1].Character:FindFirstChild("Humanoid") then
			if Stats.GetStat(args[1], args[1].Character.BaseStat.Value) then
				args[1].Character.Humanoid.WalkSpeed = (args[1].Character.BaseSpeed.Value * 0.25 + Stats.GetStat(args[1], args[1].Character.BaseStat.Value) * args[1].Character.BaseSpeed.Value * 0.0025) / 2
				args[1].Character.Humanoid.JumpPower = 0
			end
			spawn(function()
				for i = 0, lifetime * 10, 1 do
					if game.Workspace ~= nil and Stats.GetStat(args[1], args[1].Character.BaseStat.Value) then
						if args[1].Character:FindFirstChild("BaseSpeed") and args[1].Character:FindFirstChild("Humanoid") and args[1].Character:FindFirstChild("BaseStat") then
							args[1].Character.Humanoid.WalkSpeed = (args[1].Character.BaseSpeed.Value * 0.25 + Stats.GetStat(args[1], args[1].Character.BaseStat.Value) * args[1].Character.BaseSpeed.Value * 0.0025) / 2
							args[1].Character.Humanoid.JumpPower = 0
							if i / 10 == math.floor(i / 10) then
								args[1].Character.Humanoid.Health = args[1].Character.Humanoid.Health + 10
							end
						end
					end
					wait(0.1)
				end
				if game.Workspace ~= nil and Stats.GetStat(args[1], args[1].Character.BaseStat.Value) then
					if args[1].Character:FindFirstChild("BaseSpeed") and args[1].Character:FindFirstChild("Humanoid") and args[1].Character:FindFirstChild("BaseStat") then
						args[1].Character.Humanoid.WalkSpeed = args[1].Character.BaseSpeed.Value * 0.25 + Stats.GetStat(args[1], args[1].Character.BaseStat.Value) * args[1].Character.BaseSpeed.Value * 0.0025
					end
					if args[1].Character:FindFirstChild("BaseJP") and args[1].Character:FindFirstChild("Humanoid") and args[1].Character:FindFirstChild("BaseStat") then
						args[1].Character.Humanoid.JumpPower = args[1].Character.BaseJP.Value
					end
				end
			end)
		end
	end
end

return Use