# Technology Stack

## Framework & Language
- **Flutter SDK 3.5.4+** - Cross-platform mobile development framework
- **Dart** - Primary programming language

## Architecture Pattern
- **Clean Architecture** with Domain-Driven Design (DDD)
- **BLoC Pattern** for state management using `flutter_bloc`
- **Dependency Injection** using `get_it` and `injectable`

## Key Dependencies

### State Management & Architecture
- `flutter_bloc: ^8.1.6` - BLoC pattern implementation
- `bloc: ^8.1.4` - Core BLoC library
- `get_it: ^8.0.3` - Service locator for dependency injection
- `injectable: ^2.5.0` - Code generation for dependency injection
- `equatable: ^2.0.7` - Value equality for Dart objects

### Navigation & Routing
- `go_router: ^14.7.2` - Declarative routing solution

### Network & Data
- `dio: ^5.8.0+1` - HTTP client for API calls
- `shared_preferences: ^2.5.1` - Local key-value storage
- `connectivity_plus: ^6.1.2` - Network connectivity monitoring
- `dartz: ^0.10.1` - Functional programming utilities

### UI & Design
- `flutter_screenutil: ^5.9.3` - Screen adaptation utilities
- `google_fonts: ^6.2.1` - Google Fonts integration
- `hugeicons: ^0.0.7` - Icon library
- `flutter_svg: ^2.0.5` - SVG rendering
- `shimmer: ^3.0.0` - Loading animations
- `flash: ^3.1.1` - In-app notifications
- `fluttertoast: ^8.2.11` - Toast messages

### UI Components & Widgets
- `country_code_picker: ^3.2.0` - Country code selection
- `pin_code_fields: ^8.0.1` - PIN input fields
- `smooth_page_indicator: ^1.2.1` - Page indicators
- `timeline_tile: ^2.0.0` - Timeline UI components
- `pie_chart: ^5.4.0` - Chart visualizations
- `table_calendar: ^3.0.9` - Calendar widget
- `flutter_map: ^5.0.0` - Map integration
- `latlong2: ^0.9.0` - Latitude/longitude utilities

### Device & Permissions
- `image_picker: ^1.0.7` - Image selection from device
- `permission_handler: ^11.2.0` - Device permissions management
- `device_info_plus: ^9.1.1` - Device information

### Code Generation & Serialization
- `freezed: ^2.5.7` - Immutable classes and unions
- `json_serializable: ^6.9.0` - JSON serialization
- `json_annotation: ^4.9.0` - JSON annotations
- `freezed_annotation: ^2.4.4` - Freezed annotations
- `build_runner: ^2.4.13` - Code generation runner

### Development & Testing
- `flutter_lints: ^4.0.0` - Linting rules
- `very_good_analysis: ^6.0.0` - Additional linting rules
- `bloc_test: ^9.1.7` - BLoC testing utilities
- `mocktail: ^1.0.4` - Mocking framework

### Splash & Localization
- `flutter_native_splash: ^2.4.4` - Native splash screen
- `flutter_localizations` - Internationalization support
- `intl: ^0.19.0` - Internationalization utilities

## Common Commands

### Development
```bash
# Get dependencies
flutter pub get

# Run with hot reload
flutter run

# Run on specific device
flutter run -d <device_id>

# Clean project
flutter clean
```

### Code Generation
```bash
# Generate code once
flutter packages pub run build_runner build

# Watch for changes and regenerate
flutter packages pub run build_runner watch

# Clean and rebuild generated files
flutter packages pub run build_runner build --delete-conflicting-outputs
```

### Testing
```bash
# Run all tests
flutter test

# Run tests with coverage
flutter test --coverage

# Run specific test file
flutter test test/path/to/test_file.dart
```

### Build & Release
```bash
# Build APK (debug)
flutter build apk

# Build APK (release)
flutter build apk --release

# Build iOS
flutter build ios

# Build for web
flutter build web

# Build for Windows
flutter build windows

# Build for macOS
flutter build macos

# Build for Linux
flutter build linux
```

### Analysis & Maintenance
```bash
# Analyze code
flutter analyze

# Check for outdated dependencies
flutter pub outdated

# Upgrade dependencies
flutter pub upgrade
```

## Code Style & Conventions
- Uses `very_good_analysis` and `flutter_lints` for comprehensive linting
- Follows standard Dart/Flutter conventions with snake_case for files
- BLoC pattern for all state management with clear event/state separation
- Clean Architecture principles with strict layer separation
- Dependency injection using `injectable` with code generation
- Immutable data classes using `freezed` for entities and DTOs