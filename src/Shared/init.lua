--[[
    Shared/init.lua
    Módulo raiz para ReplicatedStorage.Shared

    Projeto: Bingo Brasil
]]

local Shared = {}

-- Carrega submódulos
Shared.Modules = script:WaitForChild("Modules")
Shared.RemoteEvents = script:WaitForChild("RemoteEvents")
Shared.Assets = script:WaitForChild("Assets")

return Shared
