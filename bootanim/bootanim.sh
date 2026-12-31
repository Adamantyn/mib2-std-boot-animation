#!/bin/ksh
# bootanim: extra start animations for the MIB2 Standard.  Called as: ksh bootanim.sh add|remove   ($i = card)
#   50 GTI | 50   51 GTI   52 GTD   53 R   54 Welcome to Volkswagen   55 Passat   56 Audi   57 CC   58 R36
# add    puts the nine files beside the unit's own ones in /tsd/etc/startanim. No factory file is changed, and the
#        screen changes only when 5F long coding byte 18 (counted from 0) is set to one of the new numbers.
# remove takes the nine files away again. Set byte 18 back to its old value and restart twice BEFORE that.
# Known units only: the sizes of the unit's own animation files must be the ones of a software version whose picture
# format fits. All checks come before the first write. Record on the card: bootanim/recordN.txt
CARD=$i
[ -z "$CARD" ] && CARD=/media/mp000
X=$BOOTANIM_TEST_ROOT
D=$CARD/bootanim
A=$X/tsd/etc/startanim
RW=$X/tsd/etc/persistence/esd/scripts/util_mount.sh
RO=$X/tsd/etc/persistence/esd/scripts/util_mount_ro.sh
NUMS="50 51 52 53 54 55 56 57 58"
OLD50=612815		# size of the first GTI | 50 file (always Dynaudio); it may be replaced and removed
OLD53=360454		# size of the earlier R file (outline logo); it may be replaced and removed
n=1
while [ -f $D/record$n.txt ]; do n=$((n+1)); done
R=$D/record$n.txt
say() { echo "$*"; echo "$*" >> $R; }
end() { ls -l $A >> $R 2>&1; sync; exit 0; }
size() { ls -l $1 2>/dev/null | while read m l u g s rest; do echo $s; done; }
ours() { cmp -s $A/startup_$1.boot $D/startup_$1.boot && return 0; [ $1 = 50 ] && [ "`size $A/startup_50.boot`" = $OLD50 ] && return 0; [ $1 = 53 ] && [ "`size $A/startup_53.boot`" = $OLD53 ]; }
date > $R
say "Start animations: $1"
case "$1" in add|remove) ;; *) say "ERROR: add or remove expected."; say "Nothing changed."; end ;; esac
for f in $RW $RO; do [ -f $f ] || { say "ERROR: the unit's mount scripts are missing."; say "Nothing changed."; end; }; done
for k in $NUMS; do
	[ -s $D/startup_$k.boot ] || { say "ERROR: file $k is missing on the card."; say "Nothing changed."; end; }
	if [ -f $A/startup_$k.boot ] && ! ours $k; then say "The unit has another animation number $k."; say "Nothing changed."; end; fi
done

if [ "$1" = remove ]; then
	. $RW
	for k in $NUMS; do rm -f $A/startup_$k.boot.new; [ -f $A/startup_$k.boot ] && rm -f $A/startup_$k.boot; done
	sync
	left=
	for k in $NUMS; do [ -f $A/startup_$k.boot ] && left="$left $k"; done
	if [ -n "$left" ]; then say "ERROR: still there:$left"; else say "Removed. The factory animations are as before."; fi
	. $RO
	end
fi

F="`size $A/startup_0.boot` `size $A/startup_1.boot` `size $A/startup_2.boot` `size $A/startup_7.boot`"
case "$F" in
"477608 628412 565158 609031")	say "Software: 0478, 0480, 0604 or 0605 type" ;;
"792037 973514 886151 918901")	say "Software: 0367 type" ;;
*)	say "This software version is not supported."; say "(own files: $F)"; say "Nothing changed."; end ;;
esac
need=5000		# KB: nine files, about 3600, plus some room
free=`df -k $A 2>/dev/null | while read a b c d e; do echo $d; done | tail -1`
case "$free" in ""|*[!0-9]*) say "ERROR: free space not readable ($free)."; say "Nothing changed."; end ;; esac
say "Free space: $free KB"
[ $free -ge $need ] || { say "Not enough free space ($need KB needed)."; say "Nothing changed."; end; }
. $RW
bad=
for k in $NUMS; do
	T=$A/startup_$k.boot
	cmp -s $T $D/startup_$k.boot && { say "$k: already there"; continue; }
	rm -f $T.new
	cp -p $A/startup_0.boot $T.new
	cat $D/startup_$k.boot > $T.new
	chmod 644 $T.new
	sync
	cmp -s $T.new $D/startup_$k.boot && mv -f $T.new $T
	rm -f $T.new
	sync
	if cmp -s $T $D/startup_$k.boot; then say "$k: added"; else say "$k: ERROR, not added"; bad=1; fi
done
. $RO
if [ -n "$bad" ]; then say "NOT complete. Run it again, or run remove."
else
	say "FINISHED. Next: 5F long coding byte 18"
	say " 32 = GTI 50   33 = GTI   34 = GTD"
	say " 35 = R        36 = Welcome   37 = Passat"
	say " 38 = Audi     39 = CC        3A = R36"
	say "Write down the old value first."
fi
end
