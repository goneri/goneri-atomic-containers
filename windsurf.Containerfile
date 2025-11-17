FROM quay.io/toolbx/ubuntu-toolbox:24.04

RUN curl -fsSL "https://windsurf-stable.codeiumdata.com/wVxQEIWkwPUEAGf3/windsurf.gpg" | sudo gpg --dearmor -o /usr/share/keyrings/windsurf-stable-archive-keyring.gpg
RUN echo "deb [signed-by=/usr/share/keyrings/windsurf-stable-archive-keyring.gpg arch=amd64] https://windsurf-stable.codeiumdata.com/wVxQEIWkwPUEAGf3/apt stable main" | sudo tee /etc/apt/sources.list.d/windsurf.list > /dev/null
RUN apt update
RUN apt install -y windsurf
RUN apt install -y gcc python3-dev 
RUN apt install -y flatpak-xdg-utils
RUN ln -sf /usr/libexec/flatpak-xdg-utils/xdg-open /usr/bin/xdg-open
