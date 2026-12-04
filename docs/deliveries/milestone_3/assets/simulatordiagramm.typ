// ─────────────────────────────────────────────────────────────
//  Simulator-Architektur (Blockschema), nativ in Typst im einheitlichen Diagramm-Stil
//  Grundlage: pren-software, Branch «develop», docs/simulator/index.md (Abschnitt
//  «How it fits together», Stand 28.11.2026).
//  Wird in «chapters/loesungskonzept.typ» per #include eingebunden.
// ─────────────────────────────────────────────────────────────
#import "../../../library/diagramme.typ": *

#let ax = 0.0 // Spalte Laptop / Browser
#let bx = 5.7 // Spalte dog-core / SimCamera
#let cx = 11.2 // Spalte Pico-Emulator / MuJoCo
#let ba = 3.0 // Breite Spalte A
#let bb = 3.6 // Breite Spalte B
#let bc = 3.8 // Breite Spalte C

#box(width: 15.6cm, height: 5.3cm, {
  // ── Zeile 1 ──
  block-at(ax, 0.1, ba, 1.0, art: "extern", [Laptop],
    untertitel: [Webcam und Mikrofon])
  block-at(bx, 0, bb, 1.6, art: "rechner", [dog-core],
    untertitel: [Ablauflogik und Erkennung, unverändert])
  block-at(cx, 0, bc, 1.6, [Pico-Emulator],
    untertitel: [verhält sich wie die Firmware des Pico 2])

  pfeil-h(ax + ba, bx, 0.6, label: [Gesten, Sprache])
  pfeil-h(bx + bb, cx, 0.8, label: [UART-JSON], beide: true)

  // ── Zeile 2 ──
  block-at(bx, 2.6, bb, 0.9, [SimCamera], untertitel: [Hundekamera 640 × 480])
  block-at(cx, 2.6, bc, 1.7, [MuJoCo-Welt],
    untertitel: [Robotermodell aus CAD, Spielfeld, Knochen, Person])
  block-at(ax, 3.45, ba, 1.1, art: "extern", [Browser-Viewer], untertitel: [three.js, zeichnet nur])

  pfeil-v(bx + bb / 2, 2.6, 1.6, label: [Kamerabilder])
  pfeil-v(cx + 0.7, 1.6, 2.6, label: [Sollwerte / Sensorwerte], beide: true)
  pfeil-h(cx, bx + bb, 3.05, label: [Rendering])
  pfeil-h(cx, ax + ba, 4.0, label: [WebSocket: Zustand 30 Hz / Bedienung], beide: true)

  place(dx: 0cm, dy: 4.9cm, legende(
    ("rechner", "Gleicher Code wie auf dem Roboter"),
    ("sensor", "Sim-Host (Python, ersetzt die Hardware)"),
    ("extern", "Laptop und Browser"),
  ))
})
