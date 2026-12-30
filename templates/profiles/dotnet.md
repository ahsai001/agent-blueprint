# SPECIFIC PROFILE: .NET & C# (API & MICROSERVICES)

Architecture and code quality guide for .NET projects (C# Web API / Clean Architecture).

---

### 1. Clean Architecture Structure
Projects must be separated according to dependency flow:
```
src/
├── Domain/          # Entities, Enums, Value Objects, Domain Exceptions (Zero dependencies)
├── Application/     # Use Cases, CQRS (MediatR), DTOs, Interfaces, Validators (FluentValidation)
├── Infrastructure/  # EF Core DbContext, External APIs, Email/SMS, Repositories Impl
└── WebApi/          # Controllers, Middlewares, Program.cs, Configuration
```

- **Dependency Rules**:
  - `Domain` must not reference any other layer.
  - `Application` only references `Domain`.
  - `Infrastructure` and `WebApi` implement abstractions from `Application`.

---

### 2. DTO & Entity Isolation
- **Do Not Expose Entities Externally**: Controllers are prohibited from returning EF Core Entities directly to the client. Use DTOs (Data Transfer Objects) for requests and responses.
- Use `FluentValidation` in the Application layer for input validation.

---

### 3. Entity Framework Core Safety & Performance
- **Read-Only Queries**: Always use `.AsNoTracking()` for read/reporting queries to avoid burdening the EF Core Change Tracker:
  ```csharp
  var users = await _context.Users.AsNoTracking().Where(u => u.IsActive).ToListAsync(cancellationToken);
  ```
- **Async & Cancellation Tokens**: Always pass `CancellationToken` to all asynchronous I/O operations (`SaveChangesAsync`, `ToListAsync`, HTTP calls).
- **Transactions**: Use `IDbContextTransaction` when executing multiple mutations that involve operations outside a single context.

---

### 4. Verification Commands (Quality Gate)
```bash
# 1. Build and verify zero warnings/errors
dotnet build --no-incremental

# 2. Run unit & integration tests
dotnet test --no-build --verbosity normal
```
