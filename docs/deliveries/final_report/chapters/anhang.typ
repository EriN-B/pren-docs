// ─────────────────────────────────────────────────────────────
//  Kapitel: Anhang
//  Wird in «doc.typ» per #include eingebunden.
//  (elektronischer Anhang als ZIP)
// ─────────────────────────────────────────────────────────────

= Anhang <kap-anhang>

== Elektronischer Anhang (Übersicht) <kap-anhang-elektronisch>

Die vollständigen Arbeitsdateien, Excel-Tabellen, Messdaten und weiteren Unterlagen werden im elektronischen Anhang (ZIP-Archiv) abgegeben. @tab-anhang-dateien gibt eine Übersicht über die enthaltenen Dateien und ordnet sie den jeweiligen Kapiteln zu.

// TODO: Dateinamen vor der Abgabe mit dem finalen Inhalt des ZIP-Archivs abgleichen.
#figure(
  {
    set text(size: 9pt)
    set par(justify: false)
    table(
      columns: (1.3fr, 1.4fr, auto),
      align: left + top,
      table.header([Datei / Ordner], [Inhalt], [Verweis]),
      [`Projektplan_v1.xlsx`], [Detaillierter Zeitplan und Aufgaben pro Semesterwoche], [@kap-roadmap],
      [`Sprintplanung_v1.xlsx`], [Sprintplanung mit Aufgaben, Soll- und Ist-Stunden], [@kap-iterationen],
      [`Risikoanalyse.xlsx`], [Vollständige Risikoanalyse mit ALARP-Matrix], [@kap-risiken],
      [`Paarweiser-Vergleich-Nutzwertanalyse.xlsx`], [Paarweiser Vergleich und Nutzwertanalyse der Lösungsvarianten], [@kap-bewertung],
      [`Komponentenwahl_provisorisch.xlsx`], [Komponentenauswahl mit Daten, Links und Bestellstatus], [@kap-komponentenliste],
      [`Abschaetzung_Gewicht.xlsx`], [Detaillierte Gewichtsabschätzung aller Baugruppen], [@kap-anhang-gewicht],
      [`PREN-Budget.xlsx`], [Budget- und Kostenübersicht PREN1 und PREN2], [@kap-kosten],
      [Testprotokolle], [Versuchsbericht Beinprüfstand, Testbericht Motorenansteuerung], [@kap-anhang-testprotokolle],
      [Simulator & Trainingsdaten], [Repository `pren-software` (MkDocs-Doku, Prüfstand-Auswertungen)], [@kap-anhang-simulator, @kap-anhang-training],
    )
  },
  caption: [Übersicht der Excel-Tabellen und weiteren Dateien im elektronischen Anhang],
) <tab-anhang-dateien>

== Gewichtsabschätzung <kap-anhang-gewicht>

Die Gewichtsabschätzung für die Auslegung des Beinantriebs (@kap-test-bein-ausgangslage) wurde aus der Excel-Tabelle «Abschätzung Gewicht» (im elektronischen Anhang, @tab-anhang-dateien) abgeleitet. @tab-anhang-gewicht fasst die Massen nach Baugruppen zusammen.

// TODO: Bei Bedarf Einzelpositionen aus «Abschaetzung_Gewicht.xlsx» nachführen (insbesondere Umstellung
//       der Fahrmotoren auf DCGM-3865, ca. 177 g/Stk.).
#figure(
  {
    set text(size: 9pt)
    set par(justify: false)
    table(
      columns: (auto, 1fr, auto),
      align: (x, _) => if x == 2 { right + top } else { left + top },
      table.header([Baugruppe], [Bestandteile (gemäss Excel «Abschätzung Gewicht»)], [Masse]),
      [Kopf], [Kamera, 2 LED-Matrizen, Ultraschallsensor, Mikrofon, 3D-gedruckte Struktur (100 g)], [172 g],
      [Torso], [LiFePO4-Akku (630 g), 6 Servos (298 g), Raspberry Pi 4 (64 g), übrige Elektronik (33 g), 3D-gedruckte Struktur (300 g)], [1325 g],
      [*Zwischentotal Körper (Torso + Kopf)*], [*Masse, die von den vier Beinen angehoben wird*], [*1497 g*],
      [Beine], [2 Fahrmotoren mit Encoder (720 g), 3D-gedruckte Struktur (4 × 50 g)], [920 g],
      [*Gesamtmasse Roboter*], [], [*2417 g*],
    )
  },
  caption: [Gewichtsabschätzung nach Baugruppen (abgeleitet aus der Excel-Tabelle «Abschätzung Gewicht»)],
) <tab-anhang-gewicht>

