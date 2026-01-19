# Segurança Roblox - Bingo Brasil

## Regra Fundamental

```
╔════════════════════════════════════════════════════════════╗
║                                                            ║
║   NUNCA CONFIE NO CLIENTE                                  ║
║                                                            ║
║   Todo dado vindo do cliente pode ser HACKEADO.            ║
║   Toda validação DEVE acontecer no servidor.               ║
║                                                            ║
╚════════════════════════════════════════════════════════════╝
```

## Server vs Client

### SERVER (Seguro)
```lua
-- ServerScriptService/ - Código que APENAS o servidor executa
-- O cliente NÃO consegue ver ou modificar

Responsabilidades:
✓ Sorteio de números
✓ Validação de BINGO
✓ Validação de marcação
✓ Gerenciamento de Gems/dados
✓ Compras e transações
✓ Anti-cheat
✓ Salvar/carregar dados (DataStore)
```

### CLIENT (Não Confiável)
```lua
-- StarterPlayerScripts/ - Código que roda no computador do jogador
-- PODE ser modificado por hackers

Responsabilidades:
✓ Interface (UI)
✓ Efeitos visuais
✓ Sons
✓ Animações
✓ Input do jogador
✗ NÃO processar lógica de jogo
✗ NÃO validar dados
✗ NÃO confiar em nada que vier do cliente
```

## Exemplos de Vulnerabilidades

### ❌ ERRADO: Confiar no cliente

```lua
-- CLIENT
local function comprarItem(itemId)
    -- Jogador escolhe quantas gems gastar
    local preco = 100
    RemoteEvent:FireServer("comprar", itemId, preco)
end

-- SERVER
RemoteEvent.OnServerEvent:Connect(function(player, acao, itemId, preco)
    if acao == "comprar" then
        player.Gems -= preco  -- HACK! Cliente pode enviar preco = 0
        darItem(player, itemId)
    end
end)
```

### ✅ CERTO: Validar no servidor

```lua
-- Tabela de preços NO SERVIDOR (cliente não acessa)
local PRECOS = {
    marcador_estrela = 100,
    tema_carnaval = 500,
}

-- CLIENT
local function comprarItem(itemId)
    RemoteEvent:FireServer("comprar", itemId)  -- Só envia o ID
end

-- SERVER
RemoteEvent.OnServerEvent:Connect(function(player, acao, itemId)
    if acao == "comprar" then
        local preco = PRECOS[itemId]  -- Servidor define o preço
        if not preco then return end  -- Item não existe

        if player.Gems >= preco then
            player.Gems -= preco
            darItem(player, itemId)
        end
    end
end)
```

## Validações Obrigatórias

### Marcação de Número
```lua
function GameManager:markNumber(player, cardIndex, number)
    -- 1. Jogador existe na partida?
    local playerData = self.players[player.UserId]
    if not playerData then return false end

    -- 2. Cartela existe?
    local card = playerData.cards[cardIndex]
    if not card then return false end

    -- 3. Número foi sorteado?
    local wasDrawn = table.find(self.drawnBalls, number)
    if not wasDrawn then return false end

    -- 4. Número existe na cartela?
    local found, col, row = BingoCard.hasNumber(card, number)
    if not found then return false end

    -- 5. Já está marcado?
    if card.marked[col][row] then return false end

    -- Tudo OK, marcar
    card.marked[col][row] = true
    return true
end
```

### Validação de BINGO
```lua
function GameManager:validateBingo(player, cardIndex)
    -- 1. Recalcular toda a cartela no servidor
    -- 2. Verificar se TODOS números marcados foram sorteados
    -- 3. Verificar padrão de vitória
    -- 4. NÃO confiar no estado que o cliente enviou
end
```

## Rate Limiting

```lua
-- Prevenir spam de requests
local lastRequest = {}
local COOLDOWN = 0.1  -- 100ms entre requests

RemoteEvent.OnServerEvent:Connect(function(player, ...)
    local now = tick()
    local last = lastRequest[player.UserId] or 0

    if now - last < COOLDOWN then
        return  -- Ignorar request (muito rápido)
    end

    lastRequest[player.UserId] = now
    -- Processar request...
end)
```

## Checklist de Segurança

### Antes de cada RemoteEvent
- [ ] Validar que o jogador pode fazer essa ação?
- [ ] Validar todos os parâmetros recebidos?
- [ ] Usar rate limiting?
- [ ] Valores numéricos estão no range esperado?
- [ ] Strings estão sanitizadas?

### Dados do Jogador
- [ ] Gems só são modificadas no servidor?
- [ ] Compras são validadas contra tabela de preços do servidor?
- [ ] DataStore usa pcall para tratar erros?

### Gameplay
- [ ] Sorteio acontece apenas no servidor?
- [ ] Validação de BINGO recalcula tudo no servidor?
- [ ] Cliente não pode forçar vitória?

## Anti-Cheat Básico

```lua
-- Detectar velocidade impossível de marcação
local marcacoesPorSegundo = {}

function contarMarcacao(player)
    local userId visão = player.UserId
    local agora = tick()

    marcacoesPorSegundo[userId] = marcacoesPorSegundo[userId] or {}
    local historico = marcacoesPorSegundo[userId]

    -- Limpar histórico antigo (mais de 1 segundo)
    for i = #historico, 1, -1 do
        if agora - historico[i] > 1 then
            table.remove(historico, i)
        end
    end

    table.insert(historico, agora)

    -- Mais de 10 marcações por segundo = suspeito
    if #historico > 10 then
        warn("Possível hack detectado:", player.Name)
        -- Tomar ação (kick, ban temporário, etc)
    end
end
```
