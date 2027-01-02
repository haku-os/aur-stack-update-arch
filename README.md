# aur-stack-update-arch

Empaquetado Arch Linux (`PKGBUILD`) para [`robert-flo/aur-stack-update`](https://github.com/robert-flo/aur-stack-update) (`rf-stack-update 0.1.3-1`).

Instala `/usr/bin/rf-stack-update` y `/usr/lib/systemd/user/rf-stack-update.{service,timer}` sin habilitar el timer automáticamente.

## Verificación

```bash
bash tests/test-package-install.sh
```
