--[[
    BingoCard.lua
    Módulo para geração e verificação de cartelas de bingo

    Projeto: Bingo Brasil
    Versão: 1.0
]]

local BingoCard = {}

-- Ranges por coluna (B-I-N-G-O)
local COLUMN_RANGES = {
    B = {1, 15},
    I = {16, 30},
    N = {31, 45},
    G = {46, 60},
    O = {61, 75},
}

local COLUMNS = {"B", "I", "N", "G", "O"}

-- Gera números únicos em um range
local function getUniqueNumbers(min, max, count)
    local numbers = {}
    local available = {}

    for i = min, max do
        table.insert(available, i)
    end

    for i = 1, count do
        local index = math.random(1, #available)
        table.insert(numbers, available[index])
        table.remove(available, index)
    end

    return numbers
end

-- Gera uma nova cartela
function BingoCard.generate()
    local card = {
        grid = {},      -- 5x5 de números
        marked = {},    -- 5x5 de booleans
        id = game:GetService("HttpService"):GenerateGUID(false)
    }

    -- Gera cada coluna
    for colIndex, letter in ipairs(COLUMNS) do
        local range = COLUMN_RANGES[letter]
        local numbers = getUniqueNumbers(range[1], range[2], 5)

        card.grid[colIndex] = numbers
        card.marked[colIndex] = {false, false, false, false, false}
    end

    -- Centro é FREE (coluna N, linha 3)
    card.grid[3][3] = "FREE"
    card.marked[3][3] = true

    return card
end

-- Verifica se número existe na cartela
function BingoCard.hasNumber(card, number)
    for col = 1, 5 do
        for row = 1, 5 do
            if card.grid[col][row] == number then
                return true, col, row
            end
        end
    end
    return false, nil, nil
end

-- Marca um número
function BingoCard.mark(card, col, row)
    if card.marked[col][row] then
        return false -- Já marcado
    end
    card.marked[col][row] = true
    return true
end

-- Verifica condições de vitória
function BingoCard.checkWin(card, winCondition)
    local checks = {
        -- Linhas horizontais
        line = function()
            for row = 1, 5 do
                local complete = true
                for col = 1, 5 do
                    if not card.marked[col][row] then
                        complete = false
                        break
                    end
                end
                if complete then return true end
            end
            return false
        end,

        -- Colunas verticais
        column = function()
            for col = 1, 5 do
                local complete = true
                for row = 1, 5 do
                    if not card.marked[col][row] then
                        complete = false
                        break
                    end
                end
                if complete then return true end
            end
            return false
        end,

        -- Diagonais
        diagonal = function()
            -- Diagonal principal
            local diag1 = true
            for i = 1, 5 do
                if not card.marked[i][i] then
                    diag1 = false
                    break
                end
            end
            if diag1 then return true end

            -- Diagonal secundária
            local diag2 = true
            for i = 1, 5 do
                if not card.marked[i][6-i] then
                    diag2 = false
                    break
                end
            end
            return diag2
        end,

        -- Quatro cantos
        corners = function()
            return card.marked[1][1] and card.marked[5][1]
               and card.marked[1][5] and card.marked[5][5]
        end,

        -- Cartela cheia
        full = function()
            for col = 1, 5 do
                for row = 1, 5 do
                    if not card.marked[col][row] then
                        return false
                    end
                end
            end
            return true
        end,
    }

    -- "any" = linha, coluna ou diagonal
    if winCondition == "any" then
        return checks.line() or checks.column() or checks.diagonal()
    end

    return checks[winCondition] and checks[winCondition]() or false
end

-- Retorna letra da coluna baseado no número
function BingoCard.getColumnLetter(number)
    if number <= 15 then return "B"
    elseif number <= 30 then return "I"
    elseif number <= 45 then return "N"
    elseif number <= 60 then return "G"
    else return "O"
    end
end

-- Formata número para chamada (ex: 12 -> "B-12")
function BingoCard.formatCall(number)
    return BingoCard.getColumnLetter(number) .. "-" .. number
end

return BingoCard
