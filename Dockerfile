FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive
ENV PORT=6080
ENV VNC_GEOMETRY=1280x800
ENV VNC_DEPTH=24

RUN apt-get update && apt-get install -y --no-install-recommends \
    xfce4 xfce4-terminal dbus-x11 \
    tigervnc-standalone-server tigervnc-common \
    novnc websockify \
    ca-certificates dbus-x11 x11-xserver-utils \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

COPY scripts/start.sh /start.sh
RUN chmod +x /start.sh

EXPOSE 6080
CMD ["/start.sh"]
