--[[
    DesignTokens.lua
    Tokens de design centralizados para UI consistente

    Projeto: Bingo Brasil
    Versão: 1.0
]]

local DesignTokens = {
    -- Cores principais
    colors = {
        -- Primárias (verde Brasil)
        primary = Color3.fromHex("#00A86B"),
        primaryHover = Color3.fromHex("#006B3F"),
        primaryLight = Color3.fromHex("#4ADE80"),

        -- Secundárias
        secondary = Color3.fromHex("#1E90FF"),    -- Azul
        accent = Color3.fromHex("#FFD700"),       -- Amarelo/Dourado

        -- Feedback
        success = Color3.fromHex("#10B981"),
        error = Color3.fromHex("#E63946"),
        warning = Color3.fromHex("#F59E0B"),

        -- Neutras
        background = Color3.fromHex("#FAFAFA"),
        backgroundDark = Color3.fromHex("#1A1A2E"),
        surface = Color3.fromHex("#FFFFFF"),
        surfaceDark = Color3.fromHex("#2D2D44"),

        -- Texto
        textPrimary = Color3.fromHex("#1F2937"),
        textSecondary = Color3.fromHex("#6B7280"),
        textOnPrimary = Color3.fromHex("#FFFFFF"),
        textMuted = Color3.fromHex("#9CA3AF"),

        -- Cartela
        cardBackground = Color3.fromHex("#FFFFFF"),
        cardBorder = Color3.fromHex("#E5E7EB"),
        cellDefault = Color3.fromHex("#F9FAFB"),
        cellMarked = Color3.fromHex("#00A86B"),
        cellFree = Color3.fromHex("#FFD700"),
    },

    -- Espaçamentos (em pixels)
    spacing = {
        xs = 4,
        sm = 8,
        md = 16,
        lg = 24,
        xl = 32,
        xxl = 48,
    },

    -- Border radius
    radius = {
        sm = UDim.new(0, 4),
        md = UDim.new(0, 8),
        lg = UDim.new(0, 16),
        xl = UDim.new(0, 24),
        full = UDim.new(0.5, 0), -- Circular
    },

    -- Tipografia
    typography = {
        title = {
            size = 32,
            weight = Enum.FontWeight.Bold,
            font = Enum.Font.GothamBold,
        },
        subtitle = {
            size = 24,
            weight = Enum.FontWeight.SemiBold,
            font = Enum.Font.GothamSemibold,
        },
        body = {
            size = 16,
            weight = Enum.FontWeight.Regular,
            font = Enum.Font.Gotham,
        },
        caption = {
            size = 12,
            weight = Enum.FontWeight.Regular,
            font = Enum.Font.Gotham,
        },
        bingoNumber = {
            size = 28,
            weight = Enum.FontWeight.Bold,
            font = Enum.Font.GothamBold,
        },
    },

    -- Animações
    animation = {
        fast = 0.15,
        normal = 0.25,
        slow = 0.4,
        easing = Enum.EasingStyle.Quart,
        easingDirection = Enum.EasingDirection.Out,
    },

    -- Tamanhos de componentes
    sizes = {
        -- Cartela
        cardCell = UDim2.fromOffset(60, 60),
        cardCellMobile = UDim2.fromOffset(50, 50),
        cardGap = 4,

        -- Botões
        buttonHeight = 48,
        buttonHeightSmall = 36,

        -- Bola sorteada
        ballSize = 80,
        ballSizeMini = 40,

        -- Header/Footer
        headerHeight = 60,
        footerHeight = 80,
    },

    -- Z-Index
    zIndex = {
        background = 1,
        content = 10,
        overlay = 100,
        modal = 1000,
        notification = 10000,
    },
}

-- Função helper para criar TweenInfo
function DesignTokens.getTweenInfo(speed)
    speed = speed or "normal"
    local duration = DesignTokens.animation[speed] or DesignTokens.animation.normal

    return TweenInfo.new(
        duration,
        DesignTokens.animation.easing,
        DesignTokens.animation.easingDirection
    )
end

return DesignTokens
