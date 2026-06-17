# JoyCode

**A structured workflow skill for AI coding agents — No code without a plan, no plan without evaluation.**

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

---

## Why JoyCode?

AI coding agents are powerful but often rush into implementation without proper planning. This leads to:

- **Incomplete solutions** — Missing edge cases or requirements
- **Bug fixes that don't fix** — Treating symptoms instead of root causes
- **Wasted time** — Reworking code that should have been right the first time

JoyCode enforces a **plan-first workflow** with **mandatory evaluation** before any code changes. It's like having a senior engineer review every plan before implementation.

## The Iron Law

```
NO CODE WITHOUT A PLAN. NO PLAN WITHOUT 3-PASS EVALUATION.
```

## How It Works

JoyCode runs through 7 phases for every implementation task:

| Phase                   | Description                | Key Action                       |
| ----------------------- | -------------------------- | -------------------------------- |
| 1. Explore Context      | Understand the codebase    | Read files, check recent commits |
| 2. Clarify Requirements | Get clear on what to build | Ask questions, get user approval |
| 3. Deep Dive            | Trace affected code paths  | Identify all files to modify     |
| 4. Write Plan           | Create implementation plan | Save to file, no placeholders    |
| 5. Evaluate Plan        | **3 consecutive passes**   | Dispatch evaluator subagents     |
| 6. Execute Plan         | Implement with TDD         | One task at a time               |
| 7. Final Review         | Independent verification   | Verify all requirements met      |

### Phase 5: The Evaluation Loop

This is what makes JoyCode different. After writing a plan, it **must pass 3 consecutive evaluations** before implementation:

```
pass_count = 0

LOOP:
  Dispatch evaluator subagent
  Issues found?
    YES → fix plan, pass_count = 0, continue loop
    NO  → pass_count++
  pass_count >= 3?
    NO  → continue loop
    YES → proceed to implementation
```

Any issue found resets the counter to 0. This ensures the plan is bulletproof.

## Features

- ✅ **Forces planning** — No implementation without a written plan
- ✅ **Bug fixes need plans too** — Symptom → root cause → reproduction → fix → test
- ✅ **3-pass evaluation** — Catches issues before coding
- ✅ **Skill integration** — Works with brainstorming, writing-plans, subagent-driven-development
- ✅ **Quality gates** — Hard stops at every phase
- ✅ **Rationalization prevention** — Stops you from skipping steps

## Installation

### JoyCode CLI

```bash
# Clone the repository
git clone https://github.com/your-username/joycode-skill.git
cd joycode-skill

# Run the install script
./install.sh
```

### Manual Installation

Copy the skill files to your JoyCode skills directory:

```bash
mkdir -p ~/.joycode/skills/joycode
cp skills/joycode/SKILL.md ~/.joycode/skills/joycode/
cp skills/joycode/plan-evaluator-prompt.md ~/.joycode/skills/joycode/
```

### For Other AI Coding Agents

See [docs/getting-started.md](docs/getting-started.md) for installation on Codex CLI, Gemini CLI, and other platforms.

## Quick Start

1. **Install the skill** (see Installation above)

2. **Start a coding session** and invoke JoyCode:

   ```
   /joycode fix the login button not working on mobile
   ```

3. **Follow the workflow** — JoyCode will:
   - Explore the codebase
   - Ask clarifying questions
   - Write a plan
   - Evaluate the plan 3 times
   - Implement only after evaluation passes

## Example: Bug Fix Workflow

**User:** `/joycode fix the login button not working on mobile`

**Phase 1:** Agent explores the codebase, finds login component and mobile styles.

**Phase 2:** Agent asks: "Is the issue with click handlers or CSS visibility?"

- User: "Click handlers work, but the button is hidden on mobile."

**Phase 3:** Agent traces the CSS media queries, identifies the problematic rule.

**Phase 4:** Agent writes a plan:

```markdown
# Fix Login Button Mobile Visibility

## Symptom

Login button hidden on mobile devices (width < 768px)

## Root Cause

CSS rule `.login-btn { display: none }` in mobile media query

## Fix

Remove the display:none rule, replace with proper mobile styling

## Test

1. Test on mobile viewport (375px)
2. Verify button is visible and clickable
3. Run existing login tests
```

**Phase 5:** Agent dispatches 3 evaluator subagents. All return PASS.

**Phase 6:** Agent implements the fix with TDD.

**Phase 7:** Agent runs final review, confirms all tests pass.

## Dependencies

### Optional: Superpowers Skills

JoyCode is **fully functional standalone** — it works without any dependencies. However, it integrates seamlessly with skills from the [Superpowers](https://github.com/obra/superpowers) project for enhanced functionality:

| Skill                            | Phase    | What It Adds                                                                  | Required?                                |
| -------------------------------- | -------- | ----------------------------------------------------------------------------- | ---------------------------------------- |
| `brainstorming`                  | 2        | Structured design exploration, user intent clarification, approach comparison | No — JoyCode will ask questions directly |
| `systematic-debugging`           | Before 4 | Root cause investigation, evidence gathering, hypothesis testing for bugs     | No — JoyCode will still require a plan   |
| `writing-plans`                  | 4        | Detailed plan structure, TDD steps, file mapping, self-review checklist       | No — JoyCode will guide plan creation    |
| `subagent-driven-development`    | 6        | Fresh subagent per task, two-stage review, continuous execution               | No — JoyCode will execute manually       |
| `verification-before-completion` | 7        | Evidence-based completion claims, test verification                           | No — JoyCode has its own final review    |

### Standalone Mode

Without Superpowers, JoyCode:

- ✅ Still enforces plan-first workflow
- ✅ Still requires 3-pass evaluation
- ✅ Still works for all task types
- ⚠️ Uses manual questioning instead of `brainstorming`
- ⚠️ Uses generic plan templates instead of `writing-plans`
- ⚠️ Executes in current session instead of dispatching subagents

**Bottom line:** JoyCode is designed to work great on its own, and even better with Superpowers.

## Integration with Other Skills

JoyCode works best with these companion skills:

| Skill                            | Phase    | Purpose                             |
| -------------------------------- | -------- | ----------------------------------- |
| `brainstorming`                  | 2        | Structured requirements exploration |
| `systematic-debugging`           | Before 4 | Root cause investigation for bugs   |
| `writing-plans`                  | 4        | Detailed plan creation              |
| `subagent-driven-development`    | 6        | Task-by-task execution              |
| `verification-before-completion` | 7        | Evidence-based completion           |

## Documentation

- [Getting Started](docs/getting-started.md) — Detailed installation and usage guide
- [Why JoyCode?](docs/why-joycode.md) — Design philosophy and rationale
- [FAQ](docs/faq.md) — Common questions and answers

## Examples

- [Bug Fix Example](examples/bug-fix-example.md) — Complete workflow for fixing a bug
- [Feature Development Example](examples/feature-development-example.md) — Building a new feature

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'feat: add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License — see the [LICENSE](LICENSE) file for details.

---

<p align="center">
  <b>Plan first. Evaluate always. Code last.</b>
</p>
