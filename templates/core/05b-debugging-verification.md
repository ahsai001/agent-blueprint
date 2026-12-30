# SYSTEMATIC DEBUGGING & VERIFICATION BEFORE COMPLETION

Concise rules to prevent random *trial-and-error* when fixing bugs and to prevent claiming "done" without real evidence.

---

### 1. Systematic Debugging (Root Cause First)
- **Reproduce & Read the Full Error**: Before editing code, read the full error message, stack trace, and related logs, and reproduce the issue whenever possible.
- **Find the Root Cause, Don't Patch Symptoms**: Make sure you understand *why* the bug happens before writing a fix. Never apply speculative *workarounds* without understanding the underlying cause.
- **One Hypothesis per Change**: Test one focused fix at a time so it is clear which change actually resolves the issue.
- **Stop Rule (Max 2–3 Attempts)**: If 2–3 consecutive fix attempts still fail, **stop guessing**. Re-evaluate your core assumptions, re-examine the data flow/architecture, and discuss your findings and options with the user before trying again.

---

### 2. Verification Before Completion (Evidence Over Claims)
- **Real Evidence Required**: Never claim *"done"*, *"bug resolved"*, or *"all good"* based solely on reading code or assumptions.
- **Verify After the Final Edit**: Run the relevant verification commands for the project stack (`test`, `build`, `lint`, `analyze`, type-check, or reproduction script) **after your final code change**, and read the full output and exit code.
- **Be Honest About Verification Limits**: If verification cannot be run in the local environment (e.g., requires production credentials, a physical device, or external services), explicitly state what **has** been verified and what **could not** be verified.
