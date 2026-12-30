#!/bin/sh

echo "install the configs"
cp -R bat ~/.config/
cp -R ghostty ~/.config/
cp -R kitty ~/.config/
cp -R lsd ~/.config/
cp -R nvim ~/.config/
cp -R starship ~/.config/
cp -R yazi ~/.config/

echo "install kalendarac reminder pruning, disable its autostart"
mkdir -p ~/.local/bin ~/.config/systemd/user ~/.config/autostart
cp kalendarac-prune/org.kde.kalendarac.desktop ~/.config/autostart/
kwriteconfig6 --file kalendaracrc --group General --key Autostart false
cp kalendarac-prune/prune-kalendarac-reminders ~/.local/bin/
cp kalendarac-prune/prune-kalendarac-reminders.service kalendarac-prune/prune-kalendarac-reminders.timer ~/.config/systemd/user/
systemctl --user daemon-reload
systemctl --user enable --now prune-kalendarac-reminders.timer

echo "install puckpilot (SpaceMouse support, needs spacenavd from the AUR)"
git submodule update --init puckpilot
./puckpilot/install.sh
echo "...done!"

