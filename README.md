# A BSPWM environment for Artix, debloated

A personal fork of [gh0stzk/dotfiles](https://github.com/gh0stzk/dotfiles): the same desktop, minus the
anime art, the duplicate themes and the tooling i dont use. Eight themes, eight bars, one terminal, one
window manager, and keybinds that stay in your fingers. It runs on Artix Linux with runit. Thats the only
target now, so if youre on Arch or OpenRC, this aint it.

<div align = center>

&ensp;[<kbd>&ensp;Install&ensp;</kbd>](#installation)&ensp;
&ensp;[<kbd>&ensp;Changes&ensp;</kbd>](#what-this-fork-changes)&ensp;
&ensp;[<kbd>&ensp;Themes&ensp;</kbd>](#the-themes)&ensp;
&ensp;[<kbd>&ensp;Keybindings&ensp;</kbd>](#keybindings)&ensp;
&ensp;[<kbd>&ensp;Upstream&ensp;</kbd>](https://github.com/gh0stzk/dotfiles)&ensp;

</div>

## What this is

BSPWM plus polybar, rofi, dunst, picom and kitty, with a theming layer that repaints the whole
environment when you switch rice. Colours are hand-picked per theme, not sampled from the wallpaper,
so text stays readable and nothing shifts between sessions. no cleverness, just the setup i daily.

## The themes

The default rice is **Nature**. Eight are included, all of them non-anime. Nature and Nature 2 are
siblings rather than twins: Nature is the calm, dim, low-contrast one, Nature 2 is bolder and more
saturated. pick one and switch whenever, no session restart needed.

| Nature (default) | Nature 2 |
|:-:|:-:|
| <img src="config/bspwm/rices/Nature/preview.webp" alt="Nature rice"> | <img src="config/bspwm/rices/Nature%202/preview.webp" alt="Nature 2 rice"> |

| Cruel World | Sunset |
|:-:|:-:|
| <img src="config/bspwm/rices/Cruel%20World/preview.webp" alt="Cruel World rice"> | <img src="config/bspwm/rices/Sunset/preview.webp" alt="Sunset rice"> |

| Dev | Grayscale |
|:-:|:-:|
| <img src="config/bspwm/rices/Dev/preview.webp" alt="Dev rice"> | <img src="config/bspwm/rices/Grayscale/preview.webp" alt="Grayscale rice"> |

| Yamaku | H4ck3r |
|:-:|:-:|
| <img src="config/bspwm/rices/Yamaku/preview.webp" alt="Yamaku rice"> | <img src="config/bspwm/rices/H4ck3r/preview.webp" alt="H4ck3r rice"> |

## What this fork changes

- **No anime.** The themes, wallpapers and bar art are the non-anime ones; the anime rices and their
  walls are not shipped here.
- **8 themes and 8 bars instead of 18 of each.** The themes kept are the non-anime ones; the unused
  bars are gone, along with their images.
- **kitty only.** alacritty and the "pick your terminal" selector were removed; every launcher, preview
  and floating window opens kitty.
- **Firefox is ready out of the box.** It is in the package list, set to the built-in Gray theme
  on dark mode, but its normal first-run page is left alone. No Neovim config: geany is the GUI
  code editor on offer, Zim handles notes, and `nano` is installed so a fresh system is never
  without a terminal editor. Its shipped `~/.config/nano/nanorc` switches to modern bindings
  (^S save, ^Q quit, ^Z undo) and the current rice's palette.
- **The keybinds are layered** instead of one flat pile of `super + key`: applications on `ctrl + alt`,
  window and workspace management on `super`, session control on `super + alt`, and `alt + key` acts on
  the focused window. `alt + F1` renders the cheatsheet from `sxhkdrc`, so it cannot drift.
- **Artix only now.** The installer only knows pacman and runit, because thats all i run. no systemd
  branch, no Chaotic-AUR, no "also works on Arch" footer. i aint maintaining two init systems, i aint
  even getting paid. The packages Artix does not carry come from the AUR, and PipeWire, MPD and the
  periodic jobs start from `bspwmrc` since runit has no user services. [`ArtixInstaller`](ArtixInstaller)
  builds the bare runit system i test on.
- **The installer installs the clone it lives in.** There is no second download; the config it copies
  into `~/.config` is the one in this checkout. It also themes the LightDM greeter from the active rice,
  wallpaper included, so logging out does not change the picture.
- **The installer has no ASCII zombie**, no duplicated dependency functions and no fixed waits between
  packages. It prints numbered step banners, installs in package batches, asks before the optional
  apps and writes failed packages, with pacman's reason, to `~/missing_apps.txt`.

## Features

- **Switch themes on the fly** — no session restart. Each rice carries its own palette, bar, wallpaper
  engine, picom settings, border widths, fonts and opacity.
- **Per-workspace layouts** — tiled, tall, rtall, wide, rwide, grid, even and monocle, remembered per
  desktop. `Layout next` / `Layout prev` are wired to the layout icon in the bars; bind them in
  `sxhkdrc` if you want keys for it. Credit for the original script goes to
  [justaguylinux](https://codeberg.org/justaguylinux/).
- **Multi-monitor** — up to four displays configured on start; reload BSPWM with `super + alt + r` after
  plugging one in.
- **Laptop power profiles** — on a machine with a battery, a periodic check switches to `performance`
  while plugged in and `power-saver` on battery, and notifies only when the profile actually changes. A
  second check warns once at 15% and once at 5% per discharge, so the screen never dies silently.
- **Power button** — opens the same menu as `ctrl` + `alt` + `p` instead of hard-powering off:
  elogind is told to ignore the key (`HandlePowerKey=ignore`) and sxhkd opens the menu.
- **Laptop hardware** — closing the lid suspends on battery and AC, `xss-lock` runs the i3lock screen
  on idle and before sleep, and the last brightness comes back at login. The locker blurs the current
  wallpaper and bakes a soft dark card behind the clock and prompts, so the light text stays readable
  on any wallpaper instead of relying on the rice's colours. Lid rules and power
  profiles only apply when the machine actually has a battery. Click the battery in the bar to pick a
  power profile: the choice is a temporary override and the automatic charger rule resumes as soon as
  you plug or unplug.
- **Five wallpaper engines**, chosen per theme: `Random`, `CustomDir`, `Default`, `Animated` (mp4/mkv/gif
  via xwinwrap) and `Slideshow`.
- **RiceEditor** — a small app for the current theme's visual options (borders, shadows, blur, opacity,
  animations, wallpaper engine) so you do not have to edit bash to change a corner radius.
- **Scratchpad** — `ctrl + t` drops a terminal over whatever you are doing and puts it away again.
- **Rofi applets** — app launcher, theme/rice selector, bar selector, wallpaper selector, network
  manager, album downloader (`albumdown`), bluetooth, clipboard history, emoji picker, screenshot,
  power menu, Android MTP mount, password manager (`pass`), tab switcher and launcher style selector.
- **Keyboard layout with real variants** — `ctrl + alt + k` offers US, Latin American and European
  layouts including the international variants with dead keys and AltGr symbols. The choice is saved and
  re-applied on login, not lost at logout.
- **Theming modules** for picom, bspwm, polybar, wallpaper, GTK 3, dunst, rofi, kitty, jgmenu,
  geany, i3lock-color, mpv and zathura. The cava module ships disabled; the module loader in
  `config/bspwm/config/modules` takes care of the rest.
- **Zsh** without a plugin manager: completion, syntax highlighting, history substring search and fzf-tab
  previews.
- **fastfetch, on demand.** One Artix-branded theme in `config/fastfetch/config.jsonc`, adapted from
  [sofijacom/dotfiles-fastfetch](https://github.com/sofijacom/dotfiles-fastfetch) (MIT, license kept in
  `LICENSES/fastfetch-sofijacom`). Its photo/ASCII logos are replaced by fastfetch's built-in
  `artix_small` logo. The `fetch` applet in the bar opens it in a floating terminal, and it stays out of
  the way on shell startup unless RiceEditor's "System info on Terminal" switch turns it on.

| Power menu | Screenshot |
|:-:|:-:|
| ![Power menu](https://github.com/user-attachments/assets/05107f74-e137-41c0-9132-31d9c4fa0bb4) | ![Screenshot](https://github.com/user-attachments/assets/c5680b39-9aba-41e5-a781-7f23f7f8e336) |

| Network manager | Clipboard |
|:-:|:-:|
| ![Network manager](https://github.com/user-attachments/assets/f7d1c404-c2e8-43c0-ad5e-6b052e3918c3) | ![Clipboard](https://github.com/user-attachments/assets/889d2ccf-beff-402d-8804-6d82c5638860) |

## Keybindings

Applications live on `ctrl + alt`, window and workspace management on `super`, session control on
`super + alt`, and `alt + key` applies to the focused window.

| Keys | Action |
| :-------------------: | :---------------------------------------------------------------: |
| `ctrl` + `alt` + `t`<br>`ctrl` + `alt` + `shift` + `t` | Open a terminal<br>Open a floating terminal. |
| `alt` + `space` | App launcher. |
| `super` + `space` | Theme (rice) selector. |
| `super` + `alt` + `space` | Bar selector. |
| `ctrl` + `alt` + `w`<br>`ctrl` + `alt` + `e`<br>`ctrl` + `alt` + `f`<br>`ctrl` + `alt` + `m`<br>`ctrl` + `alt` + `d` | Browser<br>File manager<br>Editor<br>Music player<br>Album downloader |
| `ctrl` + `alt` + `s` | Takes a screenshot. |
| `super` + `e` | Emoji picker (copies the choice to the clipboard). |
| `ctrl` + `alt` + `p` | Power menu. |
| `ctrl` + `alt` + `l` | Lock the screen. |
| `super` + `w` | Wallpaper selector. |
| `super` + `alt` + `h`<br>`super` + `alt` + `u` | Hide bar<br>Unhide bar |
| `alt` + `{plus,minus,0}` | Transparency of the focused window. |
| `alt` + `F4`<br>`alt` + `shift` + `F4` | Close the focused window<br>Force kill the focused window |
| `super` + `alt` + `r`<br>`super` + `alt` + `shift` + `r` | Restart bspwm<br>Soft reload (daemons, bar, wallpaper) |
| `super` + `Escape` | Reload the keybinds. |
| `alt` + `F1` | Keybind cheatsheet |

Desktop switching, focus, resize, send-to-desktop and the multi-window chains are all in
`config/bspwm/config/sxhkdrc`; the cheatsheet is generated from that file, so it always matches what is
installed.

## Installation

> [!NOTE]
> Artix Linux with runit only. Not OpenRC, not dinit, definitely not systemd. The installer assumes a
> working install and a login manager; if no display manager is enabled, it sets up LightDM for you. It
> builds paru and the AUR packages from source, and starts PipeWire, MPD and the three periodic jobs
> from `bspwmrc` since runit has no user services. It also installs the unglamorous stuff: SOF audio
> firmware, CPU microcode, chrony, a screen locker and VAAPI drivers when it finds Intel graphics.

Read [`RiceInstaller`](RiceInstaller) before running it — it is a shell script, not a black box.

```sh
git clone https://github.com/Karataso/dotfiles ~/dotfiles
chmod +x ~/dotfiles/RiceInstaller
~/dotfiles/RiceInstaller
```

The installer:

1. adds the gh0stzk repository,
2. installs the package lists in `RiceInstaller` (`deps_official`, `deps_gh0stzk`, `deps_aur`,
   `deps_artix_aur`) — `--needed`, so anything already present is skipped — plus the runit service
   packages, `chrony`, the microcode for your CPU, and `power-profiles-daemon` on laptops. `xss-lock`
   is built from upstream 0.4.0 with the base-devel toolchain, because Artix has no package for it and
   the AUR builds still depend on systemd (0.4.0 only needs GLib/GDBus). Intel graphics get the VAAPI
   driver, AMD uses the one in mesa. The packages Artix does not carry (`deps_artix_aur`) come from the
   AUR instead,
3. asks which optional apps to install (Geany, Bluetooth), none of them by default. Firefox is
   already in the package list and is configured for dark mode with the built-in Gray theme,
4. backs up existing configs to `~/.RiceBackup/<timestamp>` (optional, asked),
5. copies `config/*` into `~/.config` and sets up the session, the greeter (on VT1, so the runit
   gettys start at tty2; enabled for next boot, but parked with a runit `down` file so it does not grab
   the console mid-install), MPD, PipeWire and NetworkManager,
6. changes your login shell to zsh (through `sudo chsh`),
7. asks about two extras, both off unless you say yes: OnlyOffice, and theming the GRUB boot menu
   with [Vimix](https://github.com/kalax2/grub2-theme-vimix) (it writes `/etc/default/grub`, keeping a
   `.bak`, then runs `grub-mkconfig`),
8. offers a reboot.

Any package that fails twice is listed in `~/missing_apps.txt`.

### Bare Artix

[`ArtixInstaller`](ArtixInstaller) builds the minimal runit system i test on: one ext4 root, GRUB, a
wheel user, NetworkManager, chrony and an optional swap file, nothing else. It also installs CPU
microcode and the SOF audio firmware, and on a laptop it makes the lid suspend on AC as well as battery.
On bare metal it detects the GPU/network hardware and only offers the matching firmware splits (or
all/none); VMs get none. Run it as root from the Artix **runit** live ISO after connecting to the
network. it wipes the disk you pick, so dont pick the wrong one.

It asks for a swap file size in gigabytes: press enter and it uses your RAM size, type `0` and it skips
swap. suspend works through elogind without swap; hibernation is not configured.

```sh
curl -O https://raw.githubusercontent.com/Karataso/dotfiles/main/ArtixInstaller
sh ArtixInstaller
```

Reboot, log in as the user you created, then clone this repo and run `RiceInstaller` as shown above.

> [!IMPORTANT]
> These are tuned for **1600x900 at 96 DPI on one monitor**. On other resolutions or DPI you will want to
> adjust bar heights, fonts and paddings in the rice's `theme-config.bash`.
>
> In a VM, switch picom's backend from `glx` to `xrender` before rebooting if the session will not paint.

## Credits

- Upstream: [gh0stzk/dotfiles](https://github.com/gh0stzk/dotfiles) by gh0stzk — the rices, bars, scripts
  and theming modules started there, under GPL-3.0. The wiki linked from upstream still describes most of
  this tree.
- Layouts and the rofi cheatsheet: [justaguylinux](https://codeberg.org/justaguylinux/bspwm-setup).
- fastfetch theme: [sofijacom/dotfiles-fastfetch](https://github.com/sofijacom/dotfiles-fastfetch),
  MIT licensed. The layout is kept; its image/ASCII logos are removed and fastfetch's built-in
  `artix_small` logo is used instead.
- GRUB theme: [grub2-theme-vimix](https://github.com/kalax2/grub2-theme-vimix) by vinceliuice, packaged
  by kalax2. Optional, and only copied into `/boot/grub/themes` when you ask for it.
- Wallpaper art belongs to the artists who drew it. The walls kept here come from the upstream
  collection; the credit for each piece is the artist's, not this repository's. If you redistribute a
  wallpaper, keep its artist credit with it. Nothing here is licensed as clip art, and no anime art is
  included.

## License

GPL-3.0, as upstream. See [LICENSE](LICENSE).
