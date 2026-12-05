-- SETTINGS
local reload = 10
local name = "PopulationBomb"
-- SCRIPT
local debounce = true
function Use(plr, device, CS, CWS)
	if debounce then
		debounce = false
		local target = nil
		if CS("GetStat", "NewAim") == 1 then
			target = plr:GetMouse().hit.lookVector * 120
		else
			target = plr.Character.Torso.CFrame.lookVector * 120
		end
		CWS("RunWeapon", name, target)
		wait(0.5)
		debounce = true
	end
end

return {Use, reload}