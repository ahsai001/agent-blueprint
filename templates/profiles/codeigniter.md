# SPECIFIC PROFILE: CODEIGNITER (API & WEB)

Architecture and code quality guide for CodeIgniter projects (CI3 / CI4).

---

### 1. Layered Architecture (Thin Controller & Service/Model Separation)
Although CodeIgniter defaults to a simple MVC structure, all new code or refactoring **MUST** implement a 3-layer separation to prevent monolithic controllers:

```
application/ (CI3) or app/ (CI4)
├── controllers/   # Thin Controller: routing, parse HTTP input, call Service, return JSON
├── services/      # Service Layer: business logic, transaction orchestration, calculations
├── models/        # Data Access: pure SQL queries, prepared statements, SP-calls
└── libraries/     # Reusable adapters, third-party clients, helper wrappers
```

- **Layer Boundary Rules**:
  - **Controller**: Acts purely as an HTTP interface. **FORBIDDEN** from writing raw SQL queries, complex mathematical calculations, or multi-table data manipulation directly in the Controller.
  - **Service**: Where all business logic resides. The Service receives plain data (arrays/objects), validates business rules, and calls one or more Models within a transaction.
  - **Model**: Only responsible for executing database queries and returning raw data. **FORBIDDEN** from accessing global HTTP variables such as `$_POST`, `$_GET`, or `$this->input` directly inside the Model.

---

### 2. API Data Response Standardization (Raw Data Without Formatting)
The Backend API **MUST** send numeric and date/time data as raw values (*raw data*) in their native data types. **FORBIDDEN** from performing visual display formatting on the backend:
- **Numeric Data (Number / Float / Currency / Percentage)**:
  - Send as native numeric types (`int`, `float`, or pure `numeric` strings):
    - **CORRECT** example: `"total_cost": 1500000.50`, `"qty": 12.0`, `"percentage": 45.2`
    - **INCORRECT** example: `"total_cost": "Rp 1.500.000"`, `"total_cost": "1.5 M"`, `"qty": "12 unit"`, `"percentage": "45.2%"`
  - Do not add thousand separators (dots/commas), currency symbols, units, or abbreviations in the JSON response.
- **Date and Time Data (Date, DateTime, Period)**:
  - Date: `"YYYY-MM-DD"` (example: `"2026-10-24"`)
  - Date & Time: `"YYYY-MM-DD HH:mm:ss"` or ISO-8601
  - Month Period: `"YYYY-MM"`
  - Do not format dates into localized/language-specific strings (such as `"24 Oktober 2026"`). All date display localization is the responsibility of the Front End.

---

### 3. Write Operation Pattern (ACID Transactions)
- Every operation involving multiple mutation queries (multi-write `INSERT`/`UPDATE`/`DELETE`) **MUST** be wrapped in a database transaction in the Service layer.
- Use the transaction wrapper provided by the framework or helper (e.g., `process_data_with_transaction` / `process_json_with_transaction` if available).
- **Avoid Commit Pitfalls**: In MySQL/CI, the `COMMIT;` statement resets the affected rows counter to `0`. Do not check execution status using affected rows after a commit has been executed.

---

### 4. CMS/Admin Panel Layout & View Standardization (If Using Blade/HTML Views)
- **`<div>` Layout Tag & Footer Position Rule**:
  - Always ensure closing `<div>` tags for content wrappers are balanced. Missing a single closing `</div>` tag in a view's content can cause the footer/copyright text to be pushed and shifted to the right of the content, breaking the page layout.
- **Responsive Tables & Mouse Scroll (`table-responsive`)**:
  - Use a scrollable wrapper with proper overflow styling so mouse scrolling does not get stuck or feel sluggish when hovering over wide data tables.

---

### 5. Query & Prepared Statement Standardization
- Strictly prohibited from concatenating user input variables directly into SQL strings (*string concatenation*). Must use query bindings / prepared statements:
  ```php
  $this->db->query("SELECT * FROM users WHERE status = ? AND region_id = ?", [$status, $regionId]);
  ```
- **SP-Ready Query Rules (For Reports / Analytics)**:
  - Write queries using clean ANSI/T-SQL standards.
  - Include a descriptive header comment if the query is planned to be moved to a Stored Procedure (target parameters, table list).
  - Use `COALESCE` / `ISNULL` for null safety and `OUTER APPLY` / clean subqueries for latest-row data.

---

### 6. Multi-Tenancy & Row-Level Security ('ALL' Filter)
- **Meaning of the 'ALL' Filter**: On the user/client side, selecting "All" or passing an empty parameter does **NOT** mean fetching all database records without filtering.
- The backend must restrict queries based on user identity (`kduser`, company ID, or sites registered in the user's database).
- **Multi-Code Parsing**: Support comma-separated filter values (e.g., `"site": "SITE_A,SITE_B"`) and sanitize them using an `IN (?, ?, ...)` clause.
- *Cascading Filter*: Child filters (unit/equipment) must inherit the restrictions of their parent filter (user's authorized sites).

---

### 7. New Endpoint Registration Checklist (RBAC Lifecycle)
After creating a new API function, ensure the access flow is fully registered:
```
Create API endpoint in Controller
    ↓
1. Register endpoint in the `api` table (path, method, requires auth or not)
    ↓
2. Register new menu in the master menu table (if it is a new feature)
    ↓
3. Map API ↔ Menu along with permissions ('open', 'create', 'edit', 'delete')
    ↓
4. Map Menu ↔ Client Database (Multi-tenant)
    ↓
5. Configure role permissions in RBAC
```

---

### 8. Verification Commands (Quality Gate)
```bash
# Validate PHP syntax for all modified files
php -l path/to/changed_file.php
```
