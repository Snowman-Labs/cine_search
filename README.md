# 🎬 CineSearch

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
  - Listagem de filmes
  - Detalhes do filme  
  - Busca de filmes
  - Favoritos

## 📦 Principais Dependencies

| Package | Versão | Propósito |
|---------|---------|-----------|
| `get_it` | ^7.6.4 | Injeção de Dependência |
| `dio` | ^5.3.2 | Cliente HTTP para APIs |
| `shared_preferences` | ^2.2.2 | Armazenamento local |
| `provider` | ^6.1.1 | Gerenciamento de Estado |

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
3. Configurar no arquivo de constantes da aplicação

## 🧪 Testes

```bash
# Testes unitários
flutter test

# Testes de integração
flutter test integration_test/
```

## 📄 License

Este projeto está sob a licença MIT.
