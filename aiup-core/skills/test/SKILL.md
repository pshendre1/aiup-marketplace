---
name: test
description: >
  Stack-agnostic dispatcher for creating server-side or integration tests for
  AI Unified Process use cases. Use when the user asks to "test a use case",
  "write unit tests", "write integration tests", "create server-side tests",
  or asks for tests without naming a specific stack-specific test skill.
---

# Test Dispatcher

## Instructions

Create tests for the use case ID supplied by the user by detecting the application stack and then following the matching
stack-specific server-side test skill.

Do not write tests directly from this dispatcher unless a matching stack-specific route exists and you have loaded that
skill's instructions.

## Inputs

- Use case specification: `docs/use_cases/UC-*.md`
- Entity model: `docs/entity_model.md`
- Requirements catalog: `docs/requirements.md`
- Project build files and existing test classes

## Routing Table

| Stack signals | Route to skill | Notes |
|---------------|----------------|-------|
| Java project with Vaadin dependencies | `browserless-test` | Recommended for new Vaadin server-side UI tests. |
| Existing Vaadin project whose current tests are clearly Karibu-based | `karibu-test` | Use only when extending an existing Karibu suite or when the user explicitly asks for Karibu. |

## Stack Detection

### Vaadin Browserless

Prefer `browserless-test` when the project uses Vaadin and does not already have a dominant Karibu test suite. Signals
include:

- `com.vaadin` dependencies or imports
- Vaadin view classes under `src/main/java`
- Browserless dependencies such as `browserless-test-junit6`

### Karibu

Use `karibu-test` only when:

- The user explicitly asks for Karibu, or
- Existing tests import Karibu APIs such as `com.github.mvysny.kaributesting`, `LocatorJ`, `_get`, `_find`, or
  `GridKt`

## Workflow

1. Read the requested use case spec from `docs/use_cases/`.
2. Inspect build files and existing tests to detect the stack and testing style.
3. Route to `browserless-test` by default for Vaadin projects.
4. Route to `karibu-test` only for explicit Karibu requests or established Karibu suites.
5. If no route matches, stop and report the detected stack signals and the missing stack plugin needed to continue.

## DO NOT

- Generate browser-based end-to-end tests here; use the `e2e` dispatcher
- Use Karibu for new Vaadin tests unless the user explicitly asks or the suite already uses Karibu
- Skip use case IDs or omit traceability from generated tests
