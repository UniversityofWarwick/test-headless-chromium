FROM registry.access.redhat.com/ubi9/nodejs-22

USER 0

WORKDIR /src

RUN --mount=type=cache,target=/var/cache/dnf \
  dnf install -y \
    alsa-lib \
    atk \
    at-spi2-atk \
    cairo \
    cups-libs \
    dbus-libs \
    expat \
    fontconfig \
    freetype \
    glib2 \
    gtk3 \
    libX11 \
    libXcomposite \
    libXdamage \
    libXext \
    libXfixes \
    libXrandr \
    libxcb \
    libxkbcommon \
    mesa-libgbm \
    nspr \
    nss \
    pango 

USER 1001

CMD ["/bin/bash", "./run.sh"]