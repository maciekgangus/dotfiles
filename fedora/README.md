# fedora

System-level tweaks that live outside `$HOME`. Nothing here is installed automatically.

## Firewall and SSH: only key-based SSH inbound

```bash
sudo bash fedora/lockdown.sh
```

Disables SSH password and root login, removes every other inbound service and port
(Tailscale UDP 41641 stays for direct connections), binds `tailscale0` to the same zone
and clears the `trusted` zone sources. Backup goes to `/root/lockdown-backup-*`.

Status: applied 2026-12-14. NFS, cockpit, Samba and metrics ports are no longer reachable
from outside; k3s needs its pod/service networks trusted again if you start using it.

## GPU undervolt (RTX 5070 Ti, LACT)

`lact-config.yaml` is a copy of `/etc/lact/config.yaml`: core offset +200 MHz (P0),
core clock locked to 180-2700 MHz, power limit, memory and fans at stock.

Status: applied 2026-12-14. **Not yet tested under load, power savings not measured.**

Restore (the GPU id in the file is specific to this card and PCI slot):

```bash
sudo cp fedora/lact-config.yaml /etc/lact/config.yaml
sudo systemctl enable lactd && sudo systemctl restart lactd
```

If the machine becomes unusable, from a TTY (Ctrl+Alt+F3):
`sudo systemctl disable --now lactd` and reboot.

## Keyring asks for a password after boot

With GDM autologin no password is typed, so the login keyring stays locked.
Fix: set `AutomaticLoginEnable=False` in `/etc/gdm/custom.conf`
(the keyring password must match the login password).
