FROM registry.redhat.io/ubi9/ubi:latest
RUN dnf install -y python3-libselinux openssl krb5-workstation openldap-clients
RUN curl -o /etc/pki/ca-trust/source/anchors/2022-IT-Root-CA.pem https://certs.corp.redhat.com/certs/2022-IT-Root-CA.pem
RUN curl -o /etc/pki/tls/certs/2022-IT-Root-CA.pem https://certs.corp.redhat.com/certs/2022-IT-Root-CA.pem
RUN curl -o /etc/openldap/certs/2022-IT-Root-CA.pem https://certs.corp.redhat.com/certs/2022-IT-Root-CA.pem
RUN openssl rehash /etc/openldap/certs
RUN update-ca-trust
RUN curl -L -o /etc/krb5.conf https://gitlab.corp.redhat.com/it-iam/system-configs/raw/master/krb5/idm/linux-krb5.conf

RUN curl -o /etc/yum.repos.d/rhel-9.repo 'https://gitlab.cee.redhat.com/aap-konflux/aap-konflux-pipelines/-/raw/main/repositories/rhel-9.repo?ref_type=heads&inline=false'
RUN curl -o /etc/yum.repos.d/codeready-builder-for-rhel-9.repo 'https://gitlab.cee.redhat.com/aap-konflux/aap-konflux-pipelines/-/raw/main/repositories/codeready-builder-for-rhel-9.repo?ref_type=heads&inline=false'
RUN dnf install -y jq git emacs podman awscli vim procps-ng glibc-langpack-en file whois iputils net-tools iputils hostname psmisc python3.12-devel python3-devel libvirt-devel skopeo



RUN echo "SASL_NOCANON on" > /etc/openldap/ldap.conf
RUN echo "URI ldaps://ipa.corp.redhat.com:636" >> /etc/openldap/ldap.conf
RUN echo "BASE dc=ipa,dc=redhat,dc=com" >> /etc/openldap/ldap.conf
RUN echo "TLS_CACERTDIR /etc/openldap/certs" >> /etc/openldap/ldap.conf
RUN echo "SASL_MECH GSSAPI" >> /etc/openldap/ldap.conf
RUN echo "TLS_REQCERT demand" >> /etc/openldap/ldap.conf

# For compatibility with ubi-minimal
RUN dnf install -y microdnf
