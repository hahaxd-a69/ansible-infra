#!/usr/bin/env bash
# Runs inside machine-a: installs Ansible, makes SSH key, copies it to B and C
set -e
sudo apt-get update -y
sudo apt-get install -y ansible git sshpass apache2-utils python3-docker
[ -f ~/.ssh/id_ed25519 ] || ssh-keygen -t ed25519 -N "" -f ~/.ssh/id_ed25519
for ip in 192.168.56.12 192.168.56.13; do
  until sshpass -p vagrant ssh-copy-id -o StrictHostKeyChecking=no -i ~/.ssh/id_ed25519.pub vagrant@$ip; do
    echo "waiting for $ip ..."; sleep 10
  done
done
cd /vagrant && ansible-galaxy collection install -r requirements.yml
echo "Controller ready. Next: vagrant ssh machine-a -> cd /vagrant -> ./scripts/deploy.sh"
