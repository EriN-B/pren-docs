#import "../../library/template.typ": pren-report
#import "../../library/diagramme.typ": *

#show: pren-report.with(
  title: "Architektur Simulator",
  subtitle: "Architekturdokumentation nach arc42",
  module: "PREN1 – Produktentwicklung HS26",
  team: "Team 03",
  members: ("Frick Eric Alexander", "Gerber Cédric", "Felder Samuel Sven", "Grisiger Jan Luca", "Kürsener Lee", "Bachmann Erin"),
  coach: "Markus Thalmann",
  date: datetime(year: 2026, month: 12, day: 11),
  logo: image("../../library/assets/hslu-logo.png"),
  team-logo: image("../../library/assets/pren-logo-horizontal.svg"),
  team-symbol: image("../../library/assets/pren-logo-symbol.svg"),
)

#show table: set par(justify: false)

// Minimale arc42-Dokumentation (Template-Struktur, 12 Kapitel), nur für den Simulator:
// apps/sim-host, apps/dog-simulator, packages/dog-protocol (Repo pren-software).
// Quellen: docs/simulator/*.md, docs/adr/0001–0003 in pren-software.

= Einführung und Ziele <kap-ziele>

Der Simulator ersetzt *Körper und Welt* des Roboterhunds, damit das Gehirn (dog-core) ohne Hardware auf einem Laptop entwickelt und getestet werden kann. Der dog-core merkt keinen Unterschied: Er spricht dasselbe UART-Protokoll und liest Kamera, Mikrofon und Erkennung über dieselben Aufrufe wie auf dem Raspberry Pi. Die Aufgabenstellung (Abschnitt 3.3) verlangt, Befehlserkennung und Knochensuche sichtbar und testbar zu machen; eine erste Version war auf Meilenstein 3 (04.12.2026) gefordert.

*Nicht Ziel* sind realistische Physik in allen Details oder der Ersatz von Tests am echten Roboter.

== Qualitätsziele

#figure(table(
  columns: (auto, 1fr),
  table.header[Ziel][Bedeutung],
  [1 Unveränderter Core], [Derselbe dog-core läuft im Simulator und auf dem Roboter; nur die Adapter unterscheiden sich.],
  [2 Nachvollziehbarkeit], [Zu jedem Zeitpunkt ist sichtbar, was der Hund sieht, erkannt hat und in welchem Zustand er ist.],
), caption: [Qualitätsziele]) <tab-qualitaetsziele>

== Stakeholder

#figure(table(
  columns: (auto, 1fr),
  table.header[Wer][Erwartung],
  [Software-Entwickler], [dog-core ohne Roboter entwickeln und debuggen],
  [Ganzes Team], [Konzept durchgängig prüfen, Verhalten des Hundes abstimmen],
  [Betreuung (MS3)], [Lauffähige erste Version in einer Demo sehen],
  [Hardware (PREN2)], [Echte mit simulierten Läufen vergleichen; Referenz für die Pico-Firmware],
), caption: [Stakeholder]) <tab-stakeholder>

= Randbedingungen <kap-randbedingungen>

*Technisch:* Der sim-host ist in Python (≥ 3.12) geschrieben und Teil des uv-Workspace, die Physik rechnet MuJoCo. Der Viewer läuft im Browser mit three.js und Vite; das Ganze ist für einen Team-Laptop (macOS) ausgelegt.

*Schnittstelle:* Der Simulator muss das UART-Protokoll des Pico 2 sprechen (JSON-Zeilen, 115200 Baud). Nur so läuft der dog-core ohne Änderung gegen den Simulator.

*Modell:* Die Geometrie des Hundes stammt aus den CAD-Daten der Maschinenbauer und wird laufend aktualisiert.

= Kontextabgrenzung <kap-kontext>

Der Simulator tritt an die Stelle der Roboter-Hardware. Mit welchen Systemen er dabei Daten austauscht, zeigt @fig-kontext; die einzelnen Schnittstellen beschreibt @tab-kontext.

#figure(
  box(width: 15cm, height: 5.6cm, {
    block-at(5.6, 0, 3.8, 5.6, art: "rechner", [Simulator], untertitel: [sim-host + Viewer])
    block-at(0, 0, 3.6, 1.4, art: "extern", [dog-core], untertitel: [apps/robot])
    block-at(0, 2.3, 3.6, 1.1, art: "sensor", [Laptop-Mikrofon])
    block-at(0, 4.5, 3.6, 1.1, art: "sensor", [Laptop-Webcam])
    block-at(11.4, 0, 3.6, 1.4, art: "extern", [Entwickler], untertitel: [Browser])
    block-at(11.4, 4.2, 3.6, 1.4, art: "extern", [CAD-Modell], untertitel: [STL])
    pfeil-h(3.6, 5.6, 0.7, label: [UART, Bilder], beide: true)
    pfeil-v(1.8, 2.3, 1.4, label: [Sprache])
    pfeil-h(3.6, 5.6, 5.05, label: [Gesten])
    pfeil-h(11.4, 9.4, 0.7, label: [WebSocket], beide: true)
    pfeil-h(11.4, 9.4, 4.9, label: [build_dog.py])
  }),
  caption: [Fachlicher Kontext des Simulators],
) <fig-kontext>

