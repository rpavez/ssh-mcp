#!/usr/bin/env bash
# safe-wrapper.sh <cmd_key>
# Map keys to actual commands. Keep this file owned by root and not writable by others.
case "$1" in
  "SYS_UPTIME")
    /usr/bin/uptime
    ;;
  "DF_H")
    /bin/df -h
    ;;
  "TAIL_SYSLOG")
    /usr/bin/tail -n 200 /var/log/syslog
    ;;
  "RESTART_MYAPP")
    /usr/bin/systemctl restart myapp.service
    ;;
  *)
    echo "UNAUTHORIZED"
    exit 2
    ;;
esac

