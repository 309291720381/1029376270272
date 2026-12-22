local cue = Instance.new("Sound")
cue.Parent = game.Workspace
cue.Name = "Spawn"
cue.SoundId = "rbxassetid://9125713308"
cue.Volume = 9999
cue.PlaybackSpeed = 1
cue:Play()
task.wait(1)

local cue2 = Instance.new("Sound")
cue2.Parent = game.Workspace
cue2.Name = "Spawn"
cue2.SoundId = "rbxassetid://9125712561"
cue2.Volume = 9999
cue2.PlaybackSpeed = 1
cue2:Play()

local redtweeninfo = TweenInfo.new(3)
local redinfo = {Color = Color3.new(100, 0, 0)}

for i, v in pairs(workspace.CurrentRooms:GetDescendants()) do
	if v.Name == "Neon" or v.Name == "PointLight" or v.Name == "SpotLight" then
		game:GetService("TweenService"):Create(v, redtweeninfo, redinfo):Play()
		if v.Parent.Name == "LightStand" or v.Parent.Name == "Chandelier" then
			game:GetService("TweenService"):Create(v.Parent, redtweeninfo, redinfo):Play()
		end
	end
end

local CameraShaker = require(game.ReplicatedStorage.CameraShaker)
local camara = workspace.CurrentCamera
local camShake = CameraShaker.new(Enum.RenderPriority.Camera.Value, function(Cf)
	camara.CFrame = camara.CFrame * Cf
end)
camShake:Start()
camShake:Shake(CameraShaker.Presets.Earthquake)
task.wait(11)

---====== Load spawner ======---
local spawner = loadstring(game:HttpGet("https://raw.githubusercontent.com/RegularVynixu/DOORS-Entity-Spawner-V2/main/init.luau"))()

---====== Create entity ======---
local entity = spawner.Create({
	Entity = {
		Name = "Hungered",
		Asset = "rbxassetid://11969147945",
		HeightOffset = 0
	},
	Lights = {
		Flicker = {
			Enabled = true,
			Duration = 5
		},
		Shatter = true,
		Repair = false
	},
	Earthquake = {
		Enabled = false
	},
	CameraShake = {
		Enabled = true,
		Range = 100,
		Values = {1.5, 20, 0.1, 1}
	},
	Movement = {
		Speed = 300,
		Delay = 2,
		Reversed = false
	},
	Rebounding = {
		Enabled = true,
		Type = "Ambush",
		Min = 0.1,
		Max = 3.5,
		Delay = 2
	},
	Damage = {
		Enabled = true,
		Range = 50,
		Amount = 100
	},
	Crucifixion = {
		Enabled = true,
		Range = 10,
		Resist = false,
		Break = true
	},
	Death = {
		Type = "Guiding",
		Hints = {
			"You died to Hungered",
			"It's appears, when room doing to red",
			"He also can do come back few times, so hide until not safe..."
		},
		Cause = "Hungered"
	}
})

if game:GetService("ReplicatedStorage").GameData.Floor.Value == "Party" then
	entity.Config.Movement.Speed = 485
end

---====== Debug entity ======---
entity:SetCallback("OnSpawned", function()
	print("Entity has spawned")
end)

entity:SetCallback("OnStartMoving", function()
	print("Entity has started moving")
end)

entity:SetCallback("OnReachNode", function(node)
	print("Entity has reached node\nName: " .. node.Name .. "\nPosition: " .. tostring(node.Position))
	if game.Workspace.CurrentRooms[game.ReplicatedStorage.GameData.LatestRoom.Value]:GetAttribute("RawName") == "HaltHallway" then
		entity.Config.Damage.Enabled = false
	end
end)

entity:SetCallback("OnEnterRoom", function(room, firstTime)
	if firstTime == true then
		print("Entity has entered room: " .. room.Name .. " for the first time")
	else
		print("Entity has entered room: " .. room.Name .. " again")
	end
end)

entity:SetCallback("OnLookAt", function(lineOfSight)
	if lineOfSight == true then
		print("Player is looking at entity")
	else
		print("Player view is obstructed by something")
	end
end)

entity:SetCallback("OnRebounding", function(startOfRebound)
	if startOfRebound == true then
		print("Entity has started rebounding")
	else
		print("Entity has finished rebounding")
	end
end)

entity:SetCallback("OnDespawning", function()
	print("Entity is despawning")
end)

entity:SetCallback("OnDespawned", function()
	print("Entity has despawned")
end)

entity:SetCallback("OnDamagePlayer", function(newHealth)
	if newHealth == 0 then
		print("Entity has killed the player")
	else
		print("Entity has damaged the player")
	end
end)

entity:SetCallback("OnCrucified", function(stateResist)
	print("Entity was crucified")
	task.wait(3)
	if stateResist == true then
		print("Entity is resisting the crucifixion")
	else
		print("The entity has been breaking by the crucifixion")
	end
end)

---====== Run entity ======---
entity:Run()

cue:Destroy()
cue2:Destroy()
