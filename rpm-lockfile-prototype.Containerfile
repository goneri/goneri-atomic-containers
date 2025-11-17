FROM localhost/goneri-base

# To avoid any autoloading of the .venv directories which will
# mess up python3-dnf
RUN dnf remove -y fish

RUN dnf install -y python3 python3-pip python3-dnf skopeo rpm git
WORKDIR /app
ARG GIT_REF=heads/main
RUN python3 -m pip install https://github.com/konflux-ci/rpm-lockfile-prototype/archive/refs/${GIT_REF}.tar.gz
