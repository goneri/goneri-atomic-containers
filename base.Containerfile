FROM quay.io/fedora/fedora
RUN dnf install -y jq tig gh git emacs-nw emacs-pgtk fish podman pre-commit ripgrep the_silver_searcher wl-clipboard awscli vim procps-ng glibc-langpack-en file whois iputils net-tools iputils hostname psmisc pandoc python3.12-devel python3.13-devel python3-devel libvirt-devel uv the_silver_searcher skopeo libffi-devel autoconf aclocal createrepo rsync crudini butane

# Beamer
RUN dnf install -y asciidoctor-pdf texlive-beamer texlive-wrapfig texlive-beamer texlive-capt-of texlive-ulem texlive-collection-fontsrecommended texlive-times

# VSCode-Ansible
RUN dnf install -y uv lsof go-task
RUN ln -s /bin/go-task /usr/local/bin/task 

# https://tekton.dev/docs/cli/ 
RUN dnf copr enable -y chmouel/tektoncd-cli
RUN dnf install -y tektoncd-cli

# Google Cloud
COPY <<EOF /etc/yum.repos.d/google-cloud-sdk.repo
[google-cloud-cli]
name=Google Cloud CLI
baseurl=https://packages.cloud.google.com/yum/repos/cloud-sdk-el9-x86_64
enabled=1
gpgcheck=1
repo_gpgcheck=0
gpgkey=https://packages.cloud.google.com/yum/doc/rpm-package-key.gpg
EOF
RUN dnf install -y google-cloud-cli

RUN dnf install -y ipa-client ipa-admintools python3-libselinux openssl krb5-workstation openldap-clients krb5-devel
RUN curl -o /etc/pki/ca-trust/source/anchors/2022-IT-Root-CA.pem https://certs.corp.redhat.com/certs/2022-IT-Root-CA.pem
RUN curl -o /etc/pki/tls/certs/2022-IT-Root-CA.pem https://certs.corp.redhat.com/certs/2022-IT-Root-CA.pem
RUN curl -o /etc/openldap/certs/2022-IT-Root-CA.pem https://certs.corp.redhat.com/certs/2022-IT-Root-CA.pem
RUN openssl rehash /etc/openldap/certs
RUN update-ca-trust
RUN curl -L -o /etc/krb5.conf https://gitlab.corp.redhat.com/it-iam/system-configs/raw/master/krb5/idm/linux-krb5.conf

RUN echo "SASL_NOCANON on" > /etc/openldap/ldap.conf
RUN echo "URI ldaps://ipa.corp.redhat.com:636" >> /etc/openldap/ldap.conf
RUN echo "BASE dc=ipa,dc=redhat,dc=com" >> /etc/openldap/ldap.conf
RUN echo "TLS_CACERTDIR /etc/openldap/certs" >> /etc/openldap/ldap.conf
RUN echo "SASL_MECH GSSAPI" >> /etc/openldap/ldap.conf
RUN echo "TLS_REQCERT demand" >> /etc/openldap/ldap.conf
