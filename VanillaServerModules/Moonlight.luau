-- SCRIPT
function Use(...)
	local args = {...}
	args[1].Character.Torso.Anchored = true

	local p = Instance.new("Part")
	p.Parent = game.Workspace
	p.CanCollide = false
	p.Anchored = true
	p.Size = Vector3.new(12, 12, 12)
	p.BrickColor = BrickColor.new("White")
	p.Transparency = 0.6
	p.Material = "Neon"
	p.Reflectance = 0.6
	p.TopSurface = "Smooth"
	p.BottomSurface = "Smooth"
	p.Shape = "Block"
	p.CFrame = args[1].Character.Torso.CFrame * CFrame.new(Vector3.new(0, -2, 0))
	local light = Instance.new("PointLight", p)
	light.Brightness = 25
	light.Color = Color3.new(1,1,1)
	light.Enabled = true
	light.Range = 25
	light.Shadows = false
	local sparkles = Instance.new("Sparkles", p)
	sparkles.Enabled = true
	sparkles.SparkleColor = Color3.new(1,1,1)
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
	
	if args[1].Character.Humanoid.Health < args[1].Character.Humanoid.MaxHealth and game.ServerScriptService.DayNightCycle.DN.Value == "N" then
		args[1].Character.Humanoid.Health = args[1].Character.Humanoid.Health + 100
	elseif args[1].Character.Humanoid.Health >= args[1].Character.Humanoid.MaxHealth and game.ServerScriptService.DayNightCycle.DN.Value == "N" then
		args[1].Character.Humanoid.Health = args[1].Character.Humanoid.Health + 0
	elseif args[1].Character.Humanoid.Health >= args[1].Character.Humanoid.MaxHealth - 100 and game.ServerScriptService.DayNightCycle.DN.Value == "N" then
		args[1].Character.Humanoid.Health = args[1].Character.Humanoid.MaxHealth
	elseif args[1].Character.Humanoid.Health < args[1].Character.Humanoid.MaxHealth and game.ServerScriptService.DayNightCycle.DN.Value == "D" then
		args[1].Character.Humanoid.Health = args[1].Character.Humanoid.Health + 75	
	elseif args[1].Character.Humanoid.Health >= args[1].Character.Humanoid.MaxHealth and game.ServerScriptService.DayNightCycle.DN.Value == "D" then
		args[1].Character.Humanoid.Health = args[1].Character.Humanoid.Health + 0	
	elseif args[1].Character.Humanoid.Health >= args[1].Character.Humanoid.MaxHealth - 75 and game.ServerScriptService.DayNightCycle.DN.Value == "D" then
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