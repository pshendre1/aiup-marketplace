---
name: e2e
description: >
  Stack-agnostic dispatcher for creating browser-based end-to-end tests for AI
  Unified Process use cases. Use when the user asks to "write e2e tests",
  "create browser tests", "test the use case in the browser", "write
  Playwright tests", or asks for end-to-end coverage without naming a specific
  stack-specific test skill.
---

# E2E Dispatcher

## Instructions

Create browser-based end-to-end tests for the use case ID supplied by the user by detecting the application stack and
then following the matching stack-specific E2E test skill.

Do not write E2E tests directly from this dispatcher unless a matching stack-specific route exists and you have loaded
that skill's instructions.

## Inputs

- Use case specification: `docs/use_cases/UC-*.md`
- Existing application routes and views
- Existing browser test infrastructure
- Project build files

## Routing Table

| Stack signals | Route to skill | Notes |
|---------------|----------------|-------|
| Java project with Vaadin dependencies | `playwright-test` | Use Drama Finder patterns from the Vaadin/jOOQ plugin. |

## Stack Detection

Treat the project as Vaadin browser E2E when it has Vaadin dependencies or Vaadin view classes, especially:

- Dependencies or imports containing `com.vaadin`
- Route annotations such as `@Route`
- Existing Playwright or Drama Finder tests under `src/test/java`

## Workflow

1. Read the requested use case spec from `docs/use_cases/`.
2. Inspect build files, routes, and existing E2E tests.
3. If Vaadin is detected, load and follow the `playwright-test` skill instructions.
4. If no route matches, stop and report the detected stack signals and the missing stack plugin needed to continue.

## DO NOT

- Generate server-side component tests here; use the `test` dispatcher
- Use raw Playwright locators for Vaadin projects when the routed skill requires Drama Finder
- Write E2E tests without checking the existing route and test conventions