== Pinbelegung <kap-anhang-pinbelegung>

// ┌ Text aus «Pinbelegung_Pico_RP_V2.docx» (OneDrive Abgaben/Schlussdokumentation),
// │ Einleitung und Abschnitte 1–4; ersetzt die erste Fassung vom 25.11.2026.
// │ Wortlaut übernommen, nur Rechtschreibung und Grammatik korrigiert. Technisch angepasst:
// │ «(Tabelle unten)» als Verweis, Bildunterschriften wie im Original, Tabellenunterschriften
// │ neu (im Original keine; «PWM-Slices» war Zwischentitel). Die Farblegende unter der
// └ Pin-Tabelle («Sensor Aktor Raspberry Pi I2C UART») gehört zur Grafik und ist dort enthalten.

Auf Grundlage des Systemdiagramms (@fig-systemdiagramm) wurde in den folgenden grafischen Übersichten eine vorläufige Pinbelegung am Raspberry Pi und am Raspberry Pi Pico festgelegt. Dabei wurden alle Aktoren und Sensoren in die Grafiken einbezogen, auch solche, die optional verbaut werden.

=== Pico 2 – Pinout allgemein

// TODO(grafik-stil): Pinout-Grafik 1:1 übernommen (Fremdgrafik). Am Ende ggf. im einheitlichen Stil nachzeichnen.
#figure(
  image("../assets/pinout-pico2-allgemein.png", width: 70%),
  caption: [Pinout des Raspberry Pi Pico 2 (Draufsicht, USB oben; Pin-Nummern = physische Pins 1–40) @rpi-pico2-docs],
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
- *Hauptschalter (GP28, Pin 34):* Der Pin ist als ADC konfigurierbar. Die Hardware ist für beide Varianten ausgelegt (Spannungsmessung über ADC oder Hilfskontakt über GPIO-Eingang); der Entscheid erfolgt in PREN2.
- *Load-Switch (GP2, Pin 4):* GPIO-Ausgang. Nach Betätigen des Hauptschalters schaltet der Load-Switch Raspberry Pi und Pico ab.
- *UART zum Raspberry Pi (GP4 / GP5):* Alternativ ist die serielle Verbindung auch direkt über die USB-Schnittstelle möglich. Dann bleiben GP4 / GP5 frei.
- *IMU (I2C0, GP16 / GP17):* Optional; die Hardware für den Anschluss auf dem PCB und am MCU wird jedoch bereitgestellt.
- *Stromsensor (I2C1, GP26 SDA / GP27 SCL):* Für die Akkuüberwachung wird die Hardware für beide Varianten verbaut (INA228-Stromsensor über I²C sowie Spannungsmessung über ADC an GP26/GP27); der Entscheid erfolgt in PREN2.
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
- *CSI:* Kamera (Raspberry Pi Camera Module 3 @rpi-cam3-product) über CSI-Flachbandkabel direkt am CSI-Anschluss des Raspberry Pi 4.
- *USB:* USB-Lautsprecher und USB-Mikrofon werden an USB-Ports des Raspberry Pi angeschlossen (2 von 4 USB-Ports belegt).

== Softwarearchitektur Simulator <kap-anhang-simulator>

// ┌ Entwurf (Claude, 04.12.2026), übersetzt und gekürzt aus der Simulator-Dokumentation in
// │ pren-software (Branch «develop»): docs/concepts/architecture.md, docs/simulator/index.md,
// │ pico-emulator.md, robot-model.md, core-integration.md, viewer.md, docs/adr/0001–0003.
// └ Die vollständige Dokumentation (MkDocs) liegt im Repository und gehört in den elektronischen Anhang.