#figure(table(
  columns: (auto, 1fr, 1fr),
  table.header[Nachbar][Kanal][Inhalt],
  [dog-core], [Virtuelle serielle Schnittstelle `/tmp/pren-uart-pi`], [Befehle (Räder, Posen) hin, Messwerte (Encoder, IMU, Ultraschall) zurück],
  [dog-core], [`cv2.VideoCapture` (ersetzt durch `SimCamera`)], [Gerendertes Bild der Hundekamera (640 × 480, 30 fps) für die Suche; Webcambild für die Gestenerkennung],
  [Laptop-Webcam], [Webcam, über den sim-host], [Bild für die Gesten; der sim-host reicht es an den Gesten-Thread des dog-core weiter],
  [Laptop-Mikrofon], [Mikrofon, direkt], [Sprachbefehle; der dog-core liest das Mikrofon selbst, der Simulator ist nicht beteiligt],
  [Entwickler], [WebSocket, Port 8780], [Szene und Frames (\~30 Hz) zum Viewer; Befehle, Platzieren, Reset zurück],
  [CAD], [STL-Datei], [Geometrie der Teile, offline zu `dog.xml` verarbeitet],
), caption: [Externe Schnittstellen]) <tab-kontext>

= Lösungsstrategie <kap-strategie>

*Simulation hinter der Hardware-Grenze:* Der Simulator emuliert die Pico-Firmware hinter einer virtuellen seriellen Schnittstelle. Dadurch läuft der dog-core ohne Änderung (ADR 3).

*Physik in Python, Darstellung im Browser:* Die Physik rechnet MuJoCo im sim-host. Der Viewer im Browser zeichnet nur und simuliert selbst nichts.

*Ein Interface:* Das Interface `packages/dog-protocol` legt die Nachrichten zwischen sim-host und Viewer fest. Der dog-core importiert es nicht (ADR 1).

*Echte Wahrnehmung:* Der dog-core erkennt mit seinen eigenen Modellen (YOLO, MediaPipe, Vosk). Der Simulator liefert ihm nur Rohdaten, so wie es ein echter Sensor tut.

= Bausteinsicht <kap-bausteine>

@tab-bausteine zeigt die Ebene 1. Das Zusammenspiel zur Laufzeit beschreibt @kap-laufzeit.

#figure(table(
  columns: (6cm, 1fr),
  table.header[Baustein][Verantwortung],
  [`Simulator` (`app.py`)], [Einstieg `dog-sim`; eine asyncio-Schleife, WebSocket-Server, verbindet alle Bausteine],
  [`World` (`world.py`)], [MuJoCo-Modell und -Daten: Schritt, Reset, Objekte platzieren, Licht, Sensoren],
  [`PicoFirmware` (`pico.py`)], [Emuliert den Pico 2: UART-Befehle auswerten, Servos und Räder ansteuern, Messwerte melden; altes und neues Protokoll],
  [`PtyLink` (`uart_link.py`)], [Pseudo-Terminal als virtuelle serielle Schnittstelle, JSON-Zeilen lesen und schreiben],
  [`CoreRunner`, `SimCamera` \ (`core_runner.py`, `core_adapters.py`)], [Startet den dog-core im selben Prozess (`--core`) und ersetzt Kamera und Port],
  [`LogBuffer`], [Sammelt Logzeilen von Core, sim-host und UART für den Viewer],
  [Robotermodell (`assets/dog.xml`, `scene.xml`)], [MJCF des Hundes und des Spielfelds, aus CAD erzeugt mit `scripts/build_dog.py`],
  [Viewer (`apps/dog-simulator`)], [Browser-Oberfläche: 3D-Szene, Hundekamera, Laufuhr, Logs, Bedienung],
  [`dog-protocol`], [Nachrichtendefinition sim-host ↔ Viewer],
  [Detektor-Prüfstand (`bench/`)], [Misst die Trefferquote des Knochen-Detektors auf gerenderten Bildern (optional)],
), caption: [Bausteine Ebene 1]) <tab-bausteine>

= Laufzeitsicht <kap-laufzeit>

*Simulationsschleife.* Eine asyncio-Schleife arbeitet alle paar Millisekunden in dieser Reihenfolge:

