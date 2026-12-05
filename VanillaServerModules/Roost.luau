-- SCRIPT
function Use(...)
	local args = {...}
	args[1].Character.Torso.Anchored = true

	local p = Instance.new("Part")
	p.Parent = game.Workspace
	p.CanCollide = false
	p.Anchored = true
	p.Size = Vector3.new(12, 12, 12)
	p.BrickColor = BrickColor.new("Pastel light blue")
	p.Transparency = 0.6
	p.Material = "Neon"
	p.Reflectance = 0.6
	p.TopSurface = "Smooth"
	p.BottomSurface = "Smooth"
	p.Shape = "Block"
	p.CFrame = args[1].Character.Torso.CFrame * CFrame.new(Vector3.new(0, -2, 0))
	local f = Instance.new("PointLight", p)
	f.Brightness = 1
	f.Color = Color3.new(0, 170/255, 1)
	f.Enabled = true
	f.Range = 1
	f.Shadows = false
	
	local g = Instance.new("ParticleEmitter", p)
	g.Color = ColorSequence.new(Color3.new(1,1,1))
	g.LightEmission = 0
	g.Size = NumberSequence.new(1.5)
	g.Texture = "http://www.roblox.com/asset/?id=242842525"
	g.Transparency = NumberSequence.new(0.2)
	g.ZOffset = 0
	g.SpreadAngle = Vector2.new(0,90)
	g.RotSpeed = NumberRange.new(45,60)  
	g.Rate = 8
	g.Speed = NumberRange.new(5,6) 
	g.Lifetime = NumberRange.new(2) 
	game:GetService("Debris"):AddItem(p, 10)
	local z = Instance.new("SpecialMesh")
	z.MeshType = "Brick"
	z.Scale = Vector3.new(0, 0, 0)
	z.Parent = p
	wait(1)
	for i = 1 , 10 do
		z.Scale = z.Scale + Vector3.new(0.1,0.1,0.1) 
		p.CFrame = args[1].Character.Torso.CFrame * CFrame.new(Vector3.new(0, -2, 0))
		wait(0.01)
	end
	
	if args[1].Character.Humanoid.Health <= args[1].Character.Humanoid.MaxHealth / 2 then
		args[1].Character.Humanoid.Health = args[1].Character.Humanoid.MaxHealth / 2 + args[1].Character.Humanoid.Health
	elseif args[1].Character.Humanoid.Health >= args[1].Character.Humanoid.MaxHealth / 2 then
		args[1].Character.Humanoid.Health = args[1].Character.Humanoid.MaxHealth
	end
	
	wait(3)
	for i = 1 , 10 do
		z.Scale = z.Scale - Vector3.new(0.1,0.1,0.1) 
		p.CFrame = args[1].Character.Torso.CFrame * CFrame.new(Vector3.new(0, -2, 0))
		wait(0.01)
	end
	p.Anchored = true
	p:remove()
	wait(1)
	
	args[1].Character.Torso.Anchored = false
end

return Use