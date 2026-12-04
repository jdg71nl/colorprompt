#!/usr/bin/env bash
# ^^^ better than: #!/bin/bash
#= template.sh | updated: d250719
# John@de-Graaff.net

# - - - - - - = = = - - - - - - . - - - - - - = = = - - - - - - . - - - - - - = = = - - - - - - . - - - - - - = = = - - - - - - . 
# display every line executed in this bash script:
# set -o xtrace
# set -x

# guide:      https://tldp.org/LDP/abs/html/  --  "Advanced Bash-Scripting Guide"
# ideas from: https://gist.github.com/natemcmaster/5e36e3953c586e4b407a7bb9316b8772
#
# > help test 
# says: 
# -z STRING   True if string is empty.
# -n STRING   True if string is not empty.

#: # VERBOSE="yes"  # non-empty-string is 'True'  ## usage: [ -n "$VERBOSE" ] && command
#: # VERBOSE=""     # empty-string is     'False'
#: VERBOSE="yes"
#: #
#: #[ -n "$VERBOSE" ] && echo "# Verbose enabled."
#: #[ -z "$VERBOSE" ] && echo "# Verbose disabled."

# VERBOSE=1  # integer 1 (not 0) is 'True'  ## usage: [ $VERBOSE -ne 0 ] && command
# VERBOSE=0  # integer 0         is 'False'
VERBOSE=1
#
#[ $VERBOSE -ne 0 ] && echo "# Verbose enabled."
#[ $VERBOSE -eq 0 ] && echo "# Verbose disabled."

# - - - - - - = = = - - - - - - . - - - - - - = = = - - - - - - . - - - - - - = = = - - - - - - . - - - - - - = = = - - - - - - . 
# function f_realpath() {
#   [[ $1 = /* ]] && echo "$1" || echo "$PWD/${1#./}"
# }
# SCRIPT="$(f_realpath $0)"
#
# ARG_0="$0"
# echo "# \$0 = $0 "
BASENAME=$(basename $0)
echo "# running: $BASENAME ... "
# SCRIPT=$(realpath -s $0)  # man says: "-s, --strip, --no-symlinks : don't expand symlinks"
# MacOS does not do '-s' ...
SCRIPT=$(realpath $0)
SCRIPT_PATH=$(dirname $SCRIPT)
# echo "# now changing-dir to:"
# cd $SCRIPT_PATH
# pwd

# more concise:
BASENAME=$(basename $0)
SCRIPT=$(realpath $0)
SCRIPT_PATH=$(dirname $SCRIPT)
# cd $SCRIPT_PATH

# DATE_TAG=$(date +d%y%m%dt%H%M%S)
# echo "# > DATE_TAG=\$(date +d%y%m%dt%H%M%S)"

# - - - - - - = = = - - - - - - . - - - - - - = = = - - - - - - . - - - - - - = = = - - - - - - . - - - - - - = = = - - - - - - . 
# d261204 OLD:
# DIR_NAME=$(  echo "$FILE" | /usr/bin/perl -pe "s/^(.*)\/([^\/]+)$/\1/g" )
# [ "$DIR_NAME" == "$FILE" ] && DIR_NAME="."
# FILE_NAME=$( echo "$FILE" | /usr/bin/perl -pe "s/^(.*)\/([^\/]+)$/\2/g" )
# BASE_NAME=$( echo "$FILE_NAME" | /usr/bin/perl -pe "s/^(.*)\.([^\.]+)$/\1/g" )
# EXTENSION=$( echo "$FILE_NAME" | /usr/bin/perl -pe "s/^(.*)\.([^\.]+)$/\2/g" )
#
# d261204 NEW:
# absolute, symlink-resolved dir; CDPATH= so cd can't jump elsewhere or echo the path
DIR_NAME=$( CDPATH= cd -- "$(dirname -- "$FILE")" && pwd -P ) || exit 1
FILE_NAME=$( basename -- "$FILE" )
# split on the LAST dot; needs >=1 char before it and >=1 non-dot char after it,
# so '.', '..', '/', '.bashrc', 'file-no-ext' and 'file.' all get an empty EXTENSION
EXT_RE='^(.+)\.([^.]+)$'
if [[ "$FILE_NAME" =~ $EXT_RE ]]; then
  BASE_NAME="${BASH_REMATCH[1]}"
  EXTENSION="${BASH_REMATCH[2]}"
else
  BASE_NAME="$FILE_NAME"
  EXTENSION=""
fi

# - - - - - - = = = - - - - - - . - - - - - - = = = - - - - - - . - - - - - - = = = - - - - - - . - - - - - - = = = - - - - - - . 
# Note: on redir stdout/stderr:

# howto redir stdout to stderr (note: the '1>&2' part needs to be at the END)
# > echo "some" 1>&2

