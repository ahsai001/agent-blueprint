# 🛡️ Agent-Blueprint: Universal AI Coding Standards & Guardrails

Standardized architecture, safety guardrails, and universal quality gates for all AI Coding Agents (**Antigravity, Cursor, Claude Code, Windsurf, OpenCode, Hermes**, etc.).

Multi-platform support: **macOS, Linux (Ubuntu/Debian/CentOS/Alpine), and Windows (PowerShell / CMD)**.

---

## ⚡ How to Use (Choose One)

You have two usage options: **Fully Automated via AI (Zero Install)** or **Manual via Terminal CLI**.

### 🥇 Option 1: Fully Automated via AI Agent (Easiest — 0 Install & No Terminal!)

> 💡 **This is the recommended method.** You **DO NOT NEED** to clone this repo, **DO NOT NEED** to run an install script, and **DO NOT NEED** to open a terminal!

Simply open your favorite AI Agent chat (**Antigravity, Cursor, Claude Code, Windsurf, OpenCode, Hermes**) in the project you have open, then send this **1-line prompt**:

```markdown
Please implement this blueprint repository into this project: https://github.com/ahsai001/agent-blueprint
```

> 🤖 **MANDATORY EXECUTION PROTOCOL FOR AI AGENTS READING THIS REPO:**
>
> * **CASE A — NEW Project (No `AGENTS.md` yet)**:
>   1. Detect this project's tech stack (Flutter, Laravel, CodeIgniter, Node.js, Python, Go, .NET, etc.).
>   2. Combine Core Guardrails (`templates/core/0[1-5]*.md`) + the matching Stack Profile into a new `AGENTS.md` file.
>   3. Create 5 symlinks: `.cursorrules`, `CLAUDE.md`, `.windsurfrules`, `.clinerules`, and `.github/copilot-instructions.md`.
>   4. Install the Git pre-commit hook from `templates/hooks/pre-commit`.
>   5. Audit the codebase and populate the `# PROJECT-SPECIFIC KNOWLEDGE & REGISTRY` section with facts from the actual audit.
>
> * **CASE B — EXISTING Project (Already has a custom `AGENTS.md`)**:
>   1. **Create a safety backup file**: Copy the old file to `AGENTS.md.bak.<timestamp>` before touching it.
>   2. **STRICTLY FORBIDDEN TO DELETE / REWRITE** existing custom rules!
>   3. Perform a **Safe Append**: Preserve 100% of the old rule text at the top, and only insert guardrail modules (such as Karpathy Guidelines or Core Safety) that are not yet present at the end of the file.
>   4. Ensure all five symlinks above and the Git pre-commit hook are installed.

---

### 🥈 Option 2: Manual via Terminal CLI (Optional for Developers)

Use this method if you prefer standalone initialization via the terminal before opening your AI IDE.

#### 1. Install Once on Your Machine:

* **🍎 macOS & 🐧 Linux:**
  ```bash
  git clone https://github.com/ahsai001/agent-blueprint.git ~/agent-blueprint
  cd ~/agent-blueprint && chmod +x install.sh && ./install.sh
  ```
  *(The `agent-init` command is now active at `~/.local/bin/agent-init`)*

* **🪟 Windows (PowerShell):**
  ```powershell
  git clone https://github.com/ahsai001/agent-blueprint.git $HOME\agent-blueprint
  cd $HOME\agent-blueprint
  .\install.ps1
  ```
  *(Open a new terminal; the `agent-init` command is now active in your Windows PATH)*

#### 2. Run in the Target Project Folder:
```bash
cd /path/to/my-project
agent-init

# Or specify the technology profile directly:
agent-init -p flutter      # for Flutter
agent-init -p laravel      # for Laravel
agent-init -p codeigniter  # for CodeIgniter
agent-init -p dotnet       # for .NET / C#
agent-init -p nodejs       # for Node.js / NestJS / Express
agent-init -p python       # for Python (FastAPI / Django / Flask)
agent-init -p go           # for Go / Golang

# Update / Sync an existing project (100% safe, 0 rules deleted):
agent-init -s              # Smart Sync: append new Guardrails & Karpathy rules without altering old rules
```

#### 3. Initial Onboarding:
After `AGENTS.md` is generated via the terminal, open your AI Agent chat and send this prompt:
```markdown
Hello! This project has been configured with standards in `AGENTS.md`. Please read the rules in `AGENTS.md`, audit this repository's structure, and update the `# PROJECT-SPECIFIC KNOWLEDGE & REGISTRY` section in `AGENTS.md` with facts from your audit.
```

---

## 🧠 Hybrid Concept & Philosophy

This system is designed around a **Hybrid (Script + AI Agent)** principle:

```
┌─────────────────────────────────────────────────────────────────┐
│ 1. STATIC STRUCTURE (Deterministic & Fast)                      │
│    - Generates AGENTS.md containing core safety rules           │
│    - Creates symlinks: CLAUDE.md, .cursorrules, .windsurfrules, .clinerules, copilot-instructions │
│    - Installs Git pre-commit hook validator                     │
└────────────────────────────────┬────────────────────────────────┘
                                 │
                                 ▼
