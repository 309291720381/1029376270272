local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")

local GameData = ReplicatedStorage.GameData
local Floor = GameData.Floor.Value
local LatestRoom = GameData.LatestRoom

local function IsRestrictedRoom()
	if Floor == "Hotel" or Floor == "Mines" or Floor == "Garden" or Floor == "Fools" then
		local currentRoom = workspace.CurrentRooms:FindFirstChild(tostring(LatestRoom.Value))
		local roomNum = LatestRoom.Value
		if workspace:FindFirstChild("SeekMovingNewClone")
			or workspace:FindFirstChild("SeekMoving")
			or workspace:FindFirstChild("EyestalkMoving")
			or (currentRoom and (
				currentRoom:FindFirstChild("FigureSetup")
				or currentRoom:FindFirstChild("_NestHandler")
				or currentRoom:FindFirstChild("_MillHandler")
				or (currentRoom:FindFirstChild("Assets") and currentRoom.Assets:FindFirstChild("ShopProps"))
			))
			or roomNum == 51 or roomNum == 52
			or (roomNum >= 90 and roomNum <= 100) then
			return true
		end
	end
	return false
end

if IsRestrictedRoom() then
	return
end

local ColorCorrection = Instance.new("ColorCorrectionEffect", Lighting)
ColorCorrection.TintColor = Color3.fromRGB(61, 98, 171)
ColorCorrection.Contrast = 0.2
ColorCorrection.Saturation = -0.5
TweenService:Create(ColorCorrection, TweenInfo.new(5), {Contrast = 0}):Play()
TweenService:Create(ColorCorrection, TweenInfo.new(5), {Saturation = 0}):Play()
TweenService:Create(ColorCorrection, TweenInfo.new(5), {TintColor = Color3.fromRGB(255, 255, 255)}):Play()

local cue1 = Instance.new("Sound")
cue1.Parent = workspace
cue1.Name = "Scream"
cue1.SoundId = "rbxassetid://9114397505"
local distort = Instance.new("DistortionSoundEffect", cue1)
distort.Level = 1
local distort2 = Instance.new("DistortionSoundEffect", cue1)
distort2.Level = 1
for i = 1, 3 do
	local pitch = Instance.new("PitchShiftSoundEffect", cue1)
	pitch.Octave = 0.5
end
cue1.Volume = 0.1
cue1:Play()

local cue2 = Instance.new("Sound")
cue2.Parent = workspace
cue2.Name = "Spawn"
cue2.SoundId = "rbxassetid://9114221327"
cue2.Volume = 3
cue2:Play()

local CameraShaker = require(ReplicatedStorage.CameraShaker)
local camara = workspace.CurrentCamera
local camShake = CameraShaker.new(Enum.RenderPriority.Camera.Value, function(shakeCf)
	camara.CFrame = camara.CFrame * shakeCf
end)
camShake:Start()
camShake:ShakeOnce(10, 3, 0.1, 6, 2, 0.5)

local function TweenRoomLightsCyan()
	local room = workspace.CurrentRooms:FindFirstChild(tostring(LatestRoom.Value))
	if not room then return end
	for _, v in pairs(room:GetDescendants()) do
		if v.Name == "PointLight" or v.Name == "SpotLight" or v.Name == "Neon" then
			TweenService:Create(v, TweenInfo.new(1), {Color = Color3.fromRGB(85, 255, 255)}):Play()
		end
	end
end

TweenRoomLightsCyan()

local function GetGitSound(GithubSnd, SoundName)
	if not isfile(SoundName .. ".mp3") then
		writefile(SoundName .. ".mp3", game:HttpGet(GithubSnd))
	end
	local sound = Instance.new("Sound")
	sound.SoundId = (getcustomasset or getsynasset)(SoundName .. ".mp3")
	return sound
end

task.wait(2.8)

---====== Load Vynixu Spawner V2 ======---
local spawner = loadstring(game:HttpGet("https://raw.githubusercontent.com/RegularVynixu/DOORS-Entity-Spawner-V2/main/init.luau"))()

