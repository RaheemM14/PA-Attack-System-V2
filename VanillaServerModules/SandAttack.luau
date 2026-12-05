-- SCRIPT
function Use(...)
	local args = {...}
	local t = args[1].Character:findFirstChild("Torso")
	if t ~= nil then
		local s = game.ServerStorage.Items:WaitForChild("Sand"):Clone()
		s.Parent = game.Workspace
		s.CFrame = t.CFrame
		game:GetService("Debris"):AddItem(s, 6)
	end
end

return Use