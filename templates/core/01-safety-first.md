# CORE SAFETY & INTEGRITY RULES (MANDATORY)

These rules apply strictly to all AI Agents across every framework and working environment (Local/VPS/Production).

---

### 1. Strict Database Read-Only Policy (Absolute, No Exceptions)
- **No Direct Mutation Execution**: For any operation other than `SELECT`, `SHOW`, `DESCRIBE`, `EXPLAIN`, and catalog metadata inspection (`INSERT`, `UPDATE`, `DELETE`, `ALTER`, `DROP`, `TRUNCATE`, schema migrations, `EXEC`/Stored Procedures, etc.) on any database (MySQL, SQL Server, PostgreSQL, SQLite, etc.), **direct execution is STRICTLY PROHIBITED**.
- **Script-Only Mode (Manual Execution by User)**: Provide a clean, isolated SQL script and instruct the user to review and execute it manually in DBeaver, SSMS, or another GUI tool.
- **No Exceptions**: This prohibition is ABSOLUTE, even if the user explicitly instructs in chat *"Run this query against the database"* or *"Please execute this query"*. The agent MUST refuse direct execution and direct the user to run it manually.
- **Read-Only Validation (`safe-sql-query`)**: Use the `safe-sql-query` read-only verification tool (do not write ad-hoc DB connection scripts) if available in the environment for read-only query inspection:
  - List DBs: `safe-sql-query --list-dbs [--status=aktif|non-aktif|all] [--format=table|json]`
  - Central DB (read-only): `safe-sql-query --db=CENTRAL --sql="<SELECT>"`
  - Single / Multi-DB: `safe-sql-query --db=<DB|DB1,DB2|ALL> --sql="<SELECT>" [--timeout=4] [--format=table|json]`

---

### 2. Strict Zero-Dummy Policy
- **No Fake Data Fallbacks**: If an API call or database query returns empty data, null, or an error, **DO NOT** create dummy/mock fallback data inside business logic or state management (e.g., `items = [DummyItem(1, "Sample")]`).
- **Standard Handling**:
  - Display a clear *Empty State* to the user (`"No data available yet"`).
  - Throw a *Domain Exception* / return a standardized error response.
  - Never hide network/query errors by returning fake arrays.

---

### 3. No Hardcoded Secrets & Credentials
- Never place passwords, secret keys, connection strings, API keys, or authentication tokens directly in source code.
- Use environment variables (`.env`, config providers, secret managers).
- Whenever new configuration is added, update safe template files such as `.env.example`.
- Never commit or push credential files (`.env`, `credentials.json`, `id_rsa`, etc.).

---

### 4. Git Commit & Push Safeguard
- Never run `git commit` or `git push` automatically without explicit approval or instruction from the user.
- Show a summary of changed files (`git status`) and ask for user confirmation before committing.

---

### 5. Input Validation & Injection Prevention (Security Guardrail)
- **Mandatory Parameterized Queries**: Never concatenate user input or raw variables directly into SQL/NoSQL query strings. Always use prepared statements, ORM bindings, or safe query parameters to prevent SQL Injection.
- **Strict Boundary Validation**: All external input (request body, query params, URL segments, headers) must be validated and sanitized at the boundary layer (FormRequest, DTO, Zod schema, Pydantic, or framework validator) before reaching core services or business logic.
- **Command & Script Injection**: Never execute raw shell commands (`eval()`, `exec()`, `system()`, shell invocation) using user-controlled input without a strict whitelist.

---

### 6. Information Disclosure & Error Shield
- **No Stack Trace Exposure**: Never expose internal server details, raw database errors, SQL query errors, file paths, or stack traces directly in HTTP client responses or production logs. Handle them with a safe generic error response.
- **Sensitive Data Masking**: Never print or log sensitive data (passwords, card numbers, auth tokens, sensitive personal data) to the console or application log files.
