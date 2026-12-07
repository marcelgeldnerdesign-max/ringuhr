# Ringuhr

Eine Uhr ohne Zeiger: Hier dreht sich das Ziffernblatt. Drei Ringe zeigen die Zeit, außen die Stunden, in der Mitte die Minuten und innen die Sekunden. Die aktuelle Uhrzeit steht immer oben. Ganz in der Mitte rennt ein Hamster in seinem Laufrad.

## Ausprobieren

Einfach die Webadresse dieses Projekts öffnen (GitHub Pages), oder `index.html` herunterladen und im Browser öffnen. Es muss nichts installiert werden, die Uhr ist eine einzige HTML-Datei.

## Als App auf dem Mac

**[Ringuhr.dmg herunterladen](https://github.com/marcelgeldnerdesign-max/ringuhr/releases/latest/download/Ringuhr.dmg)** (Apple Silicon und Intel, ab macOS 11, läuft offline)

1. `Ringuhr.dmg` öffnen und **Ringuhr** auf **Programme** ziehen.
2. Die App ist nicht bei Apple registriert, deshalb blockiert macOS sie beim ersten Start. So gibst du sie einmalig frei:
   - **macOS 15 (Sequoia) und neuer:** Ringuhr einmal öffnen und die Meldung mit „Fertig“ schließen. Dann **Systemeinstellungen > Datenschutz & Sicherheit**, nach unten scrollen und bei „Ringuhr wurde blockiert“ auf **Dennoch öffnen** klicken.
   - **macOS 14 und älter:** Im Programme-Ordner **Rechtsklick (oder Ctrl-Klick) auf Ringuhr > Öffnen**, dann im Dialog nochmals **Öffnen**.
3. Danach startet die Uhr ganz normal per Doppelklick. Das Dock-Symbol zeigt die aktuelle Uhrzeit.

Für Profis geht es auch im Terminal: `xattr -dr com.apple.quarantine /Applications/Ringuhr.app`

Ohne Download: Die Webadresse in Safari öffnen und **Ablage > Zum Dock hinzufügen** wählen.

## Dateien

- `index.html` – die komplette Uhr
- `mac/` – die Mac-App-Hülle (Swift und WebKit) und das Build-Skript
- `.github/workflows/mac-app.yml` – baut die App bei jeder Änderung und veröffentlicht sie als Release
