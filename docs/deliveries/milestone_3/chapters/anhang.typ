// ─────────────────────────────────────────────────────────────
//  Kapitel: Anhang
//  Wird in «doc.typ» per #include eingebunden.
//  (elektronischer Anhang als ZIP)
// ─────────────────────────────────────────────────────────────

= Anhang <kap-anhang>

// TODO: Inhalt des elektronischen Anhangs (Softwarearchitektur Simulator, Berechnungen, Zeichnungen/Schemas, Testprotokolle, Sitzungsprotokolle).

== Pinbelegung <kap-anhang-pinbelegung>

// ┌ Text aus «Pinbelegung_Pico_RP_V2.docx» (OneDrive Abgaben/Schlussdokumentation),
// │ Einleitung und Abschnitte 1–4; ersetzt die erste Fassung vom 25.11.2026.
// │ Wortlaut übernommen, nur Rechtschreibung und Grammatik korrigiert. Technisch angepasst:
// │ «(Tabelle unten)» als Verweis, Bildunterschriften wie im Original, Tabellenunterschriften
// │ neu (im Original keine; «PWM-Slices» war Zwischentitel). Die Farblegende unter der
// └ Pin-Tabelle («Sensor Aktor Raspberry Pi I2C UART») gehört zur Grafik und ist dort enthalten.

Auf Grundlage des Systemdiagramms (@fig-systemdiagramm) wurde in den folgenden grafischen Übersichten eine vorläufige Pinbelegung am Raspberry Pi und am Raspberry Pi Pico festgelegt. Dabei wurden alle Aktoren und Sensoren in die Grafiken einbezogen, auch solche, die optional verbaut werden.

=== Pico 2 – Pinout allgemein

// TODO(grafik-stil): Pinout-Grafik 1:1 übernommen (Fremdgrafik). Quelle angeben
//   (vermutlich Pico-2-Datenblatt, Raspberry Pi Ltd) oder im einheitlichen Stil nachzeichnen.
#figure(
  image("../assets/pinout-pico2-allgemein.png", width: 70%),
  caption: [Pinout des Raspberry Pi Pico 2 (Draufsicht, USB oben). Pin-Nummern = physische Pins 1–40.],
) <fig-pinout-pico2>

- *Logikpegel 3.3 V* an allen GPIO-Pins.
- *GND:* Pins 3, 8, 13, 18, 23, 28, 38 (AGND: Pin 33).
- *ADC:* GP26, GP27, GP28 (Pins 31, 32, 34) können als analoge Eingänge genutzt werden.

=== Pico 2 – Belegung

// TODO(grafik-stil): draw.io-Grafik 1:1 übernommen. Am Ende an den einheitlichen Stil
//   anpassen: Sensoren blau (#e8f0fb / #2563eb), Aktoren orange (#fdf1e3 / #b45309),
//   Raspberry Pi wie «Rechner» (#1f2937), Schrift Inter, Linien 0.8 pt #374151,
//   Legende wie in @fig-systemdiagramm (Werte: library/diagramme.typ).
#figure(
  image("../assets/pinbelegung-pico2.png", width: 90%),
  caption: [Vorläufige Pinbelegung des Pico 2.],
) <fig-pinbelegung-pico2>

#figure(
  table(
    columns: (1fr, auto, auto, auto),
    table.header([Funktion], [Pin (phys.)], [GPIO], [Signal]),
    [*Ultraschall Echo / Trig*], [1 / 2], [GP0 / GP1], [GPIO],
    [*Load-Switch*], [4], [GP2], [GPIO Ausgang],
    [*Taster*], [5], [GP3], [GPIO Eingang],
    [*Raspberry Pi TX / RX*], [6 / 7], [GP4 / GP5], [*UART1*],
    [*Encoder links A / B*], [9 / 10], [GP6 / GP7], [GPIO Eingang],
    [*Encoder rechts A / B*], [11 / 12], [GP8 / GP9], [GPIO Eingang],
    [*H-Brücke M1 / M2 (Richtung)*], [14 / 15], [GP10 / GP11], [GPIO Ausgang],
    [*H-Brücke E1 / E2 (Enable)*], [16 / 17], [GP12 / GP13], [PWM],
    [*Servo Kopf*], [19], [GP14], [PWM],
    [*Servo Schwanz*], [20], [GP15], [PWM],
    [*IMU SDA / SCL (optional)*], [21 / 22], [GP16 / GP17], [*I2C0*],
    [*Servo Beine (4×)*], [24 – 27], [GP18 – GP21], [PWM],
    [*Not-Aus (Überwachung)*], [29], [GP22], [GPIO Eingang],
    [*Stromsensor SDA / SCL (optional)*], [31 / 32], [GP26 / GP27], [*I2C1 (alternativ ADC)*],
    [*Hauptschalter*], [34], [GP28 (ADC2)], [ADC oder GPIO Eingang],
  ),
  caption: [Pico 2 – Belegung],
) <tab-pinbelegung-pico2>

