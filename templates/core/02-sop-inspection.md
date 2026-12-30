# SOP FOR REUSABLE HELPERS & CLASSES (INSPECT FIRST)

This rule prevents a common AI bad habit: assuming parameter names or return value structures without reading the code first.

---

### 1. Read Function / Helper Definitions Before Using Them
- **No Guessing**: Never guess parameter names, argument order, data type options, or return value formats of existing helper functions, internal libraries, or models in the codebase.
- **Mandatory Action**: Before calling any helper/function not yet read in the active session, the agent **MUST read its definition file (`view_file` / read file contents)** first.
- *Concrete Example*: Verifying valid parameter options (e.g., ensuring the `$type` parameter on a database helper only accepts `'single'` or `'list'`, not `'row'`).

---

### 2. Use Built-in Capabilities (No Redundant Logic)
- If a helper or base class already handles database transactions, logging, retries, or response formatting automatically (e.g., transaction wrappers):
  - **DO NOT** add overlapping manual handling (such as calling `trans_begin()` manually inside a function that already wraps transactions automatically).
  - Use the return format expected by the helper (e.g., `['error' => ..., 'success' => ..., 'data' => ...]`).

---

### 3. Check Real Usage Examples in the Codebase
- Always inspect how that helper/class is called in other stable modules within the same codebase.
- Follow consistent naming conventions, error handling patterns, and response formatting used by existing modules.
