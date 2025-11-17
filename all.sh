#!/bin/bash

toolbox rm -af

set -eux
for i in *.Containerfile; do
  ./build-container.sh "${i%.Containerfile}"
done


sudo flatpak override --filesystem=/run/.heim_org.h5l.kcm-socket org.mozilla.firefox

sudo mkdir -p /etc/opt/chrome/policies/managed
cat <<EOF |sudo tee /etc/opt/chrome/policies/managed/redhat-corp.json
{
    "AuthServerAllowlist": "*.redhat.com",
    "DisableAuthNegotiateCnameLookup" : true
}
EOF

sudo flatpak override --filesystem=/etc/opt/chrome/policies/managed/redhat-corp.json com.google.Chrome


cat <<EOF |sudo tee /etc/NetworkManager/dispatcher.d/80-kinit-idm
#!/bin/sh
# See: https://source.redhat.com/blogs_by_red_hatters/configure_idm_and_automate_kerberos_tickets~2
IFACE=\${1}
STATE=\${2}

case "\$2" in
up|vpn-up)
ping -q -c1 -W1 file.emea.redhat.com
if [ \$? = 0 ]
then
sudo -u goneri kinit -k -t /home/goneri/.keytab gleboude@IPA.REDHAT.COM
fi
;;
esac
EOF
sudo chown root:root /etc/NetworkManager/dispatcher.d/80-kinit-idm
sudo chmod 755 /etc/NetworkManager/dispatcher.d/80-kinit-idm

sudo systemctl enable NetworkManager-dispatcher.service
sudo systemctl start NetworkManager-dispatcher.service

# See: https://source.redhat.com/groups/public/ccs-onboarding-program/ccs_onboarding_wiki/setting_up_a_kerberos_ticket_and_red_hat_idm
sudo curl -o /etc/krb5.conf https://gitlab.cee.redhat.com/it-iam/system-configs/raw/master/krb5/idm/linux-krb5.conf

# TO TEST:
echo curl --negotiate -u : https://errata.engineering.redhat.com/kerberos_test
