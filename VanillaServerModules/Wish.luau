-- SCRIPT
function Use(...)
	local args = {...}
	args[1].Character.Torso.Anchored = true

	local p = Instance.new("Part")
	p.Parent = game.Workspace
	p.CanCollide = false
	p.Anchored = true
	p.Size = Vector3.new(12, 12, 12)
	p.BrickColor = BrickColor.new("Bright yellow")
	p.Transparency = 0.6
	p.Material = "Neon"
	p.Reflectance = 0.6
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
	local particles = Instance.new("ParticleEmitter", p)
	particles.Color = ColorSequence.new(Color3.new(1,1,1))
	particles.LightEmission = 1
	particles.Size = NumberSequence.new(1)
	particles.Texture = "rbxasset://textures/particles/sparkles_main.dds"
	particles.Transparency = NumberSequence.new(0)
	particles.ZOffset = 0
	game:GetService("Debris"):AddItem(p, 10)
	local z = Instance.new("SpecialMesh")
	z.MeshType = "Brick"
	z.Scale = Vector3.new(0, 0, 0)
	z.Parent = p
	wait(0.1)
	for i = 1 , 10 do
		z.Scale = z.Scale + Vector3.new(0.1,0.1,0.1) 
		p.CFrame = args[1].Character.Torso.CFrame * CFrame.new(Vector3.new(0, -2, 0))
		wait(0.01)
	end
	
	wait(0.1)
	for i = 1 , 10 do
		z.Scale = z.Scale - Vector3.new(0.1,0.1,0.1) 
		p.CFrame = args[1].Character.Torso.CFrame * CFrame.new(Vector3.new(0, -2, 0))
		wait(0.01)
	end
	
	p.Anchored = true
	p:remove()
	wait(1)
	
	args[1].Character.Torso.Anchored = false
	
	wait(8)
	if args[1].Character.Humanoid.Health <= args[1].Character.Humanoid.MaxHealth / 2 then
		args[1].Character.Humanoid.Health = args[1].Character.Humanoid.MaxHealth / 2 + args[1].Character.Humanoid.Health
	elseif args[1].Character.Humanoid.Health >= args[1].Character.Humanoid.MaxHealth / 2 then
		args[1].Character.Humanoid.Health = args[1].Character.Humanoid.MaxHealth
	end
	
end

return Use