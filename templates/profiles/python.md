# SPECIFIC PROFILE: PYTHON (FASTAPI / DJANGO / FLASK)

Architecture and code quality guide for modern Python projects.

---

### 1. Type Hints & Schema Validation
- **Strict Typing**: All public functions, service methods, and repositories must have complete type hints for parameters and return values:
  ```python
  def calculate_discount(price: Decimal, voucher: Optional[Voucher]) -> Decimal:
  ```
- **DTO & Runtime Validation**:
  - Use **Pydantic** (`BaseModel`) or **Django REST Framework Serializers** for all request inputs and response outputs.
  - Do not pass raw dictionaries (`dict[str, Any]`) between layers without a clear schema contract.

---

### 2. Layer Structure & Separation of Responsibilities
Use a Clean Architecture / Modular Monolith structure:
```
app/
├── routers/ / views/     # HTTP handlers, request parsing, HTTP status codes
├── schemas/             # Pydantic models / Request-Response DTOs
├── services/            # Pure business logic, orchestration
├── repositories/        # Database queries (SQLAlchemy / Tortoise / Django ORM)
└── models/              # Entity / ORM Database Models
```
- **Controller/Router**: Prohibited from writing raw SQL queries or lengthy business calculations inside router/view functions.
- **Service Layer**: Handles business logic and transactions.

---

### 3. Database Transactions & Async Safety
- **ACID Transactions**:
  - **SQLAlchemy**: Use the context manager `async with session.begin():` or `with session.begin():`.
  - **Django**: Use `with transaction.atomic():` for multi-write operations.
- **Async Safety**: In async frameworks (FastAPI, Starlette, Litestar):
  - Do not call synchronous blocking I/O (such as `time.sleep()`, synchronous `requests.get()`, or synchronous DB drivers) inside `async def` functions. Use async libraries (`asyncio.sleep()`, `httpx.AsyncClient()`, `asyncpg`).
  - If calling synchronous blocking code is unavoidable, delegate it to a thread pool: `await asyncio.to_thread(...)`.

---

### 4. Zero-Dummy Policy & Error Handling
- Do not return mock arrays or fake data when database queries or external APIs return empty results.
- Raise a specific domain exception or return a standard HTTP exception (`raise HTTPException(status_code=404, detail="Data not found")`).

---

### 5. Verification Commands (Quality Gate)
```bash
# 1. Lint & Format check (Ruff / Flake8)
ruff check . || flake8 .

# 2. Type checking (Mypy / Pyright)
mypy app/

# 3. Unit & Integration Tests (Pytest)
pytest --maxfail=1 -v
```
