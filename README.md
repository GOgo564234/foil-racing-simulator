# Foil Racing Simulator

iQFOiL-Windsurf-Regatta im Browser: 40 Boote, 3-Minuten-Start, echte Kurse, Vorfahrtsregeln (10, 11, 12, 13, 22, 44) und Strafkringel.

## Spielen

Die Seite läuft über GitHub Pages. Nach dem ersten Öffnen funktioniert sie auch ohne Internet.

**Aufs Handy als App:**
- iPhone/iPad: Link in Safari öffnen → Teilen-Knopf → „Zum Home-Bildschirm“.
- Android: Link in Chrome öffnen → Menü ⋮ → „App installieren“ bzw. „Zum Startbildschirm hinzufügen“.

**Am Computer:** Link in Chrome oder Edge öffnen → in der Adressleiste auf das Installieren-Symbol klicken.

## Dateien

- `index.html` – das Spiel
- `three.min.js` – 3D-Grafik-Bibliothek three.js r128 (MIT-Lizenz, © three.js authors)
- `manifest.webmanifest`, `sw.js`, `icon-*.png`, `apple-touch-icon.png` – damit es als App installierbar ist und offline läuft

Physik und Werte sind vereinfachte Schätzwerte, keine Messdaten.

## Swift-App (Mac, iPhone, iPad)

Im Ordner `swift-app/` liegt ein Xcode-Projekt: eine echte Swift-App, in der das Spiel läuft.
Anleitung: [`swift-app/ANLEITUNG.md`](swift-app/ANLEITUNG.md)
