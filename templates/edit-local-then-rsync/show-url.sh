#!/bin/bash
#= show-url.sh

BASENAME=`basename $0`

CONF="$1"
[ ! -f "$CONF" ] && echo "# usage: > $BASENAME <conf-file> " && exit 1

source $CONF
# HOST=""
# USER=""
# RDIR=""
# LDIR=""
# RURL=""

LURL_example="file:///Users/jdg/edit-local-then-rsync/jwww2.i.j71.nl/home/jdg/prod/www/john.de-graaff.net/webroot/code/15343074/update-mid-2026/index.html"
RURL_example="https://john.de-graaff.net/code/15343074/update-mid-2026/"

LURL="file://$(pwd)/$LDIR"

echo
echo "# Local URL   ==> $LURL "
echo "# Remote URL  ==> $RURL "
echo

# - - - - - - = = = - - - - - - .  - - - - - - = = = - - - - - - .  - - - - - - = = = - - - - - - .  - - - - - - = = = - - - - - - . 
#-eof

