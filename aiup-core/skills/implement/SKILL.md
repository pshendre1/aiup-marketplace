---
name: implement
description: >
  Stack-agnostic dispatcher for implementing AI Unified Process use cases. Use
  when the user asks to "implement a use case", "build UC-001", "code this use
  case", "create the feature from the spec", or asks for implementation without
  naming a specific technology-stack skill.
---

# Implement Use Case Dispatcher

## Instructions

Implement the use case ID(s) supplied by the user by detecting the application stack and then following the matching
stack-specific implementation skill.

Do not implement directly from this dispatcher unless a matching stack-specific route exists and you have loaded that
skill's instructions.

## Inputs

- Use case specification: `docs/use_cases/UC-*.md`
- Entity model: `docs/entity_model.md`
- Requirements catalog: `docs/requirements.md`
- Project build files: `pom.xml`, `build.gradle`, `build.gradle.kts`, `package.json`, or equivalent

## Routing Table

| Stack signals | Route to skill | Notes |
|---------------|----------------|-------|
| Java project with Vaadin dependencies and jOOQ dependencies or generated jOOQ sources | `implement-vaadin-jooq` | Follow the Vaadin/jOOQ implementation skill. |

## Stack Detection

### Vaadin/jOOQ

Treat the project as Vaadin/jOOQ when the build or source tree shows both:

- Vaadin: dependencies or imports containing `com.vaadin`, `vaadin-spring-boot-starter`, or Vaadin view classes
- jOOQ: dependencies or imports containing `org.jooq`, generated sources under `target/generated-sources/jooq`, or
  generated table classes

## Workflow

1. Read the requested use case spec from `docs/use_cases/`.
2. Read `docs/entity_model.md` and `docs/requirements.md`.
3. Inspect build files and representative source files to detect the stack.
4. If Vaadin/jOOQ is detected, load and follow the `implement-vaadin-jooq` skill instructions.
5. If no route matches, stop and report the detected stack signals and the missing stack plugin needed to continue.

## DO NOT

- Skip the use case specification and implement directly from a vague prompt
- Guess a stack-specific approach when the project does not match a routing table entry
- Create tests in this step; use the `test` and `e2e` dispatchers or stack-specific test skills
