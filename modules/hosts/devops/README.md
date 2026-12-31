# devops-gambled

Es la misma máquina y la misma configuración que `dev-gambled`, pero corre sobre una
distribución que no es NixOS. Nix + Home Manager (standalone) gestionan todo lo del usuario;
lo que necesita root lo pone la distro.

- Config: `homeConfigurations."gambled@devops-gambled"` en [`home.nix`](./home.nix)
- `dev-gambled` (NixOS) no cambia; puedes volver a él cuando quieras.

## 1. Paquetes de la distro

| Para qué | Paquetes (los nombres varían según la distro) |
|---|---|
| Audio | `pipewire`, `pipewire-pulse`, `pipewire-alsa`, `pipewire-jack`, `wireplumber` |
| Red | `NetworkManager`, `avahi` (mDNS/Miracast) |
| Bluetooth | `bluez` (y activa el servicio) |
| Sesión gráfica | un display manager (`greetd` + `tuigreet`, `sddm` o `gdm`), `polkit`, `xdg-desktop-portal` |
| Keyring | `gnome-keyring` con su módulo PAM (`pam_gnome_keyring`), para que se desbloquee al iniciar sesión |
| Calendario/cuentas (dux-calendar) | `gnome-online-accounts`, `evolution-data-server` |
| Energía | `power-profiles-daemon`, `upower` |
| Firmware | `fwupd`, `linux-firmware`, `sof-firmware` |
| Flatpak | `flatpak` |
| Docker (`financiero`) | `docker` (daemon) y activa `docker.service` |
| VPN/remoto | `tailscale` (activa `tailscaled`), `openssh` (server) |
| Opcionales | `libvirt` + `qemu` + `swtpm` + `gnome-boxes`, `cups` + `hplip` + `brlaser` + `ipp-usb`, `asusctl`/`asusd`, driver `xone` (control Xbox), `zsh` |

Además, configura con la distro:

- **Firewall**: abre `8384/tcp` (Syncthing GUI), `1714-1764/tcp+udp` (KDE Connect),
  `7236,7250/tcp` y `5353,7236/udp` (Miracast), y `22/tcp` (SSH). Marca `tailscale0` como confiable.
- **Swap**: 16 GiB (en NixOS es `/var/lib/swapfile`).
- **`/etc/hosts`**: `98.89.51.199 www.ida-imagenologia.com` y `192.168.1.1 router`.
- **Hostname**: `devops-gambled`.
- **Shell**: `chsh -s /usr/bin/zsh` (la del sistema; Home Manager gestiona la configuración).
- **sudo sin contraseña** (opcional, como en NixOS): `gambled ALL=(ALL) NOPASSWD: ALL` en `/etc/sudoers.d/gambled`.
- **ddcutil**: carga el módulo `i2c-dev` (`/etc/modules-load.d/i2c.conf`).

## 2. Nix

Instala Nix multiusuario. Recomiendo el instalador de Determinate, que ya activa flakes:

```sh
curl -fsSL https://install.determinate.systems/nix | sh -s -- install
```

## 3. Clonar el flake

Se clona en la misma ruta que en NixOS, porque `nh`, `nix-rbd` y el template `nvf` de matugen usan `/etc/nixos`:

```sh
sudo git clone git@github.com:Gambled23/nix-dotfiles.git /etc/nixos
sudo chown -R gambled: /etc/nixos
```

## 4. Copiar datos de dev-gambled (antes del primer switch)

| Qué | Origen → destino |
|---|---|
| Llaves SSH | `~/.ssh/` |
| Llave age (sops) | `~/.config/sops/age/keys.txt` |
| secretspec (provider bws) | `~/.config/secretspec/` y volver a iniciar sesión en Bitwarden Secrets |
| Identidad de Syncthing (mismo device ID) | `~/.config/syncthing/{cert.pem,key.pem}` → `~/.local/state/syncthing/` |
| Proyectos | `~/Codes/` (o déjalos venir por git) |

## 5. Primer switch de Home Manager

```sh
nix run home-manager -- switch --flake /etc/nixos#gambled@devops-gambled
```

Después de esto ya tienes `nh`, `nix-rbd` y `agc`. Para los siguientes cambios:

```sh
nix-rbd            # git pull + nh home switch
nix-rbd -u         # además nix flake update y agc
nix-rbd -s         # además commit + push
```

## 6. Setup de root (una sola vez)

```sh
devops-host-setup
```

Este script:

1. Instala la sesión `Mango (Nix)` en `/usr/share/wayland-sessions/`.
2. Instala las reglas udev (hidraw para headsetcontrol y el Pixel → `phone-scrcpy`).
3. Ejecuta `non-nixos-gpu-setup`, que pone los drivers GPU para las apps de Nix en `/run/opengl-driver`.
4. Agrega `trusted-users = root gambled` a `/etc/nix/nix.conf` (lo necesitan devenv y los caches de cachix).
5. Te agrega a los grupos que existan: `wheel/sudo`, `networkmanager`, `audio`, `video`, `render`,
   `input`, `dialout`, `i2c`, `uinput`, `docker`, `libvirt`, `kvm`, `adbusers`, `plugdev`.

Puedes volver a correrlo sin problema. Vuelve a ejecutarlo si cambia la versión de mango o de mesa,
porque la sesión y los drivers apuntan a rutas del store.

## 7. Entrar

1. Cierra sesión (o reinicia, para que se apliquen los grupos).
2. En el display manager elige **Mango (Nix)**.
3. Mango arranca `mango-session.target`, y de ahí se levantan dux-shell (dms), vicinae, dux-files y dux-calendar.

## 8. Comprobaciones rápidas

```sh
nix config show | grep -E 'trusted-users|substituters'   # caches de cachix activos
systemctl --user status dms vicinae syncthing             # servicios de usuario
ls /run/opengl-driver                                     # drivers GPU para Nix
cd ~/Codes/identity && devenv shell                       # proyectos con devenv/secretspec
```

## Diferencias con dev-gambled (todas en `home.nix`)

- `osConfig` es un stub con `hostName = "devops-gambled"`; mango usa `_hosts/dev-gambled.nix`.
- Bind `SUPER+n`: `nh os switch` → `nh home switch`.
- MCP `chrome-devtools`: Chrome en `~/.nix-profile/bin/google-chrome`.
- Plugins `apple*` de DMS desactivados (ya no existen en el registro).
- El display manager es el de la distro en vez de dux-greeter.
