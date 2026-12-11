// ─────────────────────────────────────────────────────────────
//  Softwarearchitektur (Softwaresubsysteme) im einheitlichen Diagramm-Stil
//  (Claude, 04.12.2026). Quelle: pren-software (Branch «develop»), README und docs/concepts/architecture.md.
//  Wird in «chapters/loesungskonzept.typ» per #include eingebunden.
// ─────────────────────────────────────────────────────────────
#import "../../../library/diagramme.typ": *

#box(width: 15.6cm, height: 10.5cm, {
  // Raspberry Pi: Rahmen
  place(dx: 3.4cm, dy: 0cm, rect(width: 8.6cm, height: 5.0cm, radius: 3pt, stroke: (paint: stil.linie, thickness: 0.6pt, dash: "dashed")))
  place(dx: 3.6cm, dy: 0.12cm, text(size: 7.5pt, fill: stil.label)[Raspberry Pi 4 (Python)])

  // Eingänge
  block-at(0, 0.8, 2.6, 0.8, [Pi Camera Module 3])
  block-at(0, 2.6, 2.6, 0.8, [USB-Mikrofon])

  // Erkennung
  block-at(3.6, 0.5, 2.9, 1.4, art: "extern", [dog-perception], untertitel: [YOLO26n (NCNN), MediaPipe Hand Landmarker])
  block-at(3.6, 2.4, 2.9, 1.2, art: "extern", [dog-recorder], untertitel: [Vosk (deutsch)])
  pfeil-h(2.6, 3.6, 1.2, label: [Bilder])
  pfeil-h(2.6, 3.6, 3.0, label: [Audio])

  // dog-core
  block-at(8.6, 0.5, 3.1, 3.1, art: "rechner", [dog-core], untertitel: [Zustandsautomat, Suche, Odometrie, Ausgabe, UART])
  pfeil-h(6.5, 8.6, 1.2, label: [Erkennungen])
  pfeil-h(6.5, 8.6, 3.0, label: [Wörter])

  // Ausgabe Pi
  block-at(13.0, 0.8, 2.6, 0.8, art: "aktor", [Lautsprecher])
  block-at(13.0, 2.6, 2.6, 0.8, art: "aktor", [LED-Matrix])
  pfeil-h(11.7, 13.0, 1.2, label: [USB])
  pfeil-h(11.7, 13.0, 3.0, label: [I2C])

  // UART
  pfeil-v(10.15, 3.6, 6.2, label: [UART, JSON-Zeilen], beide: true)

  // Pico
  block-at(8.6, 6.2, 3.1, 1.6, art: "rechner", [Pico-Firmware (C)], untertitel: [PI-Drehzahlregler, Servo-PWM, Sensoren, Not-Aus])
  block-at(13.0, 6.2, 2.6, 0.7, art: "aktor", [Radmotoren])
  block-at(13.0, 7.1, 2.6, 0.7, art: "aktor", [Servos])
  pfeil-h(11.7, 13.0, 6.55)
  pfeil-h(11.7, 13.0, 7.45)
  block-at(3.6, 6.2, 2.9, 1.6, [Encoder, Ultraschall, Taster, Not-Aus])
  pfeil-h(6.5, 8.6, 7.0, label: [GPIO, I2C])

  // Simulator als Alternative
  block-at(3.6, 8.3, 8.1, 1.0, art: "extern", gestrichelt: true, [Simulator (Laptop)], untertitel: [Sim-Host mit MuJoCo, Pico-Emulator und gerenderter Kamera; Viewer im Browser])
  place(dx: 3.6cm, dy: 9.4cm, text(size: 7pt, fill: stil.label)[ersetzt im Simulator Pico, Sensoren und Aktoren; dog-core bleibt unverändert])

  place(dx: 0cm, dy: 10.0cm, legende(("rechner", "Steuerung"), ("extern", "Software-Modul / Simulator"), ("sensor", "Eingang"), ("aktor", "Ausgang")))
})
