# frieren-glass

A frosted glass SDDM login theme with a tall glass clock and a bouncy entrance,
inspired by ColorOS 17. By [moau-prog](https://github.com/moau-prog).

![Preview](frieren-glass/Previews/preview.png)

## Needs
SDDM with Qt 6.9 or newer: `qt6-declarative qt6-svg qt6-virtualkeyboard qt6-multimedia-ffmpeg`.
Fonts: Cinzel and Noto Sans, installed system-wide.

## Preview
```bash
git clone https://github.com/moau-prog/coloros17-sddm-theme.git
cd coloros17-sddm-theme
bash preview.sh
```

## Install and apply
```bash
bash install.sh
sudo mkdir -p /etc/sddm.conf.d
printf "[Theme]\nCurrent=frieren-glass\n" | sudo tee /etc/sddm.conf.d/frieren-glass.conf
```

Test the installed copy in a window:
```bash
sddm-greeter-qt6 --test-mode --theme /usr/share/sddm/themes/frieren-glass
```

If another file in `/etc/sddm.conf.d/` already sets `Current=`, update or remove that line so `frieren-glass` takes effect on your next logout or reboot.

## Tweaking
- Swap the background by replacing `frieren-glass/Backgrounds/wallpaper.png` (or changing `Background=` in `Themes/astronaut.conf`).
- To add a logo above the date, drop an image in `frieren-glass/Backgrounds/` and add `Logo="Backgrounds/logo.png"` to `Themes/astronaut.conf`.
- Pill blur and darkness live at the top of `frieren-glass/Components/Frost.qml` (`frostBlur`, `frostBlurMax`, `tint`).

## Credits and licence
- Based on [sddm-astronaut-theme](https://github.com/Keyitdev/sddm-astronaut-theme) by Keyitdev (from [sddm-sugar-dark](https://github.com/MarianArlt/sddm-sugar-dark) by MarianArlt).
- Glass clock, frosted pills and changes by [moau-prog](https://github.com/moau-prog), 2026.
- Licensed under **GPL-3.0-or-later** (see `LICENSE` and `NOTICE`). Under GPLv3 section 7(b) (`ADDITIONAL-TERMS.md`), any copy, fork or redistribution must keep credit to `moau-prog`, the link to https://github.com/moau-prog, and the on-screen credit (`AuthorCredit.qml`).
- Not affiliated with OPPO, ColorOS or the creators of Chainsaw Man / Frieren. Included wallpaper belongs to its original artist.
