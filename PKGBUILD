pkgname=rf-stack-update
pkgver=0.1.1
pkgrel=1
pkgdesc='Selective hourly updater for AI agents and priority developer tools with systemd user timer'
arch=('any')
url='https://github.com/haku-os/aur-stack-update'
license=('MIT')
options=('!debug')
depends=('bash' 'util-linux' 'curl' 'jq')
optdepends=(
  'libnotify: desktop notifications on updates or failures'
  'mise: update agy, opencode and claude'
  'yay: update AUR packages'
  'npm: update @deepseek-ai/dsh'
)
source=(
  "${pkgname}-${pkgver}.tar.gz::${url}/archive/refs/tags/v${pkgver}.tar.gz"
)
sha256sums=(
  '9756feb9d0baad7df2ef388fd91cf23f3c46122fd9390997941b8249851b5dd0'
)

package() {
  local source_dir="${srcdir}/aur-stack-update-${pkgver}"
  make -C "${source_dir}" DESTDIR="${pkgdir}" PREFIX=/usr install
  install -Dm644 "${source_dir}/LICENSE" "${pkgdir}/usr/share/licenses/${pkgname}/LICENSE"
}
