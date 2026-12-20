#!/usr/bin/env bash
# Run inside machine-a from /vagrant
set -e
cd /vagrant
export ANSIBLE_CONFIG=/vagrant/ansible.cfg
ansible all -m ping
if [ ! -f group_vars/vault.yml ]; then
  read -p "Traefik dashboard username: " U
  read -s -p "Traefik dashboard password: " P; echo
  H=$(htpasswd -nb "$U" "$P")
  echo "traefik_auth: '$H'" > /tmp/vault.yml
  ansible-vault encrypt /tmp/vault.yml --output group_vars/vault.yml
  rm -f /tmp/vault.yml
fi
for pb in 02-setup-docker.yml 03-machine-a.yml 05-machine-c.yml 04-machine-b.yml; do
  echo "===== $pb ====="
  ansible-playbook "$pb" --ask-vault-pass
done
echo "Done. Open https://jenkins.devops.local etc. (add hosts entries on your laptop)"
