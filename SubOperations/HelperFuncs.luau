
-- HelperFuncs.lua



local Stats = require(game:GetService("ServerScriptService"):WaitForChild("Stats"))
local DamageService = require(game:GetService("ServerScriptService"):WaitForChild("Libraries"):WaitForChild("DamageService"))
local Debris = game:GetService("Debris")




return {
	
	
	-- Creates a part based on the passed properties, and returns it.
	-- @param properties: A dictionary of key-value pairs, written like {["BrickColor"] = BrickColor.new("Institutional white")}
	MakePart = function(properties)
		local part = Instance.new("Part")
		part.CanCollide, part.Anchored, part.Massless = false, false, true
		
		for property, desiredVal in pairs(properties) do
			part[property] = desiredVal
		end
		-- Properties that you want to always be the same
		if part["Material"]==nil or part["Material"]==Enum.Material.Plastic then part.Material = "SmoothPlastic" end
		part.Parent = workspace
		return part
	end,
	
	
	
	-- Provides velocity to a part, and returns the velocity object used.
	-- @param part: A BasePart, which is the part in question
	-- @param velocityVector: A Vector3, which is the desired path of velocity
	GivePartVelocity = function(part, velocityVector)
		local bv = Instance.new("BodyVelocity")
		bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
		bv.Velocity = velocityVector
		bv.Parent = part
		return bv
	end,
	
	
	
	-- Provides a gyro to maintain a specific rotation, and returns the gyro object used.
	-- @param part: A BasePart, which is the part in question
	-- @param turnTo: A CFrame, which is the desired rotation
	GivePartGyro = function(part, turnTo)
		local bg = Instance.new("BodyGyro")
		bg.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
		if turnTo then bg.CFrame = turnTo end
		bg.Parent = part
		return bg
	end,
	
	
	
	-- Adds a PointLight to a part, with given properties, and returns it.
	-- @param part: A BasePart, which is the part in question
	-- @param lightProperties: A dictionary of key-value pairs, written like {["Brightness"] = 40}
	GivePartLight = function(part, lightProperties)
		-- Noteworthy properites: Brightness, Range (both are integers), Color (this is Color3)
		-- You don't necessarily have to fill out all of these but these are the only 3 that matter
		local lightDict = {}
		for i, lightInfo in pairs(lightProperties) do
			local light = Instance.new("PointLight")

			for property, desiredVal in pairs(lightInfo) do
				light[property] = desiredVal
			end
			light.Parent = part
			table.insert(lightDict, light)
		end
		return lightDict
	end,
	
	
	
	-- Adds a ParticleEmitter to a part, with given properties, and returns it.
	-- @param part: A BasePart, which is the part in question
	-- @param particleProperties: A dictionary of key-value pairs, written like {["Texture"] = "rbxasset://..."}
	GivePartParticles = function(part, particleProperties)
		local particlesDict = {}
		for i, particleInfo in pairs(particleProperties) do
			local particles = Instance.new("ParticleEmitter")

			for property, desiredVal in pairs(particleInfo) do
				particles[property] = desiredVal
			end
			particles.Parent = part
			table.insert(particlesDict, particles)
		end
		return particlesDict
	end,
	
	
	
	-- Attaches two parts with a WeldConstraint. Part1 will move to the CFrame of Part0, with a given offset.
	-- @param part0: A BasePart, preferably something like a Torso that the operation "benefits"
	-- @param part1: A BasePart, preferably something like a hitbox that "owns" the operation
	-- @param offset: A CFrame, which is the offset of part1 from part0 (defaults to CFrame.new(0,0,0))
	WeldPartsTogether = function(part0, part1, offset, dontOffset)
		if not dontOffset then if offset then part1.CFrame = part0.CFrame * offset else part1.CFrame = part0.CFrame end end
		local weld = Instance.new("WeldConstraint")
		weld.Part0, weld.Part1 = part0, part1
		weld.Parent = part1
		return weld
	end,
	
	
	
	-- Provides a normal speed boost to a player for a certain amount of time.
	-- @param player: A Player, who receives the speed boost
	-- @param lifetime: A number representing how long the speed boost lasts
	NormalSpeedBoost = function(player, lifetime)
		local character = player.Character
		local humanoid = character.Humanoid
		local baseSpeed = character.BaseSpeed
		local level = Stats.GetStat(player, character.BaseStat.Value)
		
		humanoid.WalkSpeed = baseSpeed.Value * (0.5 + 0.005*level)
		
		-- This ensures that the speed stays at the desired value from the formula.
		local debounce = false
		local wsMaintain = humanoid.Changed:Connect(function(property)
			if not debounce and property=="WalkSpeed" then
				debounce = true
				humanoid.WalkSpeed = baseSpeed.Value * (0.5 + 0.005*level)
				task.wait(0.1)
				debounce = false
			end
		end)
		
		-- This ensures that the WalkSpeed remains aligned with the BaseSpeed when the latter changes.
		local bsMaintain = baseSpeed.Changed:Connect(function(newValue)
			humanoid.WalkSpeed = newValue * (0.5 + 0.005*level)
		end)
		
		task.wait(lifetime)
		wsMaintain:Disconnect()
		bsMaintain:Disconnect()
		humanoid.WalkSpeed = baseSpeed.Value * (0.25 + 0.0025*level)
	end,
	
	
	
	-- Provides a ShadowSneak speed boost to a player for a certain amount of time. Be aware that "extra speed" remains at the end.
	-- @param player: A Player, who receives the speed boost
	-- @param lifetime: A number representing how long the speed boost lasts
	SneakSpeedBoost = function(player, lifetime)
		local character = player.Character
		local humanoid = character.Humanoid
		local baseSpeed = character.BaseSpeed
		local level = Stats.GetStat(player, character.BaseStat.Value)

		humanoid.WalkSpeed = baseSpeed.Value * (0.7 + 0.005*level)

		-- This ensures that the speed stays at the desired value from the formula.
		local debounce = false
		local wsMaintain = humanoid.Changed:Connect(function(property)
			if not debounce and property=="WalkSpeed" then
				debounce = true
				humanoid.WalkSpeed = baseSpeed.Value * (0.7 + 0.005*level)
				task.wait(0.1)
				debounce = false
			end
		end)

		-- This ensures that the WalkSpeed remains aligned with the BaseSpeed when the latter changes.
		local bsMaintain = baseSpeed.Changed:Connect(function(newValue)
			humanoid.WalkSpeed = newValue * (0.7 + 0.005*level)
		end)

		task.wait(lifetime)
		wsMaintain:Disconnect()
		bsMaintain:Disconnect()
		humanoid.WalkSpeed = baseSpeed.Value * (0.35 + 0.0025*level)
	end,
	
	
	
	-- Provides a SuckerPunch speed boost to a player for a certain amount of time. Be aware that "extra speed" remains at the end.
	-- @param player: A Player, who receives the speed boost
	-- @param lifetime: A number representing how long the speed boost lasts
	SuckerSpeedBoost = function(player, lifetime)
		local character = player.Character
		local humanoid = character.Humanoid
		local baseSpeed = character.BaseSpeed
		local level = Stats.GetStat(player, character.BaseStat.Value)

		humanoid.WalkSpeed = baseSpeed.Value * (0.7 + 0.007*level)

		-- This ensures that the speed stays at the desired value from the formula.
		local debounce = false
		local wsMaintain = humanoid.Changed:Connect(function(property)
			if not debounce and property=="WalkSpeed" then
				debounce = true
				humanoid.WalkSpeed = baseSpeed.Value * (0.7 + 0.007*level)
				task.wait(0.1)
				debounce = false
			end
		end)

		-- This ensures that the WalkSpeed remains aligned with the BaseSpeed when the latter changes.
		local bsMaintain = baseSpeed.Changed:Connect(function(newValue)
			humanoid.WalkSpeed = newValue * (0.7 + 0.007*level)
		end)

		task.wait(lifetime)
		wsMaintain:Disconnect()
		bsMaintain:Disconnect()
		humanoid.WalkSpeed = baseSpeed.Value * (0.35 + 0.0035*level)
	end,
	
	
	
	-- Changes the max health of a player by an amount.
	-- @param player: A Player, who receives the speed boost (typo moment)
	-- @param amount: A number representing how much to raise health by
	ChangeMaxHealth = function(player, amount)
		local character = player.Character
		character.BaseHP.Value += amount
		character.Humanoid.MaxHealth += amount
		character.Humanoid.Health += amount
	end,



	-- Changes the health of a player by an amount, but not their max health.
	-- @param player: A Player, who receives the health boost
	-- @param amount: A number representing how much to raise health by
	ChangeCurrentHealth = function(player, amount)
		player.Character.Humanoid.Health += amount
	end,

	
	
	-- Changes the speed of a player by an amount, affecting both BaseSpeed and WalkSpeed.
	-- @param player: A Player, who receives the speed boost
	-- @param baseSpeedAmount: A number representing how much to raise BaseSpeed by (defaults to 0)
	-- @param walkSpeedAmount: A number representing how much to raise WalkSpeed by (defaults to 0)
	ChangeSpeed = function(player, baseSpeedAmount, walkSpeedAmount)
		local character = player.Character
		character.BaseSpeed.Value += (baseSpeedAmount and baseSpeedAmount or 0)
		character.Humanoid.WalkSpeed += (walkSpeedAmount and walkSpeedAmount or 0)
		character.Humanoid.WalkSpeed = character.BaseSpeed.Value * (0.25 + 0.0025*Stats.GetStat(player, character.BaseStat.Value))
	end,



	-- Changes the jump power of a player by an amount.
	-- @param player: A Player, who receives the speed boost (typo moment)
	-- @param amount: A number representing how much to raise jumppower by
	ChangeJumpPower = function(player, amount)
		player.Character.Humanoid.JumpPower += amount
	end,
	
	

	-- Stuns the target for some time. The target can be either a boss or a player.
	-- @param player: A Player that is stunned, or a Model representing a boss that is stunned
	-- @param stunTime: A number representing how long to stun for
	-- @param disableAttacks: A boolean for if to set SLP to 1 or not
	StunTarget = function(target, stunTime, disableAttacks)
		if target:IsA("Player") then
			if target.Character and target.Character:FindFirstChild("Torso") then
				target.Character.Torso.Anchored = true
				if disableAttacks then Stats.SetStat(target, "SLP", 1) end
				task.wait(stunTime)
				if disableAttacks then Stats.SetStat(target, "SLP", 0) end
				target.Character.Torso.Anchored = false
			end
		else -- a boss
			if disableAttacks then target.SLP.Value = 1 end
			task.wait(stunTime)
			if disableAttacks then target.SLP.Value = 0 end
		end
	end,



	-- Damages the target steadily for some time. The target can be either a boss or a player.
	-- @param user: The Player who applied the DoT
	-- @param player: A Player that is inflicted with the DoT, or a Model representing a boss that is inflicted with the DoT
	-- @param damagePerHit: Damage per tick of DoT
	-- @param hits: Number of ticks of DoT
	-- @param timeBetween: Time between tick of DoT
	-- @param particleProperties: An array of dictionaries of key-value pairs, written like {["Texture"] = "rbxasset://..."}
	DamageOverTime = function(user, target, damagePerHit, hits, timeBetween, particleProperties)
		local hitTorso
		if target:IsA("Player") then
			if target.Character and target.Character:FindFirstChild("Torso") then
				hitTorso = target.Character.Torso
			end
		else -- a boss
			if target:FindFirstChild("Torso") then
				hitTorso = target.Torso
			end
		end
		if not hitTorso then return end
		
		if particleProperties then
			for i, particleInfo in pairs(particleProperties) do
				local particles = Instance.new("ParticleEmitter")
				for property, desiredVal in pairs(particleInfo) do
					particles[property] = desiredVal
				end
				Debris:AddItem(particles, timeBetween*hits)
				particles.Parent = hitTorso
			end
		end
		
		for i = 1, hits do
			DamageService:RegisterDamage(user, target, damagePerHit)
			task.wait(timeBetween)
		end
	end,

	
	
	-- Adds parts to Debris. This makes them despawn after a certain amount of time.
	-- @param parts: An array of BaseParts that are added to Debris
	-- @param lifetime: A number representing how long the parts last
	AddToDebris = function(parts, lifetime)
		for i, part in pairs(parts) do Debris:AddItem(part, lifetime) end
	end,

	
	
	-- Registers parts to deal damage, or heal, depending.
	-- @param player: A Player that owns the parts
	-- @param parts: An array of BaseParts that are made to deal damage
	-- @param damage: A number representing the damage the parts deal
	-- @param onHitFunc: A function representing what happens when the attack hits
	RegisterPartsHitbox = function(player, parts, damage, onHitFunc)
		if damage<0 then
			DamageService:RegisterHealPart(player, parts, -1*damage, onHitFunc)
		else
			DamageService:RegisterWeaponPart(player, parts, damage, onHitFunc)
		end
	end,
	
	

	-- Registers a range to inflict damage (or healing) around.
	-- @param player: A Player that the AoE is centered on
	-- @param range: A number representing the range of the AoE in studs
	-- @param damage: A number representing the damage the AoE deals
	-- @param onHitFunc: A function representing what happens when the attack hits
	RegisterRangeHitbox = function(player, range, damage, onHitFunc)
		if damage<0 then
			DamageService:RegisterRangeHeal(player, range, -1*damage, onHitFunc)
		else
			DamageService:RegisterRangeDamage(player, range, damage, onHitFunc)
		end
	end,


	-- Makes an explosion at the desired position.
	-- @param pos: A Vector3 that the explosion appears at
	Explosion = function(pos)
		local explosion = Instance.new("Explosion")
		explosion.DestroyJointRadiusPercent = 0
		explosion.BlastPressure = 0
		explosion.Position = pos
		Debris:AddItem(explosion, 1)
		explosion.Parent = workspace
	end,



	-- Calculates critical hit damage for you (doubles the damage, but you can change it).
	-- @param damage: A number representing the base damage
	-- @param critChanceMultiplier: The raised chance for a critical hit from an attack
	CritDamage = function(damage, critChanceMultiplier)
		if not critChanceMultiplier then critChanceMultiplier = 1 end
		-- 0.1 means the base rate is 10%.
		return math.random()<0.1*critChanceMultiplier and damage*2 or damage
	end,
	
	

	-- Template for any move that uses a for-loop to shoot something. (I don't use this for repeated damage like Will-O-Wisp.)
	-- @param bodyFunction: The body of the for-loop, which may take the current loop number as a parameter
	-- @param loops: The number of loops
	-- @param pauseBetween: The pause between each iteration of the loop (defaults to 0.02, a useful number)
	LoopAttack = function(bodyFunction, loops, pauseBetween)
		if not pauseBetween then pauseBetween = 0.02 end
		
		for i = 1, loops do
			bodyFunction(i)
			task.wait(pauseBetween)
		end
	end,



	-- Changes a player to be visible or invisible, depending on what's passed.
	-- @param player: The Player whose visibility will be changed
	-- @param transparency: The desired transparency (doesn't have to only be 0 or 1)
	-- @param nametagVisible: A boolean to which to set the visibility of the player's nametag (optional)
	ChangePlayerVisibility = function(player, transparency, nametagVisible)
		local function changeTransparency(Model)
			for i, Child in pairs(Model:GetChildren()) do
				if (Child.Name ~= "Middle" and Child.Name ~= "Left Leg" and Child.Name ~= "Right Leg" and Child.Name ~= "Left Arm"
					and Child.Name ~= "Right Arm" and Child.Name ~= "Torso" and Child.Name ~= "HumanoidRootPart" and Child.Name ~= "Head")
					and Child:IsA("BasePart") then
					Child.Transparency = transparency
				elseif Child:IsA("Folder") or Child:IsA("Model") then
					changeTransparency(Child)
				end
			end
		end

		local char = player:IsA("Player") and player.Character or player
		changeTransparency(char)
		if nametagVisible==true or nametagVisible==false then
			if char.Head:FindFirstChild("PlayerInfoBar") then
				char.Head.PlayerInfoBar.Enabled = nametagVisible
			end
		end
	end,



	-- Returns the total mass of an object and its descendants. This is useful for when all of these things are welded (e.g., a Character).
	-- @param model: The model whose mass to total
	GetMass = function(model)
		local function totalMass(Model)
			local mass = 0
			for i, Child in pairs(Model:GetChildren()) do
				if Child:IsA("BasePart") then
					mass += Child:GetMass()
				elseif Child:IsA("Folder") or Child:IsA("Model") then
					mass += totalMass(Child)
				end
			end
			return mass
		end
		
		return totalMass(model)
	end

	
	
}