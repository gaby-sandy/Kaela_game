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
- ✅ Animação de pulo integrada (`feat: Add jump functionality and sprite for Kaela character`)
- ✅ Tileset base (pedra, terra, grama, blocos e objetos de cenário)
- ⏳ Animações de caminhada, idle e interação
- ⏳ Cenários específicos da lore (vila de Aldravia em chamas, Monólito)

---

## 🚀 Progresso do Desenvolvimento

### ✅ Concluído
- [x] Estrutura multiplataforma (Android, iOS, Web, Windows, Linux, macOS)
- [x] Runner Windows com console output e DPI awareness para debug
- [x] Integração inicial do mapa usando **Bonfire** (visível na prévia)
- [x] Sprite base da Kaela integrada
- [x] Funcionalidade de física e pulo implementada
- [x] Sistema de assets e organização de pastas de tiles em `assets/images`

### 🔄 Em Andamento
- [ ] Refinamento das colisões do mapa (evitar que a personagem atravesse blocos)
- [ ] Integração da câmera seguindo a personagem (Camera do Bonfire)
- [ ] Animações de caminhada e idle
- [ ] Cenário inicial (ruínas de Aldravia)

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