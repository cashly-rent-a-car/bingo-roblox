# Arquitetura - Bingo Brasil

## Visão Geral

```
┌─────────────────────────────────────────────────────────────┐
│                      ROBLOX CLOUD                            │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│   ┌────────────────────────────────────────────────────┐    │
│   │                    SERVIDOR                         │    │
│   │                                                     │    │
│   │   Main.server.lua ──┬── GameManager.lua            │    │
│   │                     ├── RoomManager.lua            │    │
│   │                     └── DataManager.lua            │    │
│   │                                                     │    │
│   └──────────────────────┬─────────────────────────────┘    │
│                          │                                   │
│                   RemoteEvents                               │
│                          │                                   │
│   ┌──────────────────────┴─────────────────────────────┐    │
│   │                    CLIENTE                          │    │
│   │                                                     │    │
│   │   Main.client.lua ──┬── CardController.lua         │    │
│   │                     ├── UIController.lua           │    │
│   │                     └── AudioController.lua        │    │
│   │                                                     │    │
│   └─────────────────────────────────────────────────────┘    │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

## Estrutura de Pastas

```
bingo-roblox/
│
├── CLAUDE.md                    # Contexto do projeto (auto-consultado)
├── README.md                    # Documentação geral
├── default.project.json         # Configuração do Rojo
│
├── docs/                        # Documentação de apoio
│   ├── regras-negocio.md
│   ├── seguranca-roblox.md
│   ├── arquitetura.md           ← Você está aqui
│   ├── monetizacao.md
│   └── roadmap.md
│
├── src/
│   │
│   ├── Server/                  → ServerScriptService/Server/
│   │   ├── Main.server.lua      # Entrada principal do servidor
│   │   ├── GameManager.lua      # Lógica do jogo (sorteio, validação)
│   │   ├── RoomManager.lua      # Gerenciamento de salas
│   │   └── DataManager.lua      # Persistência (DataStore)
│   │
│   ├── Client/                  → StarterPlayerScripts/Client/
│   │   ├── Main.client.lua      # Entrada principal do cliente
│   │   ├── CardController.lua   # Controle da cartela
│   │   └── UIController.lua     # Interface geral
│   │
│   └── Shared/                  → ReplicatedStorage/Shared/
│       ├── init.lua
│       │
│       ├── Modules/
│       │   ├── init.lua
│       │   ├── BingoCard.lua    # Geração e verificação de cartelas
│       │   └── DesignTokens.lua # Cores, tipografia, espaçamentos
│       │
│       ├── RemoteEvents/
│       │   └── init.lua         # Cria todos os RemoteEvents
│       │
│       └── Assets/
│           └── init.lua         # IDs de sons, imagens
│
└── BINGO-ROBLOX-PLANEJAMENTO.md # Documento original completo
```

## Módulos e Responsabilidades

### Server

| Módulo | Responsabilidade |
|--------|------------------|
| `Main.server.lua` | Inicialização, event handlers, ponto de entrada |
| `GameManager.lua` | Sorteio, validação de BINGO, estado da partida |
| `RoomManager.lua` | Criar/destruir salas, matchmaking |
| `DataManager.lua` | Salvar/carregar dados, compras, gems |

### Client

| Módulo | Responsabilidade |
|--------|------------------|
| `Main.client.lua` | Inicialização, conexão com servidor |
| `CardController.lua` | Exibir cartela, marcar números, animações |
| `UIController.lua` | Menus, loja, configurações |

### Shared

| Módulo | Responsabilidade |
|--------|------------------|
| `BingoCard.lua` | Gerar cartela, verificar vitória (usado por ambos) |
| `DesignTokens.lua` | Constantes de UI (cores, fontes) |
| `RemoteEvents/` | Definição de todos eventos de comunicação |
| `Assets/` | IDs de recursos (sons, imagens) |

## RemoteEvents

### Cliente → Servidor

| Evento | Dados | Descrição |
|--------|-------|-----------|
| `JoinRoom` | roomId? | Entrar em sala |
| `LeaveRoom` | - | Sair da sala |
| `StartGame` | - | Host inicia partida |
| `MarkNumber` | cardIndex, number | Marcar número |
| `ClaimBingo` | cardIndex | Clamar vitória |
| `SendEmote` | emoteId | Enviar emote |
| `SendChat` | message | Enviar mensagem |

### Servidor → Cliente

| Evento | Dados | Descrição |
|--------|-------|-----------|
| `CardsReady` | cards[] | Cartelas geradas |
| `BallDrawn` | ball, call, history | Número sorteado |
| `Countdown` | seconds | Timer para próxima bola |
| `MarkResult` | success, reason | Resultado da marcação |
| `BingoResult` | success, reason | Resultado do BINGO |
| `GameEnd` | winner, stats | Fim da partida |
| `EmoteReceived` | playerId, emoteId | Emote de outro jogador |

## Fluxo de Dados

### Entrada em Sala
```
Cliente                          Servidor
   │                                │
   │──── JoinRoom("sala123") ──────►│
   │                                │ Valida, adiciona jogador
   │                                │ Gera cartelas
   │◄─── CardsReady([cards]) ──────│
   │                                │
```

### Sorteio de Número
```
              Servidor
                 │
    ┌────────────┼────────────┐
    │            │            │
    ▼            ▼            ▼
 Cliente A   Cliente B   Cliente C
    │            │            │
    │◄── BallDrawn({ball: 42, call: "N-42"}) ──┤
```

### Marcação de Número
```
Cliente                          Servidor
   │                                │
   │── MarkNumber(1, 42) ──────────►│
   │                                │ Valida:
   │                                │ - Número sorteado?
   │                                │ - Existe na cartela?
   │                                │ - Já marcado?
   │◄── MarkResult({success: true})─│
   │                                │
```

### BINGO
```
Cliente                          Servidor
   │                                │
   │──── ClaimBingo(1) ────────────►│
   │                                │ Valida TODA a cartela
   │                                │ Verifica padrão de vitória
   │                                │
   │◄── BingoResult({success: true})│
   │                                │
   │                                │──► GameEnd para TODOS
```

## Mapeamento Rojo

O arquivo `default.project.json` mapeia:

```json
{
  "src/Server"  → "ServerScriptService/Server",
  "src/Client"  → "StarterPlayerScripts/Client",
  "src/Shared"  → "ReplicatedStorage/Shared"
}
```

### Como funciona no Roblox Studio

```
Explorer (Roblox Studio)
│
├── ServerScriptService
│   └── Server                    ← src/Server/
│       ├── Main (Script)
│       └── GameManager (ModuleScript)
│
├── StarterPlayer
│   └── StarterPlayerScripts
│       └── Client                ← src/Client/
│           ├── Main (LocalScript)
│           └── CardController (ModuleScript)
│
└── ReplicatedStorage
    └── Shared                    ← src/Shared/
        ├── Modules
        │   ├── BingoCard
        │   └── DesignTokens
        └── RemoteEvents
```
