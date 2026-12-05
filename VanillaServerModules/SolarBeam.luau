
-- SCRIPT
function Use(...)
	local args = {...}
	local damage = math.random(1, 10) == 1 and 240 or 120
	args[1].Character.Torso.Anchored = true

	local p = Instance.new("Part")
	p.Parent = game.Workspace
	p.CanCollide = false
	p.Anchored = true
	p.Size = Vector3.new(10, 10, 10)
	p.BrickColor = BrickColor.new("Bright yellow")
	p.Transparency = 0.2
	p.Material = "Neon"
	p.TopSurface = "Smooth"
	p.BottomSurface = "Smooth"
	p.Shape = "Block"
	p.CFrame = args[1].Character.Torso.CFrame * CFrame.new(Vector3.new(0, 0, -17.5))
	local z = Instance.new("SpecialMesh")
	z.MeshType = "Brick"
	z.Scale = Vector3.new(0, 0, 0)
	z.Parent = p
	local f = Instance.new("PointLight", p)
	f.Brightness = 1
	f.Color = Color3.new(1,1,14/255)
	f.Enabled = true
	f.Range = 18
	f.Shadows = false
	game:GetService("Debris"):AddItem(p,25)
	local e = Instance.new("Part")
	e.Parent = game.Workspace
	e.CanCollide = false
	e.Size = Vector3.new(14, 14, 14)
	e.BrickColor = BrickColor.new("Bright yellow")
	e.Transparency = 0.8
	e.Material = "Neon"
	e.TopSurface = "Smooth"
	e.BottomSurface = "Smooth"
	e.Shape = "Block"
	e.CFrame = args[1].Character.Torso.CFrame * CFrame.new(Vector3.new(0, 0, 0))
	e.Anchored = true
	local r = Instance.new("Part")
	r.Parent = game.Workspace
	r.CanCollide = false
	r.Size = Vector3.new(16, 16, 16)
	r.BrickColor = BrickColor.new("White")
	r.Transparency = 0.8
	r.Material = "Neon"
	r.TopSurface = "Smooth"
	r.BottomSurface = "Smooth"
	r.Shape = "Block"
	r.CFrame = args[1].Character.Torso.CFrame * CFrame.new(Vector3.new(0, 0, 0))
	r.Anchored = true
	wait(0.5)
	for i = 1 , 25 do
		z.Scale = z.Scale + Vector3.new(0.06,0.06,0.06) 
		p.CFrame = args[1].Character.Torso.CFrame * CFrame.new(Vector3.new(0, 0, -17.5))
		wait()
	end
	p.Anchored = false
	-- DMG
	local debounce = true
	local DamageMod = require(game.ServerScriptService.Libraries.DamageService)
		DamageMod:RegisterWeaponPart(args[1], {p}, damage)
	local d = Instance.new("BodyGyro")
	d.Parent = p
	d.maxTorque = Vector3.new(math.huge, math.huge, math.huge)
	d.cframe = CFrame.fromEulerAnglesXYZ(1.57, 0, 0)
	local b = Instance.new("BodyVelocity")
	b.Parent = p
	b.maxForce = Vector3.new(math.huge, math.huge, math.huge)
	b.velocity = args[3]
	e:remove()
	r:remove()
	
	args[1].Character.Torso.Anchored = false
end

return Use