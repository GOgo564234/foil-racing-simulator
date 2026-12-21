# Foil Racing Simulator – Swift-App (Mac, iPhone, iPad)

Die App ist in Swift geschrieben (SwiftUI + WKWebView). Das Spiel selbst (Physik, 3D-Grafik, Regeln) ist
`FoilRacing/index.html` mit `three.min.js` und läuft unverändert in der eingebauten Web-Ansicht – auch ohne Internet.

## Dateien

| Datei | Inhalt |
|---|---|
| `FoilRacing.xcodeproj` | Xcode-Projekt (braucht Xcode 16 oder neuer) |
| `FoilRacing/FoilRacingApp.swift` | App-Start, Fenstergröße, Vollbild auf dem iPhone |
| `FoilRacing/GameView.swift` | Web-Ansicht mit dem Spiel; Links öffnen im normalen Browser |
| `FoilRacing/index.html`, `three.min.js` | das Spiel |
| `FoilRacing/Assets.xcassets` | App-Symbol (Mac und iPhone) |
| `Werkzeuge/make-icons.swift` | zeichnet das App-Symbol neu (optional) |

## Auf dem Mac starten

1. `FoilRacing.xcodeproj` doppelklicken (öffnet Xcode).
2. Links auf **FoilRacing** (blaues Symbol) → Reiter **Signing & Capabilities** → bei **Team** deine Apple-ID wählen
   („Add an Account…“, falls noch keine da ist – eine kostenlose Apple-ID reicht).
3. Oben in der Leiste als Ziel **My Mac** wählen und auf ▶ (Run) klicken.
4. Fertige App behalten: *Product → Archive* → *Distribute App* → *Custom* → *Copy App* → in den Ordner „Programme“ legen.

## Auf iPhone oder iPad (z. B. bei deinen Eltern)

1. iPhone per Kabel anschließen, auf dem iPhone „Vertrauen“ tippen.
2. Auf dem iPhone: *Einstellungen → Datenschutz & Sicherheit → Entwicklermodus* einschalten (Neustart).
3. In Xcode oben das iPhone als Ziel wählen, ▶ klicken.
4. Beim ersten Start auf dem iPhone: *Einstellungen → Allgemein → VPN & Geräteverwaltung* → deine Apple-ID → „Vertrauen“.

Hinweis: Mit einer **kostenlosen** Apple-ID läuft die App auf dem iPhone **7 Tage**, danach einfach wieder per Kabel
aus Xcode starten. Mit dem bezahlten Apple-Entwicklerprogramm (99 €/Jahr) ein Jahr lang.

Meldet Xcode, die Bundle-ID sei schon vergeben: unter *Signing & Capabilities* bei **Bundle Identifier**
`de.familie.FoilRacing` z. B. in `de.deinname.FoilRacing` ändern.

## Neue Spielversion übernehmen

Neue `index.html` (und ggf. `three.min.js`) in den Ordner `FoilRacing` kopieren, dann in Xcode neu bauen.
