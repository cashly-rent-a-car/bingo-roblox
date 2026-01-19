# Projeto Bingo Brasil - Documento de Planejamento

> **Status:** Decisões Definidas - Pronto para Desenvolvimento
> **Data:** Janeiro 2026
> **Versão:** 2.0

---

## Decisões Finais (Resumo Executivo)

| Decisão | Escolha |
|---------|---------|
| **Nome do Jogo** | Bingo Brasil |
| **Mercado** | Foco Brasil primeiro |
| **Monetização** | Baixo risco P2W (Multi-cartela + Auto-mark + Cosméticos) |
| **Visual** | Cartoon/Colorido (estilo Adopt Me) |
| **Máx Cartelas** | 4 simultâneas |
| **Sistema de Voz** | Pré-gravado com sotaques regionais |
| **Chat** | Emotes + Chat de texto (filtro Roblox) |

---

## Sumário

1. [Visão Geral do Projeto](#1-visão-geral-do-projeto)
2. [Arquitetura Técnica](#2-arquitetura-técnica)
3. [Estratégia e Modelo de Negócio](#3-estratégia-e-modelo-de-negócio)
4. [Features - Brainstorm](#4-features---brainstorm)
5. [Análise de Competidores](#5-análise-de-competidores)
6. [Roadmap](#6-roadmap)
7. [Recursos e Ferramentas](#7-recursos-e-ferramentas)
8. [Riscos e Mitigações](#8-riscos-e-mitigações)
9. [Métricas de Sucesso](#9-métricas-de-sucesso)
10. [Pontos de Decisão Pendentes](#10-pontos-de-decisão-pendentes)

---

## 1. Visão Geral do Projeto

### 1.1 Conceito
**Bingo Brasil** - Um jogo de bingo multiplayer na plataforma Roblox, focado no mercado brasileiro, com temas culturais brasileiros (Festa Junina, Carnaval, praia) e monetização através de cosméticos e conveniências (Multi-cartela, Auto-mark).

### 1.2 Proposta de Valor
- **Para jogadores:** Bingo social gratuito, em português, com visual moderno e temas brasileiros
- **Diferencial:** Único bingo com foco nativo em PT-BR no Roblox
- **Timing:** Lançamento alinhado com Data Center SP (early 2026) = baixa latência

### 1.3 Público-Alvo

| Segmento | Perfil | Comportamento |
|----------|--------|---------------|
| **Primário** | Brasileiros 13-25 anos no Roblox | Jogam casual, gastam com cosméticos |
| **Secundário** | Famílias jogando juntas | Pais + filhos, eventos de bingo |
| **Terciário** | Público mais velho (30+) | Prefere pay-to-win/conveniência |

### 1.4 Oportunidade de Mercado

| Métrica | Valor | Fonte |
|---------|-------|-------|
| DAU Roblox Global | 111.8 milhões | Roblox 2025 |
| Brasil no Roblox | #2 maior mercado | Roblox CMO |
| Crescimento BR (4 anos) | +181% | DevForum |
| Gamers no Brasil | 103+ milhões | AllCorrect |
| Bloxy Bingo (concorrente) | 437M visitas, ~6k DAU | Rolimon's |

---

## 2. Arquitetura Técnica

### 2.1 Stack Tecnológico

| Componente | Tecnologia | Notas |
|------------|------------|-------|
| **Linguagem** | Luau (Lua Roblox) | Tipagem opcional, similar a TypeScript |
| **IDE** | Roblox Studio | Editor oficial, gratuito |
| **Networking** | Roblox RemoteEvents | Built-in, sem custo extra |
| **Database** | Roblox DataStore | Persistência built-in |
| **Hosting** | Roblox Cloud | Gratuito, escalável |
| **AI Assistant** | Lux Plugin | Gratuito, específico para Roblox |

### 2.2 Arquitetura do Sistema

```
┌─────────────────────────────────────────────────────────────────┐
│                        ROBLOX CLOUD                              │
├─────────────────────────────────────────────────────────────────┤
│                                                                  │
│   ┌──────────────────────────────────────────────────────────┐  │
│   │                    SERVIDOR (Server)                      │  │
│   ├──────────────────────────────────────────────────────────┤  │
│   │                                                          │  │
│   │   ┌─────────────┐  ┌─────────────┐  ┌─────────────┐     │  │
│   │   │ GameManager │  │ RoomManager │  │ DataManager │     │  │
│   │   │             │  │             │  │             │     │  │
│   │   │ - Sorteio   │  │ - Lobbies   │  │ - Saves     │     │  │
│   │   │ - Validação │  │ - Matchmake │  │ - Leaderbd  │     │  │
│   │   │ - Bingo!    │  │ - Cleanup   │  │ - Purchases │     │  │
│   │   └──────┬──────┘  └──────┬──────┘  └──────┬──────┘     │  │
│   │          │                │                │             │  │
│   │          └────────────────┴────────────────┘             │  │
│   │                          │                               │  │
│   │                   RemoteEvents                           │  │
│   │                          │                               │  │
│   └──────────────────────────┼───────────────────────────────┘  │
│                              │                                   │
│   ┌──────────────────────────┼───────────────────────────────┐  │
│   │                    CLIENTE (Client)                       │  │
│   ├──────────────────────────┼───────────────────────────────┤  │
│   │                          │                               │  │
│   │   ┌─────────────┐  ┌─────────────┐  ┌─────────────┐     │  │
│   │   │     UI      │  │  CardCtrl   │  │   Audio     │     │  │
│   │   │             │  │             │  │             │     │  │
│   │   │ - Cartela   │  │ - Marcar    │  │ - Chamadas  │     │  │
│   │   │ - Shop      │  │ - AutoMark  │  │ - Efeitos   │     │  │
│   │   │ - Settings  │  │ - Preview   │  │ - Música    │     │  │
│   │   └─────────────┘  └─────────────┘  └─────────────┘     │  │
│   │                                                          │  │
│   └──────────────────────────────────────────────────────────┘  │
│                                                                  │
└─────────────────────────────────────────────────────────────────┘
```

### 2.3 Estrutura de Pastas (Roblox Studio)

```
game/
├── ServerScriptService/          # Código servidor (seguro)
│   ├── GameManager.lua           # Lógica principal do bingo
│   ├── RoomManager.lua           # Gerenciamento de salas
│   ├── DataManager.lua           # Saves e compras
│   └── AdminCommands.lua         # Comandos admin
│
├── ReplicatedStorage/            # Compartilhado server/client
│   ├── Modules/
│   │   ├── BingoCard.lua         # Lógica da cartela
│   │   ├── BallDrawer.lua        # Sorteio de bolas
│   │   └── WinChecker.lua        # Verificação de vitória
│   ├── RemoteEvents/             # Comunicação
│   └── Assets/                   # Modelos, sons, etc
│
├── StarterGui/                   # UI do cliente
│   ├── MainMenu.lua
│   ├── GameUI.lua
│   ├── ShopUI.lua
│   └── SettingsUI.lua
│
├── StarterPlayerScripts/         # Scripts do jogador
│   ├── CardController.lua        # Controle da cartela
│   ├── AudioController.lua       # Sons e música
│   └── InputHandler.lua          # Touch/Mouse
│
└── Workspace/                    # Objetos 3D do mundo
    ├── Lobby/
    ├── GameRoom/
    └── Effects/
```

### 2.4 Fluxo de Dados - Partida

```
1. LOBBY
   Player → JoinRoom → Server valida → Adiciona à sala

2. INÍCIO
   Host → StartGame → Server inicia timer → Broadcast para todos

3. SORTEIO
   Server → Sorteia bola → RemoteEvent → Todos clientes recebem
   Client → Exibe animação → Player marca (ou auto-mark)

4. BINGO
   Client → Clama BINGO → Server valida cartela
   Se válido → Broadcast vitória → Distribui prêmios
   Se inválido → Penalidade (cooldown)

5. FIM
   Server → Calcula XP/Gems → Salva dados → Volta ao lobby
```

### 2.5 Modelo de Dados

```lua
-- Player Data (salvo no DataStore)
PlayerData = {
    odld = "user_12345",
    gems = 1500,
    xp = 2400,
    level = 12,

    inventory = {
        markers = {"default", "star", "heart"},
        themes = {"default", "festa_junina"},
        voices = {"default", "carioca"},
    },

    equipped = {
        marker = "star",
        theme = "festa_junina",
        voice = "carioca",
    },

    stats = {
        gamesPlayed = 156,
        wins = 23,
        totalBingos = 31,
        winStreak = 3,
        bestStreak = 7,
    },

    gamePasses = {
        multiCard = true,      -- Até 4 cartelas
        autoMark = false,      -- Marca automático
        vip = true,            -- Badge + bonus
    },

    settings = {
        soundEnabled = true,
        musicVolume = 0.7,
        language = "pt-BR",
    },
}

-- Room State (memória do servidor)
RoomState = {
    roomId = "ABC123",
    hostId = "player_789",
    phase = "playing", -- lobby | playing | ended

    players = {
        ["player_123"] = {
            name = "João",
            cards = { {...}, {...} }, -- Até 6 cartelas
            markedNumbers = { [1] = {5, 12, 33}, [2] = {7, 22} },
            isConnected = true,
        },
    },

    game = {
        drawnBalls = {5, 12, 33, 7, 22, 48},
        currentBall = 48,
        totalBalls = 75,
        winCondition = "line", -- line | full | corners | etc
    },

    settings = {
        maxPlayers = 50,
        autoDrawInterval = 5, -- segundos
        theme = "festa_junina",
    },
}
```

### 2.6 Segurança

| Risco | Mitigação |
|-------|-----------|
| **Exploits/Hacks** | Toda validação no servidor, cliente apenas exibe |
| **Speed hacks** | Timer no servidor, cliente não controla tempo |
| **Falso BINGO** | Servidor recalcula cartela antes de validar |
| **Duplicação de itens** | DataStore com transações atômicas |
| **Bots** | Captcha em compras, rate limiting |

---

## 3. Estratégia e Modelo de Negócio

### 3.1 Posicionamento

```
┌─────────────────────────────────────────────────────────────┐
│                    MAPA DE POSICIONAMENTO                    │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│   Premium ($)                                                │
│       ▲                                                      │
│       │                                                      │
│       │            ┌─────────────────┐                      │
│       │            │  NOSSO BINGO    │                      │
│       │            │  (BR Premium)   │                      │
│       │            └─────────────────┘                      │
│       │                                                      │
│       │    ┌─────────────────┐                              │
│       │    │  Bloxy Bingo    │                              │
│       │    │  (Global)       │                              │
│       │    └─────────────────┘                              │
│       │                                                      │
│   Free ├──────────────────────────────────────────────────► │
│       │   EN only              PT-BR nativo                  │
│       │                                                      │
└───────┴─────────────────────────────────────────────────────┘
```

### 3.2 Modelo de Receita

#### 3.2.1 Game Passes (Compra Única)

| Game Pass | Preço | Benefício | Target |
|-----------|-------|-----------|--------|
| **VIP** | 199 Robux (~R$12) | Badge, +25% gems, emotes exclusivos | Status seekers |
| **Multi-Card** | 149 Robux (~R$9) | Até 4 cartelas simultâneas | Competitivos |
| **Auto-Mark** | 249 Robux (~R$15) | Marca números automaticamente | Público 30+, casual |
| **Ultimate** | 499 Robux (~R$30) | VIP + Multi + Auto + Preview bolas | Whales |

#### 3.2.2 Developer Products (Consumíveis)

| Item | Preço | Quantidade | Uso |
|------|-------|------------|-----|
| Gem Pack S | 49 Robux | 500 gems | Cosméticos básicos |
| Gem Pack M | 149 Robux | 1,800 gems (+20%) | Cosméticos médios |
| Gem Pack L | 299 Robux | 4,000 gems (+33%) | Cosméticos premium |
| Gem Pack XL | 499 Robux | 8,000 gems (+60%) | Whales |

#### 3.2.3 Loja de Cosméticos (Gems)

| Categoria | Itens | Preço (gems) | Exemplo |
|-----------|-------|--------------|---------|
| **Marcadores** | 20+ | 100-500 | Estrela, coração, emoji |
| **Temas de Cartela** | 10+ | 300-1000 | Festa Junina, Carnaval |
| **Vozes** | 8+ | 500-1500 | Carioca, Baiano, Mineiro |
| **Efeitos de Vitória** | 12+ | 200-800 | Confete, fogos, samba |
| **Emotes** | 15+ | 50-200 | Dança, comemoração |
| **Pets/Mascotes** | 10+ | 1000-3000 | Capivara, arara, tucano |

### 3.3 Economia de Gems

#### Fontes Gratuitas (F2P)
| Ação | Gems | Frequência |
|------|------|------------|
| Primeira vitória do dia | 50 | Diária |
| Jogar 5 partidas | 25 | Diária |
| Vitória | 10-30 | Por jogo |
| Participação | 5 | Por jogo |
| Login diário | 10-100 | Streak crescente |
| Achievement | 50-500 | Uma vez |

#### Sink (Onde gastar)
- Cosméticos (permanentes)
- Consumíveis de evento (temporários)
- Apostas sociais entre amigos (gems, não Robux)

### 3.4 Projeção Financeira

#### Cenário Conservador

| Período | DAU | Conversão | ARPPU | Receita/mês |
|---------|-----|-----------|-------|-------------|
| Mês 1-3 | 500 | 2% | $5 | $50 |
| Mês 4-6 | 2,000 | 3% | $6 | $360 |
| Mês 7-12 | 5,000 | 4% | $7 | $1,400 |
| Ano 2 | 15,000 | 5% | $8 | $6,000 |
| Ano 3 | 30,000 | 5% | $10 | $15,000 |

*Nota: Roblox fica com ~70% da receita bruta*

#### Cenário Otimista (Viral BR)

| Período | DAU | Conversão | ARPPU | Receita/mês |
|---------|-----|-----------|-------|-------------|
| Mês 1-3 | 2,000 | 3% | $6 | $360 |
| Mês 4-6 | 15,000 | 4% | $8 | $4,800 |
| Mês 7-12 | 50,000 | 5% | $10 | $25,000 |
| Ano 2 | 100,000 | 6% | $12 | $72,000 |

### 3.5 Estratégia de Marketing

#### Fase 1: Soft Launch (Mês 1-2)
- Apenas amigos e família
- Coletar feedback
- Ajustar balanceamento

#### Fase 2: Comunidade (Mês 3-4)
- Grupo Roblox oficial
- Discord em PT-BR
- Posts no DevForum

#### Fase 3: Influencers (Mês 5-6)
- YouTubers BR de Roblox
- TikTokers de gaming
- Parcerias com streamers

#### Fase 4: Eventos (Ongoing)
- Evento de Festa Junina (Junho)
- Evento de Carnaval (Fevereiro)
- Evento de Natal (Dezembro)
- Eventos temáticos mensais

---

## 4. Features - Brainstorm

> **NOTA:** Esta seção contém todas as ideias discutidas.
> Precisa de validação e priorização antes da implementação.
> Ver [Seção 10: Pontos de Decisão](#10-pontos-de-decisão-pendentes)

### 4.1 Features Core (MVP)

| Feature | Prioridade | Complexidade | Status |
|---------|------------|--------------|--------|
| Cartela 5x5 básica | P0 | Baixa | Planejado |
| Sorteio de bolas | P0 | Baixa | Planejado |
| Marcação manual | P0 | Baixa | Planejado |
| Verificação de BINGO | P0 | Média | Planejado |
| Multiplayer básico (1 sala) | P0 | Média | Planejado |
| UI funcional | P0 | Média | Planejado |
| Sistema de salas (criar/entrar) | P1 | Média | Planejado |
| Chat básico | P1 | Baixa | Planejado |

### 4.2 Features de Monetização

| Feature | Prioridade | Complexidade | Decisão |
|---------|------------|--------------|---------|
| Sistema de Gems | P1 | Média | Confirmado |
| Loja de cosméticos | P1 | Média | Confirmado |
| Game Pass: Multi-Card | P1 | Baixa | Confirmado |
| Game Pass: Auto-Mark | P1 | Média | Confirmado |
| Game Pass: VIP | P2 | Baixa | Confirmado |
| Developer Products (gems) | P1 | Baixa | Confirmado |

### 4.3 Features Pay-to-Win (Aprovadas)

> **Roblox PERMITE pay-to-win.** Estas features dão vantagem real.

| Feature | Vantagem | Preço Sugerido | Target |
|---------|----------|----------------|--------|
| **Multi-Cartela** | 4x chances de ganhar | 149 Robux | Competitivos |
| **Auto-Mark** | Nunca perde número | 249 Robux | Casual/Idosos |
| **Preview de Bolas** | Vê 1-3 próximas bolas | 199 Robux | Estratégico |
| **Cartela Dourada** | Números mais prováveis (~15% edge) | 50 gems/jogo | Whales |
| **Bingo Boost** | +20% chance de bola favorável | 25 gems/jogo | Moderado |

### 4.4 Features Sociais

| Feature | Prioridade | Complexidade | Decisão |
|---------|------------|--------------|---------|
| Sistema de amigos | P2 | Média | Avaliar |
| Party system (jogar com amigos) | P2 | Alta | Avaliar |
| Emotes/Reactions | P2 | Baixa | Confirmado |
| Leaderboard global | P2 | Média | Confirmado |
| Leaderboard semanal | P2 | Média | Confirmado |
| Chat por voz | P3 | Alta | Descartado |
| Clã/Guildas | P3 | Alta | Futuro |

### 4.5 Features de Engajamento

| Feature | Prioridade | Complexidade | Decisão |
|---------|------------|--------------|---------|
| Login diário (streak) | P1 | Baixa | Confirmado |
| Achievements/Badges | P2 | Média | Confirmado |
| Sistema de níveis (XP) | P1 | Baixa | Confirmado |
| Missões diárias | P2 | Média | Confirmado |
| Missões semanais | P2 | Média | Confirmado |
| Temporadas/Battle Pass | P3 | Alta | Futuro |

### 4.6 Modos de Jogo

| Modo | Descrição | Complexidade | Decisão |
|------|-----------|--------------|---------|
| **Clássico** | Linha/Coluna/Diagonal | Baixa | MVP |
| **Cartela Cheia** | Preencher toda cartela | Baixa | MVP |
| **4 Cantos** | Apenas os cantos | Baixa | MVP |
| **Blackout** | Todas as casas | Baixa | Pós-MVP |
| **Speed Bingo** | Bolas rápidas (2s) | Baixa | Avaliar |
| **Jackpot** | Prêmio acumulado | Média | Avaliar |
| **Torneio** | Eliminatórias | Alta | Futuro |
| **Bingo em Dupla** | 2v2 | Alta | Futuro |

### 4.7 Cosméticos Detalhados

#### 4.7.1 Marcadores de Bingo

| Nome | Visual | Preço | Raridade |
|------|--------|-------|----------|
| Padrão | Círculo vermelho | Gratuito | Comum |
| Estrela | Estrela | 100 gems | Comum |
| Coração | Coração | 100 gems | Comum |
| Emoji Feliz | Sorriso | 150 gems | Comum |
| Diamante | Diamante | 300 gems | Raro |
| Coroa | Coroa | 500 gems | Épico |
| Arco-íris | Animado | 800 gems | Lendário |
| Neon | Brilha | 1000 gems | Lendário |

#### 4.7.2 Temas de Cartela

| Nome | Visual | Preço | Raridade |
|------|--------|-------|----------|
| Padrão | Branco/azul | Gratuito | Comum |
| Festa Junina | Bandeirolas, milho | 500 gems | Raro |
| Carnaval | Confete, penas | 500 gems | Raro |
| Praia | Areia, ondas | 300 gems | Comum |
| Futebol | Campo, bola | 400 gems | Comum |
| Neon Cyberpunk | Luzes neon | 800 gems | Épico |
| Floresta Amazônica | Folhas, animais | 1000 gems | Lendário |

#### 4.7.3 Vozes do Sorteio

| Nome | Descrição | Preço | Raridade |
|------|-----------|-------|----------|
| Padrão | Voz neutra | Gratuito | Comum |
| Carioca | Sotaque RJ | 500 gems | Raro |
| Baiano | Sotaque BA | 500 gems | Raro |
| Mineiro | Sotaque MG "Uai" | 500 gems | Raro |
| Gaúcho | Sotaque RS "Tchê" | 500 gems | Raro |
| Paulistano | Sotaque SP | 500 gems | Raro |
| Robô | Voz robótica | 800 gems | Épico |
| Narrador de Futebol | "BIIIIINGO!" | 1000 gems | Lendário |

#### 4.7.4 Mascotes/Pets

| Nome | Animal | Preço | Raridade |
|------|--------|-------|----------|
| Capivara | Capivara | 1500 gems | Épico |
| Tucano | Tucano colorido | 1000 gems | Raro |
| Arara | Arara azul | 2000 gems | Lendário |
| Tatu-Bola | Tatu | 1500 gems | Épico |
| Onça | Onça pintada | 3000 gems | Lendário |
| Boto Rosa | Boto | 2500 gems | Lendário |

### 4.8 Eventos Sazonais

| Evento | Período | Tema | Itens Exclusivos |
|--------|---------|------|------------------|
| **Carnaval** | Fevereiro | Blocos, samba, fantasias | Marcador confete, tema carnaval |
| **Páscoa** | Abril | Ovos, coelhos | Marcador ovo, pet coelhinho |
| **Festa Junina** | Junho | Quadrilha, fogueira, milho | Tema arraial, voz caipira |
| **Dia das Crianças** | Outubro | Brinquedos, diversão | Cosméticos infantis |
| **Halloween** | Outubro | Terror brasileiro (Saci, Curupira) | Tema assombrado |
| **Natal** | Dezembro | Papai Noel tropical | Tema praiano natalino |
| **Ano Novo** | Janeiro | Reveillon, fogos | Efeito fogos de artifício |

---

## 5. Análise de Competidores

### 5.1 Bloxy Bingo (Principal)

| Aspecto | Detalhes |
|---------|----------|
| **Visitas** | 437.5 milhões |
| **DAU** | ~6,000 |
| **Idade** | 5 anos |
| **Rating** | 83.68% |
| **Modos** | British, American, Lotería, Arcade |
| **Monetização** | Gems → Cosméticos |

#### Pontos Fortes
- Dominância absoluta no nicho
- 5 anos de polish
- Comunidade estabelecida (190k membros)

#### Pontos Fracos
- Visual datado
- Sem foco PT-BR
- UX não otimizada para mobile
- Ping alto para Brasil (~92ms)

### 5.2 Nossa Vantagem Competitiva

| Aspecto | Bloxy Bingo | Nosso Bingo BR |
|---------|-------------|----------------|
| Idioma | EN (PT traduzido) | **PT-BR nativo** |
| Temas | Genérico | **Culturais brasileiros** |
| Visual | 2020 | **2026 moderno** |
| Mobile UX | Desktop-first | **Mobile-first** |
| Latência BR | ~92ms | **~20ms** (DC SP) |
| Vozes | EN | **Sotaques regionais** |

---

## 6. Roadmap

### 6.1 Fase 0: Setup (Semana 1)

- [ ] Instalar Roblox Studio
- [ ] Criar conta de desenvolvedor
- [ ] Instalar plugin Lux (IA)
- [ ] Completar tutoriais básicos de Lua
- [ ] Criar projeto "Bingo BR"

### 6.2 Fase 1: MVP (Semanas 2-4)

**Objetivo:** Bingo jogável single-player

- [ ] Cartela 5x5 funcional
- [ ] Gerador de números aleatórios
- [ ] Sistema de marcação
- [ ] Verificação de vitória (linha)
- [ ] UI básica
- [ ] Sorteio automático (timer)

### 6.3 Fase 2: Multiplayer (Semanas 5-7)

**Objetivo:** Múltiplos jogadores em uma sala

- [ ] Sistema de salas (criar/entrar)
- [ ] Sincronização de sorteio
- [ ] Validação server-side
- [ ] Chat básico
- [ ] Lobby

### 6.4 Fase 3: Monetização (Semanas 8-9)

**Objetivo:** Sistema de compras funcional

- [ ] Sistema de Gems
- [ ] DataStore para saves
- [ ] Game Pass: Multi-Card
- [ ] Game Pass: Auto-Mark
- [ ] Developer Products (gem packs)
- [ ] Loja de cosméticos (5-10 itens)

### 6.5 Fase 4: Polish (Semanas 10-11)

**Objetivo:** Experiência completa

- [ ] UI/UX final
- [ ] Sons e música
- [ ] Efeitos visuais
- [ ] Temas brasileiros (2-3)
- [ ] Vozes do sorteio (2-3)
- [ ] Achievements básicos

### 6.6 Fase 5: Launch (Semana 12)

**Objetivo:** Publicar e coletar feedback

- [ ] Testes finais
- [ ] Thumbnail e ícone
- [ ] Descrição em PT-BR
- [ ] Tags corretas
- [ ] Publicar no Roblox
- [ ] Soft launch (amigos)

### 6.7 Fase 6: Crescimento (Mês 4+)

**Objetivo:** Escalar e iterar

- [ ] Analisar métricas
- [ ] Ajustar balanceamento
- [ ] Adicionar mais cosméticos
- [ ] Primeiro evento sazonal
- [ ] Marketing com influencers

---

## 7. Recursos e Ferramentas

### 7.1 Desenvolvimento

| Ferramenta | Uso | Link |
|------------|-----|------|
| Roblox Studio | IDE principal | [Download](https://create.roblox.com/landing) |
| Lux Plugin | IA assistente | [DevForum](https://devforum.roblox.com/t/lux-ai-coding-agent-for-roblox-studio-free/4207506) |
| RoCode | IA backup | [DevForum](https://devforum.roblox.com/t/beta-rocode-the-ai-coding-assistant-built-specifically-for-luau-roblox/4116633) |
| VS Code + Extension | Editor externo | [Rojo](https://rojo.space/) |

### 7.2 Aprendizado

| Recurso | Tipo | Link |
|---------|------|------|
| Roblox Creator Hub | Docs oficiais | [create.roblox.com/docs](https://create.roblox.com/docs) |
| Intro to Scripting | Tutorial | [Tutorial](https://create.roblox.com/docs/tutorials/fundamentals/coding-1/intro-to-scripting) |
| AlvinBlox | YouTube | [Canal](https://www.youtube.com/c/AlvinBlox) |
| DevForum | Comunidade | [devforum.roblox.com](https://devforum.roblox.com) |

### 7.3 Assets

| Recurso | Tipo | Custo |
|---------|------|-------|
| Roblox Toolbox | Modelos/Sons | Gratuito |
| Freesound | Efeitos sonoros | Gratuito |
| Pixabay | Música | Gratuito |
| Canva | Thumbnails | Gratuito/Pago |

### 7.4 Analytics

| Ferramenta | Uso | Link |
|------------|-----|------|
| Roblox Developer Stats | Métricas oficiais | Dashboard nativo |
| Rolimon's | Tracking público | [rolimons.com](https://www.rolimons.com) |
| PlayFab (opcional) | Analytics avançado | [playfab.com](https://playfab.com) |

---

## 8. Riscos e Mitigações

| Risco | Probabilidade | Impacto | Mitigação |
|-------|---------------|---------|-----------|
| **Curva de aprendizado Lua** | Média | Alto | Usar IA (Lux), tutoriais, freelancer emergência |
| **Bloxy Bingo lança versão PT-BR** | Baixa | Alto | Focar em qualidade e cultura brasileira única |
| **Roblox muda políticas** | Baixa | Alto | Diversificar receita, seguir guidelines |
| **Baixa retenção** | Média | Alto | Eventos frequentes, sistema de progressão |
| **Problemas de rede/latência** | Média | Médio | Aguardar DC São Paulo, otimizar código |
| **Exploits/Hacks** | Alta | Médio | Validação server-side, anti-cheat |
| **Burnout/Desmotivação** | Média | Alto | MVPs pequenos, celebrar vitórias |

---

## 9. Métricas de Sucesso

### 9.1 Métricas de Produto

| Métrica | Meta Mês 3 | Meta Mês 6 | Meta Ano 1 |
|---------|------------|------------|------------|
| DAU | 500 | 2,000 | 10,000 |
| MAU | 3,000 | 15,000 | 50,000 |
| D1 Retention | 30% | 35% | 40% |
| D7 Retention | 15% | 20% | 25% |
| D30 Retention | 5% | 10% | 15% |
| Avg. Session | 10 min | 15 min | 20 min |

### 9.2 Métricas de Negócio

| Métrica | Meta Mês 3 | Meta Mês 6 | Meta Ano 1 |
|---------|------------|------------|------------|
| Receita/mês | $50 | $500 | $3,000 |
| Conversão (payers) | 2% | 4% | 5% |
| ARPPU | $5 | $7 | $10 |
| LTV | $3 | $10 | $25 |

### 9.3 Métricas de Crescimento

| Métrica | Meta Mês 3 | Meta Mês 6 | Meta Ano 1 |
|---------|------------|------------|------------|
| Total Visits | 10k | 100k | 1M |
| Likes | 500 | 3,000 | 20,000 |
| Favoritos | 200 | 2,000 | 15,000 |
| Rating | 80% | 85% | 90% |

---

## 10. Decisões Definidas

> **STATUS:** Todas as decisões de alta e média prioridade foram definidas em Janeiro 2026.

### 10.1 Decisões de Alta Prioridade - DEFINIDAS

#### [x] Nome do Jogo
**Escolha:** "Bingo Brasil"
- Direto, SEO bom, identidade clara

#### [x] Foco de Monetização
**Escolha:** Cosméticos + Conveniências (baixo risco P2W)
- Multi-cartela (até 4) - conveniência
- Auto-mark - conveniência
- Cosméticos (marcadores, temas, vozes, pets)
- SEM mudanças de probabilidade

#### [x] Visual Style
**Escolha:** Cartoon/Colorido (estilo Adopt Me)
- Amigável, combina com Roblox
- Apelo para público 13-25 anos

### 10.2 Decisões de Média Prioridade - DEFINIDAS

#### [x] Máximo de Cartelas
**Escolha:** 4 cartelas
- Conservador, boa UX mobile

#### [x] Sistema de Voz
**Escolha:** Vozes pré-gravadas
- Qualidade alta, sotaques regionais autênticos

#### [x] Chat
**Escolha:** Emotes + Chat de texto
- Emotes para reações rápidas
- Chat de texto com filtro nativo Roblox

### 10.3 Decisões para Futuro (pós-lançamento)

#### [ ] Torneios Competitivos
- Avaliar após atingir 5k DAU

#### [ ] Servidores Privados
- Avaliar demanda da comunidade

#### [ ] Trading de Itens
- Provavelmente não (evitar complexidade)

---

## Próximos Passos Imediatos

1. **[x] Resolver decisões de alta prioridade** - FEITO
2. **[ ] Baixar e instalar Roblox Studio**
3. **[ ] Completar tutorial "Intro to Scripting"**
4. **[ ] Instalar plugin Lux**
5. **[ ] Criar estrutura de pastas do projeto**
6. **[ ] Começar MVP - Cartela funcional**

---

## 11. Design System e Identidade Visual

### 11.1 Princípios de Design

| Princípio | Descrição | Aplicação |
|-----------|-----------|-----------|
| **Inovação** | Diferenciar do padrão Roblox | UI 2D overlay moderna, não 3D clunky |
| **Simplicidade** | Menos é mais | Máximo 3 ações por tela |
| **Sofisticação** | Premium feel | Gradientes suaves, animações fluidas |
| **Performance** | 60 FPS sempre | Otimização agressiva, lazy loading |
| **Intuitividade** | Zero tutorial | Ações óbvias, feedback imediato |

### 11.2 Paleta de Cores

#### Cores Primárias
```
┌─────────────────────────────────────────────────────────────┐
│  PALETA PRINCIPAL - BINGO BRASILEIRO                        │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌──────────┐    │
│  │ VERDE    │  │ AMARELO  │  │ AZUL     │  │ BRANCO   │    │
│  │ #00A86B  │  │ #FFD700  │  │ #1E90FF  │  │ #FAFAFA  │    │
│  │ Primary  │  │ Accent   │  │ Secondary│  │ Background│   │
│  └──────────┘  └──────────┘  └──────────┘  └──────────┘    │
│                                                              │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌──────────┐    │
│  │ VERDE    │  │ VERMELHO │  │ CINZA    │  │ PRETO    │    │
│  │ ESCURO   │  │ #E63946  │  │ #6B7280  │  │ #1A1A2E  │    │
│  │ #006B3F  │  │ Error/   │  │ Muted    │  │ Dark BG  │    │
│  │ Hover    │  │ Important│  │ Text     │  │          │    │
│  └──────────┘  └──────────┘  └──────────┘  └──────────┘    │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

#### Tokens de Cor (Lua)
```lua
-- ReplicatedStorage/Modules/DesignTokens.lua
local DesignTokens = {
    colors = {
        -- Primárias
        primary = Color3.fromHex("#00A86B"),      -- Verde vibrante
        primaryHover = Color3.fromHex("#006B3F"), -- Verde escuro
        primaryLight = Color3.fromHex("#4ADE80"), -- Verde claro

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
    },

    -- Sombras
    shadows = {
        sm = { offset = Vector2.new(0, 1), blur = 2, color = Color3.new(0, 0, 0), transparency = 0.9 },
        md = { offset = Vector2.new(0, 4), blur = 8, color = Color3.new(0, 0, 0), transparency = 0.85 },
        lg = { offset = Vector2.new(0, 8), blur = 16, color = Color3.new(0, 0, 0), transparency = 0.8 },
    },

    -- Animações
    animation = {
        fast = 0.15,
        normal = 0.25,
        slow = 0.4,
        easing = Enum.EasingStyle.Quart,
    },
}

return DesignTokens
```

### 11.3 Componentes de UI

#### Hierarquia Visual
```
┌─────────────────────────────────────────────────────────────┐
│                    TELA PRINCIPAL                            │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│   ┌─────────────────────────────────────────────────────┐   │
│   │ HEADER (sempre visível)                              │   │
│   │ Logo | Gems: 1,500 | XP: Lv.12 | Config             │   │
│   └─────────────────────────────────────────────────────┘   │
│                                                              │
│   ┌─────────────────────────────────────────────────────┐   │
│   │                                                      │   │
│   │              ÁREA DE CONTEÚDO                        │   │
│   │         (cartela, lobby, loja, etc)                  │   │
│   │                                                      │   │
│   │                                                      │   │
│   │                                                      │   │
│   └─────────────────────────────────────────────────────┘   │
│                                                              │
│   ┌─────────────────────────────────────────────────────┐   │
│   │ BOTTOM NAV (navegação principal)                     │   │
│   │   Home  |  Jogar  |  Loja  |  Perfil                │   │
│   └─────────────────────────────────────────────────────┘   │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

#### Layout da Cartela (Inovador)
```
┌─────────────────────────────────────────────────────────────┐
│                    CARTELA DE BINGO                          │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│      B       I       N       G       O                      │
│   ┌─────┐ ┌─────┐ ┌─────┐ ┌─────┐ ┌─────┐                  │
│   │  5  │ │ 22  │ │ 38  │ │ 48  │ │ 61  │  <- Touch grande │
│   │ *   │ │     │ │ *   │ │     │ │     │    para mobile   │
│   └─────┘ └─────┘ └─────┘ └─────┘ └─────┘                  │
│   ┌─────┐ ┌─────┐ ┌─────┐ ┌─────┐ ┌─────┐                  │
│   │  3  │ │ 18  │ │ 44  │ │ 55  │ │ 72  │                  │
│   │     │ │ *   │ │     │ │ *   │ │     │  * = marcado     │
│   └─────┘ └─────┘ └─────┘ └─────┘ └─────┘                  │
│   ┌─────┐ ┌─────┐ ┌─────┐ ┌─────┐ ┌─────┐                  │
│   │ 12  │ │ 30  │ │ *** │ │ 59  │ │ 68  │  *** = FREE     │
│   │     │ │     │ │FREE │ │     │ │ *   │                  │
│   └─────┘ └─────┘ └─────┘ └─────┘ └─────┘                  │
│   ┌─────┐ ┌─────┐ ┌─────┐ ┌─────┐ ┌─────┐                  │
│   │  8  │ │ 25  │ │ 41  │ │ 52  │ │ 75  │                  │
│   │ *   │ │     │ │     │ │     │ │     │                  │
│   └─────┘ └─────┘ └─────┘ └─────┘ └─────┘                  │
│   ┌─────┐ ┌─────┐ ┌─────┐ ┌─────┐ ┌─────┐                  │
│   │  1  │ │ 27  │ │ 33  │ │ 60  │ │ 70  │                  │
│   │     │ │ *   │ │ *   │ │     │ │     │                  │
│   └─────┘ └─────┘ └─────┘ └─────┘ └─────┘                  │
│                                                              │
│   ┌──────────────────────────────────────────────────┐      │
│   │        BINGO!          (botão grande)            │      │
│   └──────────────────────────────────────────────────┘      │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

#### Área de Sorteio (Destaque Visual)
```
┌─────────────────────────────────────────────────────────────┐
│                    BOLA ATUAL                                │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│                    ┌───────────┐                            │
│                    │           │                            │
│                    │    B-12   │  <- Bola grande, animada   │
│                    │           │    Gradiente + brilho      │
│                    └───────────┘                            │
│                                                              │
│   Últimas bolas:  [O-68] [G-55] [I-22] [B-5] [N-38]        │
│                     ^ mais recente        mais antiga ^     │
│                                                              │
│   Próxima bola em: ████████░░ 3s                           │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

### 11.4 Padrões de Interação

#### Feedback Imediato
| Ação | Feedback Visual | Feedback Sonoro |
|------|-----------------|-----------------|
| Tap em número | Scale 0.95 -> 1.0 + cor muda | "pop" suave |
| Número correto | Pulse verde + ícone check | "ding" positivo |
| Número errado | Shake vermelho | "buzz" negativo |
| BINGO válido | Explosão de confete | Fanfarra |
| BINGO inválido | Shake + cooldown | "error" |

#### Animações (TweenService)
```lua
-- ReplicatedStorage/Modules/Animations.lua
local TweenService = game:GetService("TweenService")
local Tokens = require(game.ReplicatedStorage.Modules.DesignTokens)

local Animations = {}

-- Animação de tap (feedback imediato)
function Animations.tap(element)
    local tweenInfo = TweenInfo.new(
        Tokens.animation.fast,
        Tokens.animation.easing,
        Enum.EasingDirection.Out
    )

    -- Scale down
    local downTween = TweenService:Create(element, tweenInfo, {
        Size = element.Size - UDim2.fromScale(0.05, 0.05)
    })

    -- Scale up (bounce back)
    local upTween = TweenService:Create(element, tweenInfo, {
        Size = element.Size
    })

    downTween:Play()
    downTween.Completed:Connect(function()
        upTween:Play()
    end)
end

-- Animação de marcar número
function Animations.markNumber(cell, isCorrect)
    local color = isCorrect and Tokens.colors.success or Tokens.colors.error

    local tweenInfo = TweenInfo.new(
        Tokens.animation.normal,
        Enum.EasingStyle.Back,
        Enum.EasingDirection.Out
    )

    -- Flash de cor
    local originalColor = cell.BackgroundColor3
    cell.BackgroundColor3 = color

    -- Scale pulse
    local pulseTween = TweenService:Create(cell, tweenInfo, {
        Size = cell.Size + UDim2.fromScale(0.1, 0.1)
    })

    pulseTween:Play()
    pulseTween.Completed:Connect(function()
        TweenService:Create(cell, tweenInfo, {
            Size = cell.Size - UDim2.fromScale(0.1, 0.1)
        }):Play()
    end)
end

-- Animação de nova bola sorteada
function Animations.newBall(ballElement)
    -- Começa invisível e pequeno
    ballElement.Size = UDim2.fromScale(0, 0)
    ballElement.BackgroundTransparency = 1

    local tweenInfo = TweenInfo.new(
        Tokens.animation.slow,
        Enum.EasingStyle.Elastic,
        Enum.EasingDirection.Out
    )

    local appearTween = TweenService:Create(ballElement, tweenInfo, {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 0
    })

    appearTween:Play()
end

-- Shake para erro
function Animations.shake(element)
    local originalPosition = element.Position

    for i = 1, 3 do
        element.Position = originalPosition + UDim2.fromOffset(5, 0)
        task.wait(0.05)
        element.Position = originalPosition - UDim2.fromOffset(5, 0)
        task.wait(0.05)
    end

    element.Position = originalPosition
end

return Animations
```

### 11.5 Estados de UI

```
┌─────────────────────────────────────────────────────────────┐
│                    ESTADOS DE BOTÃO                          │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│  ┌──────────────┐   ┌──────────────┐   ┌──────────────┐    │
│  │    NORMAL    │   │    HOVER     │   │   PRESSED    │    │
│  │   #00A86B    │   │   #006B3F    │   │   #004D2C    │    │
│  │   opacity 1  │   │   scale 1.02 │   │   scale 0.98 │    │
│  └──────────────┘   └──────────────┘   └──────────────┘    │
│                                                              │
│  ┌──────────────┐   ┌──────────────┐                       │
│  │   DISABLED   │   │   LOADING    │                       │
│  │   #9CA3AF    │   │   spinner    │                       │
│  │ opacity 0.5  │   │   animado    │                       │
│  └──────────────┘   └──────────────┘                       │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

---

## 12. Código Técnico - Exemplos Práticos

### 12.1 Estrutura Base do Projeto

```lua
-- ServerScriptService/Main.lua
-- Ponto de entrada do servidor

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")

-- Módulos
local GameManager = require(script.Parent.GameManager)
local DataManager = require(script.Parent.DataManager)
local RoomManager = require(script.Parent.RoomManager)

-- Inicialização
print("[Server] Inicializando Bingo Brasileiro...")

-- Quando jogador entra
Players.PlayerAdded:Connect(function(player)
    print("[Server] Jogador conectou:", player.Name)
    DataManager:LoadPlayerData(player)
end)

-- Quando jogador sai
Players.PlayerRemoving:Connect(function(player)
    DataManager:SavePlayerData(player)
end)

-- Eventos remotos
local Events = ReplicatedStorage:WaitForChild("Events")

Events.CreateRoom.OnServerEvent:Connect(function(player, settings)
    RoomManager:CreateRoom(player, settings)
end)

Events.JoinRoom.OnServerEvent:Connect(function(player, roomCode)
    RoomManager:JoinRoom(player, roomCode)
end)

Events.MarkNumber.OnServerEvent:Connect(function(player, cardIndex, number)
    GameManager:MarkNumber(player, cardIndex, number)
end)

Events.ClaimBingo.OnServerEvent:Connect(function(player, cardIndex)
    GameManager:ValidateBingo(player, cardIndex)
end)

print("[Server] Bingo Brasileiro iniciado!")
```

### 12.2 Gerador de Cartela

```lua
-- ReplicatedStorage/Modules/BingoCard.lua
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

return BingoCard
```

### 12.3 Sistema de Sorteio

```lua
-- ServerScriptService/GameManager.lua
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local BingoCard = require(ReplicatedStorage.Modules.BingoCard)

local GameManager = {}
GameManager.__index = GameManager

function GameManager.new(room)
    local self = setmetatable({}, GameManager)

    self.room = room
    self.drawnBalls = {}
    self.availableBalls = {}
    self.currentBall = nil
    self.isRunning = false
    self.drawInterval = 5 -- segundos

    -- Inicializa bolas disponíveis (1-75)
    for i = 1, 75 do
        table.insert(self.availableBalls, i)
    end

    return self
end

-- Converte número para letra+número (ex: 12 -> "B-12")
function GameManager:numberToCall(number)
    local letter
    if number <= 15 then
        letter = "B"
    elseif number <= 30 then
        letter = "I"
    elseif number <= 45 then
        letter = "N"
    elseif number <= 60 then
        letter = "G"
    else
        letter = "O"
    end
    return letter .. "-" .. number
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

    -- Broadcast para todos jogadores
    local Events = ReplicatedStorage:WaitForChild("Events")
    Events.BallDrawn:FireAllClients({
        ball = ball,
        call = self:numberToCall(ball),
        history = self.drawnBalls,
        remaining = #self.availableBalls
    })

    return ball
end

-- Inicia loop de sorteio
function GameManager:startDrawLoop()
    self.isRunning = true

    task.spawn(function()
        while self.isRunning do
            -- Countdown
            for i = self.drawInterval, 1, -1 do
                if not self.isRunning then break end

                ReplicatedStorage.Events.Countdown:FireAllClients(i)
                task.wait(1)
            end

            if self.isRunning then
                self:drawBall()
            end
        end
    end)
end

-- Para o jogo
function GameManager:stopDrawLoop()
    self.isRunning = false
end

-- Valida tentativa de BINGO
function GameManager:validateBingo(player, cardIndex)
    local playerData = self.room.players[player.UserId]
    if not playerData then return false, "player_not_found" end

    local card = playerData.cards[cardIndex]
    if not card then return false, "card_not_found" end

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
    local isWin = BingoCard.checkWin(card, self.room.settings.winCondition)

    if isWin then
        self:declareWinner(player)
        return true, "bingo"
    else
        return false, "no_bingo"
    end
end

-- Declara vencedor
function GameManager:declareWinner(player)
    self:stopDrawLoop()

    -- Broadcast vitória
    ReplicatedStorage.Events.GameEnd:FireAllClients({
        winner = player.Name,
        winnerId = player.UserId,
        totalBalls = #self.drawnBalls,
    })

    -- Distribui prêmios
    self:distributeRewards(player)
end

-- Distribui recompensas
function GameManager:distributeRewards(winner)
    local baseGems = 50
    local xpReward = 100

    -- Bônus por menos bolas sorteadas
    local ballsBonus = math.floor((75 - #self.drawnBalls) / 5) * 5

    -- TODO: Salvar no DataStore
    print(string.format(
        "[Game] %s ganhou! Gems: %d, XP: %d",
        winner.Name,
        baseGems + ballsBonus,
        xpReward
    ))
end

return GameManager
```

### 12.4 UI da Cartela (Client)

```lua
-- StarterGui/CardUI.lua
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local SoundService = game:GetService("SoundService")

local Tokens = require(ReplicatedStorage.Modules.DesignTokens)
local Animations = require(ReplicatedStorage.Modules.Animations)
local Events = ReplicatedStorage:WaitForChild("Events")

local CardUI = {}

-- Cria célula da cartela
function CardUI:createCell(parent, number, col, row)
    local cell = Instance.new("TextButton")
    cell.Name = string.format("Cell_%d_%d", col, row)
    cell.Size = UDim2.fromScale(0.18, 0.18) -- 5 células com espaçamento
    cell.Position = UDim2.fromScale((col-1) * 0.2 + 0.01, (row-1) * 0.2 + 0.15)
    cell.BackgroundColor3 = Tokens.colors.surface
    cell.BorderSizePixel = 0
    cell.Parent = parent

    -- Corner radius
    local corner = Instance.new("UICorner")
    corner.CornerRadius = Tokens.radius.md
    corner.Parent = cell

    -- Número
    cell.Text = tostring(number)
    cell.TextColor3 = Tokens.colors.textPrimary
    cell.TextSize = Tokens.typography.body.size
    cell.Font = Tokens.typography.body.font

    -- FREE especial
    if number == "FREE" then
        cell.BackgroundColor3 = Tokens.colors.accent
        cell.TextColor3 = Tokens.colors.textOnPrimary
        cell.Text = "★"
        cell.TextSize = 28
    end

    -- Sombra
    local shadow = Instance.new("ImageLabel")
    shadow.Name = "Shadow"
    shadow.Size = UDim2.new(1, 4, 1, 4)
    shadow.Position = UDim2.fromOffset(2, 2)
    shadow.BackgroundTransparency = 1
    shadow.ImageColor3 = Color3.new(0, 0, 0)
    shadow.ImageTransparency = 0.9
    shadow.ZIndex = -1
    shadow.Parent = cell

    -- Estado marcado
    cell:SetAttribute("Marked", number == "FREE")
    cell:SetAttribute("Number", number)
    cell:SetAttribute("Col", col)
    cell:SetAttribute("Row", row)

    return cell
end

-- Marca célula visualmente
function CardUI:markCell(cell, isCorrect)
    if cell:GetAttribute("Marked") then return end

    cell:SetAttribute("Marked", true)

    -- Animação
    Animations.tap(cell)

    -- Cor
    if isCorrect then
        cell.BackgroundColor3 = Tokens.colors.primary
        cell.TextColor3 = Tokens.colors.textOnPrimary

        -- Ícone de check
        local check = Instance.new("TextLabel")
        check.Name = "Check"
        check.Size = UDim2.fromScale(0.4, 0.4)
        check.Position = UDim2.fromScale(0.55, 0)
        check.BackgroundTransparency = 1
        check.Text = "✓"
        check.TextColor3 = Tokens.colors.textOnPrimary
        check.TextSize = 14
        check.ZIndex = 2
        check.Parent = cell

        -- Som
        SoundService:PlayLocalSound(SoundService.Sounds.MarkCorrect)
    else
        -- Shake para erro
        Animations.shake(cell)
        SoundService:PlayLocalSound(SoundService.Sounds.MarkError)
    end
end

-- Cria cartela completa
function CardUI:createCard(parent, cardData, index)
    local cardFrame = Instance.new("Frame")
    cardFrame.Name = "Card_" .. index
    cardFrame.Size = UDim2.fromScale(0.9, 0.7)
    cardFrame.Position = UDim2.fromScale(0.05, 0.1)
    cardFrame.BackgroundColor3 = Tokens.colors.backgroundDark
    cardFrame.Parent = parent

    local corner = Instance.new("UICorner")
    corner.CornerRadius = Tokens.radius.lg
    corner.Parent = cardFrame

    -- Header B-I-N-G-O
    local letters = {"B", "I", "N", "G", "O"}
    for i, letter in ipairs(letters) do
        local header = Instance.new("TextLabel")
        header.Size = UDim2.fromScale(0.18, 0.1)
        header.Position = UDim2.fromScale((i-1) * 0.2 + 0.01, 0.02)
        header.BackgroundTransparency = 1
        header.Text = letter
        header.TextColor3 = Tokens.colors.accent
        header.TextSize = Tokens.typography.subtitle.size
        header.Font = Tokens.typography.subtitle.font
        header.Parent = cardFrame
    end

    -- Células
    for col = 1, 5 do
        for row = 1, 5 do
            local number = cardData.grid[col][row]
            local cell = self:createCell(cardFrame, number, col, row)

            -- Evento de clique
            cell.MouseButton1Click:Connect(function()
                if not cell:GetAttribute("Marked") then
                    local num = cell:GetAttribute("Number")
                    if num ~= "FREE" then
                        Events.MarkNumber:FireServer(index, num)
                    end
                end
            end)
        end
    end

    return cardFrame
end

-- Atualiza com bola sorteada
function CardUI:onBallDrawn(cardFrame, ballData)
    local number = ballData.ball

    -- Procura célula com esse número
    for _, cell in ipairs(cardFrame:GetChildren()) do
        if cell:IsA("TextButton") and cell:GetAttribute("Number") == number then
            -- Highlight automático (se auto-mark)
            local highlight = Instance.new("UIStroke")
            highlight.Color = Tokens.colors.warning
            highlight.Thickness = 3
            highlight.Parent = cell

            -- Remove highlight após 3s
            task.delay(3, function()
                if highlight then highlight:Destroy() end
            end)

            break
        end
    end
end

return CardUI
```

### 12.5 Performance Tips

```lua
-- BOAS PRÁTICAS DE PERFORMANCE

-- BOM: Cache de referências
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

-- RUIM: Buscar a cada frame
RunService.Heartbeat:Connect(function()
    game:GetService("ReplicatedStorage") -- Evitar!
end)

-- BOM: Object pooling para efeitos
local ParticlePool = {}
ParticlePool.available = {}

function ParticlePool:get()
    if #self.available > 0 then
        return table.remove(self.available)
    end
    return Instance.new("ParticleEmitter")
end

function ParticlePool:return(particle)
    particle.Enabled = false
    table.insert(self.available, particle)
end

-- BOM: Debounce para inputs
local function debounce(func, delay)
    local lastCall = 0
    return function(...)
        local now = tick()
        if now - lastCall >= delay then
            lastCall = now
            return func(...)
        end
    end
end

local markNumber = debounce(function(cardIndex, number)
    Events.MarkNumber:FireServer(cardIndex, number)
end, 0.1) -- Máximo 10 clicks por segundo

-- BOM: Lazy loading de UI
local function loadShopUI()
    if not ShopUI then
        ShopUI = require(script.Parent.ShopUI)
        ShopUI:initialize()
    end
    return ShopUI
end

-- RUIM: Loops desnecessários
for i, v in pairs(bigTable) do -- pairs é mais lento
    -- ...
end

-- BOM: ipairs para arrays
for i, v in ipairs(array) do -- ipairs é mais rápido
    -- ...
end

-- BOM: Evitar criar closures em loops
local callback = function(button)
    button.MouseButton1Click:Connect(function()
        print(button.Name)
    end)
end

for _, button in ipairs(buttons) do
    callback(button) -- Reutiliza a mesma função
end
```

---

## Changelog

| Data | Versão | Mudança |
|------|--------|---------|
| 2026-01-19 | 1.0 | Documento inicial criado |
| 2026-01-19 | 1.1 | Adicionado Design System e exemplos de código Lua |
| 2026-01-19 | 2.0 | **Decisões finais definidas:** Nome "Bingo Brasil", monetização baixo risco, visual cartoon, 4 cartelas, vozes pré-gravadas, emotes + chat |

---

*Documento gerado com auxílio de Claude Code*