# howto redir both stdout and stderr (note: the '2>&1' part needs to be AFTER the '1>' part!)
# > cmd 1> /dev/null 2>&1
# shorthand to a single &> operator
# > cmd &> /dev/null

echo_stderr() { 
  STR="$*"
  [ -z "$STR" ] && STR="<empty>"

  echo "$STR" 1>&2

  # Typical: /Users/jdg/opensyssetup/bin/jclog.sh  my_script_name  error|warn|notice|info|debug  The rest of this line is the message.
  /Users/jdg/opensyssetup/bin/jclog.sh  template  info  "$STR"
}

# - - - - - - = = = - - - - - - . - - - - - - = = = - - - - - - . - - - - - - = = = - - - - - - . - - - - - - = = = - - - - - - . 
# Examples how to run command in subshell, and capture stdout and exit_code / Exit Status:

# https://www.gnu.org/software/bash/manual/html_node/Exit-Status.html

# https://unix.stackexchange.com/questions/786103/in-bash-how-to-capture-stdout-and-the-exit-code-of-a-command-when-the-e-flag-i
#
# example how to capture both stdout and RC with 'set -e':
# > set -e
# > exit_code=0
# > OUTPUT="$(my_command 2>&1)" || exit_code=$?
#
# example how to capture both stdout and RC without 'set -e':
# > OUTPUT="$(my_command 2>&1)"
# > exit_code=$?

echo "# > STD_OUT=\"\$(echo \"hello world\" 2>&1 && exit 42)\" ; EXIT_CODE=\$? ";
STD_OUT="$(echo "hello world" 2>&1 && exit 42)" ; EXIT_CODE=$?
echo "# EXIT_CODE = '$EXIT_CODE' , STD_OUT = '$STD_OUT'"

# - - - - - - = = = - - - - - - . - - - - - - = = = - - - - - - . - - - - - - = = = - - - - - - . - - - - - - = = = - - - - - - . 
# check required tools: (Note: in "Mac Automator bash shell" which does not exist(?))
which curl >/dev/null || (echo "# Error: 'curl' is not installed. exit(1) " && exit 1)

# - - - - - - = = = - - - - - - . - - - - - - = = = - - - - - - . - - - - - - = = = - - - - - - . - - - - - - = = = - - - - - - . 
#: MY_UID=$(id -u)
#: if [ $MY_UID != 0 ]; then
#:   # $* is a single string, whereas $@ is an actual array.
#:   echo "# provide your password for 'sudo':" ; sudo "$0" "$@" ; exit 0 ;
#: fi

# - - - - - - = = = - - - - - - . - - - - - - = = = - - - - - - . - - - - - - = = = - - - - - - . - - - - - - = = = - - - - - - . 
# https://en.wikipedia.org/wiki/Command-line_interface#Command_description_syntax
# <angle>        brackets for required parameters:   ping <hostname>
# [square]       brackets for optional parameters:   mkdir [-p] <dirname>
# ellipses ...   for repeated items:                 cp <source1> [source2...] <dest>
# vertical |     bars for choice of items:           netstat {-t|-u}
#
usage() {
  #echo "# usage: $BASENAME < req.flag > [ -opt.flag string ] "
  echo "# usage: $BASENAME " 
  exit 1
}
if [[ $# < 2 ]]; then
  usage
fi

# - - - - - - = = = - - - - - - . - - - - - - = = = - - - - - - . - - - - - - = = = - - - - - - . - - - - - - = = = - - - - - - . 
echo_stderr() { echo "$@" 1>&2; }

# - - - - - - = = = - - - - - - . - - - - - - = = = - - - - - - . - - - - - - = = = - - - - - - . - - - - - - = = = - - - - - - . 
#: tmp_dir="$(mktemp -d)"
#: # echo "# Using temp_dir: $tmp_dir"
#: #
#: function f_cleanup() {
#:   #echo "# Cleaning up"
#:   rm -rf $tmp_dir
#:   #echo "# Done"
#: }
#: trap f_cleanup INT TERM EXIT
#: # > help set
#: # says:
#: # set -e   "Exit immediately if a command exits with a non-zero status."
#: set -e

# - - - - - - = = = - - - - - - . - - - - - - = = = - - - - - - . - - - - - - = = = - - - - - - . - - - - - - = = = - - - - - - . 
# my script statements here ...

# run_some_command
# LAST_RC=$?  #  <== Return_Code '0' means 'True'
# if [ $LAST_RC -eq 0 ]; then ... fi

# - - - - - - = = = - - - - - - . - - - - - - = = = - - - - - - . - - - - - - = = = - - - - - - . - - - - - - = = = - - - - - - . 
# - - - - - - = = = - - - - - - . 
#-eof

