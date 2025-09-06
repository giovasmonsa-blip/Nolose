-- Script para Steal a Brainrot

-- Función para recolección automática de dinero
local function autoCollectCash()
    while true do
        for _, brainrot in pairs(workspace.Brainrots:GetChildren()) do
            if brainrot:IsA("Model") and brainrot:FindFirstChild("Cash") then
                local cash = brainrot.Cash
                cash.CFrame = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame
                wait(0.1)
            end
        end
        wait(1)
    end
end

-- Función para robo automático de Brainrots
local function autoStealBrainrots()
    while true do
        for _, player in pairs(game.Players:GetPlayers()) do
            if player ~= game.Players.LocalPlayer then
                for _, brainrot in pairs(player.Backpack:GetChildren()) do
                    if brainrot:IsA("Tool") and brainrot.Name == "Brainrot" then
                        brainrot.Parent = game.Players.LocalPlayer.Backpack
                        wait(0.1)
                    end
                end
            end
        end
        wait(2)
    end
end

-- Función para bloqueo automático de la base
local function autoLockBase()
    while true do
        if game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild("Base") then
            local base = game.Players.LocalPlayer.Character.Base
            base.Locked = true
        end
        wait(5)
    end
end

-- Ejecutar las funciones
coroutine.wrap(autoCollectCash)()
coroutine.wrap(autoStealBrainrots)()
coroutine.wrap(autoLockBase)()
