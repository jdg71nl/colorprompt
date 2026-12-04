#!/bin/bash
#= rsync-down.sh

BASENAME=`basename $0`

CONF="$1"
[ ! -f "$CONF" ] && echo "# usage: > $BASENAME <conf-file> " && exit 1

source $CONF
# HOST=""
# USER=""
# RDIR=""
# LDIR=""
# RURL=""

# use to force remote permissions: --chmod=F644,D755
# > rsync -v -rtlz --delete --chmod=F644,D755 -e 'ssh -p SSH_PORT' /LOCAL_DIR/  SSH_USER@SSH_HOST:/REMOTE_DIR/

echo "# WARNING: this will overwrite the local changes !! "
echo "# > rsync -v -rtlz --delete --chmod=F644,D755 $USER@$HOST:$RDIR $LDIR "

read -p "# Press any key to continue, and ctrl-C to abort ..."

mkdir -pv "$LDIR"
rsync -v -rtlz --delete --chmod=F644,D755 --exclude='.git/' --delete-excluded $USER@$HOST:$RDIR $LDIR

# - - - - - - = = = - - - - - - .  - - - - - - = = = - - - - - - .  - - - - - - = = = - - - - - - .  - - - - - - = = = - - - - - - . 
#-eof

