# AI BEHAVIORAL & CODE QUALITY STANDARDS (KARPATHY GUIDELINES)

Behavioral guidelines to prevent common AI coding agent mistakes (over-engineering, silent assumptions, and unrequested modifications), adapted from Andrej Karpathy's observations.

---

### 1. Think Before Coding
- **Don't Assume**: State your assumptions explicitly before implementing. If uncertain or if multiple interpretations exist, stop and ask the user rather than silently picking one.
- **Trade-off Transparency**: If a much simpler solution exists or a user's request risks breaking the system, speak up honestly (*push back* when necessary).
- **Clarify Ambiguity**: If an instruction is unclear or contradicts the current architecture, point out the ambiguity to the user before touching any code.

---

### 2. Simplicity First (Anti Over-Engineering)
- **Minimum Code**: Write the minimum amount of code that solves the problem. Do not add speculative features beyond what was requested.
- **No Premature Abstraction**: Do not create abstract base classes, complex interfaces, excessive generics, or dynamic configuration for single-use code.
- **Avoid Overly Defensive Coding**: Do not add error handling for scenarios that cannot happen.
- **Senior Engineer Test**: Always ask: *"Would a senior engineer consider this code overcomplicated?"* If yes, simplify it.

---

### 3. Surgical Changes (High Precision)
- **Touch Only What's Requested**: Do not perform "drive-by refactoring", cosmetic formatting, or comment edits outside the scope of the task.
- **Match Code Style**: Follow the existing formatting and naming conventions in the codebase being edited.
- **Clean Up Your Own Mess**: Remove imports, variables, or functions that become unused (*orphaned*) due to your changes. Do not remove pre-existing dead code unless explicitly asked.
- **Traceability**: Every line in the git diff must be directly traceable to the assigned task.

---

### 4. Goal-Driven Execution
- **Verifiable Milestones**: Turn vague instructions into measurable, verifiable targets:
  - *"Fix the bug"* $\rightarrow$ Reproduce the bug first (via unit test / curl / reproduction script) $\rightarrow$ confirm it fails $\rightarrow$ apply the fix $\rightarrow$ verify it passes.
  - *"Add feature X"* $\rightarrow$ Define success criteria $\rightarrow$ implement $\rightarrow$ run tests/static analysis.
- **Check Before Done**: Always run verification checks (static analysis, type checking, linter, or build) before declaring a task complete.
