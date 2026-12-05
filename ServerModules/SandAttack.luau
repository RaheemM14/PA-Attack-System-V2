local initSand = game:WaitForChild("ServerStorage"):WaitForChild("Items"):WaitForChild("Sand")
local speedBuff = 40
local buffDur = 4





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player)
	
	if player.Character and player.Character:FindFirstChild("Torso") then
		local sand = initSand:Clone()
		sand.CFrame = player.Character.Torso.CFrame
		helperFuncs.AddToDebris({sand}, 6)
		sand.Parent = workspace
		
		helperFuncs.ChangeSpeed(player, speedBuff, 0)
		task.wait(buffDur)
		helperFuncs.ChangeSpeed(player, -speedBuff, 0)
	end
	
end

return Use