Dieser Anhang beschreibt die Softwarearchitektur des Simulators. Die Übersicht steht im Lösungskonzept (@kap-simulator).

=== Ziele und Randbedingungen

- *Ein Gehirn, zwei Körper:* Ablauflogik und Erkennung werden einmal entwickelt und laufen im Simulator und auf dem Roboter. Was auf dem echten Roboter gilt, gehört in dog-core. Was Physik, Hardware oder Spielfeld ersetzt, gehört in den Simulator.
- *Nur Sensordaten:* dog-core erhält nur, was ein echter Sensor melden würde. Die Welt selbst, z. B. die wahre Position des Knochens, gelangt nie zu dog-core.
- *Testfunktionen nur im Simulator:* Reset, Platzieren von Objekten und Licht gibt es nur auf der Simulatorseite, damit der echte Roboter nicht von aussen steuerbar ist.
- *Randbedingungen:* ein bis zwei Entwickelnde, Python für dog-core und Sim-Host, Code und Bezeichner auf Englisch, Lauffähigkeit auf einem Laptop ohne GPU, erste Version auf Meilenstein 3.

=== Bausteine

@tab-anhang-sim-bausteine zeigt die Bausteine im Repository pren-software.

#figure(
  {
    set text(size: 9pt)
    table(
      columns: (auto, auto, 1fr),
      align: left,
      table.header([Baustein], [Ort im Repository], [Aufgabe]),
      [dog-core], [`apps/robot`], [Ablauflogik (Zustandsautomat mit python-statemachine @statemachine), Objekt-, Gesten- und Spracherkennung, UART-Kommunikation, Odometrie. Läuft auf dem Raspberry Pi und im Simulator.],
      [Sim-Host], [`apps/sim-host`], [MuJoCo-Welt, Pico-Emulator, virtueller serieller Port, gerenderte Kamera (SimCamera), Start von dog-core, WebSocket-Server, Werkzeuge für Trainingsdaten und Prüfstand],
      [Viewer], [`apps/dog-simulator`], [Darstellung im Browser (three.js, Vite, JavaScript mit JSDoc-Typen), Bedienung],
      [Protokoll], [`packages/dog-protocol`], [Definition der WebSocket-Nachrichten zwischen Sim-Host und Viewer],
    )
  },
  caption: [Bausteine des Simulators],
) <tab-anhang-sim-bausteine>

Der Sim-Host lädt dog-core aus einer eigenen Python-Umgebung, die ein Skript aus einem Git-Stand von dog-core erstellt. So bleibt dog-core unverändert, und der Sim-Host hängt nicht von den Bibliotheken der Erkennung ab.

=== Datenfluss

- *dog-core ↔ Pico-Emulator:* JSON-Zeilen über den virtuellen seriellen Port (115200 Baud 8N1 wie auf dem Roboter). Der Emulator sendet alle 50 ms die Telemetrie (Encoder, Richtung, Ultraschall, Taster). Fahrbefehle verfallen nach 0.5 s, wenn sie nicht erneuert werden, damit der Roboter anhält, wenn dog-core nicht mehr antwortet.
- *MuJoCo ↔ Pico-Emulator:* Der Emulator setzt Servo- und Radsollwerte im Modell und liest Encoder und IMU aus.
- *MuJoCo → SimCamera → dog-core:* Die Hundekamera wird mit 640 × 480 Pixeln und 30 Bildern pro Sekunde gerendert. Die Gestenerkennung von dog-core erhält stattdessen das Bild der Laptop-Webcam, da die gerenderte Welt keine Hände enthält.
- *Sim-Host ↔ Viewer:* WebSocket. Beim Verbinden sendet der Sim-Host die Szene (Form, Grösse und Farbe jedes Körpers, Dreiecke der CAD-Teile). Danach folgen rund 30-mal pro Sekunde die Posen, Gelenke, Sensorwerte, der Zustand von dog-core und die Erkennungen, dazu die neuen Logzeilen. Das Kamerabild von dog-core (15 Bilder/s) und das Webcam-Bild (10 Bilder/s) werden als JPEG übertragen. Der Viewer sendet Bedienbefehle zurück (Pico-Befehle, Platzieren, Not-Aus, Reset).

