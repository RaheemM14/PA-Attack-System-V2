-- SCRIPT
function Use(...)
	local args = {...}
	local backpack = args[1]:WaitForChild("Backpack")
	if backpack then
		local backupitems = {}
		for _, i in pairs(backpack:GetChildren()) do
			backupitems[i.Name] = true
			i:Destroy()
		end
		if backupitems["Sketch (lv "..tostring(args[3])..")"] then
			backupitems["Sketch (lv "..tostring(args[3])..")"] = nil
			local items = game.ServerScriptService.WeaponHandler.ClientModules:GetChildren()
			local newitem
			repeat 
				--wait(0.2)
				newitem = items[math.random(1, #items)].Name
			until newitem ~= nil and backupitems[newitem] == nil
			backupitems[newitem] = true
			for name, val in pairs(backupitems) do
				if val == true then
					local tool = Instance.new("Tool", backpack)
					tool.Name = name
				end
			end
		end
	end
end

return Use



