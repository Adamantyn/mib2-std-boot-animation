#!/bin/ksh
# Extra start animations: remove.  Copy to the root of the card as toolbox.sh.  See bootanim/bootanim.sh
CARD=$i
[ -z "$CARD" ] && CARD=${0%/*}
[ -d "$CARD/bootanim" ] || CARD=/media/mp000
i=$CARD
export i
ksh $CARD/bootanim/bootanim.sh remove
exit 0
