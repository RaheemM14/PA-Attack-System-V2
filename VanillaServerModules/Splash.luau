-- SCRIPT
function Use(...)
	local args = {...}
	args[1].Character.Humanoid.Sit = true
	wait(1)
	args[1].Character.Humanoid.Jump = true	
end

return Use