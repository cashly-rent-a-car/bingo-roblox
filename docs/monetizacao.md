# Monetização - Bingo Brasil

## Estratégia

**Abordagem:** Baixo risco P2W (Pay-to-Win)
- Conveniências que não garantem vitória
- Cosméticos sem vantagem competitiva
- Sem alteração de probabilidades

## Fontes de Receita

### 1. Game Passes (Compra Única)

| Game Pass | Preço | Benefício | Target |
|-----------|-------|-----------|--------|
| **Multi-Cartela** | 149 Robux (~R$9) | Até 4 cartelas simultâneas | Jogadores competitivos |
| **Auto-Mark** | 249 Robux (~R$15) | Marca números automaticamente | Casual, público 30+ |

#### Multi-Cartela
- Sem Game Pass: 1 cartela
- Com Game Pass: até 4 cartelas
- Mais chances, mas não garante vitória
- Exige mais atenção do jogador

#### Auto-Mark
- Marca automaticamente números sorteados
- Útil para quem joga relaxado
- Não dá vantagem se jogador estiver atento

### 2. Developer Products (Consumíveis)

| Pack | Preço | Gems | Bônus |
|------|-------|------|-------|
| Pack S | 49 Robux | 500 | - |
| Pack M | 149 Robux | 1,800 | +20% |
| Pack L | 299 Robux | 4,000 | +33% |
| Pack XL | 499 Robux | 8,000 | +60% |

### 3. Loja de Cosméticos (Gems)

#### Marcadores
| Item | Preço | Raridade |
|------|-------|----------|
| Estrela | 100 gems | Comum |
| Coração | 100 gems | Comum |
| Emoji Feliz | 150 gems | Comum |
| Diamante | 300 gems | Raro |
| Coroa | 500 gems | Épico |
| Arco-íris (animado) | 800 gems | Lendário |
| Neon (brilha) | 1000 gems | Lendário |

#### Temas de Cartela
| Item | Preço | Raridade |
|------|-------|----------|
| Praia | 300 gems | Comum |
| Futebol | 400 gems | Comum |
| Festa Junina | 500 gems | Raro |
| Carnaval | 500 gems | Raro |
| Neon Cyberpunk | 800 gems | Épico |
| Floresta Amazônica | 1000 gems | Lendário |

#### Vozes do Sorteio
| Item | Preço | Raridade |
|------|-------|----------|
| Carioca | 500 gems | Raro |
| Baiano | 500 gems | Raro |
| Mineiro | 500 gems | Raro |
| Gaúcho | 500 gems | Raro |
| Paulistano | 500 gems | Raro |
| Robô | 800 gems | Épico |
| Narrador de Futebol | 1000 gems | Lendário |

#### Mascotes/Pets
| Item | Preço | Raridade |
|------|-------|----------|
| Tucano | 1000 gems | Raro |
| Capivara | 1500 gems | Épico |
| Tatu-Bola | 1500 gems | Épico |
| Arara Azul | 2000 gems | Lendário |
| Boto Rosa | 2500 gems | Lendário |
| Onça Pintada | 3000 gems | Lendário |

#### Emotes
| Item | Preço |
|------|-------|
| Básicos (pacote 5) | 50 gems |
| Dança Samba | 100 gems |
| Comemoração | 100 gems |
| Triste | 75 gems |
| Surpreso | 75 gems |

#### Efeitos de Vitória
| Item | Preço |
|------|-------|
| Confete | 200 gems |
| Fogos de Artifício | 400 gems |
| Chuva de Gems | 600 gems |
| Explosão de Cores | 800 gems |

## Economia de Gems

### Fontes Gratuitas (F2P)

| Ação | Gems | Frequência |
|------|------|------------|
| Primeira vitória do dia | 50 | Diária |
| Jogar 5 partidas | 25 | Diária |
| Vitória | 10-30 | Por jogo |
| Participação | 5 | Por jogo |
| Login diário | 10-100 | Streak crescente |
| Achievements | 50-500 | Uma vez |

### Streak de Login

| Dia | Gems |
|-----|------|
| 1 | 10 |
| 2 | 15 |
| 3 | 20 |
| 4 | 25 |
| 5 | 30 |
| 6 | 40 |
| 7 | 100 |

*Reinicia após dia 7*

### Balanceamento

**Tempo para comprar item Épico (800 gems) F2P:**
- Jogando 5 partidas/dia: ~2-3 semanas
- Incentiva compra, mas não força

**Conversão Robux → Gems:**
- 1 Robux ≈ 10 gems (Pack S)
- 1 Robux ≈ 16 gems (Pack XL com bônus)

## IDs de Produtos (Roblox)

```lua
-- Game Passes (criar no Roblox Creator Dashboard)
local GAME_PASSES = {
    MultiCard = 0,    -- Substituir pelo ID real
    AutoMark = 0,     -- Substituir pelo ID real
}

-- Developer Products
local DEV_PRODUCTS = {
    GemPackS = 0,     -- 500 gems
    GemPackM = 0,     -- 1800 gems
    GemPackL = 0,     -- 4000 gems
    GemPackXL = 0,    -- 8000 gems
}
```

## Implementação

### Verificar Game Pass
```lua
local MarketplaceService = game:GetService("MarketplaceService")

function hasGamePass(player, passId)
    local success, hasPass = pcall(function()
        return MarketplaceService:UserOwnsGamePassAsync(player.UserId, passId)
    end)
    return success and hasPass
end
```

### Processar Compra de Gems
```lua
MarketplaceService.ProcessReceipt = function(receiptInfo)
    local player = Players:GetPlayerByUserId(receiptInfo.PlayerId)
    if not player then return Enum.ProductPurchaseDecision.NotProcessedYet end

    local productId = receiptInfo.ProductId
    local gemsToAdd = DEV_PRODUCTS_GEMS[productId]

    if gemsToAdd then
        -- Adicionar gems ao jogador
        DataManager:addGems(player, gemsToAdd)
        return Enum.ProductPurchaseDecision.PurchaseGranted
    end

    return Enum.ProductPurchaseDecision.NotProcessedYet
end
```

## Métricas Alvo

| Métrica | Meta Ano 1 |
|---------|------------|
| Conversão (payers) | 5% |
| ARPPU | $10 |
| LTV | $25 |

## O Que NÃO Fazer

- ❌ Vender números "mais prováveis"
- ❌ Vender preview de próximas bolas
- ❌ Vender boost de probabilidade
- ❌ Criar sistema que force compra para jogar
- ❌ Preços abusivos em itens essenciais
