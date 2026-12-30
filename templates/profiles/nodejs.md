# SPECIFIC PROFILE: NODE.JS & TYPESCRIPT (NESTJS / EXPRESS)

Architecture and code quality guide for Node.js / TypeScript projects.

---

### 1. Clean Architecture / Modular Layered Structure
Projects must separate code according to dependency flow (either as monolithic layers or modularly per feature):

```
src/
├── domain/             # Core Entities, Value Objects, Domain Errors, Repository Interfaces (Port)
├── application/        # Use Cases / Application Services, DTOs (Zod schemas), Event Handlers
├── infrastructure/     # Database (Prisma/TypeORM/Kysely Impl), External APIs, Cache, Email
└── presentation/       # Controllers, Middlewares, Route Handlers, Serializers
```
*(Note: For a per-feature modular architecture, apply the 4-layer structure above inside each `src/modules/<feature>/` folder)*.

- **Dependency Flow Rules (Dependency Inversion)**:
  - `domain` must be pure and free from any external library/framework dependencies (zero framework dependencies).
  - `application` only imports `domain`.
  - `presentation` and `infrastructure` implement abstractions and interfaces from `application` / `domain`.
  - **Skinny Controller**: Controllers are prohibited from containing database queries or direct business logic manipulation. They must delegate to a Use Case / Service.

---

### 2. TypeScript Strictness & Type Safety
- **No `any` Policy**: Do not use the `any` type without a clearly documented reason. Use `unknown` when the type is uncertain, then perform type narrowing.
- **Runtime Validation**: Use a runtime schema validator (such as `zod`, `joi`, or `class-validator`) for all external request inputs before processing in the application layer.
- **DTO Isolation & Raw Data Contract**: Do not expose raw database models outside the presentation layer. Use validated response DTOs. Response DTOs must return numeric data as numeric types (`number`) and dates/times in standard ISO format (`toISOString()`). Do not visually format currency/dates in the backend DTO layer.

---

### 3. Database Transactions (Prisma / TypeORM / Kysely)
- Multi-write operations must be wrapped in the ORM's transaction manager:
  ```typescript
  // Prisma example:
  await prisma.$transaction(async (tx) => {
    await tx.order.create({ ... });
    await tx.inventory.update({ ... });
  });
  ```
- Ensure all async queries are properly `await`ed to prevent uncaught promise rejections.
- Avoid the N+1 query problem when fetching relationships by using eager loading (`include` / `relations`) or a dataloader.

---

### 4. Verification Commands (Quality Gate)
```bash
# 1. Type check
npm run typecheck || npx tsc --noEmit

# 2. Lint check
npm run lint

# 3. Test
npm test
```
