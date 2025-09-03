# 🎬 Cine Search

Aplicação Flutter multiplataforma para descoberta e exploração de filmes utilizando a API do The Movie Database (TMDB).

## 📱 Plataformas Suportadas
- **Mobile**: Android e iOS
- **Web**: Navegadores modernos
- **Desktop**: Windows, macOS, Linux (futuro)

## 🏗️ Arquitetura

Este projeto utiliza **Clean Architecture** com a seguinte estrutura:

### Core
- **Data Sources**: Implementações de APIs e cache local
- **Repositories**: Contratos e implementações para acesso a dados
- **Entities**: Modelos de domínio da aplicação
- **Use Cases**: Regras de negócio da aplicação
- **Services**: Serviços auxiliares (DI, HTTP, Storage)

### Features
- **Movies**: Funcionalidades relacionadas a filmes
  - ✅ Filmes em destaque (Top Rated)
  - ✅ Integração com API TMDB
  - ✅ Layout responsivo multiplataforma
  - 🔄 Detalhes do filme (em desenvolvimento)
  - 🔄 Busca de filmes (em desenvolvimento)
  - 🔄 Favoritos (em desenvolvimento)

## 📦 Principais Dependencies

| Package | Versão | Propósito |
|---------|---------|-----------|
| `get_it` | ^7.6.4 | Injeção de Dependência |
| `dio` | ^5.3.2 | Cliente HTTP para APIs |
| `shared_preferences` | ^2.2.2 | Armazenamento local |
| `provider` | ^6.1.1 | Gerenciamento de Estado |
| `dartz` | ^0.10.1 | Programação Funcional (Either) |

## 📁 Estrutura de Pastas

```
lib/
├── main.dart
├── app.dart
├── core/                           # Camada de domínio e dados
│   ├── data/
│   │   ├── datasources/           # APIs e fontes de dados
│   │   ├── models/                # Modelos de dados (DTOs)
│   │   └── repositories/          # Implementações de repositórios
│   ├── domain/
│   │   ├── entities/              # Entidades de negócio
│   │   ├── repositories/          # Contratos de repositórios
│   │   └── usecases/              # Casos de uso (regras de negócio)
│   ├── presentation/
│   │   ├── theme/                 # Tema e design system
│   │   ├── widgets/               # Widgets compartilhados
│   │   └── utils/                 # Utilitários de UI
│   └── services/
│       ├── dependency_injection/  # Configuração de DI
│       ├── http/                  # Cliente HTTP
│       └── storage/               # Armazenamento local
├── features/                       # Funcionalidades específicas
│   └── movies/
│       └── presentation/          # Apenas apresentação
│           ├── layouts/           # Layouts responsivos
│           ├── pages/
│           │   ├── web/           # Páginas otimizadas para web
│           │   ├── tablet/        # Páginas otimizadas para tablet
│           │   └── mobile/        # Páginas otimizadas para mobile
│           └── widgets/
│               ├── web/           # Widgets específicos para web
│               ├── tablet/        # Widgets específicos para tablet
│               ├── mobile/        # Widgets específicos para mobile
│               └── shared/        # Widgets compartilhados
└── shared/
    ├── constants/                 # Constantes da aplicação
    ├── extensions/                # Extensões do Dart/Flutter
    └── utils/                     # Utilitários responsivos
```

## 🎨 Design System

- **Tema**: Material Design 3
- **Cores**: Baseado no tema de cinema (tons escuros)
- **Typography**: Roboto
- **Componentes**: Reutilizáveis e modulares
- **Responsividade**: Layout adaptativo para mobile, tablet e web
  - Mobile: < 768px (2 colunas)
  - Tablet: 768px - 1024px (3 colunas)
  - Web: > 1024px (4 colunas, layout especial para telas > 1400px)

## 🚀 Como Executar

1. **Instalar dependências**:
   ```bash
   flutter pub get
   ```

2. **Executar no dispositivo/emulador**:
   ```bash
   flutter run
   ```

3. **Executar na web**:
   ```bash
   flutter run -d chrome
   ```

## 🔑 Configuração da API

1. Criar conta em [The Movie DB](https://www.themoviedb.org)
2. Gerar API Key
3. Executar com a chave da API:
   ```bash
   flutter run --dart-define=TMDB_API_KEY=sua_chave_aqui
   ```

### Funcionalidades da API Implementadas
- ✅ **Top Rated Movies**: Filmes mais bem avaliados (região BR)
- ✅ **Tratamento de Erros**: Estados de loading, erro e retry
- ✅ **Configuração Regional**: Português brasileiro (pt-BR)
- ✅ **Clean Architecture**: Repository pattern com Either<Failure, Success>

## 🧪 Testes

```bash
# Testes unitários
flutter test

# Testes de integração
flutter test integration_test/
```

## 🆕 Últimas Atualizações

### v1.1.0 - TMDB API Integration & Responsive Design
- ✅ **API Integration**: Integração completa com TMDB API
- ✅ **Featured Movies**: Seção "Em Destaque" com filmes top rated
- ✅ **Responsive Design**: Layout adaptativo para diferentes tamanhos de tela
- ✅ **Clean Architecture**: Implementação completa com Domain, Data e Presentation layers
- ✅ **Error Handling**: Tratamento robusto de erros com retry automático
- ✅ **State Management**: Provider para gerenciamento de estado
- ✅ **Design System**: Componentes reutilizáveis e tema consistente

### Melhorias de Responsividade
- **Telas grandes (> 1400px)**: Layout em grid com filme principal + secundários
- **Telas médias (1024-1400px)**: Carousel aprimorado com preview
- **Mobile/Tablet**: Layout otimizado para toque
- **Espaçamento dinâmico**: Padding e spacing que escalam com o tamanho da tela

## 📄 License

Este projeto está sob a licença MIT.
