# Roadmap - Bingo Brasil

## Visão Geral

```
Fase 0     Fase 1      Fase 2       Fase 3        Fase 4      Fase 5
Setup   →   MVP    →  Multiplayer → Monetização → Polish   → Launch
1 sem      3 sem       3 sem         2 sem        2 sem      1 sem
═══════════════════════════════════════════════════════════════════
                              ~12 semanas total
```

## Status Atual

**Fase atual:** Setup (Fase 0) - CONCLUÍDA ✓

---

## Fase 0: Setup ✓ CONCLUÍDA

- [x] Criar conta Roblox desenvolvedor
- [x] Instalar Roblox Studio
- [x] Instalar Rojo CLI
- [x] Configurar plugin Rojo
- [x] Criar estrutura de pastas
- [x] Testar sync VS Code ↔ Studio
- [x] Criar documentação base

---

## Fase 1: MVP (Semanas 2-4)

**Objetivo:** Bingo jogável single-player

### Core
- [ ] Cartela 5x5 visual funcional
- [ ] Gerador de números aleatórios (1-75)
- [ ] Sistema de marcação manual (clique)
- [ ] Verificação de vitória (linha/coluna/diagonal)
- [ ] Sorteio automático com timer (5 segundos)

### UI
- [ ] Tela da cartela
- [ ] Área de bola sorteada (destaque)
- [ ] Histórico de bolas
- [ ] Botão BINGO
- [ ] Feedback visual (marcação, erro, vitória)

### Audio
- [ ] Som de marcação
- [ ] Som de bola sorteada
- [ ] Som de vitória

### Critérios de Conclusão
- [ ] Jogar partida completa sozinho
- [ ] Detectar BINGO corretamente
- [ ] Sem erros no Output

---

## Fase 2: Multiplayer (Semanas 5-7)

**Objetivo:** Múltiplos jogadores em tempo real

### Networking
- [ ] Sistema de salas (criar/entrar/sair)
- [ ] Sincronização de sorteio entre jogadores
- [ ] Broadcast de eventos para todos
- [ ] Validação server-side completa

### Gameplay
- [ ] Lobby de espera
- [ ] Countdown para início
- [ ] Múltiplos jogadores veem mesma partida
- [ ] Primeiro a clamar BINGO válido ganha

### Social
- [ ] Emotes básicos (5-10)
- [ ] Frases prontas ("Boa sorte!", "Quase!")
- [ ] Chat de texto (filtro Roblox)

### Critérios de Conclusão
- [ ] 2+ jogadores em partida simultânea
- [ ] Validação rejeita BINGO falso
- [ ] Chat funcionando com filtro

---

## Fase 3: Monetização (Semanas 8-9)

**Objetivo:** Sistema de compras funcional

### Economia
- [ ] Sistema de Gems (moeda virtual)
- [ ] Ganhar gems por vitória/participação
- [ ] Login diário com streak

### Persistência
- [ ] DataStore para salvar dados
- [ ] Carregar dados ao entrar
- [ ] Salvar ao sair/periodicamente
- [ ] Tratamento de erros (pcall)

### Compras
- [ ] Game Pass: Multi-Cartela
- [ ] Game Pass: Auto-Mark
- [ ] Developer Products (gem packs)
- [ ] ProcessReceipt funcionando

### Loja
- [ ] UI da loja de cosméticos
- [ ] 5-10 itens iniciais
- [ ] Comprar com gems
- [ ] Equipar itens

### Critérios de Conclusão
- [ ] Comprar gems e ver saldo atualizado
- [ ] Comprar cosmético e equipar
- [ ] Dados persistem entre sessões

---

## Fase 4: Polish (Semanas 10-11)

**Objetivo:** Experiência completa e polida

### Visual
- [ ] UI final com Design System
- [ ] Animações (TweenService)
- [ ] Efeitos de partículas
- [ ] 2-3 temas brasileiros

### Audio
- [ ] Música de fundo (lobby/jogo)
- [ ] Vozes pré-gravadas (padrão + 2 regionais)
- [ ] Efeitos sonoros completos

### Features
- [ ] Sistema de níveis/XP
- [ ] Achievements básicos (10-15)
- [ ] Leaderboard semanal
- [ ] Tutorial para novos jogadores

### Otimização
- [ ] Performance em mobile
- [ ] Lazy loading de UI
- [ ] Object pooling onde necessário

### Critérios de Conclusão
- [ ] Experiência fluida em mobile
- [ ] Sem lag perceptível
- [ ] Feedback positivo de testers

---

## Fase 5: Launch (Semana 12)

**Objetivo:** Publicar e coletar feedback

### Preparação
- [ ] Testes finais de gameplay
- [ ] Testes de compras (sandbox)
- [ ] Verificar todos os textos em PT-BR

### Marketing
- [ ] Thumbnail atrativa
- [ ] Ícone do jogo
- [ ] Descrição otimizada
- [ ] Tags corretas (bingo, brasil, multiplayer)

### Lançamento
- [ ] Publicar no Roblox
- [ ] Configurar Game Passes/Products
- [ ] Soft launch (amigos/família)
- [ ] Coletar feedback inicial

### Critérios de Conclusão
- [ ] Jogo publicado e acessível
- [ ] Compras funcionando em produção
- [ ] Primeiros jogadores reais

---

## Fase 6+: Crescimento (Mês 4+)

**Objetivo:** Escalar e iterar

- [ ] Analisar métricas (DAU, retenção, conversão)
- [ ] Ajustar balanceamento baseado em dados
- [ ] Adicionar mais cosméticos
- [ ] Eventos sazonais (Carnaval, Festa Junina)
- [ ] Marketing com influencers BR
- [ ] Novos modos de jogo

---

## Métricas de Sucesso

### Fase 1-2 (MVP)
- Jogo funcional sem erros críticos

### Fase 3-4 (Monetização + Polish)
- 100 jogadores de teste
- 0 bugs críticos

### Fase 5 (Launch)
- 500 visitas primeira semana
- Rating > 70%

### Fase 6+ (Crescimento)
| Métrica | Mês 3 | Mês 6 | Ano 1 |
|---------|-------|-------|-------|
| DAU | 500 | 2,000 | 10,000 |
| Conversão | 2% | 4% | 5% |
| Rating | 80% | 85% | 90% |
