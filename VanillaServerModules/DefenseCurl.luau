-- SCRIPT
function Use(...)
	local args = {...}
	args[1].Character.Torso.Anchored = true

	local p = Instance.new("Part")
	p.Parent = game.Workspace
	p.CanCollide = false
	p.Anchored = true
	p.Size = Vector3.new(10, 10, 10)
	p.BrickColor = BrickColor.new("Medium stone grey")
	p.Transparency = 0
	p.Reflectance = 0.3
	p.Material = "Metal"
	p.TopSurface = "Smooth"
	p.BottomSurface = "Smooth"
	p.Shape = "Block"
	p.CFrame = args[1].Character.Torso.CFrame * CFrame.new(Vector3.new(0, -2, 0))
	local light = Instance.new("PointLight", p)
	light.Brightness = 1
	light.Color = Color3.new(1,1,1)
	light.Enabled = true
	light.Range = 1
	light.Shadows = false
	game:GetService("Debris"):AddItem(p, 10)
	local z = Instance.new("SpecialMesh")
	z.MeshType = "Brick"
	z.Scale = Vector3.new(0, 0, 0)
	z.Parent = p
	
	local RESTORETABLE = {}
	local function UpdateChildrens(...)
		local args = {...}
		if args[1] ~= nil and args[2] ~= nil then
			for _, i in pairs(args[1]:GetChildren()) do
				if (i:IsA'Part' or i:IsA'UnionOperation' or i:IsA'CornerWedgePart' or i:IsA'MeshPart' or i:IsA'TrussPart' or i:IsA'WedgePart') then
					if args[4] then
						if args[2] == "BrickColor" then
							if args[4][args[2]] == nil then args[4][args[2]] = {} end
							if args[4][args[2]][tostring(i[args[2]])] == nil then args[4][args[2]][tostring(i[args[2]])] = {} end
							table.insert(args[4][args[2]][tostring(i[args[2]])], i)
						else
							if args[4][args[2]] == nil then args[4][args[2]] = {} end
							if args[4][args[2]][i[args[2]]] == nil then args[4][args[2]][i[args[2]]] = {} end
							table.insert(args[4][args[2]][i[args[2]]], i)
						end
					end
					if args[3] ~= nil then
						i[args[2]] = args[3]
					end
				end
				UpdateChildrens(i, args[2], args[3])
			end
		end
	end
	local function RestoreProperties(...)
		local args = {...}
		if args[1] ~= nil then
			if args[1][args[2]] ~= nil then
				for i, t in pairs(args[1][args[2]]) do
					for _, v in pairs(t) do
						if args[2] == "BrickColor" then
							v[args[2]] = BrickColor.new(i)
						else
							v[args[2]] = i
						end
					end
				end
			end
		end
	end
	UpdateChildrens(args[1]:FindFirstChild("Chest"), "Reflectance", nil, RESTORETABLE)
	UpdateChildrens(args[1]:FindFirstChild("Arm1"), "Reflectance", nil, RESTORETABLE)
	UpdateChildrens(args[1]:FindFirstChild("Arm2"), "Reflectance", nil, RESTORETABLE)
	UpdateChildrens(args[1]:FindFirstChild("Leg1"), "Reflectance", nil, RESTORETABLE)
	UpdateChildrens(args[1]:FindFirstChild("Leg2"), "Reflectance", nil, RESTORETABLE)
	for i = 1 , 10 do
		UpdateChildrens(args[1]:FindFirstChild("Chest"), "Reflectance", i/10)
		UpdateChildrens(args[1]:FindFirstChild("Arm1"), "Reflectance", i/10)
		UpdateChildrens(args[1]:FindFirstChild("Arm2"), "Reflectance", i/10)
		UpdateChildrens(args[1]:FindFirstChild("Leg1"), "Reflectance", i/10)
		UpdateChildrens(args[1]:FindFirstChild("Leg2"), "Reflectance", i/10)
		z.Scale = z.Scale + Vector3.new(0.1,0.1,0.1) 
		p.CFrame = args[1].Character.Torso.CFrame * CFrame.new(Vector3.new(0, -2, 0))
		wait(0.01)
	end
	
	args[1].Character.Humanoid.MaxHealth = args[1].Character.Humanoid.MaxHealth + 10
	args[1].Character.BaseHP.Value = args[1].Character.BaseHP.Value + 10
	args[1].Character.Humanoid.Health = args[1].Character.Humanoid.Health + 10
	
	wait(0.01)
	for i = 1 , 10 do
		UpdateChildrens(args[1]:FindFirstChild("Chest"), "Reflectance", i/10)
		UpdateChildrens(args[1]:FindFirstChild("Arm1"), "Reflectance", i/10)
		UpdateChildrens(args[1]:FindFirstChild("Arm2"), "Reflectance", i/10)
		UpdateChildrens(args[1]:FindFirstChild("Leg1"), "Reflectance", i/10)
		UpdateChildrens(args[1]:FindFirstChild("Leg2"), "Reflectance", i/10)
		z.Scale = z.Scale - Vector3.new(0.1,0.1,0.1) 
		p.CFrame = args[1].Character.Torso.CFrame * CFrame.new(Vector3.new(0, -2, 0))
		wait(0.01)
	end
	RestoreProperties(RESTORETABLE, "Reflectance")
	p.Anchored = true
	p:remove()
	
	
	args[1].Character.Torso.Anchored = false
end

return Use