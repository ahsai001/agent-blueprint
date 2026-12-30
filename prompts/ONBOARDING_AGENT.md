# ONBOARDING AGENT PROMPT (PROJECT INITIALIZATION GUIDE)

Send the prompt below to your AI Agent (Antigravity, Cursor, Claude Code, Windsurf, OpenCode, Hermes, etc.) when first opening a project newly initialized with `agent-init`.

---

### 📋 Copy-Paste the Following Prompt into Your AI Agent Chat:

```markdown
Hello! This project has been configured with architecture standards and safety guardrails in `AGENTS.md`.

Please run the initial ONBOARDING process now:
1. Read and understand the entire `AGENTS.md` file (including Core Safety & Security Guardrails, Karpathy Behavioral Guidelines, Anti-Slop Code Hygiene, Zero-Dummy Policy, Scope Lock, SOP Inspect First, and the Architecture Profile).
2. Audit this repository's codebase structure:
   - Identify the main routing files, dependency injection/service providers, and configuration files.
   - Scan the codebase for large monolithic files (> 1,000 lines) or fragile legacy modules.
   - Identify reusable helpers, libraries, and base models/services already available in the codebase.
   - Inspect the core database schema, authentication/user tables, and the role/permission system in use.
3. **UPDATE `AGENTS.md`**:
   - Open `AGENTS.md` and populate the `# PROJECT-SPECIFIC KNOWLEDGE & REGISTRY` section with accurate facts from your audit above.
4. Report a summary of your audit findings to me and confirm that you are ready to follow all of these working rules.
```
