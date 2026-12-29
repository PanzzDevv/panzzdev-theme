# PanzzDev Theme (v7)

Custom **Liquid Glass (Dark + Violet)** theme for Pterodactyl Panel `1.15.x` with:
- Frosted glass navbar, floating left sidebar (desktop) / horizontal pill bar (mobile)
- Nook-style server cards with left status indicator strip & frosted icon badge
- Local dark anime night-sky wallpaper on a GPU-composited `body::before` layer
- Thick `18px`/`22px` glass blur (`12px` on mobile)
- Crisp `10px` glossy violet pill scrollbar (WebKit + Firefox)
- Custom geometric `P` SVG favicon
- Zero React rebuild required (safe alongside Blueprint Framework)

## Files
- `panzzdev-theme.css` — Main stylesheet
- `favicon-panzzdev.svg` — Custom SVG favicon
- `bg-anime.jpg` — Background wallpaper (local asset)
- `install.sh` — 1-command installer & uninstaller

## Install
```bash
bash install.sh
```
For a custom Pterodactyl directory:
```bash
PTERO_DIR=/var/www/pterodactyl bash install.sh
```

## Uninstall
```bash
bash install.sh --uninstall
```

## Deploy from GitHub
```bash
git clone https://github.com/PanzzDevv/panzzdev-theme.git && bash panzzdev-theme/install.sh
```

After installing or uninstalling, hard refresh your browser (`Ctrl+Shift+R`).
