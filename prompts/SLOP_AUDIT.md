# ANTI-SLOP AUDIT PLAYBOOK (PRE-MERGE / PR CODE REVIEW SOP)

Use this prompt in a **new chat session / separate agent** (not the session that wrote the code) to perform an *independent review* of `git diff` before a major commit or Pull Request is merged.

---

### 📋 Copy-Paste the Following Prompt into Your AI Agent Chat:

```markdown
Hello! Please perform an ANTI-SLOP CODE AUDIT on the latest changes in this repository (`git diff` / `git diff --cached` / branch comparison against `main`).

This audit does NOT merely check whether the code works—it filters out low-quality code (*AI slop* as well as *human slop*). Evaluate every change against these 5 criteria:

### 1. SIMPLICITY & ANTI OVER-ENGINEERING
- Are there any new abstract classes, interfaces, generic factories, or wrappers that only have a **single caller** (*single-use*)?
- Are there speculative helper functions (*"just in case we need it later"*) that were not requested by the task?
- Is simple logic written in a convoluted way when it could be written directly (*flat simplicity*)?

### 2. SCOPE & SURGICAL PRECISION
- Is every file and line in `git diff` genuinely related to the ticket/task being worked on?
- Is there any *drive-by refactoring*, mass formatting changes, or modifications to old comments outside the scope?
- Are there any *orphaned* imports, variables, or functions (remnants of edits that were forgotten)?

### 3. ERROR HANDLING & ANTI-DUMMY INTEGRITY
- Are there empty `try-catch` blocks, *silent failures*, or dummy/mock data fallbacks when an API/query fails?
- Is there excessive *defensive coding* (layered null checks / try-catch blocks on data that is already guaranteed valid)?
- Are there *echo comments* that merely repeat what the code does (`// loop users`)?

### 4. DUPLICATION & CODEBASE REUSE
- Are there new utilities, formatters, constants, or queries that actually duplicate helpers already existing in the codebase?
- Are there *magic numbers* or hardcoded status/role strings instead of using enums/constants?

### 5. VERIFICATION EVIDENCE
- Do critical logic changes have real verification evidence (`test`, `lint`, `type-check`, or `build`) after the last edit?
- Which important edge cases remain untested?

### DELIVERABLE: ANTI-SLOP AUDIT REPORT
Present your findings concisely and objectively:
1. **Verdict**: `APPROVE` | `APPROVE WITH MINOR CLEANUP` | `REJECT (NEEDS SIMPLIFICATION)`
2. **Slop Findings List** (ordered from highest impact):
   - **ID & Category** (e.g., `SLOP-01 [Over-Engineering]`)
   - **Location**: `path/to/file.ext:line`
   - **Issue**: Why this snippet constitutes slop / maintenance burden.
   - **Concrete Action**: Delete / *inline* / replace with existing helper (include a brief example).
3. **Summary Stats**: Estimated number of lines of code that can be trimmed without reducing functionality.
```
