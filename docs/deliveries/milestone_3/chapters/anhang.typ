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

- *dog-core ↔ Pico-Emulator:* JSON-Zeilen über den virtuellen seriellen Port (115200 Baud 8N1 wie auf dem Roboter). Der Emulator sendet Messwerte (Encoder, IMU, Ultraschall, Not-Aus). Fahrbefehle verfallen nach 0.5 s, wenn sie nicht erneuert werden, damit der Roboter anhält, wenn dog-core nicht mehr antwortet.
- *MuJoCo ↔ Pico-Emulator:* Der Emulator setzt Servo- und Radsollwerte im Modell und liest Encoder und IMU aus.
- *MuJoCo → SimCamera → dog-core:* Die Hundekamera wird mit 640 × 480 Pixeln und 30 Bildern pro Sekunde gerendert. Die Gestenerkennung von dog-core erhält stattdessen das Bild der Laptop-Webcam, da die gerenderte Welt keine Hände enthält.
- *Sim-Host ↔ Viewer:* WebSocket. Beim Verbinden sendet der Sim-Host die Szene (Form, Grösse und Farbe jedes Körpers, Dreiecke der CAD-Teile). Danach folgen rund 30-mal pro Sekunde die Posen, Gelenke, Sensorwerte, der Zustand von dog-core und die Erkennungen, dazu die neuen Logzeilen. Das Kamerabild von dog-core (15 Bilder/s) und das Webcam-Bild (10 Bilder/s) werden als JPEG übertragen. Der Viewer sendet Bedienbefehle zurück (Pico-Befehle, Platzieren, Not-Aus, Reset).

=== UART-Protokoll im Pico-Emulator

Der Emulator spricht zwei Protokolle auf demselben Port: das bisherige Protokoll, das dog-core verwendet, und einen Vorschlag nach der Schnittstellendefinition des Teams vom 13.11.2026. Damit kann dog-core schrittweise umgestellt werden. Fehlerhafte Nachrichten werden protokolliert und ignoriert. @tab-anhang-sim-uart zeigt die Unterschiede.

#figure(
  {
    set text(size: 9pt)
    table(
      columns: (auto, 1fr, 1fr),
      align: left,
      table.header([Thema], [Bisher (dog-core)], [Schnittstellendefinition (Vorschlag)]),
      [Fahren], [`drive` mit Geschwindigkeit in m/s und Lenkwinkel], [Sollgeschwindigkeit links und rechts in mm/s],
      [Drehen], [`rotate` um einen Winkel, der Pico regelt über die IMU], [der Raspberry Pi steuert über die beiden Radgeschwindigkeiten],
      [Haltung], [`auf`, `sitz`, `platz`, `vorderbeine_runter`], [`pose` mit STEHEN, SITZ, PLATZ, VORDERBEINE_RUNTER],
      [Messwerte], [Odometrie alle 50 ms: Wegstrecke links/rechts, Richtung], [Messpaket alle 20 ms: Encoder, Beschleunigung, Drehrate, Ultraschall, Servowinkel, Not-Aus],
    )
  },
  caption: [UART-Protokolle im Pico-Emulator],
) <tab-anhang-sim-uart>

Das vorgeschlagene Messpaket passt bei 115200 Baud nicht auf die Leitung (rund 350 Byte bei 50 Hz, also 17.5 kB/s gegenüber 11.5 kB/s). Abhilfe sind eine höhere Baudrate, ein binäres Format, kürzere Schlüssel oder eine tiefere Rate.

=== Robotermodell

Das Robotermodell ist im MJCF-Format von MuJoCo beschrieben (Achsen: x vorwärts, y links, z oben; Einheiten m, kg, rad). Die Beine stammen aus den CAD-Teilen des Beinprüfstands. Jedes Bein ist ein nahezu paralleles Viergelenk: Das Bein bleibt aufrecht, während der Servo den Rumpf hebt oder senkt (@fig-anhang-sim-bein). Zwischen «Auf» und «Platz» bewegt sich der Rumpf um 75 mm. Die Massen der CAD-Teile sind aus ihrem Volumen bei 1250 kg/m³ (3D-Druck, PLA angenommen) berechnet.

#figure(
  image("../assets/simulator-bein.png", width: 70%),
  caption: [Vorderes linkes Bein im Robotermodell in der Haltung «Auf» (links) und «Platz» (rechts)],
) <fig-anhang-sim-bein>
// TODO(grafik-stil): Grafik aus der Simulator-Doku 1:1 übernommen.

