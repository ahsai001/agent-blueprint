# SECURITY AUDIT PLAYBOOK (REPOSITORY SECURITY AUDIT SOP)

Use this prompt when asking an AI Agent (Antigravity, Cursor, Claude Code, Windsurf, OpenCode, Hermes, etc.) to perform an in-depth **Security Audit & Vulnerability Assessment** on this repository's codebase.

---

### 📋 Copy-Paste the Following Prompt into Your AI Agent Chat:

```markdown
Hello! Please perform a COMPREHENSIVE SECURITY AUDIT on this repository.

Follow this multi-phase audit methodology sequentially:

### 1. RECONNAISSANCE & ATTACK SURFACE MAPPING
- Map all public entry points (API routes, Web controller endpoints, WebSocket channels, CLI commands).
- Identify the authentication system (JWT, Session, OAuth, API Key) and authorization/RBAC mechanisms.
- Identify third-party integrations, payment gateways, file upload handlers, and background jobs.

### 2. VULNERABILITY & INJECTION ANALYSIS
Carefully inspect the codebase for the following vulnerabilities:
- **Injection Risks**: Raw SQL queries without prepared statements / ORM parameter bindings, NoSQL injection, Command injection (`exec`/`system`/`shell_exec`/child_process), Template injection (SSTI).
- **Authentication & Authorization**: Broken access control, IDOR (Insecure Direct Object Reference) in mutation/update/delete queries, missing auth middleware on private routes, token expiry & refresh flows.
- **Data Protection & Leaks**: Hardcoded secrets, credential logging, plaintext passwords, missing hashing (Argon2/Bcrypt required), verbose error responses leaking internal database details/stack traces.
- **Client & Web Vulnerabilities**: CSRF protection, Cross-Site Scripting (XSS), missing CORS restrictions, open redirects, insecure cookie flags (`HttpOnly`, `Secure`, `SameSite`).
- **File Handling**: Unrestricted file upload (extension, MIME type, directory traversal via filename), SSRF (Server-Side Request Forgery) in URL fetchers/cURL calls.

### 3. DEPENDENCY & CONFIGURATION AUDIT
- Inspect dependency manifests (`package.json`, `composer.json`, `pubspec.yaml`, `requirements.txt`, `go.mod`, `.csproj`) to detect *deprecated* packages or those with critical CVEs.
- Inspect environment security configurations (`.env.example`, security headers, SSL/TLS enforcement, database connection flags).

### 4. DELIVERABLE: SECURITY AUDIT REPORT
Present your findings in a structured markdown report:
1. **Executive Summary**: Overall risk rating (Critical / High / Medium / Low) and a summary of the codebase's security health.
2. **Detailed Findings Matrix**:
   - **Finding ID / Title** (e.g., `SEC-01: Potential IDOR in Update Profile Endpoint`)
   - **Severity**: [CRITICAL | HIGH | MEDIUM | LOW | INFO]
   - **File Location**: `path/to/file.ext:line`
   - **Vulnerability Description & Attack Vector**: How this flaw can be exploited.
   - **Remediation**: Provide a concrete code fix (*before vs after*).
3. **Immediate Action Checklist**: List the top 3–5 priority actions that must be fixed immediately.
```
