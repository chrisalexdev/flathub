# Paladium Games Launcher (Java)
## English
Flatpak definition for [Paladium Games Launcher](https://paladium-pvp.fr/)

Paladium Games Launcher is created by [PALADIUM](https://paladium-pvp.fr/)

Paladium Games Launcher is property of PALADIUM and [Recube](https://recube.gg/paladium).

Flatpak and FlatHub do not own Paladium Games Launcher.

All rights to Paladium Games Launcher are reserved to PALADIUM and WebNations SARL (Recube).

## Français
Empaquetage Flatpak pour le [Paladium Games Launcher](https://paladium-pvp.fr).

Paladium Games Launcher est développé par [PALADIUM](https://paladium-pvp.fr) et [Recube](https://recube.gg).

Paladium Games Launcher est la propriété de PALADIUM et de WebNations SARL (Recube).

Flatpak et Flathub ne sont pas affiliés à Paladium Games Launcher et n'en détiennent aucun droit.

Tous les droits relatifs à Paladium Games Launcher sont réservés à PALADIUM et WebNations SARL (Recube).

---


PALADIUM © 2026 Tous Droits Réservés

© 2026 Recube

# Known issues / FAQ
the server is on a very old version of miencraft (1.7) so a few libraries have problems
- "cant toggle fullscreen"

  this is also a problem with the official app image, fixable in dysplay settings or use linux native `alt + F12` or `alt + F11` or `Super + F`, do **NOT** use `F11` to toggle fullscreen, minecraft settings don't work
- "blackflicker / no sound when closing or trying to fullscreen"
  
  see above or disable adaptive synch in dysplay settings
- "Twitch Broadcasting Unavailable"
  
  this is normal and a deprecated feature since 2017
- cannot cahnge ressource pack
  
  a helper is present in the flatpak that is suppsoed to take care of the issue, if it doesnt work then go to `~/.var/app/fr.paladium_pvp.launcher/.paladium/games/paladium/resourcepacks` isntead, the issue is caused by the fact that it is a java hardcoded file

- "the minecraft instance is in the same window group as the launcher"

  yes
# Acknolegement
- [AppImage-to-Flatpak Template](https://github.com/boredsquirrel/Appimage-To-Flatpak)
- [unappimage](https://github.com/refi64/unappimage)
- [flatpak-toggle-icon](https://github.com/chrisalexdev/flatpak-toggle-icon)
- [chrisalexdev](https://github.com/chrisalexdev)
