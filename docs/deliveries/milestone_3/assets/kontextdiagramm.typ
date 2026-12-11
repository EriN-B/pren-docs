// ─────────────────────────────────────────────────────────────
//  Kontextdiagramm des Roboterhunds im einheitlichen Diagramm-Stil
//  (Claude, 04.12.2026, auf Basis der Aufgabenstellung und des Lösungskonzepts)
//  Wird in «chapters/loesungskonzept.typ» per #include eingebunden.
// ─────────────────────────────────────────────────────────────
#import "../../../library/diagramme.typ": *

#box(width: 15.4cm, height: 7.4cm, {
  // Roboter
  block-at(5.9, 0.9, 3.6, 3.2, art: "rechner", [Roboterhund],
    untertitel: [Raspberry Pi 4, Pico 2, Kamera, Mikrofon, Antriebe, Ausgabe])

  // links: Personen
  block-at(0, 1.0, 3.6, 1.0, art: "extern", [Bedienperson], untertitel: [Interaktionsbereich r = 1.5 m])
  block-at(0, 3.0, 3.6, 1.0, art: "extern", [Team / Jury], untertitel: [Startfeld])
  pfeil-h(3.6, 5.9, 1.5, label: [Sprache, Gesten], beide: false)
  pfeil-h(5.9, 3.6, 1.95, label: none)
  place(dx: 3.6cm, dy: 2.05cm, box(width: 2.3cm, align(center, text(size: 7.5pt, fill: stil.label)[Ton, LED, Haltung])))
  pfeil-h(3.6, 5.9, 3.5, label: [Taster, Not-Aus])

  // rechts: Spielfeld
  block-at(11.8, 1.0, 3.6, 1.0, art: "extern", [Suchfeld mit Knochen], untertitel: [Kreissegment 30°, r = 5 m])
  block-at(11.8, 3.0, 3.6, 1.0, art: "extern", [Boden, Startfeld], untertitel: [Indoor, Tageslicht])
  pfeil-h(11.8, 9.5, 1.5, label: [Kamerabild])
  pfeil-h(9.5, 11.8, 3.5, label: [Fahren, Berühren])

  // unten: Entwicklung
  block-at(5.9, 5.6, 3.6, 1.0, art: "extern", [Laptop mit Simulator], untertitel: [nur Entwicklung], gestrichelt: true)
  pfeil-v(7.7, 5.6, 4.1, label: [UART-Protokoll (emuliert)], beide: true)

  place(dx: 0cm, dy: 6.9cm, legende(("rechner", "System"), ("extern", "Umgebung / Akteur")))
})
