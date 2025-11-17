FROM quay.io/toolbx/ubuntu-toolbox:22.04

RUN apt update
RUN apt install -y gcc python3-dev jq
RUN curl -L 'https://www.cursor.com/api/download?platform=linux-x64&releaseTrack=stable'|jq -r .debUrl|xargs curl -o /tmp/cursor.deb
RUN dpkg -i /tmp/cursor.deb || DEBIAN_FRONTEND=noninteractive apt --fix-broken install -y
RUN rm /tmp/cursor.deb
RUN curl -L 'https://www.cursor.com/api/download?platform=linux-x64&releaseTrack=stable'|jq -r .debUrl|xargs curl -o /tmp/cursor.deb && dpkg -i /tmp/cursor.deb && rm /tmp/cursor.deb
RUN ln -sf /usr/libexec/flatpak-xdg-utils/xdg-open /usr/bin/xdg-open
