// ─────────────────────────────────────────────────────────────
//  Kapitel: Anhang
//  Wird in «doc.typ» per #include eingebunden.
//  (elektronischer Anhang als ZIP)
// ─────────────────────────────────────────────────────────────

= Anhang <kap-anhang>

// TODO: Inhalt des elektronischen Anhangs (Softwarearchitektur Simulator, Berechnungen, Zeichnungen/Schemas, Testprotokolle, Sitzungsprotokolle).

== Pinbelegung <kap-anhang-pinbelegung>

// ┌ Text 1:1 aus «Pinbelegung_Pico_RP.docx» (OneDrive Abgaben/Schlussdokumentation,
// │ Stand 25.11.2026), Abschnitte 1–4. Einleitung steht in @kap-elektronik.
// │ Wortlaut nicht verändert. Technisch angepasst: «(Tabelle unten)» bleibt als Text,
// │ Bildunterschriften wie im Original, Tabellenunterschriften neu (im Original keine;
// │ «PWM-Slices» war Zwischentitel). Die Farblegende unter der Pin-Tabelle
// └ («Sensor Aktor Raspberry Pi I2C UART») gehört zur Grafik und ist dort enthalten.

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
    [*IMU SDA / SCL (optional)*], [19 / 20], [GP14 / GP15], [*I2C1*],
    [*Stromsensor SDA / SCL*], [21 / 22], [GP16 / GP17], [*I2C0*],
    [*Servo Beine (4×)*], [24 – 27], [GP18 – GP21], [PWM],
    [*Not-Aus (Überwachung)*], [29], [GP22], [GPIO Eingang],
    [*Servo Schwanz*], [31], [GP26], [PWM],
    [*Servo Kopf*], [32], [GP27], [PWM],
    [*Hauptschalter*], [34], [GP28 (ADC2)], [ADC oder GPIO Eingang],
  ),
  caption: [Pico 2 – Belegung],
) <tab-pinbelegung-pico2>

=== Hinweise zum Pico 2

- *Ultraschallsensor (GP0 / GP1):* Diese Pins sind UART0. Zum Anschliessen des Ultraschallsensors muss die Debug Probe entfernt werden, da diese UART0 braucht.
- *Hauptschalter (GP28, Pin 34):* Der Pin ist als ADC konfigurierbar. Entweder wird die Spannung in der Versorgung eingelesen (ADC) oder der Schalter erhält einen Hilfskontakt (GPIO-Eingang).
- *Load-Switch (GP2, Pin 4):* GPIO-Ausgang. Nach Betätigen des Hauptschalters schaltet der Load-Switch Raspberry Pi und Pico ab.
- *UART zum Raspberry Pi (GP4 / GP5):* Alternativ ist die serielle Verbindung auch direkt über die USB-Schnittstelle möglich. Dann bleiben GP4 / GP5 frei.
- *IMU (I2C1, GP14 / GP15):* Optional, steht aber im Pinout.
- *H-Brücke:* E1 / E2 (GP12 / GP13) sind die Enable-Signale und werden per PWM angesteuert. M1 / M2 (GP10 / GP11) bestimmen die Richtung (GPIO).
- *PWM:* Jeder verwendete PWM-Kanal wird nur von einem Pin genutzt, die Aufteilung funktioniert (Tabelle unten).

#figure(
  table(
    columns: (auto, 1fr, 1fr),
    table.header([Slice], [Kanal A], [Kanal B]),
    [*1*], [GP18 – Servo Bein 1], [GP19 – Servo Bein 2],
    [*2*], [GP20 – Servo Bein 3], [GP21 – Servo Bein 4],
    [*5*], [GP26 – Servo Schwanz], [GP27 – Servo Kopf],
    [*6*], [GP12 – H-Brücke E1], [GP13 – H-Brücke E2],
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
- *Kamera:* über CSI-Flachbandkabel.

== Training des Knochenerkennungsmodells <kap-anhang-training>

// Entwurf (Claude), zum Prüfen. Grafiken: Ultralytics-Ausgaben aus pren-software datasets/runs/sim-real-2,
// 1:1 übernommen (Achsen englisch). Hauptteil: @kap-test-knochen-training.

Dieser Abschnitt ergänzt den Testnachweis der Knochenerkennung (@kap-test-knochenerkennung) mit den Auswertungen, die beim Training des Modells entstanden sind. Alle Kennzahlen beziehen sich auf die 76 realen Validierungsbilder, die nicht im Training verwendet wurden.

=== Trainingsdaten

@fig-training-datensatz beschreibt die Trainingsdaten. Oben links ist die Anzahl Bounding Boxes pro Klasse dargestellt: Der Knochen ist mit 1074 Boxen deutlich häufiger vertreten als Personen (236) und Schuhe (217). Unten links ist die Lage der Boxmitte im Bild aufgetragen (x und y relativ zur Bildbreite bzw. -höhe), unten rechts die Grösse der Boxen. Die Knochen liegen über das ganze Bild verteilt, sind aber meist klein: Die häufigste Box ist nur 5 bis 10 % so breit wie das Bild. Oben rechts sind alle Boxen übereinandergelegt, was die Spannweite der Boxgrössen zeigt.

#figure(
  image("../assets/training-datensatz.jpg", width: 70%),
  caption: [Statistik der Trainingsdaten: Boxen pro Klasse, überlagerte Boxgrössen, Lage der Boxmitte und Boxgrösse relativ zum Bild],
) <fig-training-datensatz>

