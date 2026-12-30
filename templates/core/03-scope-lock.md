# SCOPE LOCK & REFACTORING BOUNDARIES (FORBIDDEN ZONES)

This rule prevents AI from over-refactoring, rewriting working architecture, or modifying files outside the task scope.

---

### 1. Scope Lock (Touch Only Relevant Files)
- The agent may only create or edit files directly related to the assigned feature, bugfix, or ticket.
- **No Mass Refactoring**: Do not clean up, rename, move, or restructure out-of-scope files without explicit permission from the user.
- **No Mass Auto-Format**: Never run an auto-formatter across the entire repository, which produces thousands of irrelevant git diff lines. Only format the lines you newly changed.

---

### 2. Protecting Template Markers & Code Generators
- Never delete or modify template marker lines such as:
  - `//DO NOT REMOVE: [MARKER_NAME]`
  - `/* --- GENERATED_CODE_START --- */`
  - Route injection markers, DI container markers, or event listener markers.
- New code additions must be inserted right above or below the marker according to the existing convention.

---

### 3. Handling Large Monolithic Files (1,000+ Lines)
- In very long legacy controller or class files:
  - Use targeted line search and surgical replacement.
  - Never attempt to rewrite an entire monolithic file from scratch, as it carries a high risk of accidentally truncating other methods.
- When adding new features to a monolithic file, place the new method in the appropriate section or delegate the logic to a new service/helper class so the file does not grow further.

---

### 4. One-Way Dependency Architecture Boundaries
- **UI / Presentation Layer**: Never import or directly access database drivers, network clients (Dio, Axios, cURL), or raw SQL. All access must go through a Service / Usecase / Repository interface.
- **Domain Layer**: Must remain free of specific framework or database driver dependencies.
- **Data Layer**: Responsible for serialization/deserialization, HTTP calls, and database queries.
