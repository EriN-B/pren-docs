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

// TODO: Testprotokolle (z. B. Versuchsbericht Beinprüfstand, Jan Grisiger, 26.11.2026 – im
//   Hauptteil: @kap-test-beinpruefstand) als Dateien in den elektronischen Anhang (ZIP) legen und hier auflisten.
