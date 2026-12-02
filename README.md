# XFCE Ubuntu Desktop

A minimal Ubuntu 22.04 desktop with XFCE, accessible in a web browser through noVNC. Designed for deployment on Railway.

## Included
- Ubuntu 22.04
- XFCE desktop
- TigerVNC + noVNC browser access
- Web access on port 6080

## Deploy on Railway
1. Create a new Railway project and deploy this GitHub repository.
2. Add the environment variable `VNC_PASSWORD` with a password of at least 8 characters.
3. Set `PORT` to `6080`.
4. In Railway Networking, generate a public domain and set the target port to `6080`.
5. Open your Railway public URL followed by `/vnc.html`.

## Optional environment variables
- `VNC_GEOMETRY`: desktop size (default: `1280x800`)
- `VNC_DEPTH`: color depth (default: `24`)

This provides browser-based VNC access through noVNC, not Microsoft's native RDP protocol.
