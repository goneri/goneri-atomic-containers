FROM localhost/goneri-emacs

RUN dnf install -y git jq tig gh git neovim fish podman pre-commit yarnpkg emacs awscli

RUN npm install -g @anthropic-ai/claude-code
RUN npm install -g @google/gemini-cli@latest

# claude-code-ide, well actually vterm
RUN dnf install -y libvterm-devel cmake

RUN dnf install -y flatpak-xdg-utils
RUN ln -sf /usr/bin/flatpak-xdg-open /usr/bin/xdg-open
