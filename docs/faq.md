# Frequently Asked Questions

## General

### What is JoyCode?

JoyCode is a skill for AI coding agents that enforces a plan-first workflow with mandatory evaluation before implementation. It ensures every coding task goes through: explore → clarify → plan → evaluate → implement → review.

### Why do I need JoyCode? My AI is already smart.

Smart AIs still rush into implementation. They make assumptions, miss edge cases, and fix symptoms instead of root causes. JoyCode adds the discipline that smart AIs sometimes lack.

### Does JoyCode slow me down?

It adds upfront time but saves downstream time. Most rework is caused by incomplete planning or missed requirements. JoyCode prevents that rework.

## Usage

### How do I invoke JoyCode?

In JoyCode CLI:
```
/joycode <your task description>
```

### Can I skip phases?

No. The Iron Law is enforced through hard gates. You cannot proceed to implementation without a plan and 3 evaluation passes.

### What if I just want a quick fix?

For trivial fixes (typos, single-line changes), you might not need JoyCode. But most "quick fixes" aren't actually quick — they often have unintended consequences.

### What happens if evaluation keeps failing?

If evaluation fails repeatedly, the plan has fundamental issues. Read the evaluation output, understand what's wrong, and help guide the agent to a better plan.

### Can I use JoyCode for non-coding tasks?

JoyCode is designed for implementation tasks. For pure documentation, research, or analysis tasks, it may be overkill.

## Technical

### What AI coding agents does JoyCode support?

- JoyCode CLI (primary)
- Claude Code
- Codex CLI
- Gemini CLI
- Any agent that supports skills

### Where are plans stored?

By default: `docs/superpowers/plans/YYYY-MM-DD-<feature-name>.md`

You can configure this location in your project settings.

### What is the plan-evaluator-prompt.md file?

It's a template for the evaluator subagent. It defines what the evaluator checks:
1. Completeness — All requirements mapped
2. Correctness — Consistent file paths and names
3. Feasibility — Steps can be executed
4. No placeholders — No TBD or vague instructions
5. Test coverage — Implementation has tests
6. Scope alignment — Matches what user asked for

### How does JoyCode integrate with other skills?

JoyCode invokes other skills when available:
- `brainstorming` — Phase 2 for design exploration
- `systematic-debugging` — Before Phase 4 for bug investigation
- `writing-plans` — Phase 4 for plan creation
- `subagent-driven-development` — Phase 6 for implementation

### Why 3 evaluation passes? Why not 1 or 5?

- 1 pass misses issues introduced by fixes
- 2 passes are better but still miss cascading issues
- 3 passes catch the most issues without excessive overhead
- More than 3 has diminishing returns

## Troubleshooting

### The agent skipped evaluation. What do I do?

1. Make sure you have the latest version of JoyCode
2. Check that the skill files are in the correct location
3. Start a fresh session (skills are loaded at session start)

### Evaluation keeps finding issues I don't understand.

Read the evaluation output carefully. Each issue should explain why it's a problem. If still unclear, ask the agent to explain the issue before fixing.

### My task is too simple for this workflow.

Is it really? Most "simple" tasks have edge cases or implications. Try JoyCode on a few "simple" tasks and see if it catches things you missed.

### I don't want to write a plan for every little thing.

JoyCode is designed for tasks that matter. For truly trivial changes (typo in a comment), you can skip it. But be honest about what's truly trivial.

## Contributing

### How can I contribute?

1. Report bugs or suggest improvements via GitHub Issues
2. Submit Pull Requests for fixes or enhancements
3. Share your experience using JoyCode
4. Help improve documentation

### Can I customize the evaluation criteria?

Yes. Edit `plan-evaluator-prompt.md` to change what the evaluator checks. The default criteria work well for most cases, but you can adapt them to your needs.

### Can I change the number of evaluation passes?

Yes. In `SKILL.md`, find the Phase 5 section and change `pass_count >= 3` to your desired number. We recommend at least 2.
