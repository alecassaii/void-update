# Void Update
Similar utility as [arch-update](https://github.com/Antiz96/arch-update) but for XBPS.




## What it is
This is a fast and reliable way to update all your XBPS packages. With a single utility you can:
- Update system
- Remove old and orphan packages
- Remove old kernels
- Reboot if a kernel updated




## Security
If `xbps` needs an update, first `void-update` upgrades the package manager, and then updates all the packages.




## Stand alone app or `fish` function
To install it, simply go in the project root and paste this commands:
```bash
make
sudo make install
```
The app should be inside `/usr/bin/` or `/usr/local/bin/`.
To uninstall use this command:
```bash
sudo make uninstall
```

Or you can choose not to install it and only use it as a fish shell function, just:
1. copy the file in the `fish/` directory
2. paste it in `~/.config/fish/functions/`
