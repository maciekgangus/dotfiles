#!/usr/bin/env bash
# Inbound lockdown: only SSH (public key auth) stays reachable.
# Run as root:  sudo bash fedora/lockdown.sh
set -euo pipefail

[ "$(id -u)" = 0 ] || { echo "run with sudo or pkexec"; exit 1; }
uid=${SUDO_UID:-${PKEXEC_UID:?run via sudo or pkexec from your user}}
home=$(getent passwd "$uid" | cut -d: -f6)
grep -qE '^(ssh|ecdsa|sk)-' "$home/.ssh/authorized_keys" ||
  { echo "no key in $home/.ssh/authorized_keys, aborting"; exit 1; }

backup=/root/lockdown-backup-$(date +%Y%m%d-%H%M%S)
mkdir -p "$backup"
cp -a /etc/ssh /etc/firewalld "$backup/"

# sshd: first value wins, hence the 00- prefix
cat > /etc/ssh/sshd_config.d/00-hardening.conf <<'CONF'
PasswordAuthentication no
KbdInteractiveAuthentication no
PermitRootLogin no
PubkeyAuthentication yes
AuthenticationMethods publickey
CONF
sshd -t
systemctl reload sshd

zone=$(firewall-cmd --get-default-zone)
fw() { firewall-cmd -q --permanent "$@"; }
for s in $(firewall-cmd --permanent --zone="$zone" --list-services); do
  case $s in ssh | dhcpv6-client) ;; *) fw --zone="$zone" --remove-service="$s" ;; esac
done
for p in $(firewall-cmd --permanent --zone="$zone" --list-ports); do
  fw --zone="$zone" --remove-port="$p"
done
fw --zone="$zone" --add-service=ssh
fw --zone="$zone" --add-port=41641/udp   # Tailscale direct connections
fw --zone="$zone" --change-interface=tailscale0
# sources in "trusted" bypass every rule above
for src in $(firewall-cmd --permanent --zone=trusted --list-sources); do
  fw --zone=trusted --remove-source="$src"
done
firewall-cmd -q --reload

echo "backup: $backup"
firewall-cmd --zone="$zone" --list-all
