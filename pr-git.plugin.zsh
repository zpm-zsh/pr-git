# Standarized ZSH polyfills, following:
# https://github.com/zdharma/Zsh-100-Commits-Club/blob/master/Zsh-Plugin-Standard.adoc
0="${${ZERO:-${0:#$ZSH_ARGZERO}}:-${(%):-%N}}"
0="${${(M)0:#/*}:-$PWD/$0}"

if [[ $PMSPEC != *f* ]] {
  fpath+=( "${0:h}/functions" )
}

: ${PR_GIT_STATUS_STAGED:='→'}
: ${PR_GIT_STATUS_CONFLICTS:='≠'}
: ${PR_GIT_STATUS_CHANGED:='±'}
: ${PR_GIT_STATUS_BEHIND:='↓'}
: ${PR_GIT_STATUS_AHEAD:='↑'}
: ${PR_GIT_STATUS_UNTRACKED:='+'}
: ${PR_GIT_MIN_WIDTH:=60}
: ${PR_GIT_SHORT_WIDTH:=80}
: ${PR_GIT_DIRTY_SYMBOL:='*'}

if (( $+functions[zpm] )); then
  zpm load zpm-zsh/colors zpm-zsh/helpers
fi

autoload -Uz git-prompt

typeset -g pr_git=''

function _git_prompt() {
  pr_git=''

  # Skip rendering in narrow terminals; guard against unset $COLUMNS.
  if (( ${COLUMNS:-0} < $PR_GIT_MIN_WIDTH )); then
    return 0
  fi

  if is-recursive-exist .git; then
    local mode=''
    (( ${COLUMNS:-0} < $PR_GIT_SHORT_WIDTH )) && mode='short'

    local info
    info="$(git-prompt $mode 2>/dev/null)"
    [[ -n $info ]] && pr_git=" $info"
  fi
}

if (( $+commands[git-status] )); then
  autoload -Uz add-zsh-hook
  add-zsh-hook precmd _git_prompt
  _git_prompt
fi
