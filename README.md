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




## Easy install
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
