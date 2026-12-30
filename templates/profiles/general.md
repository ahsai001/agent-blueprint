# SPECIFIC PROFILE: GENERAL / MULTI-STACK

Universal architecture and code quality guide for modern projects across various programming languages (Rust, Ruby, Elixir, Scala, etc.).

---

### 1. Universal Clean Architecture Principles (The Dependency Rule)
All project architectures must direct dependencies from the outside in (*inward-pointing dependency*):

```
┌────────────────────────────────────────────────────────┐
│ 1. FRAMEWORKS & DRIVERS (Outermost Layer)              │
│    Database Engine, Web Framework, CLI, HTTP Client    │
└───────────────────────────┬────────────────────────────┘
                            │
                            ▼
┌────────────────────────────────────────────────────────┐
│ 2. INTERFACE ADAPTERS                                  │
│    Controllers, Presenters, Gateways, Repository Impl  │
└───────────────────────────┬────────────────────────────┘
                            │
                            ▼
┌────────────────────────────────────────────────────────┐
│ 3. APPLICATION BUSINESS RULES                          │
│    Use Cases, Application Services, Input/Output DTOs  │
└───────────────────────────┬────────────────────────────┘
                            │
                            ▼
┌────────────────────────────────────────────────────────┐
│ 4. ENTERPRISE BUSINESS RULES (Core Domain)             │
│    Entities, Value Objects, Domain Exceptions          │
└────────────────────────────────────────────────────────┘
```

- **The Golden Dependency Rule**:
  - Inner layers **MUST NOT KNOW** anything about outer layers. Core Domain and Use Cases must not import web frameworks or specific database libraries.
  - Communication between Use Cases and the Database must go through Interfaces / Ports (Dependency Inversion).
- **Skinny Controller**: Controllers are only responsible for validating input formats, calling Use Cases, and returning HTTP status codes & DTO responses.
- **DTO Isolation**: Internal entities must not be exposed directly to clients without explicit DTO transformation.

---

### 2. Universal Design Principles (SOLID & Clean Code)
- **Single Responsibility Principle**: Every function or class should have only one reason to change.
- **Open/Closed Principle**: Open for extension (via polymorphism/interfaces), closed for modification of existing stable code.
- **Fail Fast & Explicit**: Do not swallow errors/exceptions silently. Handle them or forward them to a centralized error logger.

---

### 3. Input Security & Database Transactions
- **Input Validation**: Always sanitize and validate user input types at the API gateway.
- **Parameterized Queries**: Use parameterized queries / ORM query builders. String concatenation for SQL queries is forbidden.
- **ACID Transactions**: Every data mutation operation involving more than one entity or table must be wrapped in a database transaction.
- **Rate Limiting & CORS**: Apply rate limiting and secure CORS policies to all public APIs.

---

### 4. Verification Commands (Quality Gate)
- Run the official formatting, static analysis/linter, and test suite for the runtime/language in use before marking work as complete:
  ```bash
  # Format check -> Linter / Type check -> Automated tests
  ```
