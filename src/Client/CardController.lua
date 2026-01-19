--[[
    CardController.lua
    Controlador da cartela no cliente - marcação, UI, interações

    Projeto: Bingo Brasil
    Versão: 1.0

    Este script roda no CLIENTE e gerencia:
    - Exibição da cartela
    - Cliques para marcar números
    - Animações visuais
    - Comunicação com servidor
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local SoundService = game:GetService("SoundService")
local Players = game:GetService("Players")

local player = Players.LocalPlayer

-- Módulos
local DesignTokens = require(ReplicatedStorage.Shared.Modules.DesignTokens)

local CardController = {}
CardController.__index = CardController

function CardController.new()
    local self = setmetatable({}, CardController)

    self.cards = {}           -- Cartelas do jogador
    self.cardFrames = {}      -- Referências às UI frames
    self.currentBall = nil
    self.drawnBalls = {}

    return self
end

-- Inicializa com dados do servidor
function CardController:initialize(cardData)
    self.cards = cardData
    -- TODO: Criar UI das cartelas
end

-- Marca número na UI
function CardController:markNumber(cardIndex, col, row, animate)
    local cardFrame = self.cardFrames[cardIndex]
    if not cardFrame then return end

    local cell = cardFrame:FindFirstChild(string.format("Cell_%d_%d", col, row))
    if not cell then return end

    -- Já marcado?
    if cell:GetAttribute("Marked") then return end

    cell:SetAttribute("Marked", true)

    -- Visual
    cell.BackgroundColor3 = DesignTokens.colors.cellMarked
    cell.TextColor3 = DesignTokens.colors.textOnPrimary

    -- Animação
    if animate then
        self:animateMark(cell)
    end

    -- Som
    -- TODO: Tocar som de marcação
end

-- Animação de marcação
function CardController:animateMark(cell)
    local originalSize = cell.Size

    -- Scale down
    local tweenInfo = DesignTokens.getTweenInfo("fast")

    local shrink = TweenService:Create(cell, tweenInfo, {
        Size = originalSize - UDim2.fromScale(0.1, 0.1)
    })

    local grow = TweenService:Create(cell, tweenInfo, {
        Size = originalSize
    })

    shrink:Play()
    shrink.Completed:Connect(function()
        grow:Play()
    end)
end

-- Atualiza com nova bola sorteada
function CardController:onBallDrawn(ballData)
    self.currentBall = ballData.ball
    self.drawnBalls = ballData.history

    -- Destaca número nas cartelas se existir
    for cardIndex, card in ipairs(self.cards) do
        for col = 1, 5 do
            for row = 1, 5 do
                if card.grid[col][row] == ballData.ball then
                    self:highlightCell(cardIndex, col, row)
                end
            end
        end
    end
end

-- Destaca célula que tem o número sorteado
function CardController:highlightCell(cardIndex, col, row)
    local cardFrame = self.cardFrames[cardIndex]
    if not cardFrame then return end

    local cell = cardFrame:FindFirstChild(string.format("Cell_%d_%d", col, row))
    if not cell then return end

    -- Adiciona borda de destaque
    local highlight = Instance.new("UIStroke")
    highlight.Name = "Highlight"
    highlight.Color = DesignTokens.colors.warning
    highlight.Thickness = 3
    highlight.Parent = cell

    -- Remove após 3 segundos
    task.delay(3, function()
        if highlight and highlight.Parent then
            highlight:Destroy()
        end
    end)
end

-- Solicita marcação ao servidor
function CardController:requestMark(cardIndex, number)
    -- TODO: Enviar RemoteEvent para servidor validar
    local Events = ReplicatedStorage:WaitForChild("Shared"):WaitForChild("RemoteEvents")
    -- Events.MarkNumber:FireServer(cardIndex, number)
end

-- Solicita BINGO ao servidor
function CardController:claimBingo(cardIndex)
    -- TODO: Enviar RemoteEvent para servidor validar
    local Events = ReplicatedStorage:WaitForChild("Shared"):WaitForChild("RemoteEvents")
    -- Events.ClaimBingo:FireServer(cardIndex)
end

return CardController
