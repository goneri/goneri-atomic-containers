FROM localhost/goneri-base

RUN dnf install -y flatpak-xdg-utils butane rsync
RUN ln -sf /usr/bin/flatpak-xdg-open /usr/bin/xdg-open