+ UART-Befehle von der virtuellen Schnittstelle lesen und an `PicoFirmware` geben.
+ Die Physik so weit rechnen, bis die Simulationszeit die Wanduhr eingeholt hat.
+ Messwerte (alle 20 ms) und Odometrie (alle 50 ms) über UART zurücksenden.
+ Mit Core: die Hundekamera 30-mal pro Sekunde rendern.
+ Etwa 30-mal pro Sekunde einen Frame an alle Browser senden, mit Core zusätzlich das Kamerabild (15 pro Sekunde).

*Reset.* «reset» im Viewer startet den ganzen sim-host neu (Welt, Pico, Core), weil die Zustände des Core in eigenen Threads laufen. Der Viewer verbindet sich nach etwa 5 s wieder.

= Verteilungssicht <kap-verteilung>

#figure(table(
  columns: (auto, 1fr),
  table.header[Knoten][Was läuft dort],
  [Team-Laptop], [Ein Python-Prozess `dog-sim` (sim-host, optional mit dog-core aus `.venv-core`), Vite-Dev-Server und Browser mit dem Viewer. Start: `apps/sim-host/scripts/sim.sh`],
  [Homelab (optional)], [Detektor-Prüfstand als Docker-Container (`bench.Dockerfile`, Coolify), Port 8000],
), caption: [Verteilung]) <tab-verteilung>

= Querschnittliche Konzepte <kap-konzepte>

- *Koordinaten und Einheiten:* x vorwärts, y links, z oben; Meter, Kilogramm, Radiant. Viewer und MuJoCo nutzen dasselbe z-oben-System.
- *Wahrheit vs. Wahrnehmung:* Der Viewer zeigt wahre Positionen (gestrichelt) getrennt von den Erkennungen des Core (grün). Der Core erhält nur Sensordaten.
- *Fehlertoleranz:* Eine fehlerhafte UART-Nachricht wird geloggt und ignoriert; sie hält den Simulator nie an.
- *Zwei Protokolle:* Der Pico-Emulator spricht das alte und das neue Protokoll (Schnittstellendefinition vom 13.11.2026) auf demselben Port, damit der Core schrittweise umziehen kann.
- *Tests:* `uv run pytest apps/sim-host` prüft Physik, Pico, serielle Verbindung und Kameraprojektion.

= Architekturentscheidungen <kap-entscheidungen>

#figure(table(
  columns: (auto, 1fr, auto),
  table.header[ADR][Entscheidung][Status],
  [1], [Web-3D-Simulator statt 2D-Python-Simulator; Gehirn bleibt Python im eigenen Prozess], [angenommen],
  [2], [React, Three.js (React Three Fiber), TypeScript, keine Physik], [teilweise ersetzt],
  [3], [MuJoCo im sim-host, Pico-Emulation hinter virtueller Schnittstelle, Viewer mit plain three.js und JSDoc], [angenommen],
), caption: [Architekturentscheidungen]) <tab-adr>

= Qualitätsanforderungen <kap-qualitaet>

#figure(table(
  columns: (auto, 1fr),
  table.header[Qualität][Szenario],
  [Kompatibilität], [Ein neuer Commit des dog-core läuft mit `sim.sh --ref <commit>` ohne Codeänderung im Simulator.],
  [Nachvollziehbarkeit], [Während eines Laufs zeigt der Viewer Zustand, Erkennungen und alle Logzeilen live.],
  [Robustheit], [Ungültige UART-Nachrichten führen nur zu einer Logzeile.],
), caption: [Qualitätsszenarien]) <tab-qualitaet>

= Risiken und technische Schulden <kap-risiken>

- *Bandbreite:* Das neue Messpaket (\~350 Byte bei 50 Hz) passt nicht durch 115200 Baud; die virtuelle Schnittstelle hat kein Limit und deckt das nicht auf.
- *Platzhalterwerte:* Massen, Motorstärken und Schwanz sind Annahmen; das Modell muss mit der Mechanik nachgeführt werden.
- *Eingriffe in den Core:* Kamera und Port werden durch Ersetzen von Namen im `startup`-Modul getauscht; die Kamera wird nach Thread-Namen aufgeteilt. Benennt der Core um, brechen Gesten.
- *Reset:* Nur durch Neustart des ganzen sim-host möglich.

= Glossar <kap-glossar>

#figure(table(
  columns: (auto, 1fr),
  table.header[Begriff][Bedeutung],
  [dog-core], [Gehirn des Hundes (Zustandsmaschine, Suche, Befehlserkennung), läuft auf dem Pi oder im Simulator],
  [sim-host], [Python-Prozess mit Physik, Pico-Emulator und WebSocket-Server],
  [Viewer], [Browser-Oberfläche des Simulators (`apps/dog-simulator`)],
  [MJCF], [XML-Modellformat von MuJoCo],
  [Pico 2], [Mikrocontroller für Motoren und Sensoren; im Simulator emuliert],
  [Not-Aus], [Notstopp; hält die Räder an],
), caption: [Glossar]) <tab-glossar>
