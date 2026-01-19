--[[
    Main.server.lua
    Script principal do servidor - ponto de entrada

    Projeto: Bingo Brasil
    Versão: 1.0

    Este script:
    1. Inicializa os módulos do servidor
    2. Configura os event listeners
    3. Gerencia conexões de jogadores
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- Aguarda módulos carregarem
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Modules = Shared:WaitForChild("Modules")
local Events = Shared:WaitForChild("RemoteEvents")

-- Importa módulos
local BingoCard = require(Modules:WaitForChild("BingoCard"))
local GameManager = require(script.Parent:WaitForChild("GameManager"))

print("[Server] Bingo Brasil - Iniciando servidor...")

-- Estado global do servidor
local ServerState = {
    rooms = {},           -- [roomId] = GameManager instance
    playerRooms = {},     -- [userId] = roomId
}

-- Cria sala de teste (temporário para MVP)
local testRoom = GameManager.new("test_room", {
    winCondition = "any",
    drawInterval = 5,
    maxPlayers = 50,
})
ServerState.rooms["test_room"] = testRoom

-- === EVENT HANDLERS ===

-- Jogador entra no jogo
Players.PlayerAdded:Connect(function(player)
    print(string.format("[Server] Jogador conectou: %s", player.Name))

    -- TODO: Carregar dados do DataStore
end)

-- Jogador sai do jogo
Players.PlayerRemoving:Connect(function(player)
    print(string.format("[Server] Jogador desconectou: %s", player.Name))

    -- Remove de sala se estiver em uma
    local roomId = ServerState.playerRooms[player.UserId]
    if roomId and ServerState.rooms[roomId] then
        ServerState.rooms[roomId]:removePlayer(player)
    end
    ServerState.playerRooms[player.UserId] = nil

    -- TODO: Salvar dados no DataStore
end)

-- Cliente pede para entrar em sala
Events.JoinRoom.OnServerEvent:Connect(function(player, roomId)
    roomId = roomId or "test_room"  -- Sala padrão para MVP

    local room = ServerState.rooms[roomId]
    if not room then
        warn(string.format("[Server] Sala não encontrada: %s", roomId))
        return
    end

    -- Adiciona jogador e gera cartelas
    local cards = room:addPlayer(player, 1)  -- 1 cartela por padrão
    ServerState.playerRooms[player.UserId] = roomId

    -- Envia cartelas para o cliente
    Events.CardsReady:FireClient(player, cards)

    print(string.format("[Server] %s entrou na sala %s", player.Name, roomId))
end)

-- Cliente solicita cartelas
Events.RequestCards.OnServerEvent:Connect(function(player, numCards)
    local roomId = ServerState.playerRooms[player.UserId]
    if not roomId then
        warn("[Server] Jogador não está em nenhuma sala")
        return
    end

    local room = ServerState.rooms[roomId]
    local playerData = room.players[player.UserId]

    if playerData then
        Events.CardsReady:FireClient(player, playerData.cards)
    end
end)

-- Cliente marca número
Events.MarkNumber.OnServerEvent:Connect(function(player, cardIndex, number)
    local roomId = ServerState.playerRooms[player.UserId]
    if not roomId then return end

    local room = ServerState.rooms[roomId]
    local success, reason = room:markNumber(player, cardIndex, number)

    Events.MarkResult:FireClient(player, {
        success = success,
        reason = reason,
        cardIndex = cardIndex,
        number = number,
    })
end)

-- Cliente clama BINGO
Events.ClaimBingo.OnServerEvent:Connect(function(player, cardIndex)
    local roomId = ServerState.playerRooms[player.UserId]
    if not roomId then return end

    local room = ServerState.rooms[roomId]
    local isValid, reason = room:validateBingo(player, cardIndex)

    if isValid then
        -- Vitória!
        local result = room:declareWinner(player)

        -- Notifica todos os jogadores
        for userId, _ in pairs(room.players) do
            local p = Players:GetPlayerByUserId(userId)
            if p then
                Events.GameEnd:FireClient(p, result)
            end
        end
    else
        -- BINGO inválido
        Events.BingoResult:FireClient(player, {
            success = false,
            reason = reason,
        })
    end
end)

-- === COMANDOS DE TESTE (remover em produção) ===

-- Inicia jogo de teste
Events.StartGame.OnServerEvent:Connect(function(player)
    local roomId = ServerState.playerRooms[player.UserId]
    if not roomId then return end

    local room = ServerState.rooms[roomId]
    room:start()

    print(string.format("[Server] Jogo iniciado na sala %s por %s", roomId, player.Name))
end)

print("[Server] Bingo Brasil - Servidor pronto!")
print("[Server] Sala de teste criada: test_room")
