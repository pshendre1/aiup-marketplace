#!/usr/bin/env bash
set -eu

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
if repo_root=$(git -C "$script_dir/.." rev-parse --show-toplevel 2>/dev/null); then
  :
else
  repo_root=$(CDPATH= cd -- "$script_dir/.." && pwd -P)
fi
skills_dir="$repo_root/.agents/skills"

mkdir -p "$skills_dir"

link_skill() {
  source_path=$1
  link_name=$2
  target="$skills_dir/$link_name"

  if [ -e "$target" ] && [ ! -L "$target" ]; then
    echo "Skipping $target: path exists and is not a symlink"
    return
  fi

  ln -sfn "$source_path" "$target"
  echo "Linked $target -> $source_path"
}

link_skill "../../aiup-core/skills/requirements" "requirements"
link_skill "../../aiup-core/skills/entity-model" "entity-model"
link_skill "../../aiup-core/skills/use-case-diagram" "use-case-diagram"
link_skill "../../aiup-core/skills/use-case-spec" "use-case-spec"
link_skill "../../aiup-core/skills/reverse-engineer" "reverse-engineer"
link_skill "../../aiup-core/skills/implement" "implement"
link_skill "../../aiup-core/skills/test" "test"
link_skill "../../aiup-core/skills/e2e" "e2e"
link_skill "../../aiup-vaadin-jooq/skills/flyway-migration" "flyway-migration"
link_skill "../../aiup-vaadin-jooq/skills/implement" "implement-vaadin-jooq"
link_skill "../../aiup-vaadin-jooq/skills/browserless-test" "browserless-test"
link_skill "../../aiup-vaadin-jooq/skills/karibu-test" "karibu-test"
link_skill "../../aiup-vaadin-jooq/skills/playwright-test" "playwright-test"
