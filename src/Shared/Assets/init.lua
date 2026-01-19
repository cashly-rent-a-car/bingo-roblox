--[[
    Assets/init.lua
    Referências para assets do jogo (sons, imagens, etc)

    Projeto: Bingo Brasil

    Nota: Assets visuais (modelos 3D, imagens) são criados no Roblox Studio.
    Este arquivo contém IDs de assets e configurações.
]]

local Assets = {}

-- IDs de sons (placeholder - substituir por IDs reais após upload)
Assets.Sounds = {
    -- UI
    ButtonClick = "rbxassetid://0",      -- Som de clique em botão
    ButtonHover = "rbxassetid://0",      -- Som de hover

    -- Cartela
    MarkNumber = "rbxassetid://0",       -- Som ao marcar número
    MarkError = "rbxassetid://0",        -- Som de erro ao marcar

    -- Sorteio
    BallDraw = "rbxassetid://0",         -- Som de bola sendo sorteada
    BallAnnounce = "rbxassetid://0",     -- Som de anúncio

    -- Vitória
    BingoWin = "rbxassetid://0",         -- Fanfarra de vitória
    BingoLose = "rbxassetid://0",        -- Som quando outro ganha
    Confetti = "rbxassetid://0",         -- Som de confete

    -- Música
    LobbyMusic = "rbxassetid://0",       -- Música do lobby
    GameMusic = "rbxassetid://0",        -- Música durante jogo
}

-- Configurações de vozes do sorteio
Assets.Voices = {
    default = {
        name = "Padrão",
        prefix = "rbxassetid://",  -- IDs dos áudios de 1-75
    },
    carioca = {
        name = "Carioca",
        prefix = "rbxassetid://",
        price = 500,  -- gems
    },
    mineiro = {
        name = "Mineiro",
        prefix = "rbxassetid://",
        price = 500,
    },
}

-- Imagens/Ícones (placeholder)
Assets.Images = {
    Logo = "rbxassetid://0",
    BingoBall = "rbxassetid://0",
    Marker = "rbxassetid://0",
    GemIcon = "rbxassetid://0",
}

return Assets
