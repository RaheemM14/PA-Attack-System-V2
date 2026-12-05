
-- SCRIPT
function Use(...)
	local args = {...}
	local bodyvelocity = Instance.new("BodyVelocity")
	bodyvelocity.Parent = args[1].Character.Torso
	bodyvelocity.maxForce = Vector3.new(math.huge, math.huge, math.huge)
	bodyvelocity.velocity = Vector3.new(0, 0, 0)
	local gyro = Instance.new("BodyGyro")
	gyro.Parent = args[1].Character.Torso
	gyro.maxTorque = Vector3.new(math.huge, math.huge, math.huge)
	gyro.D = 50
	gyro.cframe = args[1].Character.Torso.CFrame
	local torsosaved = args[1].Character.Torso.CFrame
	
	local Holder = Instance.new("Model", game.Workspace)
	
	for i = 1 , 1 do
		gyro.cframe = gyro.cframe * CFrame.Angles(0, 360, 0)
	
		for i, v in pairs(args[1].Character:GetChildren()) do
			if v.Name == "Left Leg" or v.Name == "Right Leg" then
				local p = Instance.new("Part")
				p.Parent = Holder
				p.Name = "WaterParticle"
				p.formFactor = "Symmetric"
				p.Size = Vector3.new(0, 0, 0)
				p.BrickColor = BrickColor.new("Dirt brown")
				p.TopSurface = "Smooth"
				p.BottomSurface = "Smooth"
				p.Locked = true
				p.CanCollide = false
				p.CFrame = v.CFrame * CFrame.new(math.random(-2, 2), math.random(-4, -4), math.random(-2, 2))
				local mesh = Instance.new("SpecialMesh")
				mesh.Parent = p
				mesh.MeshType = "Brick"
				mesh.Scale = Vector3.new(0, 0, 0)
				mesh.Name = "WaterMesh"
			end
		end
		wait(0.1)
	end
	
	gyro.cframe = torsosaved * CFrame.Angles(0, 0, 0)
	
	bodyvelocity.velocity = torsosaved.lookVector * 0 - Vector3.new(0, 3, 0)
	  
	for i = 1 , 1 do
		gyro.cframe = gyro.cframe * CFrame.Angles(0, 0, 0)
	
		for i, v in pairs(args[1].Character:GetChildren()) do
			if v.Name == "Left Leg" or v.Name == "Right Leg" then
				local p = Instance.new("Part")
				p.Parent = Holder
				p.Name = "WaterParticle"
				p.formFactor = "Symmetric"
				p.Size = Vector3.new(0, 0, 0)
				p.BrickColor = BrickColor.new("Dirt brown")
				p.TopSurface = "Smooth"
				p.BottomSurface = "Smooth"
				p.Locked = true
				p.CanCollide = false
				p.CFrame = v.CFrame * CFrame.new(math.random(-2, 2), math.random(-4, -4), math.random(-2, 2))
				local sp = Instance.new("Sparkles")
				sp = p
				local mesh = Instance.new("SpecialMesh")
	     		mesh.Parent = p
	    		mesh.MeshType = "Brick"
	     		mesh.Scale = Vector3.new(0, 0, 0)
	    		mesh.Name = "WaterMesh"
			end
		end
	
		local p = Instance.new("Part")
		p.Parent = Holder
		p.BrickColor = BrickColor.new("Mid Gray")
		p.Name = "Boom"
		p.Transparency = 0.5
		p.Size = Vector3.new(5, 5, 5)
		p.TopSurface = "Smooth"
		p.BottomSurface = "Smooth"
		p.Anchored = true
		p.formFactor = "Block"
		p.Locked = true
		p.Anchored = true
		p.CanCollide = false
		p.CFrame = args[1].Character.Torso.CFrame * CFrame.new(Vector3.new(0, 0, 0))
		local mesh = Instance.new("SpecialMesh")
		mesh.MeshId = ""
		mesh.MeshType = "Brick"
		mesh.Offset = Vector3.new(0,0,0)
		mesh.Scale = Vector3.new(3,3,3)
		mesh.TextureId = ""
		mesh.VertexColor = Vector3.new(1,1,1)
		mesh.Parent = p
		mesh.Name = "TwistaMesh"
		local DamageService = require(game.ServerScriptService.Libraries.DamageService)
		for _, plr in pairs(game.Players:GetPlayers()) do
			if plr.Character then
				if plr.Character:FindFirstChild("Torso") then
					if (plr.Character.Torso.Position - args[1].Character.Torso.Position).magnitude <= 15 then
						if plr.Name ~= args[1].Name then
							if DamageService:CanDamage(args[1], plr) then
								plr.Character.Humanoid.Sit = true
							end
						end
					end
				end
			end
		end
		wait(0.05)
	end
	spawn(function()
		for a = 1, 100, 1 do
			for i, v in pairs(Holder:GetChildren()) do
				if v.Name == "Boom" then
					v.Transparency = v.Transparency + 0.01
					v.Size = v.Size + Vector3.new(0.01, 0.01, 0.01)
					v.TwistaMesh.Scale = v.TwistaMesh.Scale + Vector3.new(0.01, 0.01, 0.01)
					v.CFrame = args[1].Character.Torso.CFrame * CFrame.new(Vector3.new(0, 0, 0))
					args[1].Character.Humanoid.Health = args[1].Character.Humanoid.Health - 0
					if v.Transparency >= 1 then
						v:Destroy()
					end
				end
				if v.Name == "WaterParticle" then
					v.Transparency = v.Transparency + 0.01
					v.WaterMesh.Scale = v.WaterMesh.Scale + Vector3.new(0.01, 0.01, 0.01)
					if v.Transparency >= 1 then
						v:Destroy()
					end
				end
			end
			wait(0.01)
		end
		Holder:Destroy()
	end)
	gyro.cframe = torsosaved
	bodyvelocity:Destroy()
	gyro:Destroy()
end

return Use