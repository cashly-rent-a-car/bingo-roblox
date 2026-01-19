--[[
    GameManager.lua
    Gerenciador principal do jogo - sorteio, validação, controle de partida

    Projeto: Bingo Brasil
    Versão: 1.0

    IMPORTANTE: Este código roda apenas no SERVIDOR para segurança.
    Toda validação de BINGO é feita aqui.
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")

-- Módulos
local BingoCard = require(ReplicatedStorage.Shared.Modules.BingoCard)

local GameManager = {}
GameManager.__index = GameManager

-- Criar nova instância de jogo
function GameManager.new(roomId, settings)
    local self = setmetatable({}, GameManager)

    self.roomId = roomId
    self.settings = settings or {
        winCondition = "any",      -- any, line, column, diagonal, corners, full
        drawInterval = 5,          -- segundos entre sorteios
        maxPlayers = 50,
    }

    self.players = {}              -- [userId] = { name, cards, ... }
    self.drawnBalls = {}           -- Lista de bolas já sorteadas
    self.availableBalls = {}       -- Bolas disponíveis para sorteio
    self.currentBall = nil
    self.isRunning = false
    self.phase = "waiting"         -- waiting, playing, ended

    -- Inicializa bolas disponíveis (1-75)
    for i = 1, 75 do
        table.insert(self.availableBalls, i)
    end

    return self
end

-- Adiciona jogador à partida
function GameManager:addPlayer(player, numCards)
    numCards = math.min(numCards or 1, 4) -- Máximo 4 cartelas

    local playerData = {
        userId = player.UserId,
        name = player.Name,
        cards = {},
        isConnected = true,
    }

    -- Gera cartelas
    for i = 1, numCards do
        table.insert(playerData.cards, BingoCard.generate())
    end

    self.players[player.UserId] = playerData

    return playerData.cards
end

-- Remove jogador
function GameManager:removePlayer(player)
    if self.players[player.UserId] then
        self.players[player.UserId].isConnected = false
    end
end

-- Sorteia próxima bola
function GameManager:drawBall()
    if #self.availableBalls == 0 then
        self:endGame("no_balls")
        return nil
    end

    local index = math.random(1, #self.availableBalls)
    local ball = self.availableBalls[index]
    table.remove(self.availableBalls, index)

    self.currentBall = ball
    table.insert(self.drawnBalls, ball)

    return {
        ball = ball,
        call = BingoCard.formatCall(ball),
        letter = BingoCard.getColumnLetter(ball),
        history = self.drawnBalls,
        remaining = #self.availableBalls,
    }
end

-- Inicia loop de sorteio
function GameManager:start()
    if self.isRunning then return end

    self.isRunning = true
    self.phase = "playing"

    task.spawn(function()
        while self.isRunning do
            -- Countdown
            for i = self.settings.drawInterval, 1, -1 do
                if not self.isRunning then break end
                -- TODO: Broadcast countdown para clientes
                task.wait(1)
            end

            if self.isRunning then
                local ballData = self:drawBall()
                if ballData then
                    -- TODO: Broadcast bola sorteada para clientes
                    print(string.format("[GameManager] Sorteado: %s", ballData.call))
                end
            end
        end
    end)
end

-- Para o jogo
function GameManager:stop()
    self.isRunning = false
end

-- Valida tentativa de BINGO
function GameManager:validateBingo(player, cardIndex)
    local playerData = self.players[player.UserId]
    if not playerData then
        return false, "player_not_found"
    end

    local card = playerData.cards[cardIndex]
    if not card then
        return false, "card_not_found"
    end

    -- Verifica se todos números marcados foram realmente sorteados
    for col = 1, 5 do
        for row = 1, 5 do
            if card.marked[col][row] then
                local number = card.grid[col][row]
                if number ~= "FREE" then
                    local found = false
                    for _, drawn in ipairs(self.drawnBalls) do
                        if drawn == number then
                            found = true
                            break
                        end
                    end
                    if not found then
                        return false, "invalid_mark"
                    end
                end
            end
        end
    end

    -- Verifica padrão de vitória
    local isWin = BingoCard.checkWin(card, self.settings.winCondition)

    if isWin then
        return true, "bingo"
    else
        return false, "no_bingo"
    end
end

-- Marca número na cartela do jogador (validação server-side)
function GameManager:markNumber(player, cardIndex, number)
    local playerData = self.players[player.UserId]
    if not playerData then
        return false, "player_not_found"
    end

    local card = playerData.cards[cardIndex]
    if not card then
        return false, "card_not_found"
    end

    -- Verifica se número foi sorteado
    local wasDrawn = false
    for _, drawn in ipairs(self.drawnBalls) do
        if drawn == number then
            wasDrawn = true
            break
        end
    end

    if not wasDrawn then
        return false, "number_not_drawn"
    end

    -- Encontra e marca o número
    local found, col, row = BingoCard.hasNumber(card, number)
    if found then
        BingoCard.mark(card, col, row)
        return true, "marked"
    end

    return false, "number_not_in_card"
end

-- Declara vencedor e encerra jogo
function GameManager:declareWinner(player)
    self:stop()
    self.phase = "ended"

    local result = {
        winner = player.Name,
        winnerId = player.UserId,
        totalBalls = #self.drawnBalls,
    }

    -- TODO: Broadcast vitória para todos
    -- TODO: Distribuir recompensas

    print(string.format(
        "[GameManager] BINGO! %s venceu com %d bolas sorteadas!",
        result.winner,
        result.totalBalls
    ))

    return result
end

-- Finaliza jogo sem vencedor
function GameManager:endGame(reason)
    self:stop()
    self.phase = "ended"

    print(string.format("[GameManager] Jogo encerrado: %s", reason))
end

-- Retorna estado atual do jogo
function GameManager:getState()
    return {
        roomId = self.roomId,
        phase = self.phase,
        currentBall = self.currentBall,
        drawnBalls = self.drawnBalls,
        playerCount = self:getPlayerCount(),
        isRunning = self.isRunning,
    }
end

-- Conta jogadores conectados
function GameManager:getPlayerCount()
    local count = 0
    for _, playerData in pairs(self.players) do
        if playerData.isConnected then
            count = count + 1
        end
    end
    return count
end

return GameManager