=== UART-Protokoll im Pico-Emulator

Der Emulator spricht wie dog-core noch das JSON-Protokoll aus Meilenstein 3: ein kompaktes JSON-Objekt pro Zeile mit den Befehlen `drive`, `rotate`, `stop`, den Haltungen, `brav`, `signal_found` und `head_tilt`. Die Umstellung beider Seiten auf das Binärprotokoll aus @kap-schnittstellen ist noch offen. Fehlerhafte Nachrichten werden protokolliert und ignoriert. Wo das Protokoll noch nichts festlegt, trifft der Emulator die Annahmen in @tab-anhang-sim-uart.

#figure(
  {
    set text(size: 9pt)
    table(
      columns: (auto, 1fr),
      align: left,
      table.header([Thema], [Annahme im Emulator]),
      [Vorzeichen], [Positive Werte bei `rotate`, Lenkwinkel und `heading_rad` drehen im Uhrzeigersinn, positives `head_tilt` neigt den Kopf nach unten],
      [Lenkwinkel], [Wie bei einem Fahrrad mit dem Abstand von Antriebsachse zu Stützrädern: Drehrate = Geschwindigkeit · tan(Winkel) / Radstand],
      [Drehen], [`rotate` mit 90°/s über die IMU, gegen Ende langsamer, fertig innerhalb von 2°],
      [Fahrbefehle], [`drive` verfällt nach 0.5 s ohne Erneuerung; dog-core erneuert alle 0.1 s],
      [Ultraschall], [`null`, wenn innerhalb von 4 m nichts gemessen wird],
      [Taster], [Der simulierte Roboter hat keinen, `search_button` ist immer `false`],
      [Not-Aus], [Bremst die Räder, wird aber nicht über UART gemeldet],
    )
  },
  caption: [Annahmen des Pico-Emulators zum UART-Protokoll],
) <tab-anhang-sim-uart>

Eine Telemetrienachricht des Emulators umfasst 138 bis rund 145 Byte, bei 20 Hz also höchstens rund 2.9 kB/s, etwa ein Viertel der Kapazität bei 115200 Baud. Ein Befehl umfasst rund 180 Byte; da dog-core `drive` alle 0.1 s erneuert, bleiben die Befehle unter 2 kB/s.

=== Robotermodell

Das Robotermodell ist im MJCF-Format von MuJoCo beschrieben (Achsen: x vorwärts, y links, z oben; Einheiten m, kg, rad). Die Beine stammen aus den CAD-Teilen des Beinprüfstands. Jedes Bein ist ein nahezu paralleles Viergelenk: Das Bein bleibt aufrecht, während der Servo den Rumpf hebt oder senkt (@fig-anhang-sim-bein). Zwischen «Auf» und «Platz» bewegt sich der Rumpf um 75 mm. Die Massen der CAD-Teile sind aus ihrem Volumen bei 1250 kg/m³ (3D-Druck, PLA angenommen) berechnet.

#figure(
  image("../assets/simulator-bein.png", width: 70%),
  caption: [Vorderes linkes Bein im Robotermodell in der Haltung «Auf» (links) und «Platz» (rechts)],
) <fig-anhang-sim-bein>
// TODO(grafik-stil): Grafik aus der Simulator-Doku 1:1 übernommen.

Noch angenommen und mit der Mechanikgruppe zu bestätigen sind: Abmessungen und Massen von Rumpf, Kopf und Schwanz, die Lage der Servowelle, die Zuordnung der Koppeln zu den Bohrungen, die Federaufhängung und -rate (600 N/m) sowie die genauen Masse der hinteren Omni-Wheels (im Modell 24 Rollen mit 8 mm Radius und ca. 16 mm Radbreite).

=== Architekturentscheide

@tab-simulator-entscheide listet die Entscheide zum Simulator.

