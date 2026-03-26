---
name: webapp-testing
description: Web application testing principles. E2E, Playwright, deep audit strategies. Includes server management helpers and reconnaissance patterns.
license: Complete terms in LICENSE.txt
---

# Web App Testing

## 🔧 Runtime Scripts & Tools

**Execute these for automated browser testing:**

| Script | Purpose | Usage |
|--------|---------|-------|
| `scripts/playwright_runner.py` | Basic browser test / Audit | `python scripts/playwright_runner.py [url]` |
| `scripts/with_server.py` | Manage server lifecycle | `python scripts/with_server.py --server "npm run dev" --port 5173 -- python tests.py` |

**Decision Tree: Choosing Your Approach**

- **Static HTML?** -> Read file directly to identify selectors.
- **Dynamic Webapp?** -> Use `scripts/with_server.py` and wait for `networkidle`.

---

## 1. Deep Audit Approach

### Discovery First
1. **Map** - List all routes/APIs (scan `app/`, `pages/`, router files).
2. **Scan** - Verify they respond (use `playwright_runner.py`).
3. **Test** - Cover critical paths (E2E).

### Reconnaissance-Then-Action Pattern
1. **Navigate** and wait for `networkidle`.
2. **Take screenshot** or inspect DOM (`page.content()`).
3. **Identify selectors** from rendered state.
4. **Execute actions** with discovered selectors.

---

## 2. Testing Pyramid & Principles

### What to Test
| Priority | Tests | Flow |
|----------|-------|------|
| 1 | Happy path | Critical user flows |
| 2 | Authentication | Login, Sign up, Session |
| 3 | Business | Checkout, Data creation |
| 4 | Error | Edge cases, 404, 500 |

### Best Practices
- **Use bundled scripts as black boxes** - Run with `--help` first.
- **Use data-testid** - Stable selectors.
- **Wait for elements** - Avoid flaky tests with `page.wait_for_selector()`.
- **Clean state** - Independent tests.

---

# Reference Files & Examples

- **examples/element_discovery.py** - Discovering buttons, links, and inputs.
- **examples/static_html_automation.py** - Using file:// URLs for local HTML.
- **examples/console_logging.py** - Capturing console logs.
