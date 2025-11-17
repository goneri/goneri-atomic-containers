FROM localhost/goneri-base

RUN dnf install -y pipx python3-devel

RUN pipx install --global ansible-core python-openstackclient
