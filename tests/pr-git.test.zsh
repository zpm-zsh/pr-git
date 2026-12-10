#!/usr/bin/env zsh
source "${PROMPT_BUILDER:?set PROMPT_BUILDER to a zpm-zsh/prompt-builder checkout}/ci/harness.zsh"

if (( ! $+commands[git-status] )) {
  print -r -- "SKIP: git-status binary not found"
  exit 0
}

load_plugin colors
load_plugin helpers

local repo="$(mktemp -d)"
trap 'command rm -rf "$repo"' EXIT
git -C "$repo" init -q -b main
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

PR_GIT_MIN_WIDTH=40
run_hooks
assert_match 'main!$' "$(plain "$pr_git")" 'PR_GIT_MIN_WIDTH set after load lowers the hide threshold (short form)'

PR_GIT_DIRTY_SYMBOL='%'
run_hooks
assert_match '%$' "$(plain "$pr_git")" 'a literal % in PR_GIT_DIRTY_SYMBOL is shown'
assert_eq 0 "$(plain "$pr_git" | grep -c '%{')" 'a literal % in PR_GIT_DIRTY_SYMBOL does not open a prompt escape'

COLUMNS=70
PR_GIT_SHORT_WIDTH=60
PR_GIT_STATUS_CHANGED='%'
run_hooks
assert_match '%1' "$(plain "$pr_git")" 'a literal % in PR_GIT_STATUS_CHANGED is shown'
assert_eq 0 "$(plain "$pr_git" | grep -c '%{')" 'a literal % in PR_GIT_STATUS_CHANGED does not open a prompt escape'

harness_finish
