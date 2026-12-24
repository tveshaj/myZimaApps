FROM lscr.io/linuxserver/webtop:debian-xfce

LABEL org.opencontainers.image.source="https://github.com/tveshaj/myZimaApps"
LABEL org.opencontainers.image.description="Google Antigravity 2.0 Linux Desktop in a browser-accessible ZimaOS container"

ARG ANTIGRAVITY_VERSION=""

ENV TITLE="Antigravity 2.0"

RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    curl \
    gnupg \
    git \
    python3 \
    python3-pip \
    && mkdir -p /etc/apt/keyrings \
    && curl -fsSL https://us-central1-apt.pkg.dev/doc/repo-signing-key.gpg \
       | gpg --dearmor --yes -o /etc/apt/keyrings/antigravity-repo-key.gpg \
    && echo "deb [signed-by=/etc/apt/keyrings/antigravity-repo-key.gpg] https://us-central1-apt.pkg.dev/projects/antigravity-auto-updater-dev/ antigravity-app-debian main" \
       > /etc/apt/sources.list.d/antigravity-app.list \
    && apt-get update \
    && if [ -n "$ANTIGRAVITY_VERSION" ]; then \
         apt-get install -y --no-install-recommends "antigravity-app=${ANTIGRAVITY_VERSION}"; \
       else \
         apt-get install -y --no-install-recommends antigravity-app; \
       fi \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*

COPY launch-antigravity.sh /usr/local/bin/launch-antigravity.sh
COPY antigravity.desktop /etc/xdg/autostart/antigravity.desktop
COPY antigravity.desktop /usr/share/applications/antigravity-zimaos.desktop

RUN chmod +x /usr/local/bin/launch-antigravity.sh
