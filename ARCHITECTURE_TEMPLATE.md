## Flutter Clean Architecture Template (Generic)

This template helps you bootstrap any new Flutter app with a generic, domain-agnostic Clean Architecture layout. It is not tied to any specific backend, feature set, or library.

### Goals
- **Consistent layers**: domain, data, presentation (ux), core, config, shared
- **Feature-first**: each feature encapsulates `data`, `domain`, and `ux`
- **Cross-cutting**: shared helpers, errors, params, routing, theming

### Recommended directory layout
Copy or generate this structure into `lib/` of your new project. Treat files shown as examples; include only what you need.

```text
lib/
  main.dart                        # App entrypoint

  # Optional convenience files/folders — include only if used
  firebase_options.dart            # Firebase config (optional)
  generated/                       # Codegen outputs (optional)
    assets.dart
  res/                             # Resource references (optional)
    assets_res.dart

  config/                          # App-wide setup and wiring (optional)
    routing/
      routes.dart                  # Route definitions
      routing.dart                 # Router configuration / navigation helpers
    theme/
      app_colors.dart
      app_theme.dart
    di/                            # Dependency injection setup (optional)
      container.dart

  core/                            # Cross-cutting concerns (pure Dart where possible)
    connection/
      network_info.dart            # Network status, reachability, etc.
    constants/
      api_constants.dart
      enums/
        example_enum.dart
    errors/
      exceptions.dart
      failure.dart
    extensions/
      build_context_extension.dart
      color_extension.dart
    helpers/
      date_helper.dart
      image_helper.dart
      local_storage_helper.dart
    params/
      id_params.dart
      no_params.dart
      pagination_params.dart
    usecases/
      usecase.dart                 # Base UseCase interface/abstract class
    validators/
      textfield_validator.dart

  shared/                          # Reusable UI + navigation (optional)
    entities/
      navigation_page.dart
      navigation_widget.dart
    managers/
      routing_manager.dart
    pages/
      root_page.dart
      splash_page.dart
    widgets/
      primary_button.dart
      custom_text_field.dart

  features/                        # Feature modules (repeat per feature)
    example_feature/
      data/
        models/                    # DTOs / request-response models
        datasources/               # Remote/local data sources (optional split)
          remote/
          local/
        repositories_impl/         # Repository implementations (optional folder)
      domain/
        entities/
        repositories/              # Repository abstractions (interfaces)
        usecases/                  # Application-specific business rules
      ux/
        managers/                  # State management / controllers
        pages/                     # Screens/widgets
        widgets/                   # Feature-specific components
```

### Layer responsibilities
- **Domain**: Enterprise business rules (pure Dart). Contains `entities`, `repositories` (interfaces), `usecases`.
- **Data**: Repository implementations using `datasources` (remote/local) and `models`/DTOs.
- **Presentation (ux)**: UI and state (widgets/pages/managers). Depends only on domain abstractions.
- **Core**: Cross-cutting utilities (errors, params, helpers, validators, extensions, base usecase).
- **Config**: App-level wiring (routing, theming, DI), platform setup.
- **Shared**: Reusable UI/navigation used by multiple features.

### Naming conventions
- Files: `snake_case.dart`, folders: `snake_case`
- Use feature-oriented naming: `features/<feature>/<layer>/...`
- Use cases are verb phrases: `fetch_items.dart`, `create_item.dart`
- Repositories end with `_repository.dart`; services with `_service.dart`
- Managers end with `_manager.dart`; pages end with `_page.dart`

### Scaffolding a new feature
Minimal set of files and where to place them:

```text
features/<feature_name>/
  data/
    models/
    datasources/
      remote/
      local/
    repositories_impl/
  domain/
    entities/
    repositories/
    usecases/
  ux/
    managers/
    pages/
    widgets/
```

Suggested first artifacts (adapt to your needs):
- `domain/entities/<entity>.dart`
- `domain/repositories/<feature>_repository.dart` (interface)
- `domain/usecases/<verb>_<object>.dart`
- `data/models/<entity>_model.dart` (DTO)
- `data/datasources/remote/<source>.dart` and/or `local/<source>.dart`
- `data/repositories_impl/<feature>_repository_impl.dart`
- `ux/managers/<feature>_manager.dart`
- `ux/pages/<feature>_page.dart`

### Ready-to-run scaffold scripts
Use one of the following to generate the directory tree for a new project or feature.

PowerShell (Windows):
```powershell
# Run from the project root
param(
  [string]$FeatureName = "example"
)

$feature = $FeatureName.ToLower()

$dirs = @(
  "lib/config/routing",
  "lib/config/theme",
  "lib/config/di",
  "lib/core/connection",
  "lib/core/constants/enums",
  "lib/core/errors",
  "lib/core/extensions",
  "lib/core/helpers",
  "lib/core/params",
  "lib/core/usecases",
  "lib/core/validators",
  "lib/shared/entities",
  "lib/shared/managers",
  "lib/shared/pages",
  "lib/shared/widgets",
  "lib/features/$feature/data/models",
  "lib/features/$feature/data/datasources/remote",
  "lib/features/$feature/data/datasources/local",
  "lib/features/$feature/data/repositories_impl",
  "lib/features/$feature/domain/entities",
  "lib/features/$feature/domain/repositories",
  "lib/features/$feature/domain/usecases",
  "lib/features/$feature/ux/managers",
  "lib/features/$feature/ux/pages",
  "lib/features/$feature/ux/widgets"
)

$dirs | ForEach-Object { if (-not (Test-Path $_)) { New-Item -ItemType Directory -Force -Path $_ | Out-Null } }
Write-Host "Scaffold created for feature '$feature'"
```

Bash (macOS/Linux/Git Bash):
```bash
# Run from the project root
feature=${1:-example}

mkdir -p \
  lib/config/routing \
  lib/config/theme \
  lib/config/di \
  lib/core/connection \
  lib/core/constants/enums \
  lib/core/errors \
  lib/core/extensions \
  lib/core/helpers \
  lib/core/params \
  lib/core/usecases \
  lib/core/validators \
  lib/shared/entities \
  lib/shared/managers \
  lib/shared/pages \
  lib/shared/widgets \
  lib/features/$feature/data/models \
  lib/features/$feature/data/datasources/remote \
  lib/features/$feature/data/datasources/local \
  lib/features/$feature/data/repositories_impl \
  lib/features/$feature/domain/entities \
  lib/features/$feature/domain/repositories \
  lib/features/$feature/domain/usecases \
  lib/features/$feature/ux/managers \
  lib/features/$feature/ux/pages \
  lib/features/$feature/ux/widgets

echo "Scaffold created for feature '$feature'"
```

### How to use this template
1. Create a new Flutter project: `flutter create your_app`
2. Copy this file into the root or your team docs; create folders as needed.
3. Run one of the scaffold scripts to create base directories and your first feature.
4. Implement domain first (entities, repositories, usecases), then data, then presentation.
5. Keep dependencies pointing inward; presentation depends on domain, data implements domain.

### Notes
- Everything is optional; include sections only if they serve your app.
- Adjust or remove `firebase_options.dart`, `generated/`, and `res/` if not needed.
- Prefer pure Dart in `domain` and most of `core` to maximize testability.
- Add `config/di` if you use dependency injection; otherwise wire dependencies manually.


