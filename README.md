# 🎮 Kaela_game

> **"A natureza não é mãe. É juíza. E o júri nunca dorme."**

Um jogo 2D em desenvolvimento feito com **Flutter** e **Bonfire Engine**, baseado na história de **Kaela** — a única sobrevivente de uma vila "purificada" pela própria natureza.

![Gameplay Preview](docs/gameplay_preview.png)
*(Prévia do protótipo rodando no Windows: movimentação da personagem, cenário de tiles e física de pulo.)*

---

## 📖 Sobre o Jogo

Kaela nasceu em Aldravia, uma vila próspera que acreditava ter um pacto com a terra. Quando a natureza decidiu "podar" a vila com fogo e óleo negro, Kaela sobreviveu porque se tornou vazia como a pedra — e o Monólito a engoliu.

Agora ela carrega um pacote com **sete sementes mortas e um punhado de cinzas**, testemunhando o equilíbrio cruel do mundo. Sua jornada não é de vingança, mas de observação.

> ⚠️ **Nota:** Este é um projeto em desenvolvimento ativo. A lore completa está sendo adaptada para mecânicas de jogo.

---

## 🛠️ Stack Técnica

| Tecnologia | Função |
|---|---|
| **Flutter** | Base do projeto (multiplataforma) |
| **Bonfire Engine** | Engine de jogos 2D para Flutter (componentes, física, câmera, mapas) |
| **Tiled / Tilesets** | Construção dos cenários e colisões do mapa |
| **Sprites artesanais** | Personagem e assets visuais desenhados e integrados manualmente |
| **Dart** | Linguagem principal do projeto |

---

## 🎨 Arte e Sprites

As sprites são criadas e ajustadas manualmente, frame a frame. A personagem carrega o peso de ser metade humana, metade pedra — e isso se reflete na animação e no design.

**Progresso atual:**
- ✅ Sprite base da Kaela (com distinção de cores para cabelo, roupas e sapatos)
- ✅ Animações de caminhada, idle e pulo da Kaela
- ✅ Animação de ataque da Kaela integrada
- ✅ Animações de idle, corrida e ataque dos Goblins
- ✅ Sistema de vida da Kaela com barra de HUD
- ✅ Sistema básico de combate corpo a corpo
- ✅ Tileset base (pedra, terra, grama, blocos e objetos de cenário)
- ⏳ Animação de morte da Kaela e dos inimigos
- ⏳ Cenários específicos da lore (vila de Aldravia em chamas, Monólito)

---

## 🆕 Novas Atualizações

- **Animações dos personagens em reconstrução:** os spritesheets e os ciclos de animação de Kaela, Darius e Goblins estão sendo refeitos para melhorar visualização, alinhamento dos quadros e integração com o movimento.
- **Kaela:** normalização das spritesheets para tamanho, escala e alinhamento consistentes nas ações de idle, caminhada, ataque, pulo e defesa.
- **Darius:** implementação do personagem aliado, com spritesheets próprias, inteligência artificial de combate contra Goblins e sistema de diálogo.
- **Sistema de estado global:** `GameState` ampliado para controlar vida, petrificação, sementes restantes e o estado do trevo.
- **Testes automatizados:** correção da API de `GameState` e validação da vida, dano, petrificação, sementes, Kaela e Goblins.
- **Limpeza do projeto:** comentários de desenvolvimento foram removidos dos arquivos Dart da implementação principal.
- **Sistema de combate:** Kaela possui ataque corpo a corpo com dano, empurrão e cooldown.
- **Animação de ataque:** novo spritesheet `kaela_attack.png` com cinco quadros.
- **Barra de vida:** HUD integrado ao jogo com atualização em tempo real.
- **Estado global:** criação de `GameState` para vida, petrificação, sementes e progresso da história.
- **Defesa da personagem:** os ataques recebidos por Kaela têm redução de dano baseada em sua defesa.
- **Goblin funcional:** dois inimigos patrulham o mapa, perseguem Kaela ao se aproximarem e atacam em curto alcance.
- **Barra de vida dos inimigos:** cada Goblin possui uma barra de vida baseada no dano recebido.
- **Animações dos Goblins:** idle, corrida e ataque integrados ao comportamento do inimigo.
- **Colisões refinadas:** hitbox personalizada aplicada à personagem para melhorar a detecção de contatos.

---

## 🚀 Progresso do Desenvolvimento

### ✅ Concluído
- [x] Estrutura multiplataforma (Android, iOS, Web, Windows, Linux, macOS)
- [x] Runner Windows com console output e DPI awareness para debug
- [x] Integração inicial do mapa usando **Bonfire** (visível na prévia)
- [x] Sprite base da Kaela integrada
- [x] Animações de idle, caminhada, pulo e ataque da Kaela
- [x] Funcionalidade de física e pulo implementada
- [x] Sistema básico de combate corpo a corpo
- [x] HUD de vida da Kaela com estado global
- [x] Inimigos Goblin com patrulha, perseguição e ataque
- [x] Barras de vida e animações dos inimigos
- [x] Sistema de defesa contra dano recebido
- [x] Sistema de assets e organização de pastas de tiles em `assets/images`

### 🔄 Em Andamento
- [ ] Refinamento das colisões do mapa (evitar que a personagem atravesse blocos)
- [ ] Integração da câmera seguindo a personagem (Camera do Bonfire)
- [ ] Animações de interação e morte
- [ ] Cenário inicial (ruínas de Aldravia)
- [ ] Refazer as animações de Kaela, Darius e Goblins

### 📋 Planejado (Roadmap)
- [ ] Mecânica do "Pacote de Sementes" (ativação de efeitos únicos por semente)
- [ ] Sistema de "Visão de Pedra" (tocar rochas no mapa para ver o passado)
- [ ] Cena do Monólito (flashback interativo)
- [ ] Sistema de diálogos e NPCs
- [ ] Múltiplos finais baseados na "humanidade" restante da Kaela

---

## 📁 Estrutura do Projeto

```text
Kaela_game/
├── android/          # Configuração Android
├── ios/              # Configuração iOS
├── linux/            # Configuração Linux
├── macos/            # Configuração macOS
├── web/              # Configuração Web
├── windows/          # Configuração Windows
├── assets/
│   └── images/       # Sprites da Kaela, tilesets e assets visuais
├── lib/              # Código principal do jogo (Dart + Bonfire)
├── docs/             # Imagens para o README (ex: gameplay_preview.png)
├── test/             # Testes
├── pubspec.yaml      # Dependências do projeto
└── README.md
```