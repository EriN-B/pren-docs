// ─────────────────────────────────────────────────────────────
//  Systemdiagramm (Blockschema Elektronik), nativ in Typst im einheitlichen Diagramm-Stil
//  Vorlage: «Systemdiagramm_v3.png» (OneDrive, Abgaben/Schlussdokumentation, 25.11.2026)
//  Schreibweisen und optionale Sensoren gemäss Pinbelegung V2 bereinigt.
//  Wird in «chapters/loesungskonzept.typ» per #include eingebunden.
// ─────────────────────────────────────────────────────────────
#import "../../../library/diagramme.typ": *

#let sx = 0.0 // Spalte Sensoren
#let cx = 6.2 // Spalte Rechner
#let ax = 12.6 // Spalte Aktoren
#let bs = 3.0 // Breite Sensor-/Aktorblock
#let bc = 3.4 // Breite Rechnerblock
#let hb = 0.75 // Höhe Sensor-/Aktorblock

#let zeile(i) = 3.5 + i * 1.1
#let mitte(i) = zeile(i) + hb / 2

#box(width: 15.6cm, height: 13.1cm, {
  // ── Raspberry Pi 4 ──
  block-at(cx, 0, bc, 2.3, art: "rechner", [Raspberry Pi 4#text(weight: "regular")[:]],
    untertitel: [Objekt-, Gesten-, Spracherkennung, Audio-Ausgabe, LED-Matrix, Ablauflogik])
  block-at(sx, 0.15, bs, hb, [Kamera-Modul])
  block-at(sx, 1.35, bs, hb, [USB-Mikrofon])
  block-at(ax, 0.15, bs, hb, art: "aktor", [USB-Lautsprecher])
  block-at(ax, 1.35, bs, hb, art: "aktor", [LED-Matrix])
  pfeil-h(sx + bs, cx, 0.15 + hb / 2, label: [CSI (Flachbandkabel)])
  pfeil-h(sx + bs, cx, 1.35 + hb / 2, label: [USB])
  pfeil-h(cx + bc, ax, 0.15 + hb / 2, label: [USB])
  pfeil-h(cx + bc, ax, 1.35 + hb / 2, label: [I2C])

  // ── UART ──
  pfeil-v(cx + bc / 2, 2.3, 3.3, label: [UART], beide: true)

  // ── Raspberry Pi Pico 2 ──
  block-at(cx, 3.3, bc, 9.0, art: "rechner", [Raspberry Pi Pico 2#text(weight: "regular")[:]],
    untertitel: [Motorsteuerung, IMU (opt.), Ultraschallsensor, Akkuüberwachung])

  let sensoren = (
    ([IMU (optional)], [I2C]),
    ([Ultraschallsensor], [2x GPIO]),
    ([Stromsensor (optional)], [I2C]),
    ([Encoder links], [2x GPIO A/B]),
    ([Encoder rechts], [2x GPIO A/B]),
    ([Not-Aus (Überwachung)], [1x GPIO]),
    ([Taster], [1x GPIO]),
    ([Hauptschalter], [1x GPIO]),
  )
  for (i, (name, sig)) in sensoren.enumerate() {
    block-at(sx, zeile(i), bs, hb, name)
    pfeil-h(sx + bs, cx, mitte(i), label: sig)
  }

  let aktoren = (
    ([Servo Beine 4x], [4x GPIO (PWM)]),
    ([Servo Kopf], [1x GPIO (PWM)]),
    ([Servo Schwanz], [1x GPIO (PWM)]),
    ([H-Brücke Motortreiber], [4x GPIO]),
  )
  for (i, (name, sig)) in aktoren.enumerate() {
    block-at(ax, zeile(i), bs, hb, art: "aktor", name)
    pfeil-h(cx + bc, ax, mitte(i), label: sig)
  }

  // ── Legende (neu, nicht im Original) ──
  place(dx: 0cm, dy: 12.65cm, legende(
    ("rechner", "Rechner"), ("sensor", "Sensor / Eingang"), ("aktor", "Aktor / Ausgabe"),
  ))
})
