---
name: joycode
description: Use when receiving any user task that requires implementation — enforces plan-first workflow with mandatory 3-pass evaluation before any code changes
---

# JoyCode Workflow

**Violating the letter of this process is violating the spirit of the process.**

## The Iron Law

```
NO CODE WITHOUT A PLAN. NO PLAN WITHOUT 3-PASS EVALUATION.
```

**This applies to BUG FIXES too.** A bug fix IS an implementation task. It needs a plan. It needs evaluation. No exceptions.

**User approval to proceed does NOT skip Phase 5.** User saying "ok", "go ahead", "yes" means "I approve the direction", NOT "skip evaluation and start coding immediately."

## The 7 Phases

### Phase 1: Explore Context
Read the codebase. Check project structure, recent commits, related code. Never ask questions answerable by reading code.

### Phase 2: Clarify Requirements

**Check if brainstorming skill is available. If YES, you MUST invoke it with the Skill tool BEFORE asking any clarifying questions yourself.**

```
Skill tool:
  skill: "brainstorming"
```

The brainstorming skill will guide the requirements clarification process. Follow its instructions. Do not skip it and ask questions directly.

**Only if brainstorming skill is NOT available:** Ask questions one at a time yourself. Get explicit user approval on direction before proceeding.

**For bug fixes:**
- Do NOT ask "should I fix it?" — that's obvious
- Do NOT proceed directly to fixing
- **You MUST use systematic-debugging skill if available** to investigate root cause BEFORE writing any plan
- Ask about the fix approach if multiple solutions exist

### Phase 3: Deep Dive
Now that requirements are clear, trace specific code paths and identify all affected files.

### Phase 4: Write Plan

**Check if writing-plans skill is available. If YES, you MUST invoke it with the Skill tool.**

```
Skill tool:
  skill: "writing-plans"
```

The writing-plans skill will guide the plan creation.

**CRITICAL: When writing-plans finishes and outputs "Two execution options... Which approach?", you MUST NOT wait for user input. Instead:**

1. **Ignore the execution options prompt from writing-plans**
2. **Say: "Plan saved. Now proceeding to Phase 5 (Plan Evaluation) as required by joycode workflow."**
3. **Immediately proceed to Phase 5**

Do NOT ask the user to choose. Do NOT wait for user input. The plan must be evaluated first (Phase 5).

**Only if writing-plans skill is NOT available:** Create a plan document yourself with these requirements:
- Save to `docs/superpowers/plans/YYYY-MM-DD-<name>.md`
- No placeholders (TBD, TODO, "add error handling")
- Even bugs need plans (symptom → root cause → reproduction → fix → test → regression prevention)
- Max 1000 lines — split if larger

**After plan is saved to file:** Proceed to Phase 5. Do NOT ask user about execution method. Do NOT proceed to implementation.

### Phase 5: Evaluate Plan (Loop Until 3 Consecutive Passes)

**This phase runs AUTOMATICALLY after Phase 4. Do NOT ask the user for permission. Do NOT skip to Phase 6.**

**You MUST use the evaluator prompt template in `./plan-evaluator-prompt.md`.** This is the ONLY acceptable way to evaluate the plan. Do not evaluate yourself. Do not skip evaluation.

**Initialize: pass_count = 0**

**LOOP (repeat until pass_count = 3):**

1. Read `./plan-evaluator-prompt.md`
2. Fill in [PLAN_FILE_PATH] and [BRIEF SUMMARY OF WHAT USER ASKED FOR]
3. Dispatch Agent tool with the filled prompt
4. Wait for evaluator result
5. **If evaluator returns FAIL:**
   - Fix the plan file
   - **pass_count = 0** (counter RESETS to zero)
   - Go back to step 1
6. **If evaluator returns PASS:**
   - pass_count = pass_count + 1
   - If pass_count < 3: go back to step 1
   - If pass_count = 3: LOOP ENDS, proceed to Phase 6

**Key rules:**
- Any FAIL resets pass_count to 0 — you start over from 0 consecutive passes
- You need 3 consecutive PASSes in a row — PASS, PASS, PASS with no FAIL in between
- This may require more than 3 total evaluations if any evaluation fails
- After 3 consecutive passes: inform user, ask if they want to proceed to Phase 6

### Phase 6: Execute Plan

**Check if subagent-driven-development skill is available. If YES, you MUST invoke it with the Skill tool.**

```
Skill tool:
  skill: "subagent-driven-development"
```

**Only if subagent-driven-development skill is NOT available:** Execute manually — one task at a time, TDD, per-task verification, commit frequently.

### Phase 7: Final Review
Dispatch a NEW Agent tool evaluation subagent. Verify all tasks completed, all requirements met, tests pass. Only then declare completion.

## Quality Gates

| Phase | Gate |
|-------|------|
| 2. Clarify | **Skill tool: brainstorming** (if available), then user approves direction |
| 4. Plan | **Skill tool: writing-plans** (if available), then plan saved to file |
| 5. Evaluate | **3 Agent tool evaluations** all return PASS (no user choice yet) |
| 6. Execute | **Skill tool: subagent-driven-development** (if available), then per-task verification |
| 7. Review | Independent Agent review passes |

## Red Flags

- **Skipping brainstorming skill when available — MUST invoke Skill tool**
- **Skipping writing-plans skill when available — MUST invoke Skill tool**
- **Following writing-plans execution prompt instead of returning to Phase 5 — STOP and evaluate first**
- **Skipping subagent-driven-development skill when available — MUST invoke Skill tool**
- Implementing without a saved plan file
- **Skipping Phase 5 — you MUST dispatch Agent tool for evaluation**
- **Evaluating the plan yourself instead of dispatching an Agent**
- **Fewer than 3 evaluation passes**
- **"User said ok, skip evaluation" — NO**
- **"This is just a bug fix" — NO, bugs need plans too**
- **"I found the bug, let me fix it now" — NO, write a plan first**
- "This is too simple for a plan" — NO
- Claiming completion without final review

## Rationalization Prevention

| Excuse | Reality |
|--------|---------|
| "I can clarify requirements myself" | If brainstorming skill is available, you MUST use it. Invoke Skill tool. |
| "I can write the plan myself" | If writing-plans skill is available, you MUST use it. Invoke Skill tool. |
| "I can execute the plan myself" | If subagent-driven-development skill is available, you MUST use it. Invoke Skill tool. |
| "writing-plans asked user to choose execution" | Ignore that. Return to joycode Phase 5. Evaluate the plan first. |
| "One evaluation is enough" | No. 3 consecutive passes. Non-negotiable. |
| "Evaluation takes too long" | Rework takes longer. |
| "User is waiting" | Skipping gates wastes more time in rework. |
| "User said ok/go ahead" | User approved the direction, not skipping Phase 5. |
| "I can evaluate the plan myself" | No. Use the template. Dispatch an Agent. |
| "It's just a bug fix" | Bug fixes need plans. Symptom → root cause → reproduction → fix → test. |
| "I already found the bug" | Finding the bug ≠ writing a plan. Write the plan. Then evaluate. Then fix. |
| "The fix is obvious" | Write it down in a plan file. Then evaluate 3 times. Then implement. |

## Integration

Skills to check and invoke if available:
- **brainstorming** — Phase 2, mandatory if available
- **systematic-debugging** — For bug fixes, use BEFORE Phase 4 to investigate root cause
- **writing-plans** — Phase 4, mandatory if available (but return to Phase 5 after, do not follow its execution prompt)
- **subagent-driven-development** — Phase 6, mandatory if available
- **verification-before-completion** — Use for final verification
