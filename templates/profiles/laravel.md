# SPECIFIC PROFILE: LARAVEL (API & WEB)

Architecture and code quality guide for Laravel projects.

---

### 1. Service / Action Layer Architecture
- **Fat Model / Skinny Controller**: Controllers are prohibited from containing complex business logic, long calculation queries, or direct third-party API calls.
- Use an action-oriented structure:
  ```
  app/
  ├── Http/
  │   ├── Controllers/     # Only receive input, call Action/Service, return Resource
  │   ├── Requests/        # FormRequest for input validation & authorization
  │   └── Resources/       # API Resources for JSON serialization (DTO)
  ├── Actions/             # Single-responsibility action classes (or Services/)
  └── Models/              # Eloquent models, relationships, scopes, casts
  ```

---

### 2. Validation & Response Serialization
- **Always Use FormRequest**: Do not perform lengthy manual `$request->validate()` calls inside controller methods. Create a dedicated FormRequest class.
- **API Resources (DTO)**: Do not return raw Eloquent models directly in API responses to prevent leaking sensitive attributes (`password`, `remember_token`, etc.). Use `JsonResource`.
- **Raw Data Contract**: Ensure `JsonResource` returns numbers as numeric types (`int`/`float`) and dates in ISO format (`$this->created_at?->toISOString()`). Do not visually format currency/dates inside a Resource.

---

### 3. Database Transactions & Bulk Operations
- Multi-write operations must be wrapped in `DB::transaction(function () { ... });`.
- Avoid the N+1 query problem: Use eager loading (`with(['relation'])`) whenever accessing relationships in list/index endpoints.
- For large analytical reports, use Query Builder (`DB::table(...)`) or chunking (`chunk()`, `lazy()`) instead of loading thousands of Eloquent instances into memory.

---

### 4. Migration & Database Schema Safety
- **Do Not Edit Existing Migrations**: Never modify migration files that have already been run on staging/production databases. Create a new migration file (`add_column_...`).
- Every migration must provide a symmetrical `down()` method so it can be safely rolled back if a deployment fails.

---

### 5. Verification Commands (Quality Gate)
```bash
# 1. Format code (Pint)
./vendor/bin/pint --test

# 2. Static analysis (PHPStan / Larastan if available)
./vendor/bin/phpstan analyse

# 3. Automated tests
php artisan test
```
