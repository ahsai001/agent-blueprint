# SPECIFIC PROFILE: GO / GOLANG

Architecture and code quality guide for Go projects (Golang API & Microservices).

---

### 1. Standard Go Project Layout
Use a modular structure based on dependency flow:
```
cmd/
└── server/             # Main entry point (main.go, config parsing, dependency wiring)
internal/               # Private project code (cannot be imported by external repos)
├── domain/             # Entities, custom domain errors, interfaces (Port)
├── handler/ / api/     # HTTP/gRPC handlers, routing, request decoding & validation
├── service/ / usecase/ # Core business logic
└── repository/         # Database access (SQL, GORM, sqlx, pgx, Redis)
pkg/                    # Reusable utility packages safe to share externally (optional)
```

- **Dependency Rules**:
  - `domain` must not have dependencies on external libraries (ORMs/frameworks).
  - Handlers call Services via interfaces.
  - Services call Repositories via interfaces (Dependency Inversion).

---

### 2. Error Handling & Context Propagation
- **Never Ignore Errors**: Do not ignore errors with `_ = func()`. Always handle errors explicitly:
  ```go
  if err != nil {
      return fmt.Errorf("failed to process order %s: %w", orderID, err)
  }
  ```
- **Error Wrapping**: Use `%w` with `fmt.Errorf` for error wrapping so errors can be inspected with `errors.Is()` or `errors.As()`.
- **Context Must Be Propagated**: The first parameter of all I/O, database, HTTP client, and business service functions must be `ctx context.Context`.
- Do not store `context.Context` inside a struct.

---

### 3. Database Safety & Transactions
- **Explicit Transactions**: Multi-write operations must use database transactions with the `defer rollback` pattern:
  ```go
  tx, err := db.BeginTx(ctx, nil)
  if err != nil {
      return err
  }
  defer tx.Rollback() // Automatically a no-op if Commit() succeeds

  // Execute mutations...

  if err := tx.Commit(); err != nil {
      return fmt.Errorf("commit failed: %w", err)
  }
  ```
- Use parameterized queries (`$1`, `$2`, or `?`). String concatenation into SQL queries is forbidden.

---

### 4. Concurrency & Goroutine Safety
- Never launch untracked goroutines (*untracked goroutines*) without lifecycle management:
  - Use `sync.WaitGroup` or `golang.org/x/sync/errgroup` to control goroutine lifecycles.
  - Prevent data races on shared memory with `sync.Mutex` or channel communication.
  - Recover from panics inside background goroutines (`defer func() { if r := recover(); r != nil { ... } }`).

---

### 5. Verification Commands (Quality Gate)
```bash
# 1. Vet & Static Analysis
go vet ./...

# 2. Linter (if golangci-lint is installed)
golangci-lint run || true

# 3. Race condition detection & unit tests
go test -v -race ./...
```
