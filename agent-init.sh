#!/usr/bin/env bash
# ==============================================================================
# agent-init: Universal AI Agent Standard Initializer
# Repository: agent-blueprint
# ==============================================================================

set -e

# UI Colors
BOLD='\033[1m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
CYAN='\033[0;36m'
NC='\033[0m'

# Get the absolute path of this script's directory
SOURCE="${BASH_SOURCE[0]}"
while [ -h "$SOURCE" ]; do
  DIR="$( cd -P "$( dirname "$SOURCE" )" >/dev/null 2>&1 && pwd )"
  SOURCE="$(readlink "$SOURCE")"
  [[ $SOURCE != /* ]] && SOURCE="$DIR/$SOURCE"
done
BLUEPRINT_DIR="$( cd -P "$( dirname "$SOURCE" )" >/dev/null 2>&1 && pwd )"

TARGET_DIR="$(pwd)"
PROFILE=""
FORCE=false
SMART_SYNC=false

print_banner() {
  echo -e "${CYAN}${BOLD}"
  echo "╔═══════════════════════════════════════════════════════════════╗"
  echo "║                   AGENT-BLUEPRINT INITIALIZER                 ║"
  echo "║      Standard Architecture & AI Safety Guardrails Blueprint   ║"
  echo "╚═══════════════════════════════════════════════════════════════╝"
  echo -e "${NC}"
}

show_help() {
  print_banner
  echo -e "${BOLD}USAGE:${NC}"
  echo "  agent-init [OPTIONS]"
  echo ""
  echo -e "${BOLD}OPTIONS:${NC}"
  echo "  -p, --profile <name>   Stack profile: flutter, codeigniter, laravel, dotnet, nodejs, python, go, general"
  echo "  -t, --target <path>    Target project directory (default: current directory)"
  echo "  -s, --sync             Smart Sync: insert new Guardrails & Karpathy rules (100% of existing rules stay INTACT)"
  echo "  -g, --global           Install global database safety & CLI tool for all AI Agents (~/.claude, ~/.codex, etc.)"
  echo "  -f, --force            Force overwrite if AGENTS.md already exists"
  echo "  -h, --help             Show this help message"
  echo ""
  echo -e "${BOLD}EXAMPLES:${NC}"
  echo "  agent-init                     # Auto-detect or choose via interactive menu"
  echo "  agent-init -s                  # Smart Sync (update guardrails without removing existing rules)"
  echo "  agent-init -p flutter          # Initialize with Flutter profile"
  echo "  agent-init -p python           # Initialize with Python profile"
  echo "  agent-init -p go               # Initialize with Go profile"
  echo "  agent-init -p laravel -t /var/www/my-api"
  exit 0
}

# Parse flags
while [[ $# -gt 0 ]]; do
  case $1 in
    -p|--profile)
      PROFILE="$2"
      shift 2
      ;;
    -t|--target)
      TARGET_DIR="$2"
      shift 2
      ;;
    -s|--sync|-a|--append)
      SMART_SYNC=true
      shift
      ;;
    -g|--global)
      "$BLUEPRINT_DIR/setup-global.sh"
      exit 0
      ;;
    -f|--force)
      FORCE=true
      shift
      ;;
    -h|--help)
      show_help
      ;;
    *)
      echo -e "${RED}Unknown option: $1${NC}"
      show_help
      ;;
  esac
done

# Ensure target directory exists
if [ ! -d "$TARGET_DIR" ]; then
  echo -e "${RED}Target directory not found: $TARGET_DIR${NC}"
  exit 1
fi

cd "$TARGET_DIR"
TARGET_DIR="$(pwd)"
PROJECT_NAME="$(basename "$TARGET_DIR")"

# Auto-detect profile if not specified
auto_detect_profile() {
  if [ -f "$TARGET_DIR/pubspec.yaml" ]; then
    echo "flutter"
  elif [ -f "$TARGET_DIR/artisan" ]; then
    echo "laravel"
  elif [ -f "$TARGET_DIR/application/config/config.php" ] || [ -d "$TARGET_DIR/system/core" ]; then
    echo "codeigniter"
  elif compgen -G "$TARGET_DIR/*.csproj" > /dev/null || compgen -G "$TARGET_DIR/*.sln" > /dev/null; then
    echo "dotnet"
  elif [ -f "$TARGET_DIR/package.json" ]; then
    echo "nodejs"
  elif [ -f "$TARGET_DIR/go.mod" ]; then
    echo "go"
  elif [ -f "$TARGET_DIR/pyproject.toml" ] || [ -f "$TARGET_DIR/requirements.txt" ] || [ -f "$TARGET_DIR/Pipfile" ] || [ -f "$TARGET_DIR/manage.py" ]; then
    echo "python"
  else
    echo ""
  fi
}

if [ -z "$PROFILE" ]; then
  DETECTED=$(auto_detect_profile)
  if [ -n "$DETECTED" ]; then
    echo -e "${BLUE}🔍 Detected project stack: ${BOLD}${DETECTED}${NC}"
    PROFILE="$DETECTED"
  elif [ "$SMART_SYNC" = true ] && [ -f "$TARGET_DIR/AGENTS.md" ]; then
    PROFILE="general"
  else
    print_banner
    echo -e "${YELLOW}Select an architecture profile for project '${PROJECT_NAME}':${NC}"
    echo "  1) Flutter & Dart (Clean Architecture, Cubit, i18n, Screen matrix)"
    echo "  2) CodeIgniter (API v2, ACID Transaction, SP-Ready, RBAC)"
    echo "  3) Laravel (Service/Action, FormRequest, Migration safety)"
    echo "  4) .NET & C# (Clean Arch, CQRS, EF Core AsNoTracking)"
    echo "  5) Node.js & TypeScript (NestJS/Express, Zod, Strict Types)"
    echo "  6) Python (FastAPI/Django, Type Hints, Pydantic, SQLAlchemy)"
    echo "  7) Go / Golang (Standard Layout, Context, Error Wrapping, Race Check)"
    echo "  8) General (Universal Clean Code & SOLID Principles)"
    echo ""
    read -rp "Enter your choice [1-8]: " choice
    case $choice in
      1) PROFILE="flutter" ;;
      2) PROFILE="codeigniter" ;;
      3) PROFILE="laravel" ;;
      4) PROFILE="dotnet" ;;
      5) PROFILE="nodejs" ;;
      6) PROFILE="python" ;;
      7) PROFILE="go" ;;
      *) PROFILE="general" ;;
    esac
  fi
fi

# Validate that profile file exists in templates
PROFILE_FILE="$BLUEPRINT_DIR/templates/profiles/${PROFILE}.md"
if [ ! -f "$PROFILE_FILE" ]; then
  echo -e "${YELLOW}Profile '$PROFILE' not found, falling back to 'general'${NC}"
  PROFILE="general"
  PROFILE_FILE="$BLUEPRINT_DIR/templates/profiles/general.md"
fi

OUTPUT_FILE="$TARGET_DIR/AGENTS.md"

# Extract Project-Specific Knowledge from an existing AGENTS.md
extract_knowledge() {
  local file="$1"
  local line_num=""
  if grep -q "<!-- BAGIAN INI DIISI & DIPERBARUI" "$file" 2>/dev/null; then
    local anchor_line
    anchor_line=$(grep -n "<!-- BAGIAN INI DIISI & DIPERBARUI" "$file" | head -n 1 | cut -d: -f1)
    if [ "$anchor_line" -gt 1 ]; then
      local prev_line=$((anchor_line - 1))
      if sed -n "${prev_line}p" "$file" | grep -q "^<!-- ==="; then
        line_num=$prev_line
      else
        line_num=$anchor_line
      fi
    else
      line_num=$anchor_line
    fi
  elif grep -q "# PROJECT-SPECIFIC KNOWLEDGE" "$file" 2>/dev/null; then
    line_num=$(grep -n "# PROJECT-SPECIFIC KNOWLEDGE" "$file" | head -n 1 | cut -d: -f1)
  fi

  if [ -n "$line_num" ]; then
    tail -n +"$line_num" "$file"
  fi
}

# Safe Append: insert missing guardrail modules without altering existing rules
safe_append_guardrails() {
  local target_file="$1"
  local blueprint_dir="$2"

  local append_buffer=""
  local added_count=0
  for core_file in "$blueprint_dir"/templates/core/0[1-5]*.md; do
    if [ -f "$core_file" ]; then
      local header_title
      header_title=$(grep -E "^#+ " "$core_file" | head -n 1 | sed 's/^#* //')
      if [ -n "$header_title" ] && grep -F -q "$header_title" "$target_file"; then
        echo -e "${YELLOW}ℹ️  Section '$header_title' already exists in file, skipped.${NC}"
      else
        local content
        content=$(cat "$core_file")
        append_buffer="${append_buffer}
${content}

---
"
        echo -e "${GREEN}✓ Inserted module: $header_title${NC}"
        added_count=$((added_count + 1))
      fi
    fi
  done

  if [ "$added_count" -gt 0 ]; then
    echo "" >> "$target_file"
    echo "---" >> "$target_file"
    echo "" >> "$target_file"
    echo "<!-- ===================================================================== -->" >> "$target_file"
    echo "<!-- UNIVERSAL SAFETY GUARDRAILS & AI BEHAVIORAL STANDARDS                 -->" >> "$target_file"
    echo "<!-- Automatically inserted by agent-blueprint (Safe Append Mode)      -->" >> "$target_file"
    echo "<!-- Date: $(date)                                                    -->" >> "$target_file"
    echo "<!-- ===================================================================== -->" >> "$target_file"
    echo "$append_buffer" >> "$target_file"
    echo -e "${GREEN}✓ Successfully inserted $added_count new guardrail module(s) (100% of existing rules kept intact).${NC}"
  else
    echo -e "${BLUE}ℹ️  All guardrail modules are already present in AGENTS.md (no changes needed).${NC}"
  fi
}

if [ -f "$OUTPUT_FILE" ] && [ "$FORCE" = false ]; then
  if [ "$SMART_SYNC" = true ]; then
    existing_choice=1
  else
    echo -e "${YELLOW}⚠️  Existing AGENTS.md detected at: $OUTPUT_FILE${NC}"
    echo ""
    echo "Choose an action:"
    echo "  1) Smart Sync: Insert new Guardrails & Karpathy rules (100% of existing rules SAFE & INTACT) [Recommended]"
    echo "  2) Backup existing AGENTS.md & replace completely with new Blueprint"
    echo "  3) Install Symlinks & Git Hooks only (Keep AGENTS.md as-is)"
    echo "  4) Cancel"
    echo ""
    read -rp "Enter your choice [1-4] (default: 1): " existing_choice
    existing_choice="${existing_choice:-1}"
  fi

  case $existing_choice in
    1)
      BACKUP_FILE="${OUTPUT_FILE}.bak.$(date +%Y%m%d%H%M%S)"
      cp "$OUTPUT_FILE" "$BACKUP_FILE"
      echo -e "${GREEN}✓ Existing file backed up to: ${BACKUP_FILE}${NC}"
      safe_append_guardrails "$OUTPUT_FILE" "$BLUEPRINT_DIR"
      SKIP_GENERATE_AGENTS=true
      ;;
    2)
      BACKUP_FILE="${OUTPUT_FILE}.bak.$(date +%Y%m%d%H%M%S)"
      cp "$OUTPUT_FILE" "$BACKUP_FILE"
      echo -e "${GREEN}✓ Existing file backed up to: ${BACKUP_FILE}${NC}"
      SKIP_GENERATE_AGENTS=false
      ;;
    3)
      echo -e "${BLUE}ℹ️  Keeping existing AGENTS.md contents...${NC}"
      SKIP_GENERATE_AGENTS=true
      ;;
    *)
      echo -e "${BLUE}Operation cancelled.${NC}"
      exit 0
      ;;
  esac
else
  # Even in FORCE mode, always create a safety backup if the file already exists
  if [ -f "$OUTPUT_FILE" ] && [ "$FORCE" = true ]; then
    BACKUP_FILE="${OUTPUT_FILE}.bak.$(date +%Y%m%d%H%M%S)"
    cp "$OUTPUT_FILE" "$BACKUP_FILE"
    echo -e "${YELLOW}⚠️  Force Mode: Existing file backed up to: ${BACKUP_FILE}${NC}"
  fi
  SKIP_GENERATE_AGENTS=false
fi

if [ "$SKIP_GENERATE_AGENTS" = false ]; then
  echo -e "${BLUE}🚀 Generating AGENTS.md for project: ${BOLD}${PROJECT_NAME}${NC} (Stack: ${PROFILE})..."

  # 1. Write Document Header
  cat <<EOF > "$OUTPUT_FILE"
# AGENTS.md - AI Agent Development Standards

> **Project**: ${PROJECT_NAME}  
> **Profile**: ${PROFILE}  
> **Source Blueprint**: agent-blueprint  
> **Generated At**: $(date)

This document defines the standard architecture, safety guardrails, and working protocols for all AI Agents (Antigravity, Cursor, Claude Code, Windsurf, OpenCode, Hermes, etc.) when developing code in this repository.

---
EOF

  # 2. Append Core Templates (01 to 05)
  for core_file in "$BLUEPRINT_DIR"/templates/core/0[1-5]*.md; do
    if [ -f "$core_file" ]; then
      echo "" >> "$OUTPUT_FILE"
      cat "$core_file" >> "$OUTPUT_FILE"
      echo "" >> "$OUTPUT_FILE"
      echo "---" >> "$OUTPUT_FILE"
    fi
  done

  # 3. Append Profile Template
  echo "" >> "$OUTPUT_FILE"
  cat "$PROFILE_FILE" >> "$OUTPUT_FILE"
  echo "" >> "$OUTPUT_FILE"
  echo "---" >> "$OUTPUT_FILE"

  # 4. Append Project-Specific Knowledge Registry
  if [ -n "$PRESERVED_KNOWLEDGE" ]; then
    echo "" >> "$OUTPUT_FILE"
    echo "$PRESERVED_KNOWLEDGE" >> "$OUTPUT_FILE"
    echo "" >> "$OUTPUT_FILE"
    echo -e "${GREEN}✓ Previous Project-Specific Knowledge merged into new AGENTS.md!${NC}"
  elif [ -f "$BLUEPRINT_DIR/templates/core/06-project-knowledge.md" ]; then
    echo "" >> "$OUTPUT_FILE"
    cat "$BLUEPRINT_DIR/templates/core/06-project-knowledge.md" >> "$OUTPUT_FILE"
    echo "" >> "$OUTPUT_FILE"
  fi

  echo -e "${GREEN}✓ AGENTS.md created at: ${OUTPUT_FILE}${NC}"
fi

# 4. Create Symlinks for AI Agents
create_symlink() {
  local link_name="$1"
  local target="AGENTS.md"
  local target_path="$TARGET_DIR/$link_name"

  mkdir -p "$(dirname "$target_path")"
  rm -f "$target_path"

  local rel_target="$target"
  if [[ "$link_name" == *"/"* ]]; then
    rel_target="../$target"
  fi

  if ln -s "$rel_target" "$target_path" 2>/dev/null; then
    echo -e "${GREEN}✓ Symlink created: ${link_name} -> ${rel_target}${NC}"
  else
    # Fallback when running in an environment without symlink privileges
    cp "$TARGET_DIR/$target" "$target_path"
    echo -e "${YELLOW}✓ File copied (non-symlink fallback): ${link_name}${NC}"
  fi
}

create_symlink "CLAUDE.md"
create_symlink ".cursorrules"
create_symlink ".windsurfrules"
create_symlink ".clinerules"
create_symlink ".github/copilot-instructions.md"

# 5. Install Git Pre-commit Hook if .git directory exists
if [ -d "$TARGET_DIR/.git" ]; then
  HOOK_TARGET="$TARGET_DIR/.git/hooks/pre-commit"
  mkdir -p "$TARGET_DIR/.git/hooks"
  cp "$BLUEPRINT_DIR/templates/hooks/pre-commit" "$HOOK_TARGET"
  chmod +x "$HOOK_TARGET"
  echo -e "${GREEN}✓ Git pre-commit hook installed at: ${HOOK_TARGET}${NC}"
fi

echo ""
echo -e "${CYAN}${BOLD}═══════════════════════════════════════════════════════════════${NC}"
if [ "$SKIP_GENERATE_AGENTS" = true ]; then
  echo -e "${GREEN}${BOLD}🎉 Smart Sync Complete!${NC}"
  echo -e "Your project is now protected by the latest guardrails & Karpathy standards."
  echo -e "All of your existing custom rules remain 100% intact & safe."
else
  echo -e "${GREEN}${BOLD}🎉 Initialization Complete!${NC}"
  echo -e "Your project is now protected by professional-grade guardrails."
  echo ""
  echo -e "${BOLD}Next Steps with Your AI Agent:${NC}"
  echo "Open this project in Antigravity / Cursor / Claude / Windsurf,"
  echo "then copy-paste the onboarding prompt below into the AI chat:"
  echo ""
  PROMPT_FILE="$BLUEPRINT_DIR/prompts/ONBOARDING_AGENT.md"
  if [ -f "$PROMPT_FILE" ]; then
    EXTRACTED_PROMPT=$(sed -n '/```markdown/,/```/p' "$PROMPT_FILE" | sed '1d;$d')
    echo -e "${YELLOW}---------------------------------------------------------------${NC}"
    echo -e "${YELLOW}${EXTRACTED_PROMPT}${NC}"
    echo -e "${YELLOW}---------------------------------------------------------------${NC}"
  else
    echo -e "   ${YELLOW}\"Please read AGENTS.md and audit this project's structure before starting work.\"${NC}"
  fi
fi
echo -e "${CYAN}${BOLD}═══════════════════════════════════════════════════════════════${NC}"
