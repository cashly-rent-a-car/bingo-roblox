--[[
    Modules/init.lua
    Índice de módulos compartilhados

    Projeto: Bingo Brasil
]]

local Modules = {}

-- Lazy loading dos módulos
function Modules:Get(moduleName)
    if not self[moduleName] then
        self[moduleName] = require(script:WaitForChild(moduleName))
    end
    return self[moduleName]
end

-- Atalhos para módulos principais
Modules.BingoCard = script:WaitForChild("BingoCard")
Modules.DesignTokens = script:WaitForChild("DesignTokens")

return Modules
