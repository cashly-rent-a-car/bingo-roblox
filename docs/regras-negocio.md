# Regras de Negócio - Bingo Brasil

## O Jogo de Bingo

### Cartela 5x5

```
     B      I      N      G      O
   ┌─────┬─────┬─────┬─────┬─────┐
   │ 1-15│16-30│31-45│46-60│61-75│  ← Range de números
   ├─────┼─────┼─────┼─────┼─────┤
1  │  5  │ 22  │ 38  │ 48  │ 61  │
   ├─────┼─────┼─────┼─────┼─────┤
2  │  3  │ 18  │ 44  │ 55  │ 72  │
   ├─────┼─────┼─────┼─────┼─────┤
3  │ 12  │ 30  │FREE │ 59  │ 68  │  ← Centro é FREE
   ├─────┼─────┼─────┼─────┼─────┤
4  │  8  │ 25  │ 41  │ 52  │ 75  │
   ├─────┼─────┼─────┼─────┼─────┤
5  │  1  │ 27  │ 33  │ 60  │ 70  │
   └─────┴─────┴─────┴─────┴─────┘
```

### Ranges por Coluna

| Coluna | Letra | Range |
|--------|-------|-------|
| 1 | B | 1-15 |
| 2 | I | 16-30 |
| 3 | N | 31-45 |
| 4 | G | 46-60 |
| 5 | O | 61-75 |

### Casa FREE

- Posição: Centro (coluna 3, linha 3)
- Sempre marcada automaticamente
- Conta para todas condições de vitória

## Condições de Vitória

### 1. Linha Horizontal
5 números marcados na mesma linha.

```
[X] [X] [X] [X] [X]  ← BINGO!
[ ] [ ] [ ] [ ] [ ]
[ ] [ ] [F] [ ] [ ]
[ ] [ ] [ ] [ ] [ ]
[ ] [ ] [ ] [ ] [ ]
```

### 2. Coluna Vertical
5 números marcados na mesma coluna.

```
[X] [ ] [ ] [ ] [ ]
[X] [ ] [ ] [ ] [ ]
[X] [ ] [F] [ ] [ ]  ← BINGO!
[X] [ ] [ ] [ ] [ ]
[X] [ ] [ ] [ ] [ ]
```

### 3. Diagonal
5 números marcados em diagonal.

```
[X] [ ] [ ] [ ] [ ]     [ ] [ ] [ ] [ ] [X]
[ ] [X] [ ] [ ] [ ]     [ ] [ ] [ ] [X] [ ]
[ ] [ ] [F] [ ] [ ]  ou [ ] [ ] [F] [ ] [ ]
[ ] [ ] [ ] [X] [ ]     [ ] [X] [ ] [ ] [ ]
[ ] [ ] [ ] [ ] [X]     [X] [ ] [ ] [ ] [ ]
```

### 4. Quatro Cantos
4 cantos da cartela marcados.

```
[X] [ ] [ ] [ ] [X]
[ ] [ ] [ ] [ ] [ ]
[ ] [ ] [F] [ ] [ ]  ← BINGO!
[ ] [ ] [ ] [ ] [ ]
[X] [ ] [ ] [ ] [X]
```

### 5. Cartela Cheia (Blackout)
Todos os 25 números marcados.

## Fluxo de uma Partida

```
1. LOBBY
   └── Jogadores entram na sala
   └── Aguardam mínimo de jogadores (ou host inicia)

2. INÍCIO
   └── Cada jogador recebe cartela(s) gerada(s)
   └── Countdown de 5 segundos

3. SORTEIO (loop)
   └── Servidor sorteia número aleatório (1-75)
   └── Broadcast para todos jogadores
   └── Jogadores marcam na cartela (manual ou auto)
   └── Aguarda intervalo (5 segundos)
   └── Repete até alguém clamar BINGO

4. BINGO
   └── Jogador clica "BINGO!"
   └── Servidor VALIDA a cartela
   └── Se válido: declara vencedor
   └── Se inválido: penalidade (cooldown 10s)

5. FIM
   └── Mostra resultado
   └── Distribui recompensas (Gems, XP)
   └── Volta ao lobby
```

## Regras de Validação

### Marcação de Número
1. Número deve ter sido sorteado
2. Número deve existir na cartela do jogador
3. Número não pode estar já marcado

### Validação de BINGO
1. Verificar se todos números marcados foram sorteados
2. Verificar se padrão de vitória está completo
3. Verificar se jogador não está em cooldown

## Multi-Cartela (Game Pass)

- Jogadores podem ter até **4 cartelas** simultâneas
- Cada cartela é independente
- Pode clamar BINGO em qualquer cartela
- Aumenta chances mas não garante vitória

## Sistema de Cooldown

| Evento | Cooldown |
|--------|----------|
| BINGO inválido | 10 segundos |
| Entre partidas | 5 segundos |
| Spam de marcação | 0.1 segundos (debounce) |
