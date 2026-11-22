# KibaOS Plymouth theme
Script-module theme: logo + raccoon fade in, square/dot/sparkle orbit above the raccoon,
smooth progress bar, LUKS password prompt support. Scales to any resolution (1080p reference).

Install (Arch): sudo ./install.sh
Test without rebooting: sudo plymouthd --debug --tty=/dev/tty1; sudo plymouth --show-splash; sleep 10; sudo plymouth quit
Kernel cmdline: quiet splash   |   mkinitcpio HOOKS: ... base udev plymouth ... (before encrypt)