=== Hinweise zum Pico 2

- *Ultraschallsensor (GP0 / GP1):* Diese Pins sind UART0. Zum Anschliessen des Ultraschallsensors muss die Debug Probe entfernt werden, da diese UART0 braucht.
- *Hauptschalter (GP28, Pin 34):* Der Pin ist als ADC konfigurierbar. Entweder wird die Spannung in der Versorgung eingelesen (ADC) oder der Schalter erhält einen Hilfskontakt (GPIO-Eingang).
- *Load-Switch (GP2, Pin 4):* GPIO-Ausgang. Nach Betätigen des Hauptschalters schaltet der Load-Switch Raspberry Pi und Pico ab.
- *UART zum Raspberry Pi (GP4 / GP5):* Alternativ ist die serielle Verbindung auch direkt über die USB-Schnittstelle möglich. Dann bleiben GP4 / GP5 frei.
- *IMU (I2C0, GP16 / GP17):* Optional, steht aber im Pinout.
- *Stromsensor (I2C1, GP26 SDA / GP27 SCL):* Optional. Der Stromsensor wird per I2C am Pico angeschlossen. Wird er nicht verbaut, wird dieser Pin als ADC (GP26 = ADC0 bzw. GP27 = ADC1) zur Überwachung der Akkuspannung konfiguriert.
- *H-Brücke:* E1 / E2 (GP12 / GP13) sind die Enable-Signale und werden per PWM angesteuert. M1 / M2 (GP10 / GP11) bestimmen die Richtung (GPIO).
- *PWM:* Jeder verwendete PWM-Kanal wird nur von einem Pin genutzt, die Aufteilung funktioniert (@tab-pwm-slices).

#figure(
  table(
    columns: (auto, 1fr, 1fr),
    table.header([Slice], [Kanal A], [Kanal B]),
    [*1*], [GP18 – Servo Bein 1], [GP19 – Servo Bein 2],
    [*2*], [GP20 – Servo Bein 3], [GP21 – Servo Bein 4],
    [*6*], [GP12 – H-Brücke E1], [GP13 – H-Brücke E2],
    [*7*], [GP14 – Servo Kopf], [GP15 – Servo Schwanz],
  ),
  caption: [PWM-Slices],
) <tab-pwm-slices>

=== Raspberry Pi 4 – Belegung

// TODO(grafik-stil): draw.io-Grafik 1:1 übernommen – wie @fig-pinbelegung-pico2 an den
//   einheitlichen Stil anpassen.
#figure(
  image("../assets/pinbelegung-raspberry-pi4.png", width: 95%),
  caption: [Vorläufige Pinbelegung des Raspberry Pi 4 (40-Pin-Header).],
) <fig-pinbelegung-pi4>

- *UART0 (GPIO14 TX, Pin 8 / GPIO15 RX, Pin 10):* Verbindung zum Pico (UART1, GP4 / GP5), TX und RX gekreuzt, GND gemeinsam.
- *LED-Matrix (I2C1, GPIO2 SDA, Pin 3 / GPIO3 SCL, Pin 5)*
- *USB:* Lautsprecher und Mikrofon werden an USB-Ports des Raspberry Pi angeschlossen.
- *Kamera:* über CSI-Flachbandkabel (kein Header-Pin).

== Testprotokolle <kap-anhang-testprotokolle>

// TODO: Testprotokolle als Dateien in den elektronischen Anhang (ZIP) legen und hier auflisten:
//   – Versuchsbericht Beinprüfstand, Jan Grisiger, 02.12.2026 (Hauptteil: @kap-test-beinpruefstand)
//   – Testbericht Motorenansteuerung über Mikrocontroller, WIP (Hauptteil: @kap-test-motoren)

// Grafik aus «Core und StateMachine.docx» bzw. «state_machine_uml.svg» (OneDrive
// Abgaben/Schlussdokumentation), 1:1 übernommen. Beschreibung: @kap-zustandsablauf.
#[
#set page(flipped: true)
== Zustandsdiagramm (UML) <kap-anhang-zustandsdiagramm>

#figure(
  image("../assets/zustandsdiagramm-uml.svg", width: 100%),
  caption: [Zustandsdiagramm der Ablaufsteuerung als UML (Ereignisnamen aus dem Code, Happy Path)],
) <fig-zustandsdiagramm-uml>
]