=== Trainingsverlauf

@fig-training-verlauf zeigt die Entwicklung über die 100 Epochen (x-Achse jeweils die Epoche). Die ersten drei Spalten zeigen die Verluste (Loss), also wie stark die Vorhersagen des Modells von den Beschriftungen abweichen: «box_loss» für die Lage der Box, «cls_loss» für die Klasse und «l1_loss» für die Genauigkeit der Boxkoordinaten. Die obere Zeile bezieht sich auf die Trainingsdaten, die untere auf die Validierungsdaten. Die beiden rechten Spalten zeigen Precision, Recall, mAP50 und mAP50-95 auf den Validierungsdaten.

Die Verluste sinken auf den Trainings- und Validierungsdaten gleichermassen. Würde das Modell die Trainingsbilder nur auswendig lernen (Overfitting), stiegen die Verluste auf den Validierungsdaten wieder an. Das ist nicht der Fall. mAP50 liegt dank der vortrainierten Gewichte bereits nach der ersten Epoche bei rund 0.75. Die strengere Kennzahl mAP50-95 steigt in den ersten rund 40 Epochen von 0.51 auf etwa 0.60 und bleibt danach bei rund 0.63.

#figure(
  image("../assets/training-verlauf.png", width: 100%),
  caption: [Trainingsverlauf: Verluste auf Trainingsdaten (oben) und Validierungsdaten (unten) sowie Kennzahlen auf den Validierungsdaten (rechts)],
) <fig-training-verlauf>

=== Precision und Recall

Die Precision-Recall-Kurve (@fig-training-pr) zeigt für jede Klasse, wie sich die Precision verändert, wenn durch Senken des Konfidenzschwellwerts mehr Objekte gefunden werden (höherer Recall). Ein ideales Modell hätte eine rechteckige Kurve mit Precision 1 bis Recall 1. Die Fläche unter der Kurve entspricht dem mAP50 (Zahl in der Legende). Die Kurve des Knochens ist nahezu rechteckig (mAP50 0.985). Bei Personen fällt die Precision ab einem Recall von etwa 0.5 deutlich ab.

#figure(
  image("../assets/training-pr-kurve.png", width: 80%),
  caption: [Precision-Recall-Kurve pro Klasse (Zahl in der Legende = mAP50)],
) <fig-training-pr>

@fig-training-p-r zeigt Precision und Recall getrennt in Abhängigkeit vom Konfidenzschwellwert. Mit steigendem Schwellwert steigt die Precision, weil nur noch sichere Boxen übrig bleiben, während der Recall sinkt, weil auch richtige Boxen verworfen werden. Der F1-Wert im Hauptteil (@fig-training-f1) fasst beide Kurven zusammen.

#figure(
  grid(
    columns: 2,
    gutter: 8pt,
    image("../assets/training-p-kurve.png", width: 100%),
    image("../assets/training-r-kurve.png", width: 100%),
  ),
  caption: [Precision (links) und Recall (rechts) in Abhängigkeit vom Konfidenzschwellwert],
) <fig-training-p-r>

=== Konfusionsmatrix

Die Konfusionsmatrix (@fig-training-konfusion) zeigt, welche tatsächliche Klasse (Spalte) als welche Klasse erkannt wurde (Zeile). Werte auf der Diagonalen sind richtige Erkennungen. Die Zeile «background» enthält übersehene Objekte, die Spalte «background» Boxen, zu denen kein Objekt gehört. Von den 74 Knochen wurden 73 erkannt und einer übersehen. Kein Knochen wurde als Person oder Schuh erkannt und umgekehrt. Die rechte Matrix zeigt dieselben Werte als Anteil pro tatsächlicher Klasse.
// TODO: Spalte «background» prüfen (25 Knochen-, 243 Personen-, 52 Schuh-Boxen ohne Objekt). Die Matrix
//   wird vermutlich mit einer tieferen Konfidenzschwelle als 0.30 erstellt und widerspricht sonst der
//   Precision von 0.983 für den Knochen. Klären, bevor die Werte im Text erwähnt werden.

#figure(
  grid(
    columns: 2,
    gutter: 8pt,
    image("../assets/training-konfusionsmatrix.png", width: 100%),
    image("../assets/training-konfusionsmatrix-normiert.png", width: 100%),
  ),
  caption: [Konfusionsmatrix, absolut (links) und normiert pro tatsächlicher Klasse (rechts); Zeilen: Vorhersage, Spalten: tatsächliche Klasse],
) <fig-training-konfusion>

== Testprotokolle <kap-anhang-testprotokolle>

// TODO: Testprotokolle (z. B. Versuchsbericht Beinprüfstand, Jan Grisiger, 26.11.2026 – im
//   Hauptteil: @kap-test-beinpruefstand) als Dateien in den elektronischen Anhang (ZIP) legen und hier auflisten.
