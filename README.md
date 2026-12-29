# aur-stack-update-arch

Empaquetado Arch Linux (`PKGBUILD`) para [`haku-os/aur-stack-update`](https://github.com/haku-os/aur-stack-update) (`rf-stack-update 0.1.1-1`).

Instala `/usr/bin/rf-stack-update` y `/usr/lib/systemd/user/rf-stack-update.{service,timer}` sin habilitar el timer automáticamente.

## Verificación

```bash
bash tests/test-package-install.sh
```