#figure(
  {
    set text(size: 9pt)
    table(
      columns: (auto, 1fr, 1.3fr),
      align: left,
      table.header([Datum], [Entscheid], [Begründung]),
      [02.10.2026], [2D-Simulator in Python mit Webcam und Mikrofon des Laptops], [Wenig Aufwand, schnell lauffähig],
      [06.11.2026], [3D-Webanwendung statt 2D-Simulator; dog-core läuft als eigener Prozess], [Nur eine 3D-Szene zeigt, was die Kamera sieht; später als Live-Ansicht des Roboters nutzbar],
      [06.11.2026], [ManiSkill und ähnliche Lernsimulatoren verworfen], [Kein Browser, auf GPUs ausgelegt, decken wenig vom Bedarf ab],
      [19.11.2026], [MuJoCo im Sim-Host, Pico-Emulator hinter dem UART-Protokoll, Viewer mit three.js ohne React], [Servolasten, Federn, Kippen und Schlupf sichtbar; dog-core läuft unverändert; der Viewer zeichnet nur, React bringt dort keinen Mehrwert],
      [19.11.2026], [Dokumentation mit MkDocs im Software-Repository], [Dokumentation nahe am Code, Python-API automatisch generiert],
    )
  },
  caption: [Architekturentscheide zum Simulator],
) <tab-simulator-entscheide>

=== Bekannte Schwachstellen

- dog-core erstellt Kamera und seriellen Port selbst. Der Simulator ersetzt sie deshalb, indem er Namen im Startmodul von dog-core austauscht. Sauberer wäre, wenn dog-core seine Geräte von aussen erhält, mit der echten Hardware als Standard.
- Die gerenderte Kamera und die Webcam werden anhand des Thread-Namens der Gestenerkennung verteilt. Ändert dog-core diesen Namen, sieht die Gestenerkennung das gerenderte Bild.
- Ein Reset startet den ganzen Sim-Host neu (rund 5 s), da die Zustände von dog-core in eigenen Threads laufen und sich nicht von aussen zurücksetzen lassen.
- Der virtuelle Port hat keine Bandbreitengrenze und zeigt Engpässe der echten UART-Verbindung nicht.

=== Inbetriebnahme

Voraussetzungen sind uv (Python 3.12) und Node.js. Aus dem Hauptverzeichnis des Repositorys:

```sh
apps/sim-host/scripts/core-env.sh develop  # einmalig: Umgebung mit dog-core erstellen
.venv-core/bin/dog-sim --core              # Sim-Host mit dog-core starten
npm --prefix apps/dog-simulator install    # einmalig
npm --prefix apps/dog-simulator run dev    # Viewer starten, dann http://localhost:5173
```

Ohne `--core` startet der Simulator ohne dog-core und lässt sich mit den Tasten W, A, S, D und den Haltungs-Buttons von Hand steuern. Unter macOS braucht das startende Programm die Berechtigung für Kamera und Mikrofon.

// TODO: Kurz vor der Abgabe prüfen, ob «develop» seither neue Commits hat, und Hash nachführen.

Die mit diesem Bericht abgegebene Version entspricht dem Stand von pren-software auf Branch «develop», Commit `8cc93f1` (04.12.2026).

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

Die Konfusionsmatrix (@fig-training-konfusion) zeigt, welche tatsächliche Klasse (Spalte) als welche Klasse erkannt wurde (Zeile). Werte auf der Diagonalen sind richtige Erkennungen. Die Zeile «background» enthält übersehene Objekte, die Spalte «background» Boxen, zu denen kein Objekt gehört. Von den 74 Knochen wurden 73 erkannt und einer übersehen. Kein Knochen wurde als Person oder Schuh erkannt und umgekehrt. Die Einträge in der Spalte «background» entstehen, weil Ultralytics die Konfusionsmatrix standardmässig bei einer tiefen Konfidenzschwelle von 0.25 auswertet, während die in @kap-test-knochen-training angegebene Precision von 0.983 am F1-optimalen Schwellwert bestimmt wird. Die rechte Matrix zeigt dieselben Werte als Anteil pro tatsächlicher Klasse.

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

