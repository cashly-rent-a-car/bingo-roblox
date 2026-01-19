--[[
    init.client.lua
    Script principal do cliente - ponto de entrada

    Projeto: Bingo Brasil
    Versão: 1.0

    Este script:
    1. Inicializa os controladores do cliente
    2. Conecta aos eventos do servidor
    3. Gerencia UI e interações
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer

-- Aguarda módulos carregarem
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Modules = Shared:WaitForChild("Modules")
local Events = Shared:WaitForChild("RemoteEvents")

-- Importa módulos
local DesignTokens = require(Modules:WaitForChild("DesignTokens"))
local CardController = require(script.Parent:WaitForChild("CardController"))

print("[Client] Bingo Brasil - Iniciando cliente...")

-- Estado do cliente
local ClientState = {
    cards = {},
    currentBall = nil,
    drawnBalls = {},
    inRoom = false,
    cardController = nil,
}

-- === INICIALIZAÇÃO ===

-- Cria controlador de cartelas
ClientState.cardController = CardController.new()

-- === EVENT HANDLERS ===

-- Recebe cartelas do servidor
Events.CardsReady.OnClientEvent:Connect(function(cards)
    print(string.format("[Client] Recebeu %d cartela(s)", #cards))

    ClientState.cards = cards
    ClientState.inRoom = true
    ClientState.cardController:initialize(cards)

    -- Debug: mostra primeira cartela no console
    if #cards > 0 then
        local card = cards[1]
        print("[Client] Cartela 1:")
        print("  B    I    N    G    O")
        for row = 1, 5 do
            local line = ""
            for col = 1, 5 do
                local num = card.grid[col][row]
                if num == "FREE" then
                    line = line .. " FREE"
                else
                    line = line .. string.format(" %3d ", num)
                end
            end
            print(line)
        end
    end
end)

-- Bola sorteada
Events.BallDrawn.OnClientEvent:Connect(function(ballData)
    print(string.format("[Client] Bola sorteada: %s", ballData.call))

    ClientState.currentBall = ballData.ball
    ClientState.drawnBalls = ballData.history

    -- Atualiza UI
    ClientState.cardController:onBallDrawn(ballData)
end)

-- Countdown para próxima bola
Events.Countdown.OnClientEvent:Connect(function(seconds)
    -- TODO: Mostrar countdown na UI
    -- print(string.format("[Client] Próxima bola em: %d", seconds))
end)

-- Resultado de marcação
Events.MarkResult.OnClientEvent:Connect(function(result)
    if result.success then
        print(string.format("[Client] Número %d marcado!", result.number))
    else
        warn(string.format("[Client] Erro ao marcar: %s", result.reason))
    end
end)

-- Resultado de BINGO
Events.BingoResult.OnClientEvent:Connect(function(result)
    if not result.success then
        warn(string.format("[Client] BINGO inválido: %s", result.reason))
        -- TODO: Mostrar feedback visual de erro
    end
end)

-- Fim de jogo
Events.GameEnd.OnClientEvent:Connect(function(result)
    print("[Client] === JOGO ENCERRADO ===")
    print(string.format("[Client] Vencedor: %s", result.winner))
    print(string.format("[Client] Total de bolas: %d", result.totalBalls))

    -- TODO: Mostrar tela de resultado
end)

-- === FUNÇÕES PÚBLICAS ===

-- Marca número (chamado pela UI)
function ClientState:markNumber(cardIndex, number)
    Events.MarkNumber:FireServer(cardIndex, number)
end

-- Clama BINGO (chamado pela UI)
function ClientState:claimBingo(cardIndex)
    Events.ClaimBingo:FireServer(cardIndex)
end

-- Entra em sala
function ClientState:joinRoom(roomId)
    Events.JoinRoom:FireServer(roomId)
end

-- Inicia jogo (debug)
function ClientState:startGame()
    Events.StartGame:FireServer()
end

-- === AUTO JOIN PARA TESTE ===

-- Entra automaticamente na sala de teste
task.wait(1)  -- Aguarda servidor estar pronto
print("[Client] Entrando na sala de teste...")
ClientState:joinRoom("test_room")

print("[Client] Bingo Brasil - Cliente pronto!")
print("[Client] Use ClientState:startGame() para iniciar o jogo")

-- Expõe estado para debug (remover em produção)
_G.BingoBrasil = ClientState

return ClientState