Noch angenommen und mit der Mechanikgruppe zu bestätigen sind: Abmessungen und Massen von Rumpf, Kopf und Schwanz, die Lage der Servowelle, die Zuordnung der Koppeln zu den Bohrungen, die Federaufhängung und -rate (600 N/m) sowie die hinteren Räder (im Modell reibungsfreie Kugeln).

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
apps/sim-host/scripts/core-env.sh          # einmalig: Umgebung mit dog-core erstellen
.venv-core/bin/dog-sim --core              # Sim-Host mit dog-core starten
npm --prefix apps/dog-simulator install    # einmalig
npm --prefix apps/dog-simulator run dev    # Viewer starten, dann http://localhost:5173
```

Ohne `--core` startet der Simulator ohne dog-core und lässt sich mit den Tasten W, A, S, D und den Haltungs-Buttons von Hand steuern. Unter macOS braucht das startende Programm die Berechtigung für Kamera und Mikrofon.

// TODO: Abgegebene Version festhalten: Commit-Hash bzw. Tag von pren-software (Branch «develop»).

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

- *dog-core ↔ Pico-Emulator:* JSON-Zeilen über den virtuellen seriellen Port (115200 Baud 8N1 wie auf dem Roboter). Der Emulator sendet Messwerte (Encoder, IMU, Ultraschall, Not-Aus). Fahrbefehle verfallen nach 0.5 s, wenn sie nicht erneuert werden, damit der Roboter anhält, wenn dog-core nicht mehr antwortet.
- *MuJoCo ↔ Pico-Emulator:* Der Emulator setzt Servo- und Radsollwerte im Modell und liest Encoder und IMU aus.
- *MuJoCo → SimCamera → dog-core:* Die Hundekamera wird mit 640 × 480 Pixeln und 30 Bildern pro Sekunde gerendert. Die Gestenerkennung von dog-core erhält stattdessen das Bild der Laptop-Webcam, da die gerenderte Welt keine Hände enthält.
- *Sim-Host ↔ Viewer:* WebSocket. Beim Verbinden sendet der Sim-Host die Szene (Form, Grösse und Farbe jedes Körpers, Dreiecke der CAD-Teile). Danach folgen rund 30-mal pro Sekunde die Posen, Gelenke, Sensorwerte, der Zustand von dog-core und die Erkennungen, dazu die neuen Logzeilen. Das Kamerabild von dog-core (15 Bilder/s) und das Webcam-Bild (10 Bilder/s) werden als JPEG übertragen. Der Viewer sendet Bedienbefehle zurück (Pico-Befehle, Platzieren, Not-Aus, Reset).

=== UART-Protokoll im Pico-Emulator

Der Emulator spricht zwei Protokolle auf demselben Port: das bisherige Protokoll, das dog-core verwendet, und einen Vorschlag nach der Schnittstellendefinition des Teams vom 13.11.2026. Damit kann dog-core schrittweise umgestellt werden. Fehlerhafte Nachrichten werden protokolliert und ignoriert. @tab-anhang-sim-uart zeigt die Unterschiede.

#figure(
  {
    set text(size: 9pt)
    table(
      columns: (auto, 1fr, 1fr),
      align: left,
      table.header([Thema], [Bisher (dog-core)], [Schnittstellendefinition (Vorschlag)]),
      [Fahren], [`drive` mit Geschwindigkeit in m/s und Lenkwinkel], [Sollgeschwindigkeit links und rechts in mm/s],
      [Drehen], [`rotate` um einen Winkel, der Pico regelt über die IMU], [der Raspberry Pi steuert über die beiden Radgeschwindigkeiten],
      [Haltung], [`auf`, `sitz`, `platz`, `vorderbeine_runter`], [`pose` mit STEHEN, SITZ, PLATZ, VORDERBEINE_RUNTER],
      [Messwerte], [Odometrie alle 50 ms: Wegstrecke links/rechts, Richtung], [Messpaket alle 20 ms: Encoder, Beschleunigung, Drehrate, Ultraschall, Servowinkel, Not-Aus],
    )
  },
  caption: [UART-Protokolle im Pico-Emulator],
) <tab-anhang-sim-uart>

Das vorgeschlagene Messpaket passt bei 115200 Baud nicht auf die Leitung (rund 350 Byte bei 50 Hz, also 17.5 kB/s gegenüber 11.5 kB/s). Abhilfe sind eine höhere Baudrate, ein binäres Format, kürzere Schlüssel oder eine tiefere Rate.

=== Robotermodell

Das Robotermodell ist im MJCF-Format von MuJoCo beschrieben (Achsen: x vorwärts, y links, z oben; Einheiten m, kg, rad). Die Beine stammen aus den CAD-Teilen des Beinprüfstands. Jedes Bein ist ein nahezu paralleles Viergelenk: Das Bein bleibt aufrecht, während der Servo den Rumpf hebt oder senkt (@fig-anhang-sim-bein). Zwischen «Auf» und «Platz» bewegt sich der Rumpf um 75 mm. Die Massen der CAD-Teile sind aus ihrem Volumen bei 1250 kg/m³ (3D-Druck, PLA angenommen) berechnet.

#figure(
  image("../assets/simulator-bein.png", width: 70%),
  caption: [Vorderes linkes Bein im Robotermodell in der Haltung «Auf» (links) und «Platz» (rechts)],
) <fig-anhang-sim-bein>
// TODO(grafik-stil): Grafik aus der Simulator-Doku 1:1 übernommen.

Noch angenommen und mit der Mechanikgruppe zu bestätigen sind: Abmessungen und Massen von Rumpf, Kopf und Schwanz, die Lage der Servowelle, die Zuordnung der Koppeln zu den Bohrungen, die Federaufhängung und -rate (600 N/m) sowie die hinteren Räder (im Modell reibungsfreie Kugeln).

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
apps/sim-host/scripts/core-env.sh          # einmalig: Umgebung mit dog-core erstellen
.venv-core/bin/dog-sim --core              # Sim-Host mit dog-core starten
npm --prefix apps/dog-simulator install    # einmalig
npm --prefix apps/dog-simulator run dev    # Viewer starten, dann http://localhost:5173
```

Ohne `--core` startet der Simulator ohne dog-core und lässt sich mit den Tasten W, A, S, D und den Haltungs-Buttons von Hand steuern. Unter macOS braucht das startende Programm die Berechtigung für Kamera und Mikrofon.

// TODO: Abgegebene Version festhalten: Commit-Hash bzw. Tag von pren-software (Branch «develop»).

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
