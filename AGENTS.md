# AI Unified Process for Codex

This repository publishes AI Unified Process (AIUP) skills for agentic coding tools. In Codex, use the `SKILL.md`
folders directly; the Claude marketplace metadata is retained for Claude Code compatibility.

## Repository Structure

- `aiup-core/skills/` contains stack-agnostic methodology skills:
  - `requirements`
  - `entity-model`
  - `use-case-diagram`
  - `use-case-spec`
  - `reverse-engineer`
  - `implement`
  - `test`
  - `e2e`
- `aiup-vaadin-jooq/skills/` contains Vaadin/jOOQ construction skills:
  - `flyway-migration`
  - `implement`
  - `browserless-test`
  - `karibu-test`
  - `playwright-test`

## Codex Skill Setup

Codex can consume AIUP in two ways:

- Direct repo-local skills from `.agents/skills/`
- Local plugins listed in `.agents/plugins/marketplace.json`

For local development, expose the skills with symlinks:

```bash
mkdir -p .agents/skills
ln -s ../../aiup-core/skills/requirements .agents/skills/requirements
ln -s ../../aiup-core/skills/entity-model .agents/skills/entity-model
ln -s ../../aiup-core/skills/use-case-diagram .agents/skills/use-case-diagram
ln -s ../../aiup-core/skills/use-case-spec .agents/skills/use-case-spec
ln -s ../../aiup-core/skills/reverse-engineer .agents/skills/reverse-engineer
ln -s ../../aiup-core/skills/implement .agents/skills/implement
ln -s ../../aiup-core/skills/test .agents/skills/test
ln -s ../../aiup-core/skills/e2e .agents/skills/e2e
ln -s ../../aiup-vaadin-jooq/skills/flyway-migration .agents/skills/flyway-migration
ln -s ../../aiup-vaadin-jooq/skills/implement .agents/skills/implement-vaadin-jooq
ln -s ../../aiup-vaadin-jooq/skills/browserless-test .agents/skills/browserless-test
ln -s ../../aiup-vaadin-jooq/skills/karibu-test .agents/skills/karibu-test
ln -s ../../aiup-vaadin-jooq/skills/playwright-test .agents/skills/playwright-test
```

Use `implement`, `test`, and `e2e` as stack-agnostic entry points. They detect the project stack and route to
stack-specific skills such as `implement-vaadin-jooq`, `browserless-test`, and `playwright-test`.

## Workflow Contract

AIUP works through files, so the workflow remains stable across tools:

1. `requirements` creates or updates `docs/requirements.md` from `docs/vision.md`.
2. `entity-model` creates or updates `docs/entity_model.md` from requirements.
3. `use-case-diagram` creates or updates `docs/use_cases.puml`.
4. `use-case-spec` creates one file per use case under `docs/use_cases/`.
5. `flyway-migration` creates Flyway SQL migrations from the entity model.
6. `implement` dispatches to the stack-specific implementation skill.
7. `test` dispatches to the stack-specific server-side test skill.
8. `e2e` dispatches to the stack-specific browser test skill.

Do not skip use case specifications before implementation. Always read the current requirements, entity model, and
target use case spec before editing application code.

## Codex Plugin Metadata

The Codex plugin manifests live next to the Claude plugin manifests:

- `aiup-core/.codex-plugin/plugin.json`
- `aiup-vaadin-jooq/.codex-plugin/plugin.json`

The repo-local marketplace is:

- `.agents/plugins/marketplace.json`

Keep plugin versions and descriptions aligned with the corresponding `.claude-plugin/plugin.json` files unless there is
a deliberate Codex-specific reason to diverge.
