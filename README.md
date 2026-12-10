# Plugin for ZSH who display Git info

Plugin creates a global variable with `git` status information that can be displayed in prompts.

### Example

```sh
PROMPT='$pr_git ...REST OF PROMPT'
```

#### Screenshot
![Screenshot](./image.png)

## Settings

Set these before the prompt is drawn; they are read on every prompt.

| Variable | Default | Description |
|---|---|---|
| `PR_GIT_STATUS_CHANGED` | `±` | Symbol before the number of changed files |
| `PR_GIT_STATUS_UNTRACKED` | `+` | Symbol before the number of untracked files |
| `PR_GIT_STATUS_CONFLICTS` | `≠` | Symbol before the number of conflicted files |
| `PR_GIT_STATUS_STAGED` | `→` | Symbol before the number of staged files |
| `PR_GIT_STATUS_AHEAD` | `↑` | Symbol before the number of commits ahead |
| `PR_GIT_STATUS_BEHIND` | `↓` | Symbol before the number of commits behind |
| `PR_GIT_DIRTY_SYMBOL` | `*` | Dirty mark in the short form |
| `PR_GIT_MIN_WIDTH` | `60` | Hide the segment below this many columns |
| `PR_GIT_SHORT_WIDTH` | `80` | Show only the branch and dirty mark below this many columns |

## Installation

### Binary deps

Please, compile `git-status.cpp` from [zsh-git-cal-status-cpp](https://gitlab.com/cosurgi/zsh-git-cal-status-cpp), and put in `$PATH` as `git-status`. 

```sh
git clone https://gitlab.com/cosurgi/zsh-git-cal-status-cpp
cd zsh-git-cal-status-cpp
g++ -Ofast git-status.cpp -o git-status -std=c++14 -Wall -Wextra -Wpedantic -Wshadow -Wenum-compare -Wunreachable-code -Werror=narrowing -Werror=return-type -lboost_program_options -static
cp git-status ~/.bin # Or copy to another dir from $PATH
```

### This plugin depends on [zsh-colors](https://github.com/zpm-zsh/colors) and [zsh-helpers](https://github.com/zpm-zsh/helpers).

If you don't use [zpm](https://github.com/zpm-zsh/zpm), install it manually and activate it before this plugin. 
If you use zpm you don’t need to do anything

### If you use [oh-my-zsh](https://github.com/robbyrussell/oh-my-zsh)

* Clone this repository into `~/.oh-my-zsh/custom/plugins`
```sh
cd ~/.oh-my-zsh/custom/plugins
git clone https://github.com/zpm-zsh/pr-git
```
* After that, add `pr-git` to your oh-my-zsh plugins array.

### If you use [Zgen](https://github.com/tarjoilija/zgen)

1. Add `zgen load zpm-zsh/pr-git` to your `.zshrc` with your other plugin
2. run `zgen save`

### If you use my [ZPM](https://github.com/zpm-zsh/zpm)

* Add `zpm load zpm-zsh/pr-git` into your `.zshrc`
