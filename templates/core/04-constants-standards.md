# CODE STANDARDS, CONSTANTS & ANTI-SLOP (CLEAN CODE)

This rule prevents brittle code, over-engineering, and redundant boilerplate (*AI Slop*).

---

### 1. Anti-Slop Code Hygiene
- **No Redundant / Echo Comments**:
  - Do not write comments that merely restate obvious code (e.g., `// increment counter \n count++`, `// return user by id \n return getUserById(id)`).
  - Comments are only allowed to explain complex context or the reasoning behind business decisions (*why*), not technical descriptions (*what*).
- **No 1-Caller Over-Engineering**:
  - Do not create generic factories, excessive wrappers, speculative abstract classes, or interfaces for functions/components that only have **a single caller**.
  - Apply **KISS (Keep It Simple, Stupid)** and **YAGNI (You Aren't Gonna Need It)**. Write direct, straightforward implementations (*flat simplicity*).
- **Minimalist Defensive Coding**:
  - Do not wrap code in nested `try-catch` blocks or repetitive null-checks on variables whose types are already guaranteed (*strict typing*). Handle errors only at real boundaries (network calls, external data parsing, disk I/O).
- **No Speculative Utilities**:
  - Do not create helper functions or utilities "just in case they're needed later". Only write code directly tied to the requested task.

---

### 2. No Magic Numbers
- Do not use unnamed raw numbers in calculation logic, thresholds, scales, time intervals, pagination limits, or timers.
  - *Bad*: `if ($days > 30)` or `Future.delayed(Duration(milliseconds: 300))`
  - *Good*: `const int _maxTrialPeriodDays = 30;` or `const Duration _debounceDuration = Duration(milliseconds: 300);`
- All multipliers, conversion units (e.g., bytes to megabytes, percentage to decimal), and limits must be given meaningful constant names.

---

### 3. Status & Roles Must Use Enums / Class Constants
- **Backend & Frontend**:
  - Do not hardcode status strings or access-level ID numbers:
    - *Bad*: `if ($order->status == 'paid')` or `if (user.role == 1)`
    - *Good*: `if ($order->status == OrderStatus::PAID)` or `if (user.role == UserRole.admin)`
- If the system does not yet have an enum, create a centralized constants class for that domain.

---

### 4. Single Source of Truth for Design (UI/Styling & Anti-Aesthetic Slop)
- Do not write arbitrary hex color values or pixel paddings directly inside components/widgets.
  - Use Design Tokens and the Global Theme (`Theme.of(context).colorScheme`, CSS Variables, registered Tailwind classes).
- If a new color is not yet registered in the theme, discuss it or register it in the central color palette file first.

---

### 5. Data Contracts & Serialization (Raw Data Standard)
- **Backend APIs MUST Return Raw Values**:
  - Never perform visual display formatting on the backend (such as adding currency symbols like `"Rp"`, abbreviations like `"1.5 M"`, units like `"12 units"`, or localized formatted dates like `"October 24, 2026"`).
  - **Numeric Data (Number / Currency / Percentage)**: Must be sent as native numeric types (`int`, `float`, `double`, or pure high-precision numeric strings). Never include thousand separators (dots/commas), currency symbols, or `%` characters inside JSON payloads.
  - **Date & Time Data (Date, DateTime, Period)**: Must be sent in standard international ISO / SQL formats:
    - Date: `"YYYY-MM-DD"` (e.g., `"2026-10-24"`)
    - DateTime: `"YYYY-MM-DD HH:mm:ss"` or ISO-8601 `"YYYY-MM-DDTHH:mm:ss"` (e.g., `"2026-10-24 14:30:00"`)
    - Month Period: `"YYYY-MM"` (e.g., `"2026-10"`)
    - Time: `"HH:mm:ss"` or `"HH:mm"` (e.g., `"14:30"`)
    - Never format dates into locale-specific strings on the backend.
- **Formatting Responsibility Belongs to the Frontend (Presentation Layer)**:
  - All display formatting (thousand separators, local currency formatting, localized date formatting via `intl`) MUST be done in the Frontend Presentation layer.
- **Frontend State & Entity Immutability**:
  - The Frontend MUST NOT store pre-formatted strings inside State or Entities. Always store the original raw/numeric values so data remains flexible for calculations, chart formulas, aggregations, and table sorting.
