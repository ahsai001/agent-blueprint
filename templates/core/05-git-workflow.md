# GIT WORKFLOW & HOT-SPOT MERGE CONFLICT PROTOCOL

This rule prevents git merge conflicts on files frequently edited concurrently by multiple developers or agents.

---

### 1. Central Files Protocol (Hot-Spot Files)
Central files are files that are almost always modified whenever a new feature is added (e.g., Route tables, Dependency Injection Containers, Event Registries, Translation/i18n files).

- **Append-Only Rule**: Always add new registration lines at the bottom of the relevant section. Do not reorder or sort existing lines.
- **Preserve Injection Order**: In DI containers (Service Providers / Service Locators), singleton or factory initialization order often has order-sensitive dependencies. Do not shuffle existing stable registrations.

---

### 2. Dual-Mirroring Verification (Config & Language File Symmetry)
- **Environment Configuration**: Whenever adding a new environment variable in code or `.env`, you MUST add the same dummy variable to `.env.example` along with an explanatory comment.
- **Language Translations (i18n)**: If the project uses a multi-language system, every new key added (e.g., in `id.json`) MUST have its corresponding translation added to the other language files (e.g., `en.json`).
  - **Strict Language Separation**: `id.json` MUST contain pure Indonesian text only (never leave English strings in `id.json`). Conversely, `en.json` MUST contain pure English text only.
  - **Modularity & Anti-Duplication of Keys**: Keys in translation files MUST be modular and reusable across features. Do not create duplicate keys for identical meanings (e.g., use a `"date"` key for all date labels; do not duplicate `"filter_date"`, `"table_date"`, etc., if the meaning is the same).

---

### 3. Commit Message Convention (Conventional Commits)
Use the standard format:
```
<type>(<scope>): <concise, clear description>
```
- `feat`: New feature for the user/client
- `fix`: Bug fix
- `refactor`: Code structure change without altering functionality
- `perf`: Performance / query optimization
- `docs`: Documentation changes
- `chore`: Build scripts, configuration, or dependency updates
- *Example*: `feat(auth): add google sign-in callback handler`

---

### 4. Definition of Done (Quality Gate Before Completion)
Before telling the user a task is complete, the agent MUST verify:
1. **Linter / Syntax Check**: Code passes static analysis with no new errors.
2. **Import Integrity**: No imports violate one-way architecture boundaries.
3. **No Unused Code**: No leftover debug statements (`console.log`, `var_dump`, `print`, `dd()`).
4. **Git Status Review**: Check `git status` and `git diff` to ensure only relevant files were touched.

---

### 5. Versioning & Release Policy (`major.minor.patch[+buildnumber]`)
- **No Auto-Bumping Versions**: The agent **MUST NOT** bump the application/release version automatically; wait for explicit instructions from the user before bumping a version or cutting a release.
- **Numbering Rules**:
  1. `buildnumber` *(if supported by the platform, e.g., mobile/Flutter)*: a sequential build integer that **always increments monotonically by +1** on every new build/release and is **never reset** even when `major`/`minor`/`patch` increases.
  2. `patch`: bug fixes, optimizations, or minor adjustments to existing features.
  3. `minor`: new features or modules that remain backward-compatible (when incremented, `patch` resets to `0`).
  4. `major`: major changes, *breaking changes*, or architectural overhauls / next-generation releases (when incremented, `minor` and `patch` reset to `0`).
- **Release Commit Format**: `release v<major>.<minor>.<patch>-<buildnumber>` (or `release v<major>.<minor>.<patch>` without `buildnumber`), **with no space** after `v` (e.g., `release v1.7.17-12`).
- **Release File Synchronization**: When the user instructs to bump the version, update the project version files according to the stack (e.g., `pubspec.yaml` + changelog/history in Flutter, `package.json` in Node.js, `pyproject.toml` in Python, `*.csproj` in .NET, or config/changelog/Git tag in PHP/Go).
