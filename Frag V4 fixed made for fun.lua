---====== Blacklists ======---
local blackListeds = {"Yarik9847"} 
if table.find(blackListeds, game.Players.LocalPlayer.Name) then
game.Players.LocalPlayer:Kick("You have been banned from Fragmented Mode V4.")
end

local blakListeds = {"huyhoang28728"} 
if table.find(blakListeds, game.Players.LocalPlayer.Name) then
game.Players.LocalPlayer:Kick("You have been banned from Fragmented Mode V4.")
end

---====== achievement for executing ======---
local achievementGiver = loadstring(game:HttpGet("https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Doors/Custom%20Achievements/Source.lua"))()

achievementGiver({
    Title = "Fragmented V4 Reimagined",
    Desc = "Enjoy...",
    Reason = "Execute Fragmented V4 By Sonic.",
    Image = "rbxassetid://113559751472257"
})

---====== fog ======---
local Lighting = game:GetService("Lighting")
Lighting.Ambient = Color3.new(0, 0, 0)
Lighting.Brightness = 0.1
Lighting.FogEnd = 50
Lighting.FogStart = 35
Lighting.FogColor = Color3.new(0, 0, 0)

---====== Ambient track ======---
task.spawn(function()
    local fragambient = Instance.new("Sound")
    fragambient.Parent = workspace
    fragambient.Name = "Spawn"
    fragambient.SoundId = "rbxassetid://9113731836"
    fragambient.Volume = 1
    fragambient.PlaybackSpeed = 1
    fragambient.Looped = true
    fragambient:Play()
end)

---====== Stamina ======---
task.spawn(function()
loadstring(game:HttpGet("https://pastefy.app/EpqLU3vm/raw"))()
end)


---====== the fragments intro ======---
local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local LatestRoom = ReplicatedStorage:WaitForChild("GameData"):WaitForChild("LatestRoom")
local m_UI = PlayerGui:WaitForChild("MainUI")

task.spawn(function()
    pcall(function()
        LatestRoom.Changed:Wait()
        local s = m_UI:WaitForChild("MainFrame"):WaitForChild("IntroText")
        local intro = s:Clone()
        intro.Parent = m_UI
        intro.Name = "Fragment Mode Intro"
        intro.Visible = true
        intro.Text = "The Fragments"
        intro.TextTransparency = 0
        
        pcall(function()
            local introSnd = Instance.new("Sound")
            introSnd.Name = "FragmentedIntroAudio"
            introSnd.Volume = 3
            introSnd.Parent = workspace
            
            local rawAudioUrl = "https://raw.githubusercontent.com/thelostw3r/ScriptsForMyModes/main/FragmentedHotel.mp3"
            
            if writefile and getcustomasset then
                if not isfile("FragmentedHotel.mp3") then
                    writefile("FragmentedHotel.mp3", game:HttpGet(rawAudioUrl))
                end
                introSnd.SoundId = getcustomasset("FragmentedHotel.mp3")
            else
                introSnd.SoundId = rawAudioUrl
            end
            introSnd:Play()
            
            introSnd.Ended:Connect(function()
                introSnd:Destroy()
            end)
        end)

        TweenService:Create(intro.Underline, TweenInfo.new(2), {Size = UDim2.new(1.1, 0, 0.015, 6)}):Play()
        task.wait(3)
        
        TweenService:Create(intro.Underline, TweenInfo.new(1), {Size = UDim2.new(0.95, 0, 0.015, 6)}):Play()
        task.wait(1)
        
        TweenService:Create(intro.Underline, TweenInfo.new(2), {ImageTransparency = 1}):Play()
        TweenService:Create(intro, TweenInfo.new(2), {TextTransparency = 1}):Play()
        TweenService:Create(intro.Underline, TweenInfo.new(2), {Size = UDim2.new(0, 0, 0.015, 6)}):Play()
        
        task.wait(2)
        intro:Destroy()
    end)
end)

---====== Custom door ======---
coroutine.wrap(function()
    while true do
        wait(0.0005)
workspace.CurrentRooms[game.ReplicatedStorage.GameData.LatestRoom.Value].Door.Door.Open.SoundId = "rbxassetid://833871080"
workspace.CurrentRooms[game.ReplicatedStorage.GameData.LatestRoom.Value]:FindFirstChild("Door"):FindFirstChild("Door").Material = "Rock"
workspace.CurrentRooms[game.ReplicatedStorage.GameData.LatestRoom.Value]:FindFirstChild("Door"):FindFirstChild("Door"):FindFirstChild("Sign").Material = "Rock"
    end
end)()

---====== New entity modifications ======---
task.spawn(function()
game.ReplicatedStorage.Entities.Screech.Top.Eyes.Color = Color3.fromRGB(255, 255, 0)
game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game.RemoteListener.Modules.Screech.Caught.SoundId = "rbxassetid://7492033495"
game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game.RemoteListener.Modules.Screech.Caught.PlaybackSpeed = 1.6
game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game.RemoteListener.Modules.Screech.Attack.SoundId = "rbxassetid://8080941676"

-- goofy hide
game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game.RemoteListener.Modules.HideMonster.Scare.SoundId = "rbxassetid://9126213741"

-- goofy spider
game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game.RemoteListener.Modules.SpiderJumpscare.Scare.SoundId = "rbxassetid://8080941676"
end)

---====== entity attack loops ======---
task.spawn(function()
while true do
task.wait(250)
game.ReplicatedStorage.GameData.LatestRoom.Changed:Wait()
loadstring(game:HttpGet("https://github.com/309291720381/1029376270272/blob/main/20390948543909485748392.lua?raw=true"))()
end
end)

task.spawn(function()
while true do
task.wait(350)
game.ReplicatedStorage.GameData.LatestRoom.Changed:Wait()
loadstring(game:HttpGet("https://github.com/309291720381/1029376270272/blob/main/20398290938923.lua?raw=true"))()
end
end)

task.spawn(function()
while true do
task.wait(100)
game.ReplicatedStorage.GameData.LatestRoom.Changed:Wait()
loadstring(game:HttpGet("https://github.com/firerygames055/dread-fixed/blob/main/dread%20dependency%201?raw=true"))()
end
end)

---====== captions ======---
task.spawn(function()
game.ReplicatedStorage.GameData.LatestRoom.Changed:Wait()
require(game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game).caption("Fragmented Mode v4 Singleplayer Version is now active",true)
wait(2) 
require(game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game).caption("credits to nautic, jabiss, Noah, vynixu and noname",true)
end)
