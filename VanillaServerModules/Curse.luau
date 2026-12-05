-- SCRIPT
function Use(...)
	local args = {...}
	for i = 1 , 1 do
		local p = game.ServerStorage.Items:WaitForChild("Curse"):Clone()
		p.Parent = game.Workspace
		p.Anchored = false
		
		p.CFrame = CFrame.new(args[1].Character.Torso.CFrame.p, args[1].Character.Torso.CFrame.p * 2 - args[3])
		local b = Instance.new("BodyVelocity")
		b.Parent = p
		b.maxForce = Vector3.new(math.huge, math.huge, math.huge)
		b.velocity = args[3]
		local DamageMod = require(game.ServerScriptService.Libraries.DamageService)
		local IsAlive = true
		local Connection_1
		local Connection_2
		if game.Workspace ~= nil then
			if args[1].Character:FindFirstChild("Humanoid") then
				Connection_1 = args[1].Character.Humanoid.Died:Connect(function()
					IsAlive = false
					if Connection_1 then Connection_1:Disconnect() end
					if Connection_2 then Connection_2:Disconnect() end
				end)
				args[1].Character.Humanoid.Health = args[1].Character.Humanoid.Health - args[1].Character.Humanoid.MaxHealth / 2
			end
		end
		Connection_2 = game.Players.PlayerRemoving:Connect(function(plr)
			if plr.Name == args[1].Name then
				IsAlive = false
				if Connection_1 then Connection_1:Disconnect() end
				if Connection_2 then Connection_2:Disconnect() end
			end
		end)
		DamageMod:RegisterWeaponPart(args[1], {p}, 0, function(hit) 
			local Humanoid
			local Boss = false
			local Effect
			if hit:IsA'Player' then
				if hit.Character then
					if hit.Character:FindFirstChild("Humanoid") then
						Humanoid = hit.Character.Humanoid
					end
				end
			else
				if hit:FindFirstChild("Humanoid") then
					Humanoid = hit.Humanoid
					Boss = true
				end
			end
			if Humanoid and Humanoid.Parent ~= nil then
				if Humanoid.Parent:FindFirstChild("Torso") then
					Effect = Instance.new("Smoke", Humanoid.Parent.Torso)
					Effect.Color = Color3.new(107/255, 50/255, 124/255)
					Effect.Opacity = 0.25
				end
				for i = 1, 5, 1 do
					if IsAlive == true and Humanoid ~= nil and Humanoid.Parent ~= nil then
						if not Boss then
							DamageMod:RegisterDamage(args[1], hit, Humanoid.MaxHealth / 5)
						else
							DamageMod:RegisterDamage(args[1], hit, 200)
						end
					else break
					end
					wait(15)
				end
				if Effect ~= nil and Effect.Parent ~= nil then
					Effect:Destroy()
				end
			end
			if Connection_1 then Connection_1:Disconnect() end
			if Connection_2 then Connection_2:Disconnect() end
		end)
		game:GetService("Debris"):AddItem(p,7) 
		wait(0.01)
	end
end

return Use