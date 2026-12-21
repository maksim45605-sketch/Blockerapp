local MUSIC_ID = "125476440612900"
local SoundService = game:GetService("SoundService")

local old = SoundService:FindFirstChild("StartupMusic")
if old then old:Destroy() end

local sound = Instance.new("Sound")
sound.Name = "StartupMusic"
sound.SoundId = "rbxassetid://" .. MUSIC_ID
sound.Volume = 1
sound.Looped = true
sound.Parent = SoundService

sound:Play()

game:GetService("UserInputService").InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.M then
        if sound.IsPlaying then
            sound:Stop()
        else
            sound:Play()
        end
    end
end)