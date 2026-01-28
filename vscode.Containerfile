FROM localhost/goneri-base

RUN rpm --import https://packages.microsoft.com/keys/microsoft.asc && echo -e "[code]\nname=Visual Studio Code\nbaseurl=https://packages.microsoft.com/yumrepos/vscode\nenabled=1\ngpgcheck=1\ngpgkey=https://packages.microsoft.com/keys/microsoft.asc" | sudo tee /etc/yum.repos.d/vscode.repo > /dev/null && dnf install -y code git jq tig gh git neovim fish podman pre-commit yarnpkg pipx typescript unzip

# Emoji in VSCode (e.g vscode-ansible)
RUN dnf install -y google-noto-color-emoji-fonts

# for vscode-ansible's Task
RUN dnf install -y go-task procps-ng python3-devel libssh-devel shellcheck

RUN pipx install --global ansible-creator ansible-core ansible-lint ansible-dev-environment tox ansible-navigator

# Used currently by pre-commit
RUN dnf install -y python3.12-devel

# See https://code.visualstudio.com/api/get-started/your-first-extension and pnpm
RUN npm install --global yo generator-code pnpm

RUN dnf install -y flatpak-xdg-utils
RUN ln -sf /usr/bin/flatpak-xdg-open /usr/bin/xdg-open
