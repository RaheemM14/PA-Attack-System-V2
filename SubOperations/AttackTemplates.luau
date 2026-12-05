
-- AttackTemplates.lua



local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Stats = require(game:GetService("ServerScriptService"):WaitForChild("Stats"))
--local DamageService = require(game:GetService("ServerScriptService"):WaitForChild("Libraries"):WaitForChild("DamageService"))
local helperFuncs = require(script.Parent.HelperFuncs)




return {
	
	
	-- Creates a projectile that travels along a path with a BodyGyro and is in Debris and deals damage.
	-- @param player: A Player that shoots the Part
	-- @param partProperties: A dictionary of the properties that the part should have (see HelperFuncs.MakePart)
	-- @param speed: A Vector3 representing the speed
	-- @param lifetime: A number representing the lifetime of the projectile
	-- @param damage: A number representing the damage of the projectile
	-- @param onHitFunc: A function representing what happens when the projectile hits
	-- @param lightProperties: A dictionary of the properties that a PointLight should have (see HelperFuncs.GivePartLight)
	-- @param particleProperties: A dictionary of the properties that a ParticleEmitter should have (see HelperFuncs.GivePartParticles)
	-- @param noGyrp: A boolean for if this projectile should have no BodyGyro
	SingleProjectile = function(player, partProperties, speed, lifetime, damage, onHitFunc, lightProperties, particleProperties, noGyro)
		local part = helperFuncs.MakePart(partProperties)
		helperFuncs.GivePartVelocity(part, speed)
		if not noGyro then helperFuncs.GivePartGyro(part) end
		if lightProperties then helperFuncs.GivePartLight(part, lightProperties) end
		if particleProperties then helperFuncs.GivePartParticles(part, particleProperties) end
		if lifetime then helperFuncs.AddToDebris({part}, lifetime) else helperFuncs.AddToDebris({part}, 60) end
		helperFuncs.RegisterPartsHitbox(player, {part}, damage, onHitFunc)
		part.Parent = workspace
	end,
	
	
	
	-- Creates a projectile that travels along a path with a BodyGyro and is in Debris, then returns it.
	-- @param player: A Player that shoots the Part
	-- @param partProperties: A dictionary of the properties that the part should have (see HelperFuncs.MakePart)
	-- @param speed: A Vector3 representing the speed
	-- @param lifetime: A number representing the lifetime of the projectile
	-- @param noGyrp: A boolean for if this projectile should have no BodyGyro
	SingleProjectileInterrupted = function(player, partProperties, speed, lifetime, noGyro)
		local part = helperFuncs.MakePart(partProperties)
		helperFuncs.GivePartVelocity(part, speed)
		helperFuncs.GivePartGyro(part)
		if lifetime then helperFuncs.AddToDebris({part}, lifetime) else helperFuncs.AddToDebris({part}, lifetime) end
		return part
	end,



	-- Creates melee parts that attach to the player and deal damage, before giving the player a normal speed boost for some time.
	-- @param player: A Player that uses the melee
	-- @param partProperties: An array of dictionaries of the properties that the parts should have (see HelperFuncs.MakePart)
	-- @param lifetime: A number representing the lifetime of the hitboxes and speed boost
	-- @param damage: A number representing the damage of the melee
	-- @param onHitFunc: A function representing what happens when the melee hits
	-- @param lightProperties: A dictionary of the properties that a PointLight should have (see HelperFuncs.GivePartLight)
	-- @param particleProperties: A dictionary of the properties that a ParticleEmitter should have (see HelperFuncs.GivePartParticles)
	NormalSpeedMelee = function(player, partProperties, lifetime, damage, onHitFunc, lightProperties, particleProperties)
		local parts = {}
		for i, propertiesOfPart in pairs(partProperties) do
			local thisPart = helperFuncs.MakePart(propertiesOfPart)
			table.insert(parts, thisPart)
			helperFuncs.WeldPartsTogether(player.Character.Torso, thisPart)
			thisPart.Parent = workspace
		end
		if lightProperties then helperFuncs.GivePartLight(parts[1], lightProperties) end
		if particleProperties then helperFuncs.GivePartParticles(parts[1], particleProperties) end
		helperFuncs.AddToDebris(parts, lifetime)
		helperFuncs.RegisterPartsHitbox(player, parts, damage, onHitFunc)
		coroutine.wrap(function() helperFuncs.NormalSpeedBoost(player, lifetime) end)()
	end,



	-- Creates melee parts that attach to the player, then returns them.
	-- @param player: A Player that uses the melee
	-- @param partProperties: An array of dictionaries of the properties that the parts should have (see HelperFuncs.MakePart)
	-- @param lifetime: A number representing the lifetime of the hitboxes and speed boost
	MeleeInterrupted = function(player, partProperties, lifetime)
		local parts = {}
		for i, propertiesOfPart in pairs(partProperties) do
			local thisPart = helperFuncs.MakePart(propertiesOfPart)
			table.insert(parts, thisPart)
			helperFuncs.WeldPartsTogether(player.Character.Torso, thisPart)
		end
		if lifetime then helperFuncs.AddToDebris(parts, lifetime) end
		return parts
	end,
	

	-- Attaches pre-modeled melee parts to a player and gives a speed boost for some time. This is used for moves like X-Scissor.
	-- @param player: A Player that uses the melee
	-- @param part: A BasePart (not a Model) that is welded to the player
	-- @param offset: The CFrame representation of the part's distance to the user
	-- @param lifetime:A number representing the lifetime of the hitboxes and speed boost
	-- @param damage: A number representing the damage of the melee
	-- @param onHitFunc: A function representing what happens when the melee hits
	ServerStorageMelee = function(player, part, offset, lifetime, damage, onHitFunc)
		helperFuncs.WeldPartsTogether(player.Character.Torso, part, offset)
		helperFuncs.AddToDebris({part}, lifetime)
		helperFuncs.RegisterPartsHitbox(player, {part}, damage, onHitFunc)
		part.Parent = workspace
		coroutine.wrap(function() helperFuncs.NormalSpeedBoost(player, lifetime) end)()
	end,



	-- Performs an AoE attack. Works just like the vanilla PA AoE attacks, but it's easier to read. (Created by Squeezemeister!)
	-- @param player: A Player that uses the AoE
	-- @param partProperties: A dictionary of the properties that the part should have (see HelperFuncs.MakePart)
	-- @param range: A number representing the range of the AoE
	-- @param damage: A number representing the damage of the AoE
	-- @param onHitFunc: A function representing what happens when the melee hits
	-- @param invert: A boolean; when true, the AoE mesh will not be double-sided (if this is true, IT IS ALWAYS SMOOTHPLASTIC)
	AoEAttack = function(player, partProperties, range, damage, onHitFunc, invert)
		
		local torso = player.Character.Torso
		local plrAtt = Instance.new("Attachment", torso)
		
		local aligner = Instance.new("Part")
		local alignerAtt = Instance.new("Attachment", aligner)
		aligner.CanCollide, aligner.Anchored, aligner.Transparency, aligner.CFrame =
			false, true, 1, torso.CFrame*CFrame.Angles(0, math.rad(90), 0)
		aligner.Parent = workspace
		local plrAlignO = Instance.new("AlignOrientation")
		plrAlignO.Attachment0, plrAlignO.Attachment1, plrAlignO.RigidityEnabled =
			plrAtt, alignerAtt, true
		plrAlignO.Parent = torso
		local plrBodyV = Instance.new("BodyVelocity")
		plrBodyV.MaxForce, plrBodyV.Velocity =
			Vector3.new(math.huge, math.huge, math.huge), Vector3.zero
		plrBodyV.Parent = torso


		task.wait(0.15)
		local aoePart = helperFuncs.MakePart(partProperties)
		local mesh
		if invert then
			mesh = Instance.new("SpecialMesh")
			mesh.MeshType = Enum.MeshType.FileMesh
			mesh.MeshId = "rbxassetid://9856898"
			mesh.Scale = -1*partProperties["Size"]
			mesh.Parent = aoePart
		end
		helperFuncs.AddToDebris({aoePart}, 5)
		aoePart.Anchored = true
		local OnHeartbeat OnHeartbeat = RunService.Heartbeat:Connect(function() aoePart.CFrame = torso.CFrame end)
		-- AlignOrientation and AlignPosition proved incredibly strange-looking for AoE movement, so I opted for this approach.
		aoePart.Parent = workspace
		
		
		helperFuncs.RegisterRangeHitbox(player, range, damage, onHitFunc)
		aligner.CFrame *= CFrame.Angles(0, math.rad(-90), 0)
		plrBodyV.Velocity = Vector3.new(0, -3, 0)


		local size = aoePart.Size
		local endSize = Vector3.new(size.X*1.2+1.2, size.Y*1.2+1.2, size.Z*1.2+1.2)
		if invert then
			local SizeMod = TweenService:Create(mesh, TweenInfo.new(3.7, Enum.EasingStyle.Quint), {Scale = -1*endSize})
			local Disappearing = TweenService:Create(aoePart, TweenInfo.new(3.8, Enum.EasingStyle.Quint), {Transparency = 1})
			Disappearing.Completed:Connect(function() aoePart:Destroy() plrAtt:Destroy() OnHeartbeat:Disconnect() end)
			SizeMod:Play()
			Disappearing:Play()
		else
			local SizeMod = TweenService:Create(aoePart, TweenInfo.new(3.7, Enum.EasingStyle.Quint), {Size = endSize, Transparency = 1})
			SizeMod.Completed:Connect(function() aoePart:Destroy() plrAtt:Destroy() OnHeartbeat:Disconnect() end)
			SizeMod:Play()
		end
		task.wait(0.15)
		plrAlignO:Destroy() aligner:Destroy() plrBodyV:Destroy()
	end,
	
	
	
	-- Performs a self-stun attack, akin to Harden.
	-- @param player: A Player that is using the stun
	-- @param partProperties: A dictionary of the properties that the part should have (see HelperFuncs.MakePart)
	-- @param size: A Vector3 representing the final size of the part
	-- @param stunTime: A number representing the time for which the player is stunned
	-- @param effect: A function representing what happens at the apex of the stun
	-- @param lightProperties: A dictionary of the properties that a PointLight should have (see HelperFuncs.GivePartLight)
	-- @param particleProperties: A dictionary of the properties that a ParticleEmitter should have (see HelperFuncs.GivePartParticles)
	SelfStun = function(player, partProperties, size, stunTime, effect, lightProperties, particleProperties)
		
		local torso = player.Character.Torso
		
		coroutine.wrap(function() helperFuncs.StunTarget(player, stunTime, false) end)()
		local part = helperFuncs.MakePart(partProperties)
		if lightProperties then helperFuncs.GivePartLight(part, lightProperties) end
		if particleProperties then helperFuncs.GivePartParticles(part, particleProperties) end
		helperFuncs.AddToDebris({part}, stunTime+10)
		part.Anchored = true
		part.Size = Vector3.new(0, 0, 0)
		
		-- Calculating the time spent in each phase of the operation
		local step = size/10
		local timeToGrowShrink = math.min(0.4, stunTime*0.25)   -- twice
		local growShrinkPause = timeToGrowShrink/10
		local timeAtFullSize = 0.75*stunTime - 2*timeToGrowShrink
		
		
		for i = 1, 10, 1 do
			part.Size += step
			part.CFrame = torso.CFrame * CFrame.new(0, -2, 0)
			task.wait(growShrinkPause)
		end
		
		task.wait(timeAtFullSize*0.2)
		if effect then effect() end
		task.wait(timeAtFullSize*0.8)

		for i = 1, 10, 1 do
			part.Size -= step
			part.CFrame = torso.CFrame * CFrame.new(0, -2, 0)
			task.wait(growShrinkPause)
		end
		part:Destroy()
	end,



	-- Creates a shockwave that travels outward.
	-- @param player: A Player that is using the move
	-- @param partProperties: A dictionary of the properties that the part should have (see HelperFuncs.MakePart)
	-- @param centerCF: A CFrame representing the middle of the shockwave
	-- @param height: The height of the shockwave (remember to make it possible to jump over!!!)
	-- @param width: The width of the shockwave
	-- @param speed: The speed the shockwave travels
	-- @param lifetime: The time for which the part exists
	-- @param damage: A number representing the damage of the shockwave
	-- @param onHitFunc: A function representing what happens when the shockwave hits
	-- @param particleProperties: A dictionary of the properties that a ParticleEmitter should have (see HelperFuncs.GivePartParticles)
	MakeShockwave = function(player, partProperties, centerCF, height, width, speed, lifetime, damage, onHitFunc, particleProperties)
		local coeff = 2/math.sqrt(3)
		local initialDisplace = width/2
		local centerPos = centerCF.Position
		local fullDistance = initialDisplace + speed*lifetime

		local parts = {}
		for angle = 60, 360, 60 do
			local part = helperFuncs.MakePart(partProperties)
			part.Anchored = true
			if particleProperties then helperFuncs.GivePartParticles(part, particleProperties) end
			part.Size = Vector3.new(initialDisplace*coeff, height, width)
			part.CFrame = CFrame.lookAt((centerCF*CFrame.Angles(0, math.rad(angle), 0)*CFrame.new(0, 0, -initialDisplace).Position), centerPos)
			table.insert(parts, part)
			part.Parent = workspace
		end
		helperFuncs.AddToDebris(parts, lifetime+1)
		helperFuncs.RegisterPartsHitbox(player, parts, damage, onHitFunc)

		-- Moving the shockwave
		coroutine.wrap(function()
			local startTraveling = tick()
			local finishTraveling = tick() + lifetime
			for i = 0, lifetime*60, 1 do
				local seconds = tick() - startTraveling
				if seconds > finishTraveling then break end
				local studsTraveled = seconds*speed
				local newSize = Vector3.new((initialDisplace + studsTraveled)*coeff, height, width)
				local newDisplace = CFrame.new(0, 0, -studsTraveled)
				for n, part in pairs(parts) do
					local angle = n*60
					part.Size = newSize
					part.CFrame = CFrame.lookAt((centerCF*CFrame.Angles(0, math.rad(angle), 0)*newDisplace).Position, centerPos)
				end
				task.wait(1/30)
			end
			for n, part in pairs(parts) do part:Destroy() end
		end)()
	end,
	
	
}