--[[
    RemoteEvents/init.lua
    Cria e exporta todos os RemoteEvents do jogo

    Projeto: Bingo Brasil

    Uso:
    - Server: Events.MarkNumber.OnServerEvent:Connect(...)
    - Client: Events.MarkNumber:FireServer(...)
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local RemoteEvents = {}

-- Lista de eventos do jogo
local eventNames = {
    -- Jogo
    "JoinRoom",         -- Cliente quer entrar numa sala
    "LeaveRoom",        -- Cliente quer sair da sala
    "StartGame",        -- Host inicia o jogo

    -- Cartela
    "RequestCards",     -- Cliente pede suas cartelas
    "CardsReady",       -- Servidor envia cartelas
    "MarkNumber",       -- Cliente marca número
    "MarkResult",       -- Servidor confirma marcação

    -- Bingo
    "ClaimBingo",       -- Cliente clama BINGO
    "BingoResult",      -- Servidor valida BINGO

    -- Sorteio
    "BallDrawn",        -- Servidor anuncia bola sorteada
    "Countdown",        -- Servidor envia countdown

    -- Fim de jogo
    "GameEnd",          -- Servidor anuncia fim do jogo
    "GameResult",       -- Servidor envia resultados

    -- Chat/Social
    "SendEmote",        -- Cliente envia emote
    "EmoteReceived",    -- Servidor broadcast emote
    "SendChat",         -- Cliente envia mensagem
    "ChatReceived",     -- Servidor broadcast mensagem
}

-- Cria os RemoteEvents
for _, eventName in ipairs(eventNames) do
    local event = Instance.new("RemoteEvent")
    event.Name = eventName
    event.Parent = script
    RemoteEvents[eventName] = event
end

-- Cria RemoteFunctions para requests síncronos
local functionNames = {
    "GetPlayerData",    -- Cliente pede seus dados
    "GetRoomList",      -- Cliente pede lista de salas
}

for _, funcName in ipairs(functionNames) do
    local func = Instance.new("RemoteFunction")
    func.Name = funcName
    func.Parent = script
    RemoteEvents[funcName] = func
end

return RemoteEvents
