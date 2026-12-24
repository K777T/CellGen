#!/data/data/com.termux/files/usr/bin/bash
cd /data/data/com.termux/files/home/callgen-build || exit 1
exec env -u LD_PRELOAD ./callgen "$@"