┌─────────────────────────────────────────────────────────────────┐
│ 2. COGNITIVE & AUDIT (Intelligent & Adaptive)                   │
│    - Audits folder structure & monolithic files (> 1,000 lines) │
│    - Identifies routing, auth, and built-in helpers             │
│    - UPDATES the Registry section in AGENTS.md                  │
│    - Enforces rule compliance while writing code                │
└─────────────────────────────────────────────────────────────────┘
```

---

## 📦 Supported Technology Profiles

| Profile | Flag | Standards Covered |
|---|---|---|
| **Flutter & Dart** | `-p flutter` | Clean Architecture (Presentation, Domain, Data), Cubit/Bloc, responsive screen matrix (360px), i18n JSON parity. |
| **CodeIgniter** | `-p codeigniter` | Layered Architecture (Thin Controller, Service, Model), Safe Query (Prepared statements), ACID transaction wrapper, SP-Ready query, RBAC lifecycle checklist, user-scope filter ('ALL'). |
| **Laravel** | `-p laravel` | Service/Action separation, mandatory FormRequest validation, JsonResource DTO, Migration safety (`down()` method), No N+1 queries. |
| **.NET & C#** | `-p dotnet` | Clean Architecture (Domain, App, Infra, WebApi), DTO isolation, EF Core `.AsNoTracking()`, Async CancellationToken. |
| **Node.js & TS** | `-p nodejs` | 4-Layer Clean Architecture (Domain, Application, Infrastructure, Presentation), strict TypeScript (No `any`), Zod schema validation, Prisma/TypeORM transactions. |
| **Python** | `-p python` | Clean Architecture (Routers, Schemas/DTO, Services, Repositories, Models), strict type hints, Pydantic validation, ACID transactions, Ruff/Mypy gates. |
| **Go / Golang** | `-p go` | Standard Go layout (`cmd/`, `internal/`), Explicit error handling (`%w`), `ctx context.Context` propagation, `defer tx.Rollback()`, Goroutine lifecycle & Race detector. |
| **General** | `-p general` | Universal Clean Architecture (Dependency Rule, Entities, Use Cases, Adapters), SOLID, Parameterized queries, Fail Fast. |

---

## 🛡️ Safety & Quality Features Enabled Automatically

1. **Read-Only Database by Default**: Agents are prohibited from executing `INSERT`/`UPDATE`/`DELETE`/`ALTER`/`DROP` queries directly against the database. Agents must produce SQL scripts for the user to review and execute.
2. **Strict Zero-Dummy Policy**: Agents are strictly forbidden from fabricating dummy data arrays when an API call returns empty or fails. They must display an Empty State or throw an Exception.
3. **Anti-Slop Code Hygiene**: Prohibits AI from writing redundant comments (`// loop through users`), over-engineering (creating a generic factory/interface for a single caller), and excessive error wrapping.
4. **Security & Injection Guardrail**: Requires prepared statements / parameterized queries, strict boundary validation in controllers/DTOs, and prohibits exposing raw database errors or stack traces to the client.
5. **SOP Inspect Definition First**: Agents must never guess helper parameter names; they must read the helper's definition file (`view_file`) before writing code that calls it.
6. **Scope Lock**: Prohibits reformatting the entire repo or modifying files outside the assigned ticket.
7. **Git Pre-commit Quality Gate**: Automatically blocks commits containing `.env` files, SSH private keys, leftover debug calls (`dd()`, `var_dump()`, `debugger;`, `breakpoint()`), unfinished placeholders (`TODO: implement`, `UnimplementedError`), oversized diffs (*Anti-Bloat Guard*: >15 files or +500 lines), and automatically runs static analysis on staged files (`php -l`/PHPStan, `dart analyze`, `tsc`/ESLint, `ruff`, `go vet`) when tools are available.
8. **On-Demand Audit Playbooks**: Includes a security audit SOP at `prompts/SECURITY_AUDIT.md` and an independent anti-slop review SOP at `prompts/SLOP_AUDIT.md` to filter out *over-engineering* & redundant code before merge/PR.
9. **Systematic Debugging & Verification Before Completion**: Agents must identify the *root cause* before fixing a bug (stopping and re-evaluating if 2–3 attempts fail) and must show real verification output (`test`/`build`/`lint`) after the final change before declaring a task complete.
10. **CI Quality Gate Template**: A ready-to-use GitHub Actions workflow is available at `templates/ci/github-quality-gate.yml` (copy to `.github/workflows/quality-gate.yml`) that automatically detects the project stack and enforces PR Anti-Slop Diff Checks, static analysis, linting, and tests in CI.

---

## ❓ FAQ & Troubleshooting

#### 1. Is a project with an existing `AGENTS.md` safe?
Completely safe! If `AGENTS.md` already exists:
- **Via CLI (`agent-init`)**: Use option `1) Smart Sync` or the command `agent-init -s`. The script performs a Safe Append (100% of old rules remain intact; only new modules are appended).
- **Via AI Prompt**: The AI is required by the protocol above not to delete old rules and to perform a Safe Append only.

#### 2. Seeing "Symbolic link creation failed" on Windows?
The script includes an **auto-fallback**: if your Windows account does not have *Developer Mode* enabled, the script automatically copies `AGENTS.md` to `CLAUDE.md`, `.cursorrules`, `.windsurfrules`, `.clinerules`, and `.github/copilot-instructions.md`.

#### 3. How do I add a new framework profile (e.g., Python FastAPI / Go)?
Simply add a new markdown file at `templates/profiles/<stack-name>.md`. Both the script and the Agent will automatically recognize the new option.
