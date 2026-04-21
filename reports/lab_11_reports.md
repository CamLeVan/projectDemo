# LAB 11 — Testing & Debugging (Taskly App) Reports

## Part 1: DevTools Debugging Report (Lab 11.4)

### 1. Potential Layout Issue Detected (Widget Inspector)
**Issue**: When the task list grows beyond the screen height or when the keyboard appears during task insertion, the `Column` inside `TaskListScreen` can suffer from bottom overflow (Yellow and Black bars).
**How DevTools Helps**:
By opening the **Flutter Inspector** and enabling the *Select Widget Mode* or *Layout Explorer*, developers can inspect constraints. It easily reveals that `Column` needs an `Expanded` around its scrollable child (`ListView`). We anticipated and applied this constraint using `Expanded(child: ListView.builder(...))` during development. If it were a missing `Expanded`, the Inspector would immediately pinpoint the exact Widget where `Constraints go down, Sizes go up` fails.

### 2. Potential Performance Issue Detected (Performance Timeline)
**Issue**: Excessive unoptimized rebuilds during the `setState` operation triggered when checking/unchecking a Task.
**How DevTools Helps**:
Using the **Performance Timeline**, we can observe UI/Raster thread performance. If checking a task causes a high render time exceeding 16ms (Jank), a tall red bar appears. The tracking timeline allows us to see if `TaskListScreen` rebuilds unnecessarily instead of isolating the rebuild strictly to the modified `ListTile`. We solve this by keeping state modifications isolated in small widgets whenever possible.

---

## Part 2: Test Summary Document (Lab 11.5)

**1. Number of Tests:** 8 tests in total.
**2. Types of Tests:**
- Unit Tests (5 tests)
- Widget Tests (2 test suites)
- Navigation Tests (1 test suite)
- Integration Tests (1 test suite running a full UI simulated flow)

**3. Behaviors Validated:**
- **Model & Repository:** Task creation defaults (`completed` is false), toggle functionality triggers correctly, standard CRUD operations (add, map, delete, update).
- **UI Render (Widget List):** Ensures default empty state is displayed properly (`"No tasks yet. Add one!"`). Checks that task creation updates the UI automatically removing the empty state indicator. Verifies scrolling capabilities when adding multiple tasks.
- **Navigation:** Verifies router transitions when tapping a task triggers a push to `TaskDetailScreen`. Validates AppBar titles and required structural text fields.
- **End-to-End Flow:** Adds a task, clicks it to visualize, edits the title, and saves back checking if the list properly maps the new modified title.

**4. Known Limitations:**
- Tests currently use mock local memory (`TaskRepository`) instead of integrating with a real database (`SQLite` or `Firebase`) which means backend persistence failure is not accounted for in these specific tests.
- Visual differences caused by actual varying screen widths (e.g., tablet vs phone) are partially untracked by `pumpWidget` without manual View configuration mocking in the test env.
