// ─────────────────────────────────────────────────────────────
//  Systemdiagramm (Blockschema Elektronik), nativ in Typst im einheitlichen Diagramm-Stil
//  Vorlage: «Systemdiagramm_v3.png» (OneDrive, Abgaben/Schlussdokumentation, 25.11.2026)
//  Alle Beschriftungen 1:1 aus dem Original übernommen (Wortlaut und Schreibweise unverändert).
//  Neu ist nur die Darstellung (Farben, Schrift, Pfeile) und die Legende.
//  Wird in «chapters/loesungskonzept.typ» per #include eingebunden.
//
//  TODO(inhalt): Durch Verfassende prüfen (bewusst nicht geändert):
//    «PMW» statt «PWM» (Servo Kopf/Schwanz); «Led-control» beim Pico, obwohl die
//    LED-Matrix laut Pinbelegung am Raspberry Pi hängt; IMU laut Pinbelegung optional.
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
  block-at(cx, 0, bc, 2.3, art: "rechner", [RaspberryPi 4#text(weight: "regular")[:]],
    untertitel: [Objekt-, Gesten-, Spracherkennung, Audio-Ausgabe, Ablauflogik])
  block-at(sx, 0.15, bs, hb, [Kamera-Modul])
  block-at(sx, 1.35, bs, hb, [USB-Mikrofon])
  block-at(ax, 0.15, bs, hb, art: "aktor", [USB-Lautsprecher])
  block-at(ax, 1.35, bs, hb, art: "aktor", [Led-Matrix])
  pfeil-h(sx + bs, cx, 0.15 + hb / 2, label: [CSI (Flachbandkabel)])
  pfeil-h(sx + bs, cx, 1.35 + hb / 2, label: [USB])
  pfeil-h(cx + bc, ax, 0.15 + hb / 2, label: [USB])
  pfeil-h(cx + bc, ax, 1.35 + hb / 2, label: [I2C])

  // ── UART ──
  pfeil-v(cx + bc / 2, 2.3, 3.3, label: [UART], beide: true)

  // ── Raspberry Pi Pico 2 ──
  block-at(cx, 3.3, bc, 9.0, art: "rechner", [RaspberryPi Pico 2#text(weight: "regular")[:]],
    untertitel: [Motorsteuerung, Led-control, IMU, Ultraschallsensor, Akkuüberwachung])

  let sensoren = (
    ([IMU], [I2C]),
    ([Ultraschallsensor], [2x GPIO]),
    ([Stromsensor], [I2C]),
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
    ([Servo Beine 4x], [4x Gpio (PWM)]),
    ([Servo Kopf], [1x Gpio (PMW)]),
    ([Servo Schwanz], [1x Gpio (PMW)]),
    ([H-Brücke Motortreiber], [4x Gpio]),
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