local function SpawnRebound(wave)
	if wave > 1 then
		LatestRoom.Changed:Wait()
		if IsRestrictedRoom() then
			return
		end
	end

	local entity = spawner.Create({
		Entity = {
			Name = "Rebound",
			Asset = "rbxassetid://13499570750",
			HeightOffset = 0
		},
		Lights = {
			Flicker = {
				Enabled = true,
				Duration = 0.5
			},
			Shatter = false,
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
			Speed = 125,
			Delay = 2,
			Reversed = true
		},
		Rebounding = {
			Enabled = true,
			Type = "Ambush",
			Min = 0.5,
			Max = 1,
			Delay = 3.5
		},
		Damage = {
			Enabled = true,
			Range = 100,
			Amount = 75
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
				"You died to Rebound",
				"It's appears at the next door and has a chance to stay there or run back to the latest door",
				"He will come back few times after his initial spawn so hide every next door until it is safe..."
			},
			Cause = "Rebound"
		}
	})

	entity:SetCallback("OnSpawned", function()
		print("Entity has spawned (Wave " .. wave .. ")")
		if wave > 1 then
			TweenRoomLightsCyan()
		end

		local reboundFolder = workspace:WaitForChild("Rebound", 5)
		local reboundModel = reboundFolder and (reboundFolder:FindFirstChild("Rebound") or reboundFolder:FindFirstChildWhichIsA("BasePart"))
		if not reboundModel then return end

		local move = GetGitSound("https://github.com/check78/worldcuuuup/blob/main/DoomBegin.mp3?raw=true", "Rebound")
		move.Parent = reboundModel
		move.Volume = 0
		TweenService:Create(move, TweenInfo.new(1), {Volume = 8.5}):Play()
		move:Play()

		if wave == 1 and ReplicatedStorage:FindFirstChild("LiveModifiers") and ReplicatedStorage.LiveModifiers:FindFirstChild("VoiceActing") then
			local bruh = Instance.new("Sound", reboundModel)
			bruh.SoundId = "rbxassetid://16947609217"
			bruh.Volume = 0
			bruh.Looped = true

			local shift = Instance.new("PitchShiftSoundEffect", bruh)
			shift.Octave = 0.7

			local distortVoice = Instance.new("DistortionSoundEffect", bruh)
			distortVoice.Level = 1

			TweenService:Create(bruh, TweenInfo.new(2), {Volume = 1}):Play()
			bruh:Play()
		end

		task.wait(8.5)
		if reboundModel and reboundModel.Parent then
			local arrival = Instance.new("Sound")
			arrival.Name = "ReboundArrival"
			arrival.Parent = reboundModel
			arrival.SoundId = "rbxassetid://18920812603"
			arrival.Volume = 8.5
			arrival:Play()
		end

		for _ = 1, 2 do
			LatestRoom.Changed:Wait()
			if workspace:FindFirstChild("Rebound") then
				TweenRoomLightsCyan()
			end
		end
	end)

	entity:SetCallback("OnStartMoving", function()
		print("Entity has started moving")
	end)

	entity:SetCallback("OnReachNode", function(node)
		print("Entity has reached node\nName: " .. node.Name .. "\nPosition: " .. tostring(node.Position))
		local currentRoom = workspace.CurrentRooms:FindFirstChild(tostring(LatestRoom.Value))
		if currentRoom and currentRoom:GetAttribute("RawName") == "HaltHallway" then
			entity.Config.Damage.Enabled = false
		end
	end)

	entity:SetCallback("OnEnterRoom", function(room, firstTime)
		if firstTime then
			print("Entity has entered room: " .. room.Name .. " for the first time")
		else
			print("Entity has entered room: " .. room.Name .. " again")
		end
	end)

	entity:SetCallback("OnLookAt", function(lineOfSight)
		if lineOfSight then
			print("Player is looking at entity")
		else
			print("Player view is obstructed by something")
		end
	end)

	entity:SetCallback("OnRebounding", function(startOfRebound)
		if startOfRebound then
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
		if wave < 4 then
			SpawnRebound(wave + 1)
		end
	end)

	entity:SetCallback("OnDamagePlayer", function(newHealth)
		if newHealth == 0 then
			print("Entity has killed the player")
			local scare = Instance.new("Sound")
			scare.Parent = workspace
			scare.Name = "MyEarsBurn"
			scare.SoundId = "rbxassetid://852718837120"
			scare.PlaybackSpeed = 3
			scare.Volume = 1

			local shift = Instance.new("PitchShiftSoundEffect", scare)
			shift.Octave = 0.7

			local distortScare = Instance.new("DistortionSoundEffect", scare)
			distortScare.Level = 1

			local spookee = TweenService:Create(scare, TweenInfo.new(2), {Volume = 0})
			scare:Play()
			spookee:Play()
			task.wait(2)
			scare:Destroy()
		else
			print("Entity has damaged the player")
		end
	end)

	entity:SetCallback("OnCrucified", function(stateResist)
		print("Entity was crucified")
		task.wait(3)
		if stateResist then
			print("Entity is resisting the crucifixion")
		else
			print("The entity has been breaking by the crucifixion")
		end
	end)

	entity:Run()
end

SpawnRebound(1)

cue2:Destroy()
cue1:Destroy()
ColorCorrection:Destroy()
