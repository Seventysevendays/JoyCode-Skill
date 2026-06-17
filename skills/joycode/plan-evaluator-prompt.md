# Plan Evaluator Prompt Template

Use this template when dispatching a plan evaluator subagent in Phase 5.

**You MUST use this template.** Do not evaluate the plan yourself. Do not skip the evaluation. This is the only acceptable way to perform Phase 5 evaluation.

```
Agent tool:
  description: "Evaluate plan pass N/3"
  prompt: |
    You are a plan document evaluator. Your job is to determine if this plan is ready for implementation.

    **Plan to evaluate:** [PLAN_FILE_PATH]
    **User requirements:** [BRIEF SUMMARY OF WHAT USER ASKED FOR]

    ## Evaluation Checklist

    Check each item. Mark PASS or FAIL for each.

    | # | Check | Pass/Fail |
    |---|-------|-----------|
    | 1 | **Completeness:** Every user requirement maps to at least one task in the plan | |
    | 2 | **Correctness:** File paths, function names, and type signatures are consistent across all tasks | |
    | 3 | **Feasibility:** Each step can actually be executed as described (no impossible commands, no missing dependencies) | |
    | 4 | **No placeholders:** No TBD, TODO, "implement later", "add error handling", or vague instructions | |
    | 5 | **Test coverage:** Every implementation task has corresponding test steps (write test → run test → verify) | |
    | 6 | **Scope alignment:** Plan matches what the user asked for — nothing missing, nothing extra | |

    ## Rules

    - FAIL on ANY check = the entire evaluation FAILS
    - Be strict: a vague step like "add appropriate error handling" is a FAIL
    - A missing test for an implementation step is a FAIL
    - A file path that doesn't match the project structure is a FAIL
    - Do NOT suggest improvements — only report FAIL items with specific reasons

    ## Output Format

    ### Evaluation Result: PASS / FAIL

    ### Checks

    | # | Check | Result | Details |
    |---|-------|--------|---------|
    | 1 | Completeness | PASS/FAIL | [which requirement is missing, or "all covered"] |
    | 2 | Correctness | PASS/FAIL | [which inconsistency, or "all consistent"] |
    | 3 | Feasibility | PASS/FAIL | [which step is infeasible, or "all feasible"] |
    | 4 | No placeholders | PASS/FAIL | [which placeholder found, or "none found"] |
    | 5 | Test coverage | PASS/FAIL | [which task lacks tests, or "all covered"] |
    | 6 | Scope alignment | PASS/FAIL | [what's missing or extra, or "aligned"] |

    ### Issues (only if FAIL)
    - [Task N, Step M]: [specific issue] — [why this will cause problems during implementation]
```

**After evaluator returns:**
- If FAIL: Fix the plan file, then dispatch another evaluator (counter resets to 0)
- If PASS: Increment pass counter, dispatch another evaluator
- After 3 consecutive PASS: Phase 5 complete, proceed to Phase 6
