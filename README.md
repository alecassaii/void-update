# Void Update
Since [arch-update](https://github.com/Antiz96/arch-update) i wanted a similar way to update my void install, now i can with `void-update`.




## What it is
This is a fast and reliable way to update all your xbps packages. With a single utility you can:
- Update system
- Remove old and orphan packages
- Remove old kernel
- Reboot recommendation if the kernel updated




## Security
If `xbps` needs an update first `void-update` upgrades the package manager, and then updates the rest.




## Stand alone app or `fish` function
To install it, simply go in the project root and paste this commands:
```bash
make
sudo make install
```
The app should be inside `/usr/bin/` or `/usr/local/bin/`

Or you can choose not to install it and only use it as a fish shell function, just:
1. copy the file in the `fish/` directory
2. paste it in `~/.config/fish/functions/`