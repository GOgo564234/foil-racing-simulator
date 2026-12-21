// Foil Racing Simulator – Swift-App für Mac, iPhone und iPad.
// Die App selbst ist in Swift geschrieben; das eigentliche Spiel (Physik und 3D-Grafik) ist die Datei
// index.html mit three.min.js, die unverändert in einer eingebauten Web-Ansicht (WKWebView) läuft.

import SwiftUI

@main
struct FoilRacingApp: App {
    var body: some Scene {
        WindowGroup {
            GameView()
                .ignoresSafeArea()
                #if os(macOS)
                .frame(minWidth: 800, minHeight: 500)
                #else
                .statusBarHidden(true)
                .persistentSystemOverlays(.hidden)
                #endif
        }
        #if os(macOS)
        .defaultSize(width: 1280, height: 800)
        .commands {
            CommandGroup(replacing: .newItem) { }   // kein „Neues Fenster“: ein Spiel reicht
        }
        #endif
    }
}
