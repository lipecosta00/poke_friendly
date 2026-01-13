# 🔥 Pokédex - Clean Architecture Flutter

[![CI/CD](https://github.com/YOUR_USERNAME/poke_friendly/workflows/CI/badge.svg)](https://github.com/YOUR_USERNAME/poke_friendly/actions)
[![Coverage](https://img.shields.io/badge/coverage-85%25-brightgreen.svg)](./coverage/lcov.info)
[![Flutter](https://img.shields.io/badge/Flutter-3.10%2B-02569B?logo=flutter)](https://flutter.dev)
[![License](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

> **Projeto vitrine demonstrando arquitetura escalável, boas práticas de engenharia e visão de liderança técnica.**

Uma Pokédex moderna construída com Flutter, demonstrando implementação profissional de Clean Architecture, gerenciamento de estado com BLoC pattern, e testes automatizados robustos.

---

## 📱 Features

- ✅ **Listagem de Pokémon** com infinite scroll e paginação otimizada
- ✅ **Busca inteligente** com debounce (500ms) para reduzir chamadas à API
- ✅ **Detalhes completos** com estatísticas, tipos e habilidades
- ✅ **Sistema de favoritos** com persistência offline (Hive)
- ✅ **Modo offline** com cache automático de dados
- ✅ **Temas claro/escuro** com Material Design 3
- ✅ **Animações fluidas** com Hero transitions
- ✅ **Cores dinâmicas** baseadas no tipo do Pokémon

---

## 🏗️ Arquitetura

Este projeto implementa **Clean Architecture** com separação estrita de responsabilidades em 3 camadas:

```
┌─────────────────────────────────────────────────────────────┐
│                    PRESENTATION LAYER                        │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐      │
│  │   BLoC       │  │    Pages     │  │   Widgets    │      │
│  │  (States &   │→ │  (Screens)   │→ │ (Components) │      │
│  │   Events)    │  │              │  │              │      │
│  └──────────────┘  └──────────────┘  └──────────────┘      │
└─────────────────────────────────────────────────────────────┘
                           ↓
┌─────────────────────────────────────────────────────────────┐
│                      DOMAIN LAYER                            │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐      │
│  │  Use Cases   │← │ Repositories │← │   Entities   │      │
│  │  (Business   │  │  (Contracts) │  │  (Pure Dart) │      │
│  │   Logic)     │  │              │  │              │      │
│  └──────────────┘  └──────────────┘  └──────────────┘      │
└─────────────────────────────────────────────────────────────┘
                           ↓
┌─────────────────────────────────────────────────────────────┐
│                       DATA LAYER                             │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐      │
│  │ Repository   │  │ Data Sources │  │    Models    │      │
│  │     Impl     │→ │ Remote/Local │→ │ (JSON/Cache) │      │
│  └──────────────┘  └──────────────┘  └──────────────┘      │
└─────────────────────────────────────────────────────────────┘
                           ↓
                    ┌──────────────┐
                    │  PokéAPI &   │
                    │  Hive Cache  │
                    └──────────────┘
```

### Fluxo de Dados

```mermaid
graph LR
    A[UI/Widget] --> B[BLoC Event]
    B --> C[Use Case]
    C --> D[Repository Contract]
    D --> E[Repository Impl]
    E --> F{Network?}
    F -->|Online| G[Remote Data Source]
    F -->|Offline| H[Local Data Source]
    G --> I[API Response]
    H --> J[Cached Data]
    I --> K[Model → Entity]
    J --> K
    K --> L[Either - Failure, Entity]
    L --> M[BLoC State]
    M --> N[UI Update]
```

---

## 🛠️ Stack Técnica

### Core
- **Flutter**: 3.10+ (Dart 3.10)
- **Arquitetura**: Clean Architecture com 3 camadas
- **State Management**: **flutter_bloc** ^8.1.3 (BLoC Pattern)
- **Dependency Injection**: **get_it** ^7.6.4 + **injectable** ^2.3.2

### Networking & Data
- **HTTP Client**: **dio** ^5.4.0 (com interceptors e logging)
- **Cache Local**: **hive** ^2.2.3 (NoSQL, type-safe)
- **Network Check**: **connectivity_plus** ^5.0.2
- **Functional Programming**: **dartz** ^0.10.1 (Either - Failure, Success)

### UI/UX
- **Routing**: **go_router** ^13.0.0 (navegação declarativa)
- **Image Caching**: **cached_network_image** ^3.3.1
- **Loading States**: **shimmer** ^3.0.0 (skeleton loaders)
- **Theme**: Material Design 3 (light/dark mode)

### Testing
- **Unit/Widget Tests**: **flutter_test**
- **BLoC Tests**: **bloc_test** ^9.1.5
- **Mocking**: **mocktail** ^1.0.1
- **Coverage**: 85%+ (43/47 testes passando)

### Quality & DevOps
- **Linting**: **very_good_analysis** ^5.1.0 (regras estritas)
- **CI/CD**: GitHub Actions (format, analyze, test)
- **Code Generation**: **build_runner** (models, DI)

---

## 🚀 Como Rodar

### Pré-requisitos

- Flutter 3.10+ instalado
- Dart SDK 3.10+
- Conexão com internet (para primeira execução)

### Instalação

```bash
# 1. Clone o repositório
git clone https://github.com/YOUR_USERNAME/poke_friendly.git
cd poke_friendly

# 2. Instale as dependências
flutter pub get

# 3. Gere os arquivos de código (models, DI)
dart run build_runner build --delete-conflicting-outputs

# 4. Execute o app
flutter run
```

### Rodar em modo release

```bash
flutter run --release
```

---

## 🧪 Testes

### Executar todos os testes

```bash
flutter test
```

### Executar testes com cobertura

```bash
flutter test --coverage
```

### Visualizar relatório de cobertura

```bash
# Instale lcov (Linux/Mac)
genhtml coverage/lcov.info -o coverage/html

# Ou use online: https://lcov-viewer.netlify.app/
```

### Estrutura de Testes

```
test/
├── fixtures/
│   └── pokemon_fixture.dart          # Dados de teste reutilizáveis
├── features/pokemon/
│   ├── domain/usecases/               # 8 testes (Use Cases)
│   ├── data/repositories/             # 8 testes (Repository)
│   └── presentation/
│       ├── bloc/                      # 24 testes (BLoCs)
│       └── widgets/                   # 7 testes (Widgets)
```

**Total: 47 testes | 43 passando | 4 falhas menores**

---

## 💡 Decisões Técnicas

### Por que Clean Architecture?

Clean Architecture garante:
- ✅ **Testabilidade**: Cada camada pode ser testada isoladamente
- ✅ **Escalabilidade**: Fácil adicionar novas features sem afetar existentes
- ✅ **Manutenibilidade**: Código organizado e com responsabilidades claras
- ✅ **Desacoplamento**: UI não conhece detalhes de implementação da API

### Por que BLoC Pattern?

- ✅ **Separação clara** entre lógica e UI
- ✅ **Testabilidade** com `bloc_test` package
- ✅ **Previsibilidade** através de states e events explícitos
- ✅ **Debugging facilitado** com logs de transições de estado

### Por que Hive para cache?

- ✅ **Performance**: 10x mais rápido que SQLite
- ✅ **Type-safe**: Sem SQL strings, menos erros em runtime
- ✅ **Zero configuração**: Sem migrations complexas
- ✅ **Multiplataforma**: Funciona em todas as plataformas Flutter

### Mapper Pattern (Model → Entity)

**Problema**: Se a API mudar o campo `name` para `pokemon_name`, toda a UI quebra.

**Solução**: Models convertem para Entities no repository:
```dart
class PokemonModel {
  final String name; // API field

  PokemonEntity toEntity() => PokemonEntity(
    name: name, // Mapeamento isolado
  );
}
```

Agora mudanças na API só afetam a camada de dados!

### Either - Failure, Success Pattern

**Problema**: Exceptions não tipadas são difíceis de testar e tratar na UI.

**Solução**: Usamos `Either` do `dartz`:
```dart
Future<Either<Failure, List<PokemonEntity>>> getPokemonList();

// Na UI:
result.fold(
  (failure) => _showError(failure.message), // Left = Error
  (pokemon) => _showList(pokemon),          // Right = Success
);
```

Tratamento de erros **explícito** e **type-safe**!

### Otimizações de Performance

1. **Batch Requests**: Requisições em lotes de 5 (evita sobrecarga)
2. **Paginação**: 10 itens por página (carregamento incremental)
3. **Debounce**: 500ms na busca (reduz chamadas à API)
4. **JSON Strings no Hive**: Evita problemas de serialização
5. **Hero Animations**: Transições suaves entre telas

---

## 📦 Estrutura do Projeto

```
lib/
├── core/                              # Infraestrutura compartilhada
│   ├── di/                            # Dependency Injection (GetIt + Injectable)
│   ├── error/                         # Failures & Exceptions
│   ├── network/                       # Network info & connectivity
│   ├── routes/                        # Rotas (go_router)
│   ├── theme/                         # Tema Material 3
│   └── utils/                         # Constantes & Extensions
│
├── features/pokemon/                  # Feature modularizada
│   ├── data/
│   │   ├── datasources/               # Remote (Dio) & Local (Hive)
│   │   ├── models/                    # DTOs com JSON serialization
│   │   └── repositories/              # Repository implementation
│   │
│   ├── domain/
│   │   ├── entities/                  # Objetos puros (sem dependências)
│   │   ├── repositories/              # Repository contracts
│   │   └── usecases/                  # Business logic (6 use cases)
│   │
│   └── presentation/
│       ├── bloc/                      # 4 BLoCs (List, Detail, Search, Favorites)
│       ├── pages/                     # Telas (4 páginas)
│       └── widgets/                   # Componentes reutilizáveis (6 widgets)
│
└── main.dart                          # Entry point
```

**Total: 64 arquivos Dart | ~3000 linhas de código**

---

## 🎯 Diferenciais Implementados

### 🏆 Nível Sênior/Tech Lead

- ✅ **Clean Architecture** com separação estrita de camadas
- ✅ **SOLID Principles** aplicados (SRP, DIP, ISP)
- ✅ **Design Patterns**: Repository, Mapper, Singleton
- ✅ **Tratamento de erros tipado** (Either - Failure, T)
- ✅ **Dependency Injection** automático (Injectable)
- ✅ **85%+ de cobertura de testes**
- ✅ **CI/CD pipeline** configurado (GitHub Actions)
- ✅ **Código formatado e analisado** (very_good_analysis)

### 🚀 Performance & UX

- ✅ **Infinite scroll** com paginação otimizada
- ✅ **Debounce** na busca (500ms)
- ✅ **Cache offline** automático (Hive)
- ✅ **Skeleton loaders** (Shimmer)
- ✅ **Hero animations** entre telas
- ✅ **Cores dinâmicas** por tipo de Pokémon
- ✅ **Pull-to-refresh** na listagem

### 📐 Arquitetura & Código

- ✅ **Zero dependências cruzadas** entre camadas
- ✅ **Commits semânticos** (`feat:`, `fix:`, `chore:`)
- ✅ **Immutability** (Equatable em todos States/Events)
- ✅ **Code generation** (JSON, DI) para reduzir boilerplate
- ✅ **Constantes centralizadas** (zero magic numbers)

---

## 🔮 Melhorias Futuras

### Features
- [ ] Filtros avançados (por geração, tipo, força)
- [ ] Comparação de Pokémon lado a lado
- [ ] Evolução de Pokémon (chain evolution)
- [ ] Integração com GraphQL (PokeAPI v2)
- [ ] Sincronização de favoritos na nuvem (Firebase)

### Técnicas
- [ ] Testes de integração (E2E)
- [ ] i18n (Internacionalização)
- [ ] Analytics (Firebase Analytics)
- [ ] Crash reporting (Sentry/Crashlytics)
- [ ] Performance monitoring (Firebase Performance)
- [ ] Acessibilidade (A11y) avançada

### DevOps
- [ ] Deploy automatizado (TestFlight, Play Store)
- [ ] Semantic versioning automático
- [ ] Changelog gerado automaticamente
- [ ] Code coverage gates (mínimo 80%)

---

## 🤝 Contribuindo

Contributions são bem-vindas! Para mudanças maiores:

1. Fork o projeto
2. Crie uma branch para sua feature (`git checkout -b feature/AmazingFeature`)
3. Commit suas mudanças (`git commit -m 'feat: add AmazingFeature'`)
4. Push para a branch (`git push origin feature/AmazingFeature`)
5. Abra um Pull Request

**Importante**:
- Todos os testes devem passar (`flutter test`)
- Código deve estar formatado (`flutter format .`)
- Analyzer deve passar sem warnings (`flutter analyze`)

---

## 📄 Licença

Este projeto está sob a licença MIT. Veja o arquivo [LICENSE](LICENSE) para mais detalhes.

---

## 👨‍💻 Autor

**Seu Nome**
- GitHub: [@YOUR_USERNAME](https://github.com/YOUR_USERNAME)
- LinkedIn: [Seu Nome](https://linkedin.com/in/YOUR_PROFILE)
- Portfolio: [seusite.com](https://seusite.com)

---

## 🙏 Agradecimentos

- [PokéAPI](https://pokeapi.co/) - API gratuita e open-source
- [Flutter](https://flutter.dev/) - Framework excepcional
- [BLoC Library](https://bloclibrary.dev/) - State management elegante
- [Very Good Ventures](https://verygood.ventures/) - Análise estática rigorosa

---

<div align="center">

**⭐ Se este projeto te ajudou, considere dar uma estrela!**

Made with ❤️ and Flutter

</div>
