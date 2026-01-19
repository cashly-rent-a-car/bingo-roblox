# Bingo Brasil

> Jogo de Bingo multiplayer para Roblox, focado no mercado brasileiro.

## Status do Projeto

- **Versão:** 0.1.0 (Pré-MVP)
- **Status:** Em Desenvolvimento
- **Data de Início:** Janeiro 2026

## Decisões Definidas

| Aspecto | Decisão |
|---------|---------|
| Nome | Bingo Brasil |
| Mercado | Foco Brasil primeiro |
| Monetização | Multi-cartela + Auto-mark + Cosméticos |
| Visual | Cartoon/Colorido |
| Máx Cartelas | 4 |
| Voz | Pré-gravada |
| Chat | Emotes + Texto |

## Estrutura do Projeto

```
bingo-roblox/
├── src/
│   ├── Server/              # Scripts do servidor (seguro)
│   │   └── GameManager.lua  # Lógica principal
│   ├── Client/              # Scripts do cliente
│   └── Shared/              # Compartilhado server/client
│       ├── Modules/
│       │   ├── BingoCard.lua
│       │   └── DesignTokens.lua
│       ├── RemoteEvents/
│       └── Assets/
├── BINGO-ROBLOX-PLANEJAMENTO.md  # Documento completo
└── README.md
```

## Como Usar no Roblox Studio

1. Abra Roblox Studio
2. Crie um novo projeto ou abra existente
3. Copie os arquivos de `src/` para as pastas correspondentes:
   - `Server/` → `ServerScriptService/`
   - `Client/` → `StarterPlayerScripts/`
   - `Shared/` → `ReplicatedStorage/`

## Roadmap

- [ ] **Fase 0:** Setup do ambiente
- [ ] **Fase 1:** MVP (cartela funcional)
- [ ] **Fase 2:** Multiplayer
- [ ] **Fase 3:** Monetização
- [ ] **Fase 4:** Polish
- [ ] **Fase 5:** Launch

## Documentação

Consulte [BINGO-ROBLOX-PLANEJAMENTO.md](BINGO-ROBLOX-PLANEJAMENTO.md) para documentação completa incluindo:

- Arquitetura técnica
- Modelo de negócio
- Design System
- Exemplos de código
- Roadmap detalhado

---

*Projeto desenvolvido com auxílio de Claude Code*
