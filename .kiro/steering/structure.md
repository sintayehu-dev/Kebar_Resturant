# Project Structure

## Root Directory Organization
```
lib/
├── core/                    # Shared utilities and infrastructure
├── features/               # Bounded contexts (domain features)
├── main.dart              # Application entry point
├── app_widget.dart        # Root app widget
└── bootstrap.dart         # App initialization and setup
```

## Core Directory Structure
The `core/` directory contains shared utilities used across all features:

```
core/
├── application/           # App-level BLoCs and state management
├── constants/            # App-wide constants
├── di/                   # Dependency injection configuration
├── errors/               # Error handling utilities
├── handlers/             # Global handlers (network, etc.)
├── navigation/           # Navigation utilities
├── presentation/         # Shared UI components
├── router/               # App routing configuration
├── services/             # Shared services
├── theme/                # App theming and styling
├── utils/                # Common utilities
├── validation_pipe/      # Input validation
├── value_failures/       # Value object failures
└── value_object/         # Domain value objects
```

## Features Directory (Bounded Contexts)
Each feature follows Clean Architecture with DDD principles:

```
features/
├── auth/                 # Authentication bounded context
├── accounts/             # Account management
├── Analytics/            # Analytics and reporting
└── journal_entry/        # Journal and mood tracking
```

## Feature Internal Structure
Each bounded context follows this consistent structure:

```
feature_name/
├── api/                  # External API for inter-context communication
│   ├── dto/             # Data transfer objects
│   ├── mappers/         # DTO <-> Entity mappers
│   └── services/        # Services for other contexts
├── application/          # Use cases and business logic
│   └── [use_case]/      # Specific use case implementations
├── domain/               # Core business logic
│   ├── entities/        # Domain entities
│   └── repositories/    # Repository interfaces
├── infrastructure/       # External concerns implementation
│   ├── repositories/    # Repository implementations
│   └── datasources/     # Data source implementations
└── presentation/         # UI layer
    ├── bloc/            # BLoC state management
    ├── pages/           # Screen/page widgets
    └── widgets/         # Feature-specific widgets
```

## Key Architectural Principles

### Bounded Context Communication
- Each feature exposes an `api/` layer for inter-context communication
- No direct dependencies between feature domains
- Communication through well-defined DTOs and services

### Clean Architecture Layers
1. **Presentation**: UI components, BLoCs, pages, widgets
2. **Application**: Use cases, business logic coordination
3. **Domain**: Entities, repository interfaces, core business rules
4. **Infrastructure**: External implementations, data sources, API clients

### File Naming Conventions
- Use snake_case for file and directory names
- BLoC files: `feature_bloc.dart`, `feature_event.dart`, `feature_state.dart`
- Entity files: `entity_name.dart`
- Repository interfaces: `i_repository_name.dart`
- Repository implementations: `repository_name.dart`

### Import Organization
1. Dart/Flutter imports first
2. Third-party package imports
3. Local project imports (grouped by layer)
4. Relative imports last

## Asset Organization
```
assets/
├── images/              # Image assets
├── gohbetoch_logo_horizontal.png
├── gohbetoch_logo_vertical.png
└── send_cobrand.png
```

## Platform-Specific Code
- `android/` - Android-specific configurations
- `ios/` - iOS-specific configurations  
- `web/` - Web-specific configurations
- `windows/`, `linux/`, `macos/` - Desktop platform configurations