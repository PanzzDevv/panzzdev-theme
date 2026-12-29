#!/usr/bin/env bash
set -euo pipefail

# ==========================================================
# PanzzDev Theme v10 Installer (Liquid Glass + Anime + Violet)
# Usage:
#   bash install.sh              # Install / update theme
#   bash install.sh --uninstall  # Remove theme cleanly
#   PTERO_DIR=/custom/path bash install.sh
# ==========================================================

PTERO_DIR="${PTERO_DIR:-/var/www/pterodactyl}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
VERSION="10"

if [ ! -d "$PTERO_DIR/resources/views" ]; then
  echo "[ERROR] Pterodactyl directory not found: $PTERO_DIR"
  exit 1
fi

if [ "${1:-}" = "--uninstall" ]; then
  echo "[*] Removing PanzzDev Theme..."
  rm -f "$PTERO_DIR/public/css/panzzdev-theme.css"
  rm -f "$PTERO_DIR/public/favicon-panzzdev.svg"
  rm -f "$PTERO_DIR/public/images/bg-anime.jpg"
  python3 - "$PTERO_DIR" <<'PY'
import re, sys, os
root = sys.argv[1]
for rel in ("resources/views/templates/wrapper.blade.php", "resources/views/layouts/admin.blade.php"):
    path = os.path.join(root, rel)
    if not os.path.exists(path):
        continue
    html = open(path).read()
    html = re.sub(r'[ \t]*<link[^>]*panzzdev-theme\.css[^>]*>\n?', '', html)
    html = re.sub(r'[ \t]*<link[^>]*favicon-panzzdev\.svg[^>]*>\n?', '', html)
    open(path, "w").write(html)
    print(f"[OK] Cleaned {rel}")
PY
  cd "$PTERO_DIR" && php artisan view:clear >/dev/null
  echo "[DONE] PanzzDev Theme uninstalled."
  exit 0
fi

echo "[*] Installing PanzzDev Theme v${VERSION} into $PTERO_DIR ..."
mkdir -p "$PTERO_DIR/public/css" "$PTERO_DIR/public/images"

cp -f "$SCRIPT_DIR/panzzdev-theme.css" "$PTERO_DIR/public/css/panzzdev-theme.css"
cp -f "$SCRIPT_DIR/favicon-panzzdev.svg" "$PTERO_DIR/public/favicon-panzzdev.svg"
cp -f "$SCRIPT_DIR/bg-anime.jpg" "$PTERO_DIR/public/images/bg-anime.jpg"

python3 - "$PTERO_DIR" "$VERSION" <<'PY'
import re, sys, os
root, ver = sys.argv[1], sys.argv[2]
css_tag = f'    <link rel="stylesheet" href="/css/panzzdev-theme.css?v={ver}">\n'
fav_tag = f'    <link rel="icon" type="image/svg+xml" href="/favicon-panzzdev.svg?v={ver}">\n'

for rel in ("resources/views/templates/wrapper.blade.php", "resources/views/layouts/admin.blade.php"):
    path = os.path.join(root, rel)
    if not os.path.exists(path):
        print(f"[SKIP] Missing {rel}")
        continue
    html = open(path).read()
    if "panzzdev-theme.css" in html:
        html = re.sub(r'/css/panzzdev-theme\.css(\?v=\d+)?', f'/css/panzzdev-theme.css?v={ver}', html)
    elif "</head>" in html:
        html = html.replace("</head>", css_tag + "</head>", 1)

    if "favicon-panzzdev.svg" in html:
        html = re.sub(r'/favicon-panzzdev\.svg(\?v=\d+)?', f'/favicon-panzzdev.svg?v={ver}', html)
    elif "</head>" in html:
        html = html.replace("</head>", fav_tag + "</head>", 1)

    open(path, "w").write(html)
    print(f"[OK] Updated {rel}")
PY

chown -R www-data:www-data \
  "$PTERO_DIR/public/css/panzzdev-theme.css" \
  "$PTERO_DIR/public/favicon-panzzdev.svg" \
  "$PTERO_DIR/public/images/bg-anime.jpg" \
  "$PTERO_DIR/resources/views"

cd "$PTERO_DIR"
php artisan view:clear >/dev/null
echo "[DONE] PanzzDev Theme v${VERSION} installed! Hard refresh your browser."
