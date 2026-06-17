# Bug Fix Example

This example shows a complete JoyCode workflow for fixing a bug.

## User Request

```
/joycode fix the login button not working on mobile
```

---

## Phase 1: Explore Context

**Agent actions:**
- Searched for login-related components
- Found `src/components/LoginButton.tsx`
- Found `src/styles/login.css`
- Checked recent commits for related changes
- Identified mobile breakpoint at 768px

**Key findings:**
- LoginButton component exists at `src/components/LoginButton.tsx:45-67`
- CSS includes media query for mobile: `src/styles/login.css:120-150`
- No recent changes to login button

---

## Phase 2: Clarify Requirements

**Agent asks:**
> "I found the login button component and mobile styles. Is the issue that the button doesn't respond to clicks, or that it's not visible on mobile?"

**User:**
> "The button is visible but doesn't respond to clicks on mobile devices."

**Agent:**
> "Got it. I'll investigate the click handlers and mobile-specific event handling."

---

## Phase 3: Deep Dive

**Agent traces:**
- LoginButton component has `onClick` handler
- Mobile styles include `pointer-events: none` for a parent container
- This was added 2 months ago to fix a different issue

**Root cause identified:** 
Line 142 of `src/styles/login.css` sets `pointer-events: none` on `.mobile-header .button-container`, which contains the login button.

---

## Phase 4: Write Plan

Plan saved to `docs/superpowers/plans/2026-06-17-login-button-mobile-fix.md`:

```markdown
# Fix Login Button Mobile Click Issue

## Symptom
Login button visible but not clickable on mobile devices (width < 768px).

## Root Cause
CSS rule `pointer-events: none` applied to `.mobile-header .button-container`
in `src/styles/login.css:142`. This was added 2 months ago in commit abc123
to fix a scrolling issue, but blocks all click events to child elements.

## Fix Approach
1. Remove `pointer-events: none` from `.mobile-header .button-container`
2. Add `pointer-events: auto` to `.login-button` to ensure it's clickable
3. Test scrolling still works on mobile

## Test Plan
1. Verify login button clickable on mobile (375px viewport)
2. Verify scrolling still works in mobile header
3. Run existing login flow tests
4. Manual test on iOS Safari and Android Chrome

## Files to Modify
- `src/styles/login.css` — Remove line 142, add line 145

## Regression Prevention
Add test case in `tests/components/LoginButton.test.tsx`:
- Test that login button is clickable in mobile viewport
```

---

## Phase 5: Evaluate Plan (3 Passes)

### Evaluation 1

**Result:** PASS

| Check | Result | Details |
|-------|--------|---------|
| Completeness | PASS | All requirements covered |
| Correctness | PASS | File paths correct |
| Feasibility | PASS | Steps are executable |
| No placeholders | PASS | All steps have concrete actions |
| Test coverage | PASS | Tests specified |
| Scope alignment | PASS | Matches user request |

### Evaluation 2

**Result:** PASS

| Check | Result | Details |
|-------|--------|---------|
| Completeness | PASS | All requirements covered |
| Correctness | PASS | File paths correct |
| Feasibility | PASS | Steps are executable |
| No placeholders | PASS | All steps have concrete actions |
| Test coverage | PASS | Tests specified |
| Scope alignment | PASS | Matches user request |

### Evaluation 3

**Result:** PASS

| Check | Result | Details |
|-------|--------|---------|
| Completeness | PASS | All requirements covered |
| Correctness | PASS | File paths correct |
| Feasibility | PASS | Steps are executable |
| No placeholders | PASS | All steps have concrete actions |
| Test coverage | PASS | Tests specified |
| Scope alignment | PASS | Matches user request |

**3 consecutive passes achieved. Proceeding to implementation.**

---

## Phase 6: Execute Plan

### Step 1: Write failing test

```typescript
// tests/components/LoginButton.test.tsx
describe('LoginButton on mobile', () => {
  it('should be clickable on mobile viewport', () => {
    // Set mobile viewport
    window.innerWidth = 375;
    
    render(<LoginButton />);
    const button = screen.getByRole('button', { name: /login/i });
    
    // Verify pointer-events is not blocked
    const styles = window.getComputedStyle(button);
    expect(styles.pointerEvents).not.toBe('none');
  });
});
```

Run: `npm test -- LoginButton.test.tsx`
Result: FAIL (pointer-events is none)

### Step 2: Fix the CSS

```css
/* src/styles/login.css */
/* Line 142: Removed pointer-events: none */

.mobile-header .button-container {
  /* pointer-events: none;  REMOVED */
  display: flex;
  align-items: center;
}

/* Line 145: Added */
.mobile-header .button-container .login-button {
  pointer-events: auto;
}
```

### Step 3: Run tests

Run: `npm test -- LoginButton.test.tsx`
Result: PASS

Run: `npm test`
Result: All 47 tests pass

### Step 4: Commit

```
git add src/styles/login.css tests/components/LoginButton.test.tsx
git commit -m "fix: make login button clickable on mobile"
```

---

## Phase 7: Final Review

**Independent reviewer checks:**
- ✅ All plan tasks completed
- ✅ User requirements met (button now clickable on mobile)
- ✅ No regressions (scrolling still works)
- ✅ All tests pass (47/47)
- ✅ Regression test added

**Result:** Task complete. Login button is now clickable on mobile devices.

---

## Summary

| Metric | Value |
|--------|-------|
| Time to root cause | 5 minutes |
| Plan iterations | 1 (passed first time) |
| Evaluation passes | 3 (all PASS) |
| Implementation time | 10 minutes |
| Tests added | 1 |
| Bugs introduced | 0 |

**Total time:** ~20 minutes (vs. 1+ hour with trial and error)
