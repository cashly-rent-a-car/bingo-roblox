# Bingo Brasil - Contexto do Projeto

> Este arquivo é consultado automaticamente pelo Claude Code em cada interação.

## Quick Reference

| Item | Valor |
|------|-------|
| **Nome** | Bingo Brasil |
| **Plataforma** | Roblox (Luau) |
| **Público** | Brasileiros 13-25 anos |
| **Status** | MVP em desenvolvimento |
| **Estilo Visual** | Cartoon/Colorido |

## Documentação de Apoio

Consulte os arquivos específicos conforme necessário:

| Tema | Arquivo | Quando Consultar |
|------|---------|------------------|
| Regras do Jogo | `docs/regras-negocio.md` | Lógica do bingo, condições de vitória |
| Segurança | `docs/seguranca-roblox.md` | Server vs Client, validações, anti-cheat |
| Arquitetura | `docs/arquitetura.md` | Estrutura de pastas, módulos, fluxo de dados |
| Monetização | `docs/monetizacao.md` | Game Passes, Gems, preços |
| Roadmap | `docs/roadmap.md` | Fases, progresso, próximos passos |
| Planejamento Completo | `BINGO-ROBLOX-PLANEJAMENTO.md` | Documento original detalhado |

## Decisões Importantes (Não Mudar)

- **Monetização:** Baixo risco P2W (multi-cartela + auto-mark + cosméticos)
- **Máx Cartelas:** 4 simultâneas
- **Chat:** Emotes + texto (filtro Roblox)
- **Voz:** Pré-gravada com sotaques regionais
- **Foco:** Brasil primeiro, expansão depois

## Estrutura do Projeto

```
bingo-roblox/
├── CLAUDE.md              ← Você está aqui
├── docs/                  ← Documentação de apoio
├── src/
│   ├── Server/            → ServerScriptService
│   ├── Client/            → StarterPlayerScripts
│   └── Shared/            → ReplicatedStorage
└── default.project.json   ← Config do Rojo
```

## Comandos Úteis

```bash
# Iniciar sync Rojo (rodar na pasta do projeto)
rojo serve

# Ou com caminho completo (Windows)
"C:\Users\Alexandre Abreu\AppData\Local\Microsoft\WinGet\Packages\Rojo.Rojo_Microsoft.Winget.Source_8wekyb3d8bbwe\rojo.exe" serve
```

## Padrões de Código

- **Server:** Toda lógica importante (sorteio, validação, dados)
- **Client:** Apenas UI, efeitos visuais, input
- **Validação:** SEMPRE validar no servidor, nunca confiar no cliente
- **Módulos:** Usar `require()` para compartilhar código

## Convenções de Nomenclatura

| Tipo | Padrão | Exemplo |
|------|--------|---------|
| Scripts Server | `Nome.server.lua` | `Main.server.lua` |
| Scripts Client | `Nome.client.lua` | `Main.client.lua` |
| Módulos | `NomePascalCase.lua` | `BingoCard.lua` |
| Variáveis | `camelCase` | `playerData` |
| Constantes | `SCREAMING_SNAKE` | `MAX_CARDS` |
| RemoteEvents | `PascalCase` | `MarkNumber`, `ClaimBingo` |

## Status Atual

- [x] Setup do ambiente (Roblox Studio + Rojo)
- [x] Estrutura de pastas criada
- [x] Módulos base (BingoCard, DesignTokens)
- [ ] MVP: Cartela visual funcional
- [ ] MVP: Sorteio automático
- [ ] MVP: Sistema de marcação
