-- SCRIPT
function Use(player)
	
	local humanoid = player.Character.Humanoid
	
	humanoid.Sit = true
	task.wait(1)
	humanoid.Jump = true	
end

return Use