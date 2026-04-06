local player = game.Players.LocalPlayer

local HEAL_THRESHOLD = 81
local CHECK_DELAY = 0.2
local HEAL_COOLDOWN = 1
local BLOODFRUIT_SLOT = 1
local BYTE_NET = game:GetService("ReplicatedStorage"):WaitForChild("ByteNetReliable")

local lastHealTime = 0

local function setupCharacter(character)
    local humanoid = character:WaitForChild("Humanoid")
    while character.Parent and humanoid.Health > 0 do
        if humanoid.Health < HEAL_THRESHOLD and (tick()
            local slotByte = BLOODFRUIT_SLOT
            local packet = string.char(0x00, 0x31, slotByte, 0x00)
            
            BYTE_NET:FireServer(packet)
            lastHealTime = tick()
        end
        task.wait(CHECK_DELAY)
    end
end

if player.Character then
    setupCharacter(player.Character)
end
player.CharacterAdded:Connect(setupCharacter)
