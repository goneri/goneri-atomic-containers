FROM localhost/goneri-base

RUN dnf install -y elixir

RUN dnf install -y flatpak-xdg-utils
RUN ln -sf /usr/bin/flatpak-xdg-open /usr/bin/xdg-open
