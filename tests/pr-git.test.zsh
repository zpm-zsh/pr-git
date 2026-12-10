#!/usr/bin/env zsh
source "${PROMPT_BUILDER:-$HOME/Projects/GitHub/zpm-zsh/prompt-builder}/ci/harness.zsh"

if (( ! $+commands[git-status] )) {
  print -r -- "SKIP: git-status binary not found"
  exit 0
}

# plain <prompt>: render and strip the colour escapes.
plain() {
  setopt local_options extended_glob
  local out="$(render "$1")"
  print -rn -- "${out//$'\e'\[[0-9;]#m/}"
}

load_plugin colors
load_plugin helpers

local repo="$(mktemp -d)"
trap 'command rm -rf "$repo"' EXIT
git -C "$repo" init -q
print changed >| "$repo/file"
git -C "$repo" add file
git -C "$repo" -c user.name=t -c user.email=t@t commit -q -m file
print modified >| "$repo/file"

cd "$repo"
load_plugin pr-git

COLUMNS=70
run_hooks
assert_match '\*$' "$(plain "$pr_git")" 'short form ends with the default dirty mark'

PR_GIT_DIRTY_SYMBOL='!'
run_hooks
assert_match '!$' "$(plain "$pr_git")" 'dirty mark follows PR_GIT_DIRTY_SYMBOL set after load'

PR_GIT_SHORT_WIDTH=60
run_hooks
assert_match '±1' "$(plain "$pr_git")" 'full form when COLUMNS >= PR_GIT_SHORT_WIDTH'

COLUMNS=50
run_hooks
assert_eq '' "$pr_git" 'empty below PR_GIT_MIN_WIDTH'

harness_finish
