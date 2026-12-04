#!/bin/bash
#= bin/cd-git-top-level.sh
#
# Change to the top-level directory of the git project containing $PWD.
# If $PWD is not inside a git work tree, print a message and stop without error.
#
# NOTE: a script that is executed runs in a child shell, so its `cd` cannot
# change your interactive shell's directory. Source it instead:
#   . bin/cd-git-top-level.sh
# or define an alias:
#   alias cdgittop='. ~/colorprompt/bin/cd-git-top-level.sh'

__cd_git_top_level() {
  local top
  if ! top=$(git -C "$PWD" rev-parse --show-toplevel 2>/dev/null) || [ -z "$top" ]; then
    echo "not a git project: $PWD" >&2
    return 0
  fi
  if [ "$PWD" != "$top" ]; then
    cd "$top" || return 1
  fi
  echo "$top"
}

__cd_git_top_level
__cd_git_top_level_rc=$?
unset -f __cd_git_top_level

# return when sourced, exit when executed
return "$__cd_git_top_level_rc" 2>/dev/null || exit "$__cd_git_top_level_rc"

#-eof