== Glossar und Abkürzungen <kap-anhang-glossar>

@tab-glossar erläutert die im Bericht verwendeten Fachbegriffe und Abkürzungen.

#figure(
  {
    set text(size: 8.5pt)
    set par(justify: false, leading: 0.5em)
    table(
      columns: (auto, 1fr),
      align: left + top,
      table.header([Begriff / Abkürzung], [Erklärung]),
      [*ADC*], [Analog-Digital-Wandler (Analog-to-Digital Converter) zum Einlesen analoger Spannungen am Mikrocontroller.],
      [*BMS*], [Batteriemanagementsystem; schützt Akkuzellen vor Überstrom, Kurzschluss, Über- und Unterspannung.],
      [*FOV*], [Sichtfeld (Field of View) einer Kamera, angegeben als diagonaler oder horizontaler Öffnungswinkel in Grad.],
      [*I²C*], [Serieller Zweidraht-Datenbus (Inter-Integrated Circuit) für Sensoren und Peripherie über kurze Distanzen.],
      [*IMU*], [Inertiale Messeinheit (Inertial Measurement Unit); erfasst Beschleunigung und Drehrate.],
      [*IoU*], [Intersection over Union; Mass für die Überlappung von vorhergesagter und tatsächlicher Bounding Box (0 bis 1).],
      [*LiFePO4 / LiPo*], [Lithium-Eisenphosphat- bzw. Lithium-Polymer-Akku; LiFePO4 ist eigensicherer und spannungsstabiler, aber schwerer.],
      [*mAP50 / mAP50–95*], [Mean Average Precision; Standardkennzahl der Objekterkennung bei IoU ≥ 0.50 bzw. gemittelt über 0.50 bis 0.95.],
      [*MediaPipe*], [Framework von Google zur Echtzeit-Erkennung von Hand-Landmarks (21 Schlüsselpunkte pro Hand) @mediapipe.],
      [*MuJoCo*], [Multi-Joint dynamics with Contact; Physik-Engine zur realistischen Simulation von Gelenken, Kontakten und Kräften @mujoco.],
      [*NCNN*], [Leichtgewichtiges Inferenz-Framework von Tencent, optimiert für neuronale Netze auf mobilen ARM-CPUs ohne GPU @tencent-ncnn.],
      [*Precision / Recall / F1*], [Precision = Anteil korrekter Erkennungen an allen Meldungen; Recall = Anteil gefundener Objekte an allen vorhandenen; F1 = harmonisches Mittel beider Werte.],
      [*PWM*], [Pulsweitenmodulation; zeitliches Tastverhältnis zur Ansteuerung von Servos und DC-Motoren.],
      [*Rerun*], [Open-Source-Werkzeug zur zeitlich synchronisierten Aufzeichnung und Wiedergabe multimodaler Datenströme (Kamera, Sensoren, Zustände) @rerun.],
      [*SLAM / V-SLAM*], [Simultaneous Localization and Mapping @slam-durrant-whyte; gleichzeitige Kartierung und Selbstlokalisierung, bei V-SLAM (Visual SLAM) ausschliesslich über Kamerabilder @vslam-taketomi.],
      [*UART*], [Universal Asynchronous Receiver/Transmitter; asynchrone serielle Schnittstelle zwischen Raspberry Pi und Pico.],
      [*UVC*], [USB Video Class; standardisiertes USB-Protokoll für treiberlosen Plug-and-Play-Betrieb von USB-Kameras.],
      [*Vosk*], [Offline-Spracherkennungsbibliothek für lokale Sprache-zu-Text-Umwandlung ohne Cloud-Verbindung @vosk.],
      [*YOLO / YOLOE*], [You Only Look Once; Familie schneller Objekterkennungsmodelle (YOLO26n @ultralytics-yolo26, Open-Vocabulary-Variante YOLOE-26n @ultralytics-yoloe).],
    )
  },
  caption: [Glossar und Abkürzungsverzeichnis],
) <tab-glossar>
