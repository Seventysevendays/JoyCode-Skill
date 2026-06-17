#!/bin/bash

# JoyCode Skill Installation Script
# Installs JoyCode skill to your AI coding agent's skills directory

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Print colored message
print_msg() {
    echo -e "${2}${1}${NC}"
}

# Check if a command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# Detect the agent type
detect_agent() {
    if [ -d "$HOME/.joycode" ]; then
        echo "joycode"
    elif [ -d "$HOME/.claude" ]; then
        echo "claude"
    elif [ -d "$HOME/.codex" ]; then
        echo "codex"
    else
        echo "unknown"
    fi
}

# Get skills directory for agent
get_skills_dir() {
    local agent="$1"
    case "$agent" in
        joycode)
            echo "$HOME/.joycode/skills"
            ;;
        claude)
            echo "$HOME/.claude/skills"
            ;;
        codex)
            echo "$HOME/.codex/skills"
            ;;
        *)
            echo ""
            ;;
    esac
}

# Main installation
main() {
    print_msg "JoyCode Skill Installer" "$GREEN"
    echo "================================"
    echo ""

    # Detect agent
    AGENT=$(detect_agent)

    if [ "$AGENT" = "unknown" ]; then
        print_msg "No supported AI coding agent detected." "$YELLOW"
        echo "Please specify the agent type:"
        echo "  1) JoyCode CLI"
        echo "  2) Claude Code"
        echo "  3) Codex CLI"
        echo ""
        read -p "Enter choice [1-3]: " choice

        case "$choice" in
            1) AGENT="joycode" ;;
            2) AGENT="claude" ;;
            3) AGENT="codex" ;;
            *)
                print_msg "Invalid choice. Exiting." "$RED"
                exit 1
                ;;
        esac
    fi

    print_msg "Installing for: $AGENT" "$GREEN"

    # Get skills directory
    SKILLS_DIR=$(get_skills_dir "$AGENT")

    if [ -z "$SKILLS_DIR" ]; then
        print_msg "Could not determine skills directory." "$RED"
        exit 1
    fi

    # Create skills directory if it doesn't exist
    mkdir -p "$SKILLS_DIR/joycode"

    # Get script directory (where the skill files are)
    SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

    # Copy skill files
    print_msg "Copying skill files..." "$YELLOW"

    if [ -f "$SCRIPT_DIR/skills/joycode/SKILL.md" ]; then
        cp "$SCRIPT_DIR/skills/joycode/SKILL.md" "$SKILLS_DIR/joycode/"
        print_msg "  ✓ SKILL.md" "$GREEN"
    else
        print_msg "  ✗ SKILL.md not found" "$RED"
        exit 1
    fi

    if [ -f "$SCRIPT_DIR/skills/joycode/plan-evaluator-prompt.md" ]; then
        cp "$SCRIPT_DIR/skills/joycode/plan-evaluator-prompt.md" "$SKILLS_DIR/joycode/"
        print_msg "  ✓ plan-evaluator-prompt.md" "$GREEN"
    else
        print_msg "  ✗ plan-evaluator-prompt.md not found" "$RED"
        exit 1
    fi

    # Verify installation
    echo ""
    print_msg "Verifying installation..." "$YELLOW"

    if [ -f "$SKILLS_DIR/joycode/SKILL.md" ] && [ -f "$SKILLS_DIR/joycode/plan-evaluator-prompt.md" ]; then
        print_msg "Installation successful!" "$GREEN"
        echo ""
        echo "Skill files installed to: $SKILLS_DIR/joycode/"
        echo ""
        echo "To use JoyCode, start a new session and type:"
        echo "  /joycode <your task>"
        echo ""
        echo "Example:"
        echo "  /joycode fix the login button not working on mobile"
    else
        print_msg "Installation failed. Please check the errors above." "$RED"
        exit 1
    fi
}

# Run main
main "$@"
