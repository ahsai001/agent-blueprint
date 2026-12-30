# ONBOARDING FOR EXISTING PROJECTS (WITH AN EXISTING AGENTS.MD)

Use this prompt when opening a project that **already has an `AGENTS.md` file** (such as a legacy project or an active backend API), so the AI Agent synchronizes and audits without deleting existing project-specific rules.

---

### 📋 Copy-Paste the Following Prompt into Your AI Agent Chat:

```markdown
Hello! This project already has an `AGENTS.md` file containing project-specific architecture rules.

Please perform the following synchronization audit:
1. **Carefully Read the Existing `AGENTS.md`**:
   - Understand the architecture rules, conventions, and constraints already written in it.
   - **DO NOT DELETE** any existing rules, endpoint checklists, or module-specific documentation!

2. **Verify Universal Safety Guardrails Coverage**:
   Ensure the following safety principles are covered in that file:
   - *Database Safety*: Prohibited from directly executing non-SELECT queries without explicit user instruction.
   - *Strict Zero-Dummy Policy*: Prohibited from creating dummy/mock fallback arrays when API data is empty or errors occur.
   - *SOP Inspect Definition First*: Must read a function/helper definition before calling it.
   - *Scope Lock*: Prohibited from mass reformatting or modifying files outside the assigned ticket.
   - *Anti-Slop Code Hygiene*: Prohibited from writing redundant comments, single-caller over-engineering, or dead boilerplate.
   - *Karpathy Guidelines (AI Behavioral Standards)*: Must apply the 4 Karpathy pillars: Think Before Coding (state assumptions explicitly, never guess silently), Simplicity First (strictly no over-engineering / speculative abstractions), Surgical Changes (touch only what is requested & clean up your own orphans), and Goal-Driven Execution (step-by-step verification).
   - *Security & Injection Prevention*: Require parameterized queries/ORM, boundary validation, and prohibit leaking internal stack traces.
   - *Hot-Spot Append-Only*: Routers, DI containers, and i18n files may only be appended to—never reorder existing entries.
   - *If any of the principles above are missing, append them cleanly to `AGENTS.md`.*

3. **Update / Validate the Project Registry Map**:
   - Ensure the list of large controllers / monolithic files (> 1,000 lines) is completely recorded.
   - Ensure the list of core helpers and base models is documented so they are not duplicated.

4. Report a summary of your audit findings and confirm that you are ready to work in this repository.
```
