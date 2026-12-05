
-- SCRIPT
function Use(...)
	local args = {...}
	args[1].Character.Torso.Anchored = true

	local p = Instance.new("Part")
	p.Parent = game.Workspace
	p.CanCollide = false
	p.Anchored = true
	p.Size = Vector3.new(10, 10, 10)
	p.BrickColor = BrickColor.new("Fossil")
	p.Transparency = 0.5
	p.Material = "Metal"
	p.Reflectance = 0.5
	p.TopSurface = "Smooth"
	p.BottomSurface = "Smooth"
	p.Shape = "Block"
	p.CFrame = args[1].Character.Torso.CFrame * CFrame.new(Vector3.new(0, -2, 0))
	local f = Instance.new("PointLight", p)
	f.Brightness = 5
	f.Color = Color3.new(0,0,1)
	f.Enabled = true
	f.Range = 5
	f.Shadows = false
	game:GetService("Debris"):AddItem(p, 10)
	local z = Instance.new("SpecialMesh")
	z.MeshType = "Brick"
	z.Scale = Vector3.new(0, 0, 0)
	z.Parent = p

	for i = 1 , 6 do
	z.Scale = z.Scale + Vector3.new(0.2,0.2,0.2) 
	p.CFrame = args[1].Character.Torso.CFrame * CFrame.new(Vector3.new(0, -2, 0))
	wait(0.01)
	end
	
	args[1].Character.BaseSpeed.Value = args[1].Character.BaseSpeed.Value + 6
	args[1].Character.Humanoid.WalkSpeed = args[1].Character.Humanoid.WalkSpeed + 6
	args[1].Character.Humanoid.JumpPower = args[1].Character.Humanoid.JumpPower + 5
	
	for i = 1 , 6 do
		z.Scale = z.Scale - Vector3.new(0.2,0.2,0.2) 
		p.CFrame = args[1].Character.Torso.CFrame * CFrame.new(Vector3.new(0, -2, 0))
		wait(0.01)
	end
	p.Anchored = true
	p:remove()
	
	args[1].Character.Torso.Anchored = false
end

return Use