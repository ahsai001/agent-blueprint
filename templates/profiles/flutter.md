# SPECIFIC PROFILE: FLUTTER & DART

Architecture and code quality guide for Flutter projects (Mobile, Web, Desktop).

---

### 1. 3-Layer Architecture (Clean Architecture)
Feature structure must follow a strict 3-layer separation:
```
feature_name/
├── presentation/   # UI: Page/Screen, Widget components, Cubit/Bloc/State
├── domain/         # Pure Business Logic: Entity, UseCase, IRepository (Interface)
└── data/           # External: Model (fromJson/toJson), Datasource (API/Local DB), RepositoryImpl
```

- **Data Flow Rules (Unidirectional)**:
  - `Presentation` -> calls `Domain (UseCase)` -> calls `Domain (IRepository)`.
  - `Data (RepositoryImpl)` -> implements `IRepository` and calls `Datasource`.
  - **Forbidden**: Widgets or Cubits importing files directly from the `data/` folder (`Model`, `Datasource`, `Dio/Http`). All data received by the UI must be domain `Entity` objects.

---

### 2. State Management (Bloc / Cubit)
- Separate states into clear classes (`Initial`, `Loading`, `Loaded`, `Error`).
- Do not place complex business logic inside widget callbacks (`onTap`, `onPressed`). Delegate events to the Cubit/Bloc.
- Use `BlocBuilder` for reactive UI rendering, and `BlocListener` / `BlocConsumer` for side effects (navigation, dialogs, SnackBars).

---

### 3. Front End Data Formatting Standardization (Date Time & Number)
The Front End is fully responsible for all display formatting of numeric and date/time data received raw (*raw data*) from the backend:
- **Numbers, Decimals & Currency**:
  - All numeric fields from the API must be mapped to numeric types (`double`, `int`, or `num`) in Models and Entities.
  - Display formatting (thousand separators, currency symbols `"Rp"`, abbreviations `"Jt"`/`"M"`, percentages `"%"`): **MUST** be done in the Presentation layer (Widget/UI) using `NumberFormat` from the `intl` package or standard formatter helpers.
  - **Forbidden** from storing pre-formatted strings inside State or Entities. Keep the raw numeric values so they remain valid for calculations, charts, and table sorting.
- **Date & Time**:
  - Dates/times are received from the API in standard formats (`YYYY-MM-DD`, `YYYY-MM-DD HH:mm:ss`, or ISO-8601).
  - UI display formats (such as `"24 Okt 2026"`, `"24/10/2026 14:30"`) must be constructed in the Presentation layer using `DateFormat` from the `intl` package and support the active locale (`context.locale`).
  - For date input/filter controllers, separate the function that retrieves the API payload value (ISO/raw) from the function that retrieves the UI display text. Avoid duplicating date variables in the Cubit if the controller already manages them.

---

### 4. Screen & Responsiveness (Screen Matrix & Theming)
- **Screen & Aspect Ratio Adaptability**: Designs and widgets **MUST adapt to various screen sizes** (Mobile 360px-412px, Tablet, Desktop, Ultra-wide) as well as **screen orientations/ratios** (Portrait, Landscape, Split-screen).
- **Zero Layout Overflow**: Do not use rigid static width/height dimensions without responsive wrappers (`Expanded`, `Flexible`, `SingleChildScrollView`, or `LayoutBuilder`) to prevent `RenderFlex overflowed` errors.
- **Dark Mode & Light Mode Support**:
  - All pages, dialogs, modals, tables, and cards must support both Dark Mode and Light Mode using the Global Theme (`Theme.of(context).colorScheme`, `context.textTheme`).
  - Ensure contrast for text, labels, and icons is high enough and clearly legible in both modes. Avoid using dark primary colors directly on text over dark backgrounds without adaptive accents.

---

### 5. Datasource Error Handling & Zero-Dummy in Filters
- **Datasource Must Return `Future.error(e)`**: In all Datasources (both remote and local), if an exception/failure occurs in a `try-catch` block, you **MUST** rethrow or return `Future.error(e)`. Do not swallow errors or silently return dummy/mock fallback data.
- **Zero-Dummy in Filters / Dropdowns**: Dropdown filter options must come purely from the API/DataSource or provided parameters. Do not add fake lists / hardcoded fallbacks when the API is not ready or empty; display a clean empty state (`No data available` via `tr()`).

---

### 6. Internationalization (i18n) JSON Parity
- All UI text displayed to the user must use localization keys (`context.tr('key')` or `AppLocalizations`).
- Whenever adding a new key in `assets/translations/id.json`, you **MUST** add the same key in `assets/translations/en.json`.
- **Strict Separation**: `id.json` is strictly for Indonesian, `en.json` is strictly for English.
- **Modular & Duplication-Free**: Use reusable keys for identical meanings (e.g., `"date"` for all date labels).

---

### 7. Verification Commands & FVM (Quality Gate)
- **FVM Required if Configured**: If the project has a `.fvmrc` file or `.fvm/` folder, you **MUST** run commands through `fvm` (`fvm flutter ...`, `fvm dart ...`) so the Flutter/Dart SDK version stays consistent with the project.

Before marking a feature as complete:
```bash
# Use the `fvm ` prefix if the project uses FVM (.fvmrc / .fvm/)
# 1. Format code
flutter format lib/ test/

# 2. Static analysis
flutter analyze

# 3. Unit tests (if available)
flutter test
```

---

### 8. Versioning & Release Policy (`major.minor.patch+buildnumber`)
- **No Auto-Bump Versioning**: The agent is **FORBIDDEN** from bumping the application version automatically; wait for explicit instructions from the user before performing a version bump / release.
- **Numbering Rules (`major.minor.patch+buildnumber`)**:
  1. `buildnumber`: sequential build number (integer) that **always increments monotonically by +1** on every new build/release and is **never reset** even when `major`/`minor`/`patch` increases.
  2. `patch`: bug fixes, optimizations, or minor adjustments to existing features.
  3. `minor`: adding new features or modules that remain backward-compatible with previous versions (when incremented, `patch` resets to `0`).
  4. `major`: major changes, *breaking changes*, or architectural overhauls / next-generation releases (when incremented, `minor` and `patch` reset to `0`).
- **Release Commit Format**: `release v<major>.<minor>.<patch>-<buildnumber>` (**no space** after `v`), example: `release v1.7.17-12`.
- **Release Files**: When the user instructs to bump the version, update `pubspec.yaml` (`version: <major>.<minor>.<patch>+<buildnumber>`) and the application changelog/history file (e.g., `app_history_page.dart`, if available).
