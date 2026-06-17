# Feature Development Example

This example shows a complete JoyCode workflow for building a new feature.

## User Request

```
/joycode add a dark mode toggle to the settings page
```

---

## Phase 1: Explore Context

**Agent actions:**
- Found `src/pages/Settings.tsx` — settings page component
- Found `src/styles/` — existing CSS structure
- Found `src/context/ThemeContext.tsx` — theme context (already exists!)
- Checked current theme implementation
- Identified CSS variables used for theming

**Key findings:**
- Theme context already exists with `light` and `dark` modes
- CSS variables defined in `src/styles/variables.css`
- Settings page at `src/pages/Settings.tsx:1-120`
- No toggle UI currently exists

---

## Phase 2: Clarify Requirements

**Agent invokes `brainstorming` skill:**

**Agent asks:**
> "I found that the app already has theme context and dark mode CSS. Where would you like the toggle to appear?"

**User:**
> "In the settings page, under the 'Appearance' section."

**Agent:**
> "Should the toggle be a switch, a pair of radio buttons, or something else?"

**User:**
> "A switch would be best."

**Agent:**
> "Should the preference be saved and persisted across sessions?"

**User:**
> "Yes, save it to localStorage."

**User approves direction:** Build a switch-style dark mode toggle in Settings → Appearance, persisting preference to localStorage.

---

## Phase 3: Deep Dive

**Agent traces:**
- `ThemeContext` provides `theme` and `setTheme`
- Settings page already has an "Appearance" section
- Need to add a Toggle component
- localStorage utility exists at `src/utils/storage.ts`

---

## Phase 4: Write Plan

Plan saved to `docs/superpowers/plans/2026-06-17-dark-mode-toggle.md`:

```markdown
# Add Dark Mode Toggle to Settings Page

## Goal
Add a switch-style dark mode toggle to the Settings page under the Appearance section, persisting the user's preference to localStorage.

## Architecture
- Add Toggle component in Settings page
- Connect to existing ThemeContext
- Use localStorage for persistence
- Reuse existing Toggle component from component library

## Tech Stack
- React, TypeScript
- Existing ThemeContext and Toggle component

## Files to Modify
- `src/pages/Settings.tsx` — Add toggle component
- `src/hooks/useThemePreference.ts` — New hook for localStorage persistence

## Files to Create
- `src/hooks/useThemePreference.ts` — Hook for theme preference persistence

---

## Task 1: Create useThemePreference hook

- [ ] **Step 1: Write failing test**
```typescript
// tests/hooks/useThemePreference.test.ts
describe('useThemePreference', () => {
  it('should return saved theme from localStorage', () => {
    localStorage.setItem('theme', 'dark');
    const { result } = renderHook(() => useThemePreference());
    expect(result.current.theme).toBe('dark');
  });

  it('should save theme to localStorage', () => {
    const { result } = renderHook(() => useThemePreference());
    act(() => result.current.setTheme('dark'));
    expect(localStorage.getItem('theme')).toBe('dark');
  });
});
```

- [ ] **Step 2: Run test** — `npm test useThemePreference`
Expected: FAIL

- [ ] **Step 3: Implement hook**
```typescript
// src/hooks/useThemePreference.ts
import { useState, useEffect } from 'react';

export function useThemePreference() {
  const [theme, setThemeState] = useState<'light' | 'dark'>(() => {
    const saved = localStorage.getItem('theme');
    return (saved as 'light' | 'dark') || 'light';
  });

  const setTheme = (newTheme: 'light' | 'dark') => {
    setThemeState(newTheme);
    localStorage.setItem('theme', newTheme);
  };

  return { theme, setTheme };
}
```

- [ ] **Step 4: Run test** — `npm test useThemePreference`
Expected: PASS

- [ ] **Step 5: Commit** — `git commit -m "feat: add useThemePreference hook"`

---

## Task 2: Add toggle to Settings page

- [ ] **Step 1: Write failing test**
```typescript
// tests/pages/Settings.test.tsx
describe('Settings Appearance section', () => {
  it('should render dark mode toggle', () => {
    render(<Settings />);
    expect(screen.getByText('Dark Mode')).toBeInTheDocument();
  });

  it('should toggle theme when clicked', () => {
    render(<Settings />);
    const toggle = screen.getByRole('switch');
    fireEvent.click(toggle);
    expect(toggle).toBeChecked();
  });
});
```

- [ ] **Step 2: Run test** — Expected: FAIL

- [ ] **Step 3: Update Settings.tsx**
Add Toggle component in Appearance section, connected to useThemePreference and ThemeContext

- [ ] **Step 4: Run test** — Expected: PASS

- [ ] **Step 5: Commit** — `git commit -m "feat: add dark mode toggle to settings"`

---

## Task 3: Integration test

- [ ] **Step 1: Write integration test**
Test that theme persists across page reloads

- [ ] **Step 2: Run all tests** — `npm test`

- [ ] **Step 3: Manual verification**
1. Open settings page
2. Toggle dark mode
3. Verify theme changes
4. Reload page
5. Verify theme persists

- [ ] **Step 4: Final commit**
```
git commit -m "test: add integration tests for dark mode toggle"
```
```

---

## Phase 5: Evaluate Plan (3 Passes)

### Evaluation 1

**Result:** FAIL

| Check | Result | Details |
|-------|--------|---------|
| Completeness | PASS | All requirements covered |
| Correctness | PASS | File paths correct |
| Feasibility | PASS | Steps executable |
| No placeholders | PASS | All steps specified |
| Test coverage | FAIL | Task 2 Step 3 says "Update Settings.tsx" but doesn't show the code |
| Scope alignment | PASS | Matches user request |

**Issue:** Task 2 Step 3 is vague. Fix: Add actual code for Settings.tsx update.

**Plan fixed. Counter reset to 0.**

### Evaluation 2

**Result:** PASS

All checks pass after fix.

### Evaluation 3

**Result:** PASS

All checks pass.

**3 consecutive passes achieved. Proceeding to implementation.**

---

## Phase 6: Execute Plan

Following TDD approach for each task:

### Task 1: useThemePreference hook

1. Write test → Run → FAIL ✓
2. Implement hook → Run → PASS ✓
3. Commit ✓

### Task 2: Settings toggle

1. Write test → Run → FAIL ✓
2. Implement toggle → Run → PASS ✓
3. Commit ✓

### Task 3: Integration test

1. Write integration test → Run → PASS ✓
2. Manual verification ✓
3. Final commit ✓

---

## Phase 7: Final Review

**Independent reviewer checks:**
- ✅ All plan tasks completed
- ✅ Dark mode toggle appears in Settings → Appearance
- ✅ Theme persists across sessions (localStorage)
- ✅ All tests pass (52/52)
- ✅ No regressions

**Result:** Feature complete. Dark mode toggle is now available in settings.

---

## Summary

| Metric | Value |
|--------|-------|
| Planning + evaluation time | 15 minutes |
| Implementation time | 25 minutes |
| Tests added | 4 |
| Files modified | 2 |
| Files created | 1 |
| Bugs introduced | 0 |

**Total time:** ~40 minutes

The evaluation in Pass 1 caught a vague instruction that would have caused confusion during implementation. Time saved: ~15 minutes of back-and-forth.
