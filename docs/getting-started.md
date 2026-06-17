# Getting Started with JoyCode

This guide will help you install and start using JoyCode in your AI coding workflow.

## System Requirements

- **JoyCode CLI** (recommended) or compatible AI coding agent
- Git (for plan version control)
- A Unix-like shell (bash, zsh)

## Installation

### Option 1: Install Script (Recommended)

```bash
# Clone the repository
git clone https://github.com/your-username/joycode-skill.git
cd joycode-skill

# Run the install script
chmod +x install.sh
./install.sh
```

### Option 2: Manual Installation

#### JoyCode CLI

```bash
# Create the skill directory
mkdir -p ~/.joycode/skills/joycode

# Copy skill files
cp skills/joycode/SKILL.md ~/.joycode/skills/joycode/
cp skills/joycode/plan-evaluator-prompt.md ~/.joycode/skills/joycode/
```

#### Claude Code

```bash
# Create the skill directory
mkdir -p ~/.claude/skills/joycode

# Copy skill files
cp skills/joycode/SKILL.md ~/.claude/skills/joycode/
cp skills/joycode/plan-evaluator-prompt.md ~/.claude/skills/joycode/
```

#### Codex CLI

```bash
# Create the skill directory
mkdir -p ~/.codex/skills/joycode

# Copy skill files
cp skills/joycode/SKILL.md ~/.codex/skills/joycode/
cp skills/joycode/plan-evaluator-prompt.md ~/.codex/skills/joycode/
```

## Verifying Installation

Start a new session and check if the skill is loaded:

```bash
# For JoyCode CLI
joycode

# In the session, you should see JoyCode in the available skills
```

## Your First Task

Let's walk through a simple example.

### Example: Fix a Bug

1. **Start a session** and invoke JoyCode:
   ```
   /joycode fix the login button not working on mobile
   ```

2. **Phase 1-3 will execute automatically**:
   - Agent explores the codebase
   - Agent may ask clarifying questions
   - Agent identifies affected files

3. **Phase 4: Plan is written**:
   - Agent creates a plan document
   - Plan is saved to `docs/superpowers/plans/`

4. **Phase 5: Evaluation runs**:
   - Agent dispatches 3 evaluator subagents
   - Each evaluates the plan for completeness, correctness, feasibility
   - If any fail, plan is fixed and re-evaluated

5. **Phase 6: Implementation**:
   - Only after 3 consecutive PASS results
   - Agent implements the fix with TDD

6. **Phase 7: Final review**:
   - Independent verification
   - Tests must pass
   - Requirements must be met

### Example: Build a Feature

```
/joycode add a dark mode toggle to the settings page
```

The same 7-phase workflow applies, but Phase 2 may use the `brainstorming` skill for design exploration.

## Tips for Best Results

### 1. Be Specific About the Problem

❌ Bad: "Fix the bug"
✅ Good: "Fix the login button not responding on mobile Safari"

### 2. Provide Context When Asked

When the agent asks clarifying questions, answer them thoughtfully. The quality of the plan depends on the clarity of requirements.

### 3. Don't Rush to Implementation

Let the evaluation cycle complete. If issues are found, let the agent fix them. Skipping evaluation defeats the purpose.

### 4. Review the Plan

After Phase 4, you can read the plan file yourself. If something looks wrong, say so before Phase 5 finishes.

### 5. Trust the Process

The 3-pass evaluation may seem excessive, but it catches issues that would take much longer to fix during implementation.

## Troubleshooting

### "Skill not found"

Make sure the skill files are in the correct directory:
- `~/.joycode/skills/joycode/SKILL.md` for JoyCode CLI
- Check the file permissions

### "Agent skips evaluation"

The skill is designed to prevent this. If it happens:
1. Make sure you're using the latest version of the skill
2. Report the issue on GitHub

### "Too many evaluation rounds"

If evaluation keeps failing, the plan likely has fundamental issues. Read the evaluation output and help the agent understand what's wrong.

## Next Steps

- Read [Why JoyCode?](why-joycode.md) to understand the design philosophy
- Check out [Bug Fix Example](../examples/bug-fix-example.md) for a complete walkthrough
- Join the community and share your experience
