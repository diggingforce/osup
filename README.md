# osup

Update openSUSE packages, Flatpaks, and AppImages managed by Gear Lever or Hezkore's AppImage Installer.

## Install

```bash
make install
```

Or system-wide:

```bash
sudo make install PREFIX=/usr/local
```

Use `make link` to symlink from this directory instead, or `make uninstall` to remove.

## Usage

```bash
osup
osup -y
osup --dry-run
osup --no-zypper
osup --no-gearlever
osup --no-appimage-installer
osup --no-flatpak
```

Run `osup --help` for all options.
