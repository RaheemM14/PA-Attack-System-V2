
-- SCRIPT
function Use(...)
	local args = {...}
	args[1].Character.Torso.Anchored = true

	local p = Instance.new("Part")
	p.Parent = game.Workspace
	p.CanCollide = false
	p.Anchored = true
	p.Size = Vector3.new(10, 10, 10)
	p.BrickColor = BrickColor.new("New Yeller")
	p.Transparency = 0.5
	p.Material = "Neon"
	p.Reflectance = 0
	p.TopSurface = "Smooth"
	p.BottomSurface = "Smooth"
	p.Shape = "Block"
	p.CFrame = args[1].Character.Torso.CFrame * CFrame.new(Vector3.new(0, -2, 0))
	local f = Instance.new("PointLight", p)
	f.Brightness = 15
	f.Color = Color3.new(1,1,0)
	f.Enabled = true
	f.Range = 15
	f.Shadows = false
	game:GetService("Debris"):AddItem(p, 10)
	local z = Instance.new("SpecialMesh")
	z.MeshType = "Brick"
	z.Scale = Vector3.new(0, 0, 0)
	z.Parent = p

	for i = 1 , 12 do
	z.Scale = z.Scale + Vector3.new(0.1,0.1,0.1) 
	p.CFrame = args[1].Character.Torso.CFrame * CFrame.new(Vector3.new(0, -2, 0))
	wait(0.01)
	end
	
	args[1].Character.BaseSpeed.Value = args[1].Character.BaseSpeed.Value + 3
	args[1].Character.Humanoid.WalkSpeed = args[1].Character.Humanoid.WalkSpeed + 3
	args[1].Character.BaseHP.Value = args[1].Character.BaseHP.Value + 5
	args[1].Character.Humanoid.MaxHealth = args[1].Character.Humanoid.MaxHealth + 5
	args[1].Character.Humanoid.Health = args[1].Character.Humanoid.Health + 5
	
	for i = 1 , 12 do
		z.Scale = z.Scale - Vector3.new(0.1,0.1,0.1) 
		p.CFrame = args[1].Character.Torso.CFrame * CFrame.new(Vector3.new(0, -2, 0))
		wait(0.01)
	end
	p.Anchored = true
	p:remove()
	
	args[1].Character.Torso.Anchored = false
end

return Use