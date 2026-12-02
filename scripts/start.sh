#!/usr/bin/env bash
set -euo pipefail

: "${VNC_PASSWORD:?Set VNC_PASSWORD in Railway variables (minimum 8 characters)}"
if [ "${#VNC_PASSWORD}" -lt 8 ]; then
  echo "VNC_PASSWORD must be at least 8 characters."
  exit 1
fi

export USER=root
mkdir -p /root/.vnc
printf '%s\n' "$VNC_PASSWORD" | vncpasswd -f > /root/.vnc/passwd
chmod 600 /root/.vnc/passwd

cat > /root/.vnc/xstartup <<'EOF'
#!/bin/sh
unset SESSION_MANAGER
unset DBUS_SESSION_BUS_ADDRESS
exec startxfce4
EOF
chmod +x /root/.vnc/xstartup

vncserver :1 -localhost yes -geometry "${VNC_GEOMETRY:-1280x800}" -depth "${VNC_DEPTH:-24}"

PORT="${PORT:-6080}"
exec websockify --web=/usr/share/novnc "0.0.0.0:${PORT}" 127.0.0.1:5901